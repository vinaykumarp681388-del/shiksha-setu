import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../subject_assessment_models.dart';
import '../subject_assessment_registry.dart';
import '../widgets.dart';
import 'curriculum_setup_screen.dart';
import 'profile_screen.dart';
import 'student_login_screen.dart';
import 'subject_assessment_screen.dart';
import 'subject_screen.dart';
import 'teacher_dashboard_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final student = app.current;

    if (student == null) {
      return AppPage(
        title: app.t('app_title'),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SoftCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🙋', style: TextStyle(fontSize: 44)),
                  const SizedBox(height: 12),
                  Text(
                    app.t('setup_required_msg'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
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

    return AppPage(
      title: app.t('app_title'),
      actions: [
        IconButton(
          tooltip: app.t('my_profile'),
          icon: const Icon(Icons.person_rounded, color: Colors.white),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ProfileScreen(),
              ),
            );
          },
        ),
        IconButton(
          tooltip: app.t('teacher_area'),
          icon: const Icon(Icons.shield, color: Colors.white),
          onPressed: () => showTeacherLoginDialog(context),
        ),
      ],
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 640;
          final horizontalPadding = isWide ? 24.0 : 16.0;
          const spacing = 14.0;

          final badgeColumns = constraints.maxWidth >= 560
              ? 3
              : (constraints.maxWidth >= 300 ? 2 : 1);
          final badgeWidth = ((constraints.maxWidth -
                      (horizontalPadding * 2) -
                      (spacing * (badgeColumns - 1))) /
                  badgeColumns)
              .floorToDouble();

          final availableAssessments = <SubjectAssessmentSpec>[];
          final candidateSubjectIds = student.selectedSubjects.isNotEmpty
              ? student.selectedSubjects.keys
              : const ['science'];
          for (final sid in candidateSubjectIds) {
            final spec = findSubjectAssessment(
              subjectId: sid,
              studentClass: student.studentClass,
              medium: student.textbookMedium,
            );
            if (spec != null &&
                !availableAssessments.any((a) => a.id == spec.id)) {
              availableAssessments.add(spec);
            }
          }

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Greeting Banner (tap to open My Profile)
                SoftCard(
                  color: kIndigo,
                  borderColor: kIndigo,
                  padding: const EdgeInsets.all(20),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ProfileScreen(),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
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
                          size: 34,
                          color: kIndigo,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${app.t('hello')}, ${student.name}!',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              student.studentClass == null
                                  ? app.t('keep_learning')
                                  : '${app.t('class_label')} '
                                        '${app.lang == Lang.kn ? toKannadaDigits(student.studentClass!) : student.studentClass}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: Colors.white70,
                        size: 28,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Stats Row: Score, Level, Day Streak
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        emoji: '⭐',
                        value: '${student.score}',
                        label: app.t('score'),
                        color: const Color(0xFFFFA000),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatCard(
                        emoji: '🏅',
                        value: '${student.level}',
                        label: app.t('level'),
                        color: kIndigo,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatCard(
                        emoji: '🔥',
                        value: '${student.streak}',
                        label: app.t('streak'),
                        color: kOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // My Subjects / Curriculum Setup Summary
                _MySubjectsCard(
                  student: student,
                  onConfigure: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => CurriculumSetupScreen(
                          studentId: student.id,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Optional Subject Assessment Section (shown only when a
                // verified assessment matches this student's class & medium).
                if (availableAssessments.isNotEmpty) ...[
                  Row(
                    children: [
                      const Icon(
                        Icons.assignment_turned_in_rounded,
                        color: kIndigo,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          app.t('subject_assessment'),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1F2433),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  for (final spec in availableAssessments) ...[
                    _AssessmentHomeCard(
                      spec: spec,
                      lastResult: app.latestAssessmentResult(spec.id),
                      onTap: () {
                        final subj = app.findCurriculumSubject(spec.subjectId);
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => SubjectAssessmentIntroScreen(
                              spec: spec,
                              accentColor:
                                  subj?.color ?? const Color(0xFF00838F),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                  ],
                  const SizedBox(height: 14),
                ],

                // Badges Shelf
                Text(
                  app.t('badges'),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2433),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final badge in kBadges)
                      SizedBox(
                        width: badgeWidth,
                        child: _BadgeCard(
                          badge: badge,
                          earned: student.badges.contains(badge.id),
                          title: app.t(badge.titleKey),
                          desc: app.t(badge.descKey),
                          statusLabel: student.badges.contains(badge.id)
                              ? app.t('earned')
                              : app.t('locked'),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _MySubjectsCard extends StatelessWidget {
  final Student student;
  final VoidCallback onConfigure;

  const _MySubjectsCard({
    required this.student,
    required this.onConfigure,
  });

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

  String _slotShort(AppState app, LanguageSlot slot) {
    switch (slot) {
      case LanguageSlot.firstLanguage:
        return app.t('slot_fl');
      case LanguageSlot.secondLanguage:
        return app.t('slot_sl');
      case LanguageSlot.thirdLanguage:
        return app.t('slot_tl');
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final selected = student.selectedSubjects.values.toList();

    return SoftCard(
      color: Colors.white,
      borderColor: kIndigo.withValues(alpha: 0.28),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.menu_book_rounded,
                    color: kIndigo,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          app.t('my_subjects'),
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: kIndigo,
                          ),
                        ),
                        Text(
                          '${app.t('textbook_medium')}: '
                          '${_mediumText(app, student.textbookMedium)}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF5A6275),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: onConfigure,
                style: OutlinedButton.styleFrom(
                  foregroundColor: kIndigo,
                  side: const BorderSide(color: kIndigo, width: 1.4),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                ),
                icon: const Icon(Icons.tune_rounded, size: 17),
                label: Text(
                  selected.isEmpty
                      ? app.t('configure_subjects')
                      : app.t('edit_subjects'),
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (selected.isEmpty)
            Text(
              app.t('no_subjects_selected'),
              style: const TextStyle(
                fontSize: 13.5,
                color: Color(0xFF6B7280),
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final cfg in selected)
                  Builder(
                    builder: (_) {
                      final subj = app.findCurriculumSubject(cfg.subjectId);
                      final name = subj != null
                          ? app.t(subj.nameKey)
                          : cfg.subjectId;
                      final slotText = cfg.languageSlot == null
                          ? ''
                          : ' · ${_slotShort(app, cfg.languageSlot!)}';
                      final editionText = cfg.textbookIds.isEmpty
                          ? ''
                          : ' (${cfg.textbookIds.length})';
                      final chipColor = subj?.color ?? kIndigo;
                      Subject? legacyMatch;
                      for (final s in kSubjects) {
                        if (s.id == cfg.subjectId) {
                          legacyMatch = s;
                          break;
                        }
                      }
                      final canOpen = legacyMatch != null || subj != null;

                      return Material(
                        color: chipColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(999),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: !canOpen
                              ? null
                              : () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => SubjectScreen(
                                        subject: legacyMatch,
                                        curriculumSubject: subj,
                                      ),
                                    ),
                                  );
                                },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: chipColor.withValues(alpha: 0.35),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${subj?.emoji ?? '📘'} $name$slotText$editionText',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: chipColor,
                                  ),
                                ),
                                if (canOpen) ...[
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 11,
                                    color: chipColor,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String emoji;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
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
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4F566B),
            ),
          ),
        ],
      ),
    );
  }
}

class _AssessmentHomeCard extends StatelessWidget {
  final SubjectAssessmentSpec spec;
  final SubjectAssessmentResult? lastResult;
  final VoidCallback onTap;

  const _AssessmentHomeCard({
    required this.spec,
    required this.lastResult,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    const accent = Color(0xFF00838F);

    return SoftCard(
      color: accent.withValues(alpha: 0.08),
      borderColor: accent.withValues(alpha: 0.4),
      borderWidth: 1.5,
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: accent.withValues(alpha: 0.28)),
            ),
            child: const Text('🎯', style: TextStyle(fontSize: 27)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      spec.titleEn,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: accent,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: kIndigo.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        app.t('subject_assessment_optional'),
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: kIndigo,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  lastResult == null
                      ? '${spec.chapters.length} chapters · ${spec.defaultQuestionCount} questions · ~${spec.suggestedDurationMinutes} min'
                      : 'Last score: ${lastResult!.correctCount}/${lastResult!.totalQuestions} (${lastResult!.percentage}%) · Tap to review or retake',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4F566B),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: accent,
          ),
        ],
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  final BadgeInfo badge;
  final bool earned;
  final String title;
  final String desc;
  final String statusLabel;

  const _BadgeCard({
    required this.badge,
    required this.earned,
    required this.title,
    required this.desc,
    required this.statusLabel,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = earned ? const Color(0xFFFFFBEB) : const Color(0xFFECEFF4);
    final borderColor = earned
        ? const Color(0xFFFFCA28)
        : const Color(0xFFCFD6E3);
    final textColor = earned
        ? const Color(0xFF2B2410)
        : const Color(0xFF6B7280);

    return SoftCard(
      color: bgColor,
      borderColor: borderColor,
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: earned ? 1.0 : 0.3,
                child: Text(
                  badge.emoji,
                  style: const TextStyle(fontSize: 36),
                ),
              ),
              if (!earned)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock,
                    size: 18,
                    color: Color(0xFF6B7280),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            desc,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: textColor.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: earned
                  ? kGreen.withValues(alpha: 0.14)
                  : const Color(0xFFDDE2EC),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              statusLabel,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: earned ? kGreen : const Color(0xFF5A6275),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
