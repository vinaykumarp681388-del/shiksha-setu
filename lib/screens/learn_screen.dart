import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';

class LearnScreen extends StatefulWidget {
  final Subject subject;
  final Lesson lesson;

  const LearnScreen({
    super.key,
    required this.subject,
    required this.lesson,
  });

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final contentMedium = resolveContentMedium(
      studentMedium: app.current?.textbookMedium,
      uiIsKannada: app.lang == Lang.kn,
    );
    final color = widget.subject.color;
    final title =
        formatStrictForMedium(
          contentMedium,
          kn: widget.lesson.titleKn,
          en: widget.lesson.titleEn,
          separator: ' / ',
        ) ??
        app.t('content_not_available_title');

    // Exclude items that have neither a symbol nor a word for this medium.
    final resolvedEntries = <(Item, LegacyItemText)>[];
    for (final item in widget.lesson.items) {
      final view = resolveLegacyItemText(
        subjectId: widget.subject.id,
        lessonId: widget.lesson.id,
        item: item,
        medium: contentMedium,
        separator: '\n',
      );
      if ((view.symbol != null && view.symbol!.isNotEmpty) ||
          (view.word != null && view.word!.isNotEmpty)) {
        resolvedEntries.add((item, view));
      }
    }
    final total = resolvedEntries.length;

    if (total == 0) {
      return AppPage(
        title: title,
        appBarColor: color,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SoftCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('📭', style: TextStyle(fontSize: 44)),
                  const SizedBox(height: 12),
                  Text(
                    app.t('content_not_available_title'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F2433),
                    ),
                  ),
                  const SizedBox(height: 18),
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

    final safeIndex = _currentIndex.clamp(0, total - 1);
    final isFirst = safeIndex == 0;
    final isLast = safeIndex == total - 1;

    return AppPage(
      title: title,
      appBarColor: color,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Progress header
            Row(
              children: [
                Expanded(
                  child: SubjectProgressBar(
                    progress: (safeIndex + 1) / total,
                    color: color,
                    height: 12,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${safeIndex + 1} / $total',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Swipeable Flash Cards (touch, trackpad, and mouse drag)
            Expanded(
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: const {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.trackpad,
                  },
                ),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: total,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final (item, view) = resolvedEntries[index];
                    final symbolText = view.symbol ?? '';
                    final soundText = view.sound;
                    final wordText = view.word;
                    final meaningText = view.meaning;

                    return Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 8,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 520),
                          child: SoftCard(
                            color: Colors.white,
                            borderColor: color.withValues(alpha: 0.35),
                            borderWidth: 2,
                            radius: 28,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 28,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Symbol / Numeral / Equation
                                if (symbolText.isNotEmpty) ...[
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      symbolText,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize:
                                            contentMedium ==
                                                    TextbookMedium.bilingual
                                                ? 44
                                                : 60,
                                        fontWeight: FontWeight.w900,
                                        color: color,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                ],

                                // Large Emoji Visual
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    item.emoji,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 56),
                                  ),
                                ),

                                // Sound / Pronunciation Tag (when applicable)
                                if (soundText != null &&
                                    soundText.isNotEmpty) ...[
                                  const SizedBox(height: 18),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: color.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: color.withValues(alpha: 0.25),
                                      ),
                                    ),
                                    child: Wrap(
                                      alignment: WrapAlignment.center,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      spacing: 6,
                                      children: [
                                        Icon(
                                          Icons.volume_up_rounded,
                                          size: 20,
                                          color: color,
                                        ),
                                        Text(
                                          '${app.t('sound')}: $soundText',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: color,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],

                                // Example Word & Meaning (when available)
                                if ((wordText != null && wordText.isNotEmpty) ||
                                    (meaningText != null &&
                                        meaningText.isNotEmpty)) ...[
                                  const SizedBox(height: 20),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF6F8FC),
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Column(
                                      children: [
                                        if (wordText != null &&
                                            wordText.isNotEmpty) ...[
                                          Text(
                                            app.t('word'),
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF6B7280),
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            wordText,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 22,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xFF1F2433),
                                            ),
                                          ),
                                        ],
                                        if (wordText != null &&
                                            wordText.isNotEmpty &&
                                            meaningText != null &&
                                            meaningText.isNotEmpty)
                                          const Divider(height: 20),
                                        if (meaningText != null &&
                                            meaningText.isNotEmpty) ...[
                                          Text(
                                            app.t('meaning'),
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF6B7280),
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            meaningText,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 19,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF3E4659),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Back / Next / Done Controls
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: color,
                      minimumSize: const Size(0, 56),
                      side: BorderSide(
                        color: isFirst ? const Color(0xFFCFD6E3) : color,
                        width: 1.8,
                      ),
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: isFirst ? null : () => _goTo(safeIndex - 1),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: Text(app.t('back')),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: kBigButton.copyWith(
                      minimumSize: const WidgetStatePropertyAll<Size>(
                        Size(0, 56),
                      ),
                      backgroundColor: WidgetStatePropertyAll<Color>(
                        isLast ? kGreen : color,
                      ),
                    ),
                    onPressed: () {
                      if (isLast) {
                        Navigator.of(context).pop();
                      } else {
                        _goTo(safeIndex + 1);
                      }
                    },
                    icon: Icon(
                      isLast
                          ? Icons.check_circle_rounded
                          : Icons.arrow_forward_rounded,
                    ),
                    label: Text(isLast ? app.t('done') : app.t('next')),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
