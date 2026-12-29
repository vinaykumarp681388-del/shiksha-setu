import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'profile_screen.dart';
import 'teacher_dashboard_screen.dart';

const List<Color> _classColors = [
  Color(0xFF3949AB), // Class 1 - Indigo
  Color(0xFFE65100), // Class 2 - Orange
  Color(0xFF2E7D32), // Class 3 - Green
  Color(0xFF00838F), // Class 4 - Teal
  Color(0xFF6A1B9A), // Class 5 - Purple
  Color(0xFF1565C0), // Class 6 - Blue
  Color(0xFFC62828), // Class 7 - Red
  Color(0xFF00695C), // Class 8 - Dark Teal
  Color(0xFFEF6C00), // Class 9 - Deep Orange
  Color(0xFF283593), // Class 10 - Deep Indigo
];

class ClassSelectionScreen extends StatelessWidget {
  const ClassSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    return AppPage(
      title: app.t('app_title'),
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
          final columns = constraints.maxWidth >= 780
              ? 5
              : (constraints.maxWidth >= 520
                    ? 3
                    : (constraints.maxWidth >= 300 ? 2 : 1));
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
                // Header banner
                SoftCard(
                  color: kIndigo.withValues(alpha: 0.08),
                  borderColor: kIndigo.withValues(alpha: 0.2),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      const Text('🏫', style: TextStyle(fontSize: 40)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              app.t('app_title'),
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: kIndigo,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              app.t('select_class'),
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

                // Classes 1–10 grid
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (
                      var cls = AppState.minClass;
                      cls <= AppState.maxClass;
                      cls++
                    )
                      SizedBox(
                        width: cardWidth,
                        child: _ClassCard(
                          studentClass: cls,
                          color: _classColors[(cls - 1) % _classColors.length],
                          studentCount: app.studentsInClass(cls).length,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    ProfileScreen(selectedClass: cls),
                              ),
                            );
                          },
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

class _ClassCard extends StatelessWidget {
  final int studentClass;
  final Color color;
  final int studentCount;
  final VoidCallback onTap;

  const _ClassCard({
    required this.studentClass,
    required this.color,
    required this.studentCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final displayNumber = app.lang == Lang.kn
        ? toKannadaDigits(studentClass)
        : '$studentClass';
    final countLabel = studentCount == 1
        ? app.t('student_singular')
        : app.t('students_count');

    return SoftCard(
      color: color.withValues(alpha: 0.07),
      borderColor: color.withValues(alpha: 0.35),
      borderWidth: 1.5,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 58,
            height: 58,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Text(
              displayNumber,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${app.t('class_label')} $displayNumber',
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: color.withValues(alpha: 0.2)),
            ),
            child: Text(
              '$studentCount $countLabel',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
