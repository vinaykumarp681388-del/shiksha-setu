import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'curriculum_setup_screen.dart';
import 'student_login_screen.dart';

/// Personal academic profile screen for the currently active student only.
/// Never displays other students' names, profiles, scores, or progress.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  String _classDisplay(AppState app, int? studentClass) {
    if (studentClass == null) {
      return app.t('unassigned');
    }
    final numStr = app.lang == Lang.kn
        ? toKannadaDigits(studentClass)
        : '$studentClass';
    return '${app.t('class_label')} $numStr';
  }

  String _mediumText(AppState app, TextbookMedium? medium) {
    if (medium == null) {
      return app.t('medium_not_set');
    }
    switch (medium) {
      case TextbookMedium.kn:
        return app.t('medium_kn');
      case TextbookMedium.en:
        return app.t('medium_en');
      case TextbookMedium.bilingual:
        return app.t('medium_bilingual');
    }
  }

  Future<void> _showEditDialog(
    BuildContext context,
    AppState app,
    Student student,
  ) async {
    final updated = await showDialog<bool>(
      context: context,
      builder: (_) => _EditProfileDialog(student: student),
    );
    if (updated == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(app.t('profile_updated')),
          backgroundColor: kGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _confirmLogout(BuildContext context, AppState app) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          app.t('confirm_logout_title'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        content: Text(
          app.t('confirm_logout_msg'),
          style: const TextStyle(fontSize: 15),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(app.t('cancel')),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: kRed,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: Text(app.t('logout')),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) {
      return;
    }

    app.logoutStudent();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => const StudentLoginScreen(),
      ),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final student = app.current;

    if (student == null) {
      return AppPage(
        title: app.t('my_profile'),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SoftCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🙋', style: TextStyle(fontSize: 44)),
                  const SizedBox(height: 12),
                  Text(
                    app.t('setup_required_msg'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: kBigButton,
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute<void>(
                          builder: (_) => const StudentLoginScreen(),
                        ),
                        (_) => false,
                      );
                    },
                    icon: const Icon(Icons.login_rounded),
                    label: Text(app.t('go_to_setup')),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final accPct = (student.overallAccuracy * 100).round();
    final subjectIds = <String>{
      ...student.selectedSubjects.keys,
      ...student.total.keys,
    }.toList();

    return AppPage(
      title: app.t('my_profile'),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Personal Header Card
                SoftCard(
                  color: kIndigo,
                  borderColor: kIndigo,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Container(
                        width: 74,
                        height: 74,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white70,
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          size: 42,
                          color: kIndigo,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        student.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          if (student.loginId != null &&
                              student.loginId!.isNotEmpty)
                            _HeaderChip(
                              icon: Icons.badge_outlined,
                              label:
                                  '${app.t('login_id_label')}: ${student.loginId!}',
                            ),
                          _HeaderChip(
                            icon: Icons.school_rounded,
                            label: _classDisplay(app, student.studentClass),
                          ),
                          _HeaderChip(
                            icon: Icons.menu_book_rounded,
                            label: _mediumText(app, student.textbookMedium),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        alignment: WrapAlignment.center,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () =>
                                _showEditDialog(context, app, student),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(
                                color: Colors.white70,
                                width: 1.4,
                              ),
                              shape: const StadiumBorder(),
                            ),
                            icon: const Icon(Icons.edit_rounded, size: 17),
                            label: Text(app.t('edit_profile')),
                          ),
                          OutlinedButton.icon(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => CurriculumSetupScreen(
                                    studentId: student.id,
                                  ),
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(
                                color: Colors.white70,
                                width: 1.4,
                              ),
                              shape: const StadiumBorder(),
                            ),
                            icon: const Icon(Icons.tune_rounded, size: 17),
                            label: Text(app.t('edit_subjects')),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // My Progress Stats
                Text(
                  app.t('my_progress'),
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2433),
                  ),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    const spacing = 10.0;
                    final cols = constraints.maxWidth >= 460 ? 3 : 2;
                    final tileWidth =
                        ((constraints.maxWidth - spacing * (cols - 1)) / cols)
                            .floorToDouble();

                    final stats = [
                      _ProfileStat(
                        emoji: '⭐',
                        value: '${student.score}',
                        label: app.t('score'),
                        color: const Color(0xFFFFA000),
                      ),
                      _ProfileStat(
                        emoji: '🏅',
                        value: '${student.level}',
                        label: app.t('level'),
                        color: kIndigo,
                      ),
                      _ProfileStat(
                        emoji: '🔥',
                        value: '${student.streak}',
                        label: app.t('streak'),
                        color: kOrange,
                      ),
                      _ProfileStat(
                        emoji: '📝',
                        value: '${student.quizzes}',
                        label: app.t('quizzes_played'),
                        color: const Color(0xFF1565C0),
                      ),
                      _ProfileStat(
                        emoji: '🎯',
                        value: '$accPct%',
                        label: app.t('accuracy'),
                        color: kGreen,
                      ),
                      _ProfileStat(
                        emoji: '🏆',
                        value: '${student.badges.length}/${kBadges.length}',
                        label: app.t('badges_earned_count'),
                        color: const Color(0xFF6A1B9A),
                      ),
                    ];

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: [
                        for (final stat in stats)
                          SizedBox(
                            width: tileWidth,
                            child: stat,
                          ),
                      ],
                    );
                  },
                ),

                if (student.assessmentResults.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  SoftCard(
                    color: const Color(0xFF00838F).withValues(alpha: 0.08),
                    borderColor: const Color(0xFF00838F).withValues(alpha: 0.3),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Text('📊', style: TextStyle(fontSize: 30)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${app.t('assessments_completed')}: '
                                '${student.assessmentResults.length}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF00838F),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${student.assessmentResults.last.correctCount}/'
                                '${student.assessmentResults.last.totalQuestions} '
                                '(${student.assessmentResults.last.percentage}%)',
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF3E4558),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 22),

                // Subject-wise Progress
                Text(
                  app.t('subject_wise_progress'),
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2433),
                  ),
                ),
                const SizedBox(height: 12),
                SoftCard(
                  padding: const EdgeInsets.all(16),
                  child: subjectIds.isEmpty
                      ? Text(
                          app.t('no_activity'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14.5,
                            color: Color(0xFF6B7280),
                          ),
                        )
                      : Column(
                          children: [
                            for (var i = 0; i < subjectIds.length; i++) ...[
                              _SubjectProgressRow(
                                subjectId: subjectIds[i],
                                student: student,
                              ),
                              if (i < subjectIds.length - 1)
                                const SizedBox(height: 14),
                            ],
                          ],
                        ),
                ),

                const SizedBox(height: 24),

                // Clearly visible Logout button (preserves account & progress)
                Center(
                  child: OutlinedButton.icon(
                    onPressed: () => _confirmLogout(context, app),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kRed,
                      side: const BorderSide(color: kRed, width: 1.5),
                      minimumSize: const Size(200, 50),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    icon: const Icon(Icons.logout_rounded),
                    label: Text(app.t('logout')),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeaderChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String emoji;
  final String value;
  final String label;
  final Color color;

  const _ProfileStat({
    required this.emoji,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      borderColor: color.withValues(alpha: 0.3),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4F566B),
            ),
          ),
        ],
      ),
    );
  }
}

class _SubjectProgressRow extends StatelessWidget {
  final String subjectId;
  final Student student;

  const _SubjectProgressRow({
    required this.subjectId,
    required this.student,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final subj = app.findCurriculumSubject(subjectId);
    final label = subj != null ? app.t(subj.nameKey) : subjectId;
    final emoji = subj?.emoji ?? '📘';
    final color = subj?.color ?? kIndigo;
    final asked = student.total[subjectId] ?? 0;
    final right = student.right[subjectId] ?? 0;
    final ratio = student.mastery(subjectId);
    final pct = (ratio * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2433),
                ),
              ),
            ),
            Text(
              asked == 0 ? '-' : '$right/$asked ($pct%)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: asked == 0 ? const Color(0xFF6B7280) : color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 8,
            backgroundColor: const Color(0xFFE7ECF5),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  final Student student;

  const _EditProfileDialog({required this.student});

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameController;
  int? _selectedClass;
  String? _nameError;
  String? _classError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.student.name);
    _selectedClass = widget.student.studentClass;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  String _classDisplay(AppState app, int cls) {
    final numStr = app.lang == Lang.kn ? toKannadaDigits(cls) : '$cls';
    return '${app.t('class_label')} $numStr';
  }

  void _save(AppState app) {
    final name = _nameController.text.trim();
    final cls = _selectedClass;

    final nameErr = name.isEmpty ? app.t('name_required') : null;
    final classErr = cls == null ? app.t('class_required') : null;

    if (nameErr != null || classErr != null) {
      setState(() {
        _nameError = nameErr;
        _classError = classErr;
      });
      return;
    }

    app.updateStudentProfile(
      widget.student.id,
      name: name,
      studentClass: cls,
    );
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      title: Text(app.t('edit_profile')),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                onChanged: (_) {
                  if (_nameError != null) {
                    setState(() => _nameError = null);
                  }
                },
                decoration: InputDecoration(
                  labelText: app.t('student_name_label'),
                  errorText: _nameError,
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<int>(
                initialValue: _selectedClass,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: app.t('class_label'),
                  errorText: _classError,
                  prefixIcon: const Icon(Icons.school_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                items: [
                  for (
                    var cls = AppState.minClass;
                    cls <= AppState.maxClass;
                    cls++
                  )
                    DropdownMenuItem<int>(
                      value: cls,
                      child: Text(_classDisplay(app, cls)),
                    ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedClass = value;
                    _classError = null;
                  });
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(app.t('cancel')),
        ),
        ElevatedButton(
          style: kBigButton,
          onPressed: () => _save(app),
          child: Text(app.t('save')),
        ),
      ],
    );
  }
}
