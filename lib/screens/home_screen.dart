import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../widgets.dart';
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
                    app.t('who_is_learning'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: kBigButton,
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(app.t('back')),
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
          tooltip: app.t('teacher_area'),
          icon: const Icon(Icons.shield, color: Colors.white),
          onPressed: () => showTeacherPinDialog(context),
        ),
      ],
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 640;
          final horizontalPadding = isWide ? 24.0 : 16.0;
          const spacing = 14.0;

          final subjectColumns = constraints.maxWidth >= 340 ? 2 : 1;
          final subjectWidth = ((constraints.maxWidth -
                      (horizontalPadding * 2) -
                      (spacing * (subjectColumns - 1))) /
                  subjectColumns)
              .floorToDouble();

          final badgeColumns = constraints.maxWidth >= 560
              ? 3
              : (constraints.maxWidth >= 300 ? 2 : 1);
          final badgeWidth = ((constraints.maxWidth -
                      (horizontalPadding * 2) -
                      (spacing * (badgeColumns - 1))) /
                  badgeColumns)
              .floorToDouble();

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Greeting Banner
                SoftCard(
                  color: kIndigo,
                  borderColor: kIndigo,
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      AvatarBadge(
                        emoji: student.avatar,
                        size: 64,
                        backgroundColor: Colors.white,
                        borderColor: Colors.white70,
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
                              app.t('keep_learning'),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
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

                // Subjects Section
                Text(
                  app.t('subjects'),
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
                    for (final subject in kSubjects)
                      SizedBox(
                        width: subjectWidth,
                        child: _SubjectTile(
                          subject: subject,
                          title: app.t(subject.nameKey),
                          progress: student.mastery(subject.id),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => SubjectScreen(subject: subject),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 26),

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

class _SubjectTile extends StatelessWidget {
  final Subject subject;
  final String title;
  final double progress;
  final VoidCallback onTap;

  const _SubjectTile({
    required this.subject,
    required this.title,
    required this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      color: subject.color.withValues(alpha: 0.08),
      borderColor: subject.color.withValues(alpha: 0.38),
      borderWidth: 1.5,
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: subject.color.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  subject.emoji,
                  style: const TextStyle(fontSize: 26),
                ),
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: subject.color,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: subject.color,
            ),
          ),
          const SizedBox(height: 10),
          SubjectProgressBar(
            progress: progress,
            color: subject.color,
            showLabel: true,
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
