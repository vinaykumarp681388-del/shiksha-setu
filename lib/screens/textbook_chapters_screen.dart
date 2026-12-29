import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../widgets.dart';
import 'chapter_learn_screen.dart';

/// Displays the ordered chapter list for a selected [TextbookRecord].
class TextbookChaptersScreen extends StatelessWidget {
  final TextbookRecord textbook;
  final Color accentColor;

  const TextbookChaptersScreen({
    super.key,
    required this.textbook,
    required this.accentColor,
  });

  String _mediumLabel(AppState app, TextbookMedium medium) {
    switch (medium) {
      case TextbookMedium.kn:
        return app.t('medium_kn');
      case TextbookMedium.en:
        return app.t('medium_en');
      case TextbookMedium.bilingual:
        return app.t('medium_bilingual');
    }
  }

  String _tocStatusLabel(AppState app, TocVerificationStatus status) {
    switch (status) {
      case TocVerificationStatus.tocVerified:
        return app.t('status_toc_verified');
      case TocVerificationStatus.metadataVerified:
        return app.t('status_metadata_verified');
      case TocVerificationStatus.catalogueListed:
        return app.t('status_catalogue_listed');
      case TocVerificationStatus.unverified:
        return app.t('status_unverified');
    }
  }

  Color _tocStatusColor(TocVerificationStatus status) {
    switch (status) {
      case TocVerificationStatus.tocVerified:
        return kGreen;
      case TocVerificationStatus.metadataVerified:
        return kIndigo;
      case TocVerificationStatus.catalogueListed:
        return const Color(0xFF5A6275);
      case TocVerificationStatus.unverified:
        return kOrange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final chapters = getChaptersForTextbook(textbook);
    final tocStatus = textbook.effectiveTocStatus;
    final statusColor = _tocStatusColor(tocStatus);
    final yearText =
        (textbook.academicYear != null && textbook.academicYear!.isNotEmpty)
            ? textbook.academicYear!
            : app.t('year_unspecified');

    return AppPage(
      title: app.t('chapters'),
      appBarColor: accentColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Textbook Header Card
            SoftCard(
              color: accentColor.withValues(alpha: 0.08),
              borderColor: accentColor.withValues(alpha: 0.32),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    textbook.title,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _MetaPill(
                        label: '${app.t('class_label')} ${textbook.studentClass}',
                        color: accentColor,
                      ),
                      _MetaPill(
                        label: _mediumLabel(app, textbook.medium),
                        color: kIndigo,
                      ),
                      _MetaPill(
                        label: yearText,
                        color: const Color(0xFF4F566B),
                      ),
                      if (textbook.partLabel != null &&
                          textbook.partLabel!.isNotEmpty)
                        _MetaPill(
                          label: textbook.partLabel!,
                          color: const Color(0xFF4F566B),
                        ),
                      _MetaPill(
                        label: _tocStatusLabel(app, tocStatus),
                        color: statusColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            if (chapters.isEmpty)
              SoftCard(
                color: Colors.white,
                borderColor: const Color(0xFFDDE2EC),
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text('📭', style: TextStyle(fontSize: 44)),
                    const SizedBox(height: 12),
                    Text(
                      app.t('no_chapters_yet'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF3E4659),
                      ),
                    ),
                  ],
                ),
              )
            else ...[
              Row(
                children: [
                  Icon(Icons.list_alt_rounded, color: accentColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${app.t('chapters')} (${chapters.length})',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2433),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                app.t('tap_chapter_hint'),
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF5A6275),
                ),
              ),
              const SizedBox(height: 14),
              for (final ch in chapters) ...[
                _ChapterTile(
                  chapter: ch,
                  content: findChapterLearningContent(
                    textbookId: textbook.id,
                    chapterOrder: ch.order,
                  ),
                  accentColor: accentColor,
                  readyLabel: app.t('content_ready'),
                  comingSoonLabel: app.t('content_coming_soon'),
                  onTap: () {
                    final learning = findChapterLearningContent(
                      textbookId: textbook.id,
                      chapterOrder: ch.order,
                    );
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ChapterLearnScreen(
                          textbook: textbook,
                          chapterRef: ch,
                          content: learning,
                          accentColor: accentColor,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _ChapterTile extends StatelessWidget {
  final TextbookChapterRef chapter;
  final ChapterLearningContent? content;
  final Color accentColor;
  final String readyLabel;
  final String comingSoonLabel;
  final VoidCallback onTap;

  const _ChapterTile({
    required this.chapter,
    required this.content,
    required this.accentColor,
    required this.readyLabel,
    required this.comingSoonLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasContent = content != null;
    final badgeColor = hasContent ? kGreen : const Color(0xFF6B7280);

    return SoftCard(
      onTap: onTap,
      borderColor: hasContent
          ? kGreen.withValues(alpha: 0.45)
          : const Color(0xFFDDE2EC),
      borderWidth: hasContent ? 1.6 : 1.0,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: (hasContent ? accentColor : const Color(0xFF6B7280))
                  .withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${chapter.printedChapterNumber ?? chapter.order}',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: hasContent ? accentColor : const Color(0xFF5A6275),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chapter.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2433),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    hasContent ? readyLabel : comingSoonLabel,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: badgeColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: hasContent ? accentColor : const Color(0xFF8C96A8),
          ),
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  final String label;
  final Color color;

  const _MetaPill({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
