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
    final items = widget.lesson.items;
    final total = items.length;
    final color = widget.subject.color;
    final title = app.lang == Lang.kn
        ? widget.lesson.titleKn
        : widget.lesson.titleEn;

    if (total == 0) {
      return AppPage(
        title: title,
        appBarColor: color,
        body: Center(
          child: ElevatedButton(
            style: kBigButton,
            onPressed: () => Navigator.of(context).pop(),
            child: Text(app.t('back')),
          ),
        ),
      );
    }

    final isFirst = _currentIndex == 0;
    final isLast = _currentIndex == total - 1;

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
                    progress: (_currentIndex + 1) / total,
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
                    '${_currentIndex + 1} / $total',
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
                    final item = items[index];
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
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    item.symbol,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 64,
                                      fontWeight: FontWeight.w900,
                                      color: color,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 14),

                                // Large Emoji Visual
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    item.emoji,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 56),
                                  ),
                                ),
                                const SizedBox(height: 18),

                                // Sound / Pronunciation Tag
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
                                        '${app.t('sound')}: ${item.sound}',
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
                                const SizedBox(height: 20),

                                // Example Word & Meaning
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF6F8FC),
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Column(
                                    children: [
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
                                        item.word,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF1F2433),
                                        ),
                                      ),
                                      const Divider(height: 20),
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
                                        item.meaning,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF3E4659),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
                    onPressed: isFirst ? null : () => _goTo(_currentIndex - 1),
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
                        _goTo(_currentIndex + 1);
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
