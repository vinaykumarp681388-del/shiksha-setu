
import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'home_screen.dart';
import 'teacher_dashboard_screen.dart';

class ProfileScreen extends StatelessWidget {
  final int selectedClass;

  const ProfileScreen({
    super.key,
    required this.selectedClass,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final students = app.studentsInClass(selectedClass);
    final classDisplay = app.lang == Lang.kn
        ? toKannadaDigits(selectedClass)
        : '$selectedClass';
    final classTitle = '${app.t('class_label')} $classDisplay';

    return AppPage(
      title: classTitle,
      actions: [
        IconButton(
          tooltip: app.t('teacher_area'),
          icon: const Icon(Icons.shield, color: Colors.white),
          onPressed: () => showTeacherLoginDialog(context),
        ),
      ],
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final columns = constraints.maxWidth >= 720
              ? 3
              : (constraints.maxWidth >= 340 ? 2 : 1);

          const spacing = 14.0;
          final horizontalPadding = isWide ? 24.0 : 16.0;

          final usableWidth =
              constraints.maxWidth -
              (horizontalPadding * 2) -
              (spacing * (columns - 1));

          final cardWidth = (usableWidth / columns).floorToDouble();

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SoftCard(
                  color: kIndigo.withValues(alpha: 0.08),
                  borderColor: kIndigo.withValues(alpha: 0.2),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      const Text(
                        '🎓',
                        style: TextStyle(fontSize: 40),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              classTitle,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: kIndigo,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              app.t('who_is_learning'),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2B3245),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                if (students.isEmpty)
                  SoftCard(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        const Text(
                          '🏫',
                          style: TextStyle(fontSize: 44),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          app.t('no_students_in_class'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1F2433),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          app.t('ask_teacher_add_student'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF5A6275),
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          style: kBigButton,
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: Text(app.t('change_class')),
                        ),
                      ],
                    ),
                  )
                else ...[
                  Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final student in students)
                        SizedBox(
                          width: cardWidth,
                          child: _StudentCard(
                            student: student,
                            onTap: () {
                              app.selectStudent(student);

                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const HomeScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kIndigo,
                        minimumSize: const Size(160, 48),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        side: const BorderSide(color: kIndigo, width: 1.6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_rounded, size: 20),
                      label: Text(app.t('change_class')),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  final Student student;
  final VoidCallback onTap;

  const _StudentCard({
    required this.student,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 18,
      ),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AvatarBadge(
            emoji: student.avatar,
            size: 68,
          ),
          const SizedBox(height: 12),
          Text(
            student.name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1F2433),
            ),
          ),
          const SizedBox(height: 10),
          ScoreChip(score: student.score),
        ],
      ),
    );
  }
}
