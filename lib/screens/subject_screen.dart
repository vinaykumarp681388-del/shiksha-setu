import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'drag_match_screen.dart';
import 'learn_screen.dart';
import 'memory_match_screen.dart';
import 'quiz_screen.dart';

class SubjectScreen extends StatelessWidget {
  final Subject subject;

  const SubjectScreen({
    super.key,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final student = app.current;
    final mastery = student?.mastery(subject.id) ?? 0.0;

    return AppPage(
      title: app.t(subject.nameKey),
      appBarColor: subject.color,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 640;
          final horizontalPadding = isWide ? 24.0 : 16.0;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Subject Banner
                SoftCard(
                  color: subject.color.withValues(alpha: 0.1),
                  borderColor: subject.color.withValues(alpha: 0.35),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          subject.emoji,
                          style: const TextStyle(fontSize: 34),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              app.t(subject.nameKey),
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: subject.color,
                              ),
                            ),
                            const SizedBox(height: 8),
                            SubjectProgressBar(
                              progress: mastery,
                              color: subject.color,
                              showLabel: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Section 1: Learn (Lessons)
                Row(
                  children: [
                    Icon(Icons.menu_book_rounded, color: subject.color),
                    const SizedBox(width: 8),
                    Text(
                      app.t('learn'),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2433),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final lesson in subject.lessons) ...[
                  SoftCard(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => LearnScreen(
                            subject: subject,
                            lesson: lesson,
                          ),
                        ),
                      );
                    },
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          padding: const EdgeInsets.all(6),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: subject.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              lesson.items.isNotEmpty
                                  ? lesson.items.first.symbol
                                  : subject.emoji,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: subject.color,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                app.lang == Lang.kn
                                    ? lesson.titleKn
                                    : lesson.titleEn,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1F2433),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${lesson.items.length} ${app.t('items_count')}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF5A6275),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.play_circle_fill_rounded,
                          size: 32,
                          color: subject.color,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                const SizedBox(height: 12),

                // Section 2: Activities
                Row(
                  children: [
                    Icon(Icons.extension_rounded, color: subject.color),
                    const SizedBox(width: 8),
                    Text(
                      app.t('activities'),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2433),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _ActivityCard(
                  emoji: '❓',
                  title: app.t('quiz'),
                  subtitle: app.t('quiz_desc'),
                  color: kIndigo,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => QuizScreen(subject: subject),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _ActivityCard(
                  emoji: '🃏',
                  title: app.t('memory_match'),
                  subtitle: app.t('memory_match_desc'),
                  color: kOrange,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => MemoryMatchScreen(subject: subject),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _ActivityCard(
                  emoji: '🎯',
                  title: app.t('drag_match'),
                  subtitle: app.t('drag_match_desc'),
                  color: kGreen,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => DragMatchScreen(subject: subject),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ActivityCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      color: color.withValues(alpha: 0.08),
      borderColor: color.withValues(alpha: 0.35),
      borderWidth: 1.5,
      padding: const EdgeInsets.all(18),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withValues(alpha: 0.25)),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 30)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF3E4659),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_rounded,
            size: 26,
            color: color,
          ),
        ],
      ),
    );
  }
}
