import 'dart:math';

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../widgets.dart';
import 'result_screen.dart';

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
  late List<Item> _targets;
  late List<Item> _labels;
  final Set<String> _matchedKeys = <String>{};
  String? _selectedLabelKey;
  int _mistakes = 0;
  String? _feedbackText;
  bool _feedbackGood = false;

  @override
  void initState() {
    super.initState();
    final items = pickDragItems(widget.subject.id, count: 4);
    _targets = List<Item>.from(items);
    _labels = List<Item>.from(items)..shuffle(Random());
  }

  String _labelFor(Item item) {
    switch (widget.subject.id) {
      case 'kannada':
      case 'english':
        return '${item.symbol} - ${item.word}';
      case 'maths':
        return '${item.symbol} (${item.sound})';
      default:
        return item.word;
    }
  }

  void _tryMatch(String labelKey, String targetKey) {
    if (_matchedKeys.contains(targetKey) || _matchedKeys.contains(labelKey)) {
      return;
    }
    final app = AppScope.of(context);

    if (labelKey == targetKey) {
      setState(() {
        _matchedKeys.add(targetKey);
        _selectedLabelKey = null;
        _feedbackText = app.t('matched');
        _feedbackGood = true;
      });

      if (_matchedKeys.length == _targets.length) {
        _finishGame();
      }
    } else {
      setState(() {
        _mistakes += 1;
        _selectedLabelKey = null;
        _feedbackText = app.t('try_again');
        _feedbackGood = false;
      });
    }
  }

  void _finishGame() {
    final app = AppScope.of(context);
    final points = max(20, 40 - (_mistakes * 5));
    final stars = _mistakes == 0 ? 3 : (_mistakes <= 2 ? 2 : 1);
    final newBadges = app.recordGame(widget.subject.id, points);

    Future<void>.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (resultContext) => ResultScreen(
            title: app.t('drag_match'),
            summaryText:
                '${app.t('all_matched')} (${_matchedKeys.length}/${_targets.length})',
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
                      : _matchedKeys.length / _targets.length,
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

                // 4 Emoji Picture Drop Targets
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final target in _targets)
                      SizedBox(
                        width: tileWidth,
                        child: DragTarget<String>(
                          onWillAcceptWithDetails: (_) =>
                              !_matchedKeys.contains(target.symbol),
                          onAcceptWithDetails: (details) =>
                              _tryMatch(details.data, target.symbol),
                          builder: (context, candidateData, rejectedData) {
                            final isMatched =
                                _matchedKeys.contains(target.symbol);
                            final isHovering = candidateData.isNotEmpty;

                            return InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: () {
                                final selected = _selectedLabelKey;
                                if (selected != null && !isMatched) {
                                  _tryMatch(selected, target.symbol);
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
                                        target.emoji,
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
                                          _labelFor(target),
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

                // 4 Shuffled Draggable Labels (also tappable!)
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final item in _labels)
                      if (!_matchedKeys.contains(item.symbol))
                        _buildDraggableLabel(item),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDraggableLabel(Item item) {
    final text = _labelFor(item);
    final isSelected = _selectedLabelKey == item.symbol;

    final chip = _LabelChip(
      text: text,
      isSelected: isSelected,
    );

    return Draggable<String>(
      data: item.symbol,
      feedback: Material(
        color: Colors.transparent,
        child: _LabelChip(
          text: text,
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
            _selectedLabelKey = isSelected ? null : item.symbol;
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
