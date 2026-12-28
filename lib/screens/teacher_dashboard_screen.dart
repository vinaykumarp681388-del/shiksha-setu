import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../widgets.dart';

const Color _kDashIndigo = Color(0xFF3F51B5);
const Color _kDashBg = Color(0xFFF5F6FA);
const Color _kKannadaBar = Color(0xFFFF9800);
const Color _kMathsBar = Color(0xFF2196F3);
const Color _kEnglishBar = Color(0xFF4CAF50);
const Color _kEvsBar = Color(0xFF00ACC1);

/// Opens the Teacher PIN dialog and launches [TeacherDashboardScreen] on match.
Future<void> showTeacherPinDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _TeacherPinDialog(),
  );
}

class _TeacherPinDialog extends StatefulWidget {
  const _TeacherPinDialog();

  @override
  State<_TeacherPinDialog> createState() => _TeacherPinDialogState();
}

class _TeacherPinDialogState extends State<_TeacherPinDialog> {
  final TextEditingController _controller = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit(AppState app) {
    if (_controller.text.trim() == AppState.teacherPin) {
      final navigator = Navigator.of(context);
      navigator.pop();
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => const TeacherDashboardScreen(),
        ),
      );
    } else {
      setState(() {
        _errorText = app.t('wrong_pin');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      titlePadding: const EdgeInsets.fromLTRB(24, 22, 24, 6),
      contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
      actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      title: Text(
        app.t('teacher_pin_title'),
        style: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w800,
          color: Color(0xFF1F2433),
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              app.t('teacher_pin_subtitle'),
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              obscureText: true,
              maxLength: 4,
              autofocus: true,
              onChanged: (_) {
                if (_errorText != null) {
                  setState(() {
                    _errorText = null;
                  });
                }
              },
              onSubmitted: (_) => _submit(app),
              style: const TextStyle(
                fontSize: 20,
                letterSpacing: 6,
                fontWeight: FontWeight.w700,
              ),
              decoration: InputDecoration(
                hintText: '••••',
                errorText: _errorText,
                errorStyle: const TextStyle(
                  color: kRed,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
                border: const UnderlineInputBorder(),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFBDC5D4), width: 1.5),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: _kDashIndigo, width: 2),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(
            foregroundColor: _kDashIndigo,
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          child: Text(app.t('cancel')),
        ),
        TextButton(
          onPressed: () => _submit(app),
          style: TextButton.styleFrom(
            foregroundColor: _kDashIndigo,
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          child: Text(app.t('ok')),
        ),
      ],
    );
  }
}

class TeacherDashboardScreen extends StatelessWidget {
  const TeacherDashboardScreen({super.key});

  Future<void> _copyReport(BuildContext context, AppState app) async {
    final report = app.generateTeacherReport();
    await Clipboard.setData(ClipboardData(text: report));
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(app.t('report_copied')),
        backgroundColor: kGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

Future<void> _syncToCloud(BuildContext context, AppState app) async {
  try {
    await app.syncDemoBackup();

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Student data uploaded successfully!'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  } catch (error) {
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Cloud backup failed: $error'),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}


  Future<void> _confirmDelete(
    BuildContext context,
    AppState app,
    Student student,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          app.t('confirm_delete'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        content: Text(
          '${app.t('confirm_delete_msg')}\n\n${student.avatar} ${student.name}',
          style: const TextStyle(fontSize: 15.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            style: TextButton.styleFrom(foregroundColor: _kDashIndigo),
            child: Text(app.t('cancel')),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: kRed,
              textStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
            child: Text(app.t('delete')),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      app.deleteStudent(student.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final students = app.students;

    var totalQuizzes = 0;
    var classRight = 0;
    var classAsked = 0;

    for (final s in students) {
      totalQuizzes += s.quizzes;
      for (final entry in s.total.entries) {
        classAsked += entry.value;
        classRight += s.right[entry.key] ?? 0;
      }
    }

    final classAccuracy = classAsked > 0
        ? ((classRight / classAsked) * 100).round()
        : 0;

    return AppPage(
      title: app.t('teacher_dashboard'),
      appBarColor: _kDashIndigo,
      backgroundColor: _kDashBg,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top Summary Row (3 equal-width white cards)
                Row(
                  children: [
                    Expanded(
                      child: _SummaryCard(
                        value: '${students.length}',
                        label: app.t('total_students'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _SummaryCard(
                        value: '$totalQuizzes',
                        label: app.t('quizzes_played'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _SummaryCard(
                        value: '$classAccuracy%',
                        label: app.t('class_accuracy'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Per-Student Cards
                if (students.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Text(
                      app.t('no_students'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  )
                else
                  for (final student in students) ...[
                    _StudentDashboardCard(
                      student: student,
                      onDelete: () => _confirmDelete(context, app, student),
                    ),
                    const SizedBox(height: 14),
                  ],

                const SizedBox(height: 10),

                // Bottom Centered Pill Button
                // Copy Report Button
                Center(
                  child: ElevatedButton.icon(
                    onPressed: students.isEmpty
                        ? null
                        : () => _copyReport(context, app),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _kDashIndigo,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 14,
                      ),
                      shape: const StadiumBorder(),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    icon: const Icon(Icons.copy_rounded, size: 19),
                    label: Text(
                      app.t('copy_report'),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Sync to Cloud Button
                Center(
                  child: ElevatedButton.icon(
                    onPressed: students.isEmpty
                        ? null
                        : () => _syncToCloud(context, app),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 14,
                      ),
                      shape: const StadiumBorder(),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    icon: const Icon(
                      Icons.cloud_upload_rounded,
                      size: 20,
                    ),
                    label: const Text('Sync to Cloud'),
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

class _SummaryCard extends StatelessWidget {
  final String value;
  final String label;

  const _SummaryCard({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: _kDashIndigo,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudentDashboardCard extends StatelessWidget {
  final Student student;
  final VoidCallback onDelete;

  const _StudentDashboardCard({
    required this.student,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final accPct = (student.overallAccuracy * 100).round();
    final lastActive = student.lastActive.isEmpty
        ? app.t('never')
        : student.lastActive;

    final leftSubjects = [
      _SubjectBarEntry(
        label: app.t('subj_kannada'),
        progress: student.mastery('kannada'),
        color: _kKannadaBar,
      ),
      _SubjectBarEntry(
        label: app.t('subj_english'),
        progress: student.mastery('english'),
        color: _kEnglishBar,
      ),
    ];

    final rightSubjects = [
      _SubjectBarEntry(
        label: app.t('subj_maths'),
        progress: student.mastery('maths'),
        color: _kMathsBar,
      ),
      _SubjectBarEntry(
        label: app.t('teacher_evs'),
        progress: student.mastery('evs'),
        color: _kEvsBar,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Row: Avatar + Name on left, Score + Delete on right
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFE3F2FD),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  student.avatar,
                  style: const TextStyle(fontSize: 23),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  student.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: _kDashIndigo,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                flex: 0,
                child: Text(
                  '${app.t('score')}: ${student.score} ⭐',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFE68900),
                  ),
                ),
              ),
              IconButton(
                tooltip: app.t('delete'),
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.only(left: 6),
                constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline,
                  size: 20,
                  color: Color(0xFF8E95A5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Middle 2x2 Subject Progress Grid (falls back to 1 col on narrow phones)
          LayoutBuilder(
            builder: (context, constraints) {
              final twoColumn = constraints.maxWidth >= 420;
              if (twoColumn) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          _SubjectProgressRow(entry: leftSubjects[0]),
                          const SizedBox(height: 10),
                          _SubjectProgressRow(entry: leftSubjects[1]),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        children: [
                          _SubjectProgressRow(entry: rightSubjects[0]),
                          const SizedBox(height: 10),
                          _SubjectProgressRow(entry: rightSubjects[1]),
                        ],
                      ),
                    ),
                  ],
                );
              }
              return Column(
                children: [
                  _SubjectProgressRow(entry: leftSubjects[0]),
                  const SizedBox(height: 10),
                  _SubjectProgressRow(entry: rightSubjects[0]),
                  const SizedBox(height: 10),
                  _SubjectProgressRow(entry: leftSubjects[1]),
                  const SizedBox(height: 10),
                  _SubjectProgressRow(entry: rightSubjects[1]),
                ],
              );
            },
          ),
          const SizedBox(height: 14),

          // Bottom Metadata Line
          Text(
            '${app.t('quizzes_short')} ${student.quizzes} · '
            '${app.t('games')} ${student.games} · '
            '${app.t('accuracy')} $accPct% · '
            '${app.t('streak_short')} ${student.streak} · '
            '${app.t('last_active')} $lastActive',
            style: const TextStyle(
              fontSize: 12.5,
              color: Color(0xFF7B8190),
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _SubjectBarEntry {
  final String label;
  final double progress;
  final Color color;

  const _SubjectBarEntry({
    required this.label,
    required this.progress,
    required this.color,
  });
}

class _SubjectProgressRow extends StatelessWidget {
  final _SubjectBarEntry entry;

  const _SubjectProgressRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    final clamped = entry.progress.clamp(0.0, 1.0);
    final pct = (clamped * 100).round();

    return Row(
      children: [
        SizedBox(
          width: 92,
          child: Text(
            entry.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2B3245),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: clamped,
              minHeight: 8,
              backgroundColor: const Color(0xFFEBEEF5),
              valueColor: AlwaysStoppedAnimation<Color>(entry.color),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 38,
          child: Text(
            '$pct%',
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF4F566B),
            ),
          ),
        ),
      ],
    );
  }
}
