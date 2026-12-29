import 'dart:math';

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'result_screen.dart';

class _DragEntry {
  final int id;
  final Item item;
  final String label;

  const _DragEntry({
    required this.id,
    required this.item,
    required this.label,
  });
}

class DragMatchScreen extends StatefulWidget {
  final Subject subject;

  const DragMatchScreen({
    super.key,
    required this.subject,
  });

  @override
  State<DragMatchScreen> createState() => _DragMatchScreenState();
}

class _DragMatchScreenState extends State<DragMatchScreen> {
  List<_DragEntry> _targets = const [];
  List<_DragEntry> _labels = const [];
  final Set<int> _matchedIds = <int>{};
  int? _selectedLabelId;
  int _mistakes = 0;
  String? _feedbackText;
  bool _feedbackGood = false;
  TextbookMedium? _lastMedium;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final app = AppScope.of(context);
    final medium = resolveContentMedium(
      studentMedium: app.current?.textbookMedium,
      uiIsKannada: app.lang == Lang.kn,
    );
    if (_lastMedium != medium) {
      _lastMedium = medium;
      _setupGame(medium);
    }
  }

  String _labelFor(Item item, TextbookMedium medium) {
    final lessonId = widget.subject.id == 'maths' ? 'math_numerals' : null;
    final view = resolveLegacyItemText(
      subjectId: widget.subject.id,
      lessonId: lessonId,
      item: item,
      medium: medium,
      separator: ' / ',
    );

    switch (widget.subject.id) {
      case 'kannada':
      case 'english':
        final sym = view.symbol ?? '';
        final word = view.word ?? '';
        if (sym.isEmpty || word.isEmpty) {
          return '';
        }
        return '$sym - $word';
      case 'maths':
        final sym = view.symbol ?? '';
        final word = view.word ?? '';
        if (sym.isEmpty || word.isEmpty) {
          return '';
        }
        return '$sym ($word)';
      default:
        return view.word ?? '';
    }
  }

  String _eduFeedback(TextbookMedium medium, String key) => formatForMedium(
    medium,
    kn: tr(Lang.kn, key),
    en: tr(Lang.en, key),
    separator: ' / ',
  );

  void _setupGame(TextbookMedium medium) {
    final items = pickDragItems(widget.subject.id, count: 4);
    final entries = <_DragEntry>[];
    final seenLabels = <String>{};
    var nextId = 0;

    for (final item in items) {
      final label = _labelFor(item, medium).trim();
      if (label.isEmpty || !seenLabels.add(label)) {
        continue;
      }
      entries.add(_DragEntry(id: nextId, item: item, label: label));
      nextId += 1;
    }

    _targets = entries;
    _labels = List<_DragEntry>.from(entries)..shuffle(Random());
    _matchedIds.clear();
    _selectedLabelId = null;
    _mistakes = 0;
    _feedbackText = null;
    _feedbackGood = false;
  }

  void _tryMatch(int labelId, int targetId) {
    if (_matchedIds.contains(targetId) || _matchedIds.contains(labelId)) {
      return;
    }
    final app = AppScope.of(context);
    final medium =
        _lastMedium ??
        resolveContentMedium(
          studentMedium: app.current?.textbookMedium,
          uiIsKannada: app.lang == Lang.kn,
        );

    if (labelId == targetId) {
      setState(() {
        _matchedIds.add(targetId);
        _selectedLabelId = null;
        _feedbackText = _eduFeedback(medium, 'matched');
        _feedbackGood = true;
      });

      if (_matchedIds.length == _targets.length) {
        _finishGame(medium);
      }
    } else {
      setState(() {
        _mistakes += 1;
        _selectedLabelId = null;
        _feedbackText = _eduFeedback(medium, 'try_again');
        _feedbackGood = false;
      });
    }
  }

  void _finishGame(TextbookMedium medium) {
    final app = AppScope.of(context);
    final points = max(20, 40 - (_mistakes * 5));
    final stars = _mistakes == 0 ? 3 : (_mistakes <= 2 ? 2 : 1);
    final newBadges = app.recordGame(widget.subject.id, points);
    final summary =
        '${_eduFeedback(medium, 'all_matched')} (${_matchedIds.length}/${_targets.length})';

    Future<void>.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (resultContext) => ResultScreen(
            title: app.t('drag_match'),
            summaryText: summary,
            stars: stars,
            pointsEarned: points,
            newBadgeIds: newBadges,
            accentColor: kGreen,
            onPlayAgain: () {
              Navigator.of(resultContext).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => DragMatchScreen(subject: widget.subject),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    if (_targets.length < 2) {
      return AppPage(
        title: app.t('drag_match'),
        appBarColor: kGreen,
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

    return AppPage(
      title: app.t('drag_match'),
      appBarColor: kGreen,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final horizontalPadding = isWide ? 24.0 : 16.0;
          const spacing = 12.0;
          final tileWidth = ((constraints.maxWidth -
                      (horizontalPadding * 2) -
                      spacing) /
                  2)
              .floorToDouble();

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  app.t('drag_instruction'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2B3245),
                  ),
                ),
                const SizedBox(height: 10),
                SubjectProgressBar(
                  progress: _targets.isEmpty
                      ? 0
                      : _matchedIds.length / _targets.length,
                  color: kGreen,
                  height: 10,
                  showLabel: true,
                ),
                if (_feedbackText != null) ...[
                  const SizedBox(height: 12),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: _feedbackGood
                          ? kGreen.withValues(alpha: 0.14)
                          : kOrange.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: _feedbackGood ? kGreen : kOrange,
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      _feedbackText!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _feedbackGood ? kGreen : kOrange,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 18),

                // Emoji Picture Drop Targets (keyed by stable integer ID)
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final target in _targets)
                      SizedBox(
                        width: tileWidth,
                        child: DragTarget<int>(
                          onWillAcceptWithDetails: (_) =>
                              !_matchedIds.contains(target.id),
                          onAcceptWithDetails: (details) =>
                              _tryMatch(details.data, target.id),
                          builder: (context, candidateData, rejectedData) {
                            final isMatched = _matchedIds.contains(target.id);
                            final isHovering = candidateData.isNotEmpty;

                            return InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: () {
                                final selected = _selectedLabelId;
                                if (selected != null && !isMatched) {
                                  _tryMatch(selected, target.id);
                                }
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                padding: const EdgeInsets.all(14),
                                constraints:
                                    const BoxConstraints(minHeight: 132),
                                decoration: BoxDecoration(
                                  color: isMatched
                                      ? kGreen.withValues(alpha: 0.14)
                                      : (isHovering
                                            ? kIndigo.withValues(alpha: 0.12)
                                            : Colors.white),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isMatched
                                        ? kGreen
                                        : (isHovering
                                              ? kIndigo
                                              : const Color(0xFFD5DCE9)),
                                    width: isMatched || isHovering ? 2.4 : 1.5,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        target.item.emoji,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(fontSize: 44),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    if (isMatched)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: kGreen,
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          target.label,
                                          textAlign: TextAlign.center,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                          ),
                                        ),
                                      )
                                    else
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF0F2F7),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          app.t('drop_here'),
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF6B7280),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 24),

                // Shuffled Draggable Labels (also tappable!)
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final entry in _labels)
                      if (!_matchedIds.contains(entry.id))
                        _buildDraggableLabel(entry),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDraggableLabel(_DragEntry entry) {
    final isSelected = _selectedLabelId == entry.id;

    final chip = _LabelChip(
      text: entry.label,
      isSelected: isSelected,
    );

    return Draggable<int>(
      data: entry.id,
      feedback: Material(
        color: Colors.transparent,
        child: _LabelChip(
          text: entry.label,
          isSelected: true,
          elevated: true,
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.35,
        child: chip,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          setState(() {
            _selectedLabelId = isSelected ? null : entry.id;
          });
        },
        child: chip,
      ),
    );
  }
}

class _LabelChip extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool elevated;

  const _LabelChip({
    required this.text,
    required this.isSelected,
    this.elevated = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: isSelected ? kIndigo : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isSelected ? kIndigo : kIndigo.withValues(alpha: 0.45),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: elevated ? 0.2 : 0.08),
            blurRadius: elevated ? 10 : 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: isSelected ? Colors.white : kIndigo,
        ),
      ),
    );
  }
}
