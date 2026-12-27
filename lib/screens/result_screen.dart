import 'package:flutter/material.dart';

import '../app_state.dart';
import '../widgets.dart';

class ResultScreen extends StatelessWidget {
  final String title;
  final String summaryText;
  final int stars;
  final int pointsEarned;
  final List<String> newBadgeIds;
  final Color accentColor;
  final VoidCallback onPlayAgain;

  const ResultScreen({
    super.key,
    required this.title,
    required this.summaryText,
    required this.stars,
    required this.pointsEarned,
    required this.newBadgeIds,
    required this.accentColor,
    required this.onPlayAgain,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final earnedStars = stars.clamp(1, 3);
    final unlockedBadges = newBadgeIds
        .map(findBadge)
        .whereType<BadgeInfo>()
        .toList();

    return AppPage(
      title: title,
      appBarColor: accentColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SoftCard(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
              borderColor: accentColor.withValues(alpha: 0.3),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < 3; i++)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Icon(
                            i < earnedStars
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            size: 56,
                            color: i < earnedStars
                                ? const Color(0xFFFFB300)
                                : const Color(0xFFCFD6E3),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    earnedStars >= 2
                        ? app.t('well_done')
                        : app.t('keep_trying'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      summaryText,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: accentColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3CD),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: const Color(0xFFFFCA28),
                        width: 1.5,
                      ),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFA000),
                          size: 24,
                        ),
                        Text(
                          '${app.t('points_earned')}: +$pointsEarned',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF7A4F00),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            if (unlockedBadges.isNotEmpty) ...[
              const SizedBox(height: 20),
              SoftCard(
                color: const Color(0xFFFFFBEB),
                borderColor: const Color(0xFFFFCA28),
                borderWidth: 1.6,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('🎉', style: TextStyle(fontSize: 24)),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            app.t('new_badge'),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF7A4F00),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    for (final badge in unlockedBadges) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFFFE082)),
                        ),
                        child: Row(
                          children: [
                            Text(
                              badge.emoji,
                              style: const TextStyle(fontSize: 34),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    app.t(badge.titleKey),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF2B2410),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    app.t(badge.descKey),
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF5A5132),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ],

            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton.icon(
                  style: kBigButton.copyWith(
                    backgroundColor: WidgetStatePropertyAll<Color>(accentColor),
                  ),
                  onPressed: onPlayAgain,
                  icon: const Icon(Icons.replay_rounded),
                  label: Text(app.t('play_again')),
                ),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: accentColor,
                    minimumSize: const Size(120, 54),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    side: BorderSide(color: accentColor, width: 1.8),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: Text(app.t('back')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
