import 'dart:math';

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'result_screen.dart';

class _MemoryCard {
  final int pairId;
  final String text;
  final bool isEmoji;
  bool isFaceUp = false;
  bool isMatched = false;

  _MemoryCard({
    required this.pairId,
    required this.text,
    required this.isEmoji,
  });
}

class MemoryMatchScreen extends StatefulWidget {
  final Subject subject;

  const MemoryMatchScreen({
    super.key,
    required this.subject,
  });

  @override
  State<MemoryMatchScreen> createState() => _MemoryMatchScreenState();
}

class _MemoryMatchScreenState extends State<MemoryMatchScreen> {
  List<_MemoryCard> _cards = const [];
  TextbookMedium? _lastMedium;
  int _totalPairs = 0;
  int _pairsFound = 0;
  int _moves = 0;
  int? _firstIndex;
  bool _busy = false;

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

  void _setupGame(TextbookMedium medium) {
    final items = pickMemoryItems(widget.subject.id, count: 6);
    final deck = <_MemoryCard>[];
    var pairId = 0;
    final lessonId = widget.subject.id == 'maths' ? 'math_numerals' : null;

    for (final item in items) {
      final view = resolveLegacyItemText(
        subjectId: widget.subject.id,
        lessonId: lessonId,
        item: item,
        medium: medium,
        separator: '\n',
      );
      final label = widget.subject.id == 'evs' ? view.word : view.symbol;
      if (label == null || label.trim().isEmpty) {
        continue;
      }
      deck.add(_MemoryCard(pairId: pairId, text: label, isEmoji: false));
      deck.add(_MemoryCard(pairId: pairId, text: item.emoji, isEmoji: true));
      pairId += 1;
    }

    deck.shuffle(Random());
    _cards = deck;
    _totalPairs = pairId;
    _pairsFound = 0;
    _moves = 0;
    _firstIndex = null;
    _busy = false;
  }

  void _onCardTap(int index) {
    if (_busy) {
      return;
    }
    final card = _cards[index];
    if (card.isFaceUp || card.isMatched) {
      return;
    }

    setState(() {
      card.isFaceUp = true;
    });

    final firstIdx = _firstIndex;
    if (firstIdx == null) {
      _firstIndex = index;
      return;
    }

    _moves += 1;
    final firstCard = _cards[firstIdx];
    _busy = true;

    if (firstCard.pairId == card.pairId) {
      setState(() {
        firstCard.isMatched = true;
        card.isMatched = true;
        _pairsFound += 1;
        _firstIndex = null;
        _busy = false;
      });

      if (_pairsFound == _totalPairs) {
        _finishGame();
      }
    } else {
      Future<void>.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) {
          return;
        }
        setState(() {
          firstCard.isFaceUp = false;
          card.isFaceUp = false;
          _firstIndex = null;
          _busy = false;
        });
      });
    }
  }

  void _finishGame() {
    final app = AppScope.of(context);
    final extraMoves = max(0, _moves - _totalPairs);
    final points = max(20, 60 - (extraMoves * 4));
    final stars = extraMoves <= 2 ? 3 : (extraMoves <= 6 ? 2 : 1);
    final newBadges = app.recordGame(widget.subject.id, points);

    Future<void>.delayed(const Duration(milliseconds: 550), () {
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (resultContext) => ResultScreen(
            title: app.t('memory_match'),
            summaryText: '${app.t('moves')}: $_moves  •  ${app.t('pairs')}: $_pairsFound/$_totalPairs',
            stars: stars,
            pointsEarned: points,
            newBadgeIds: newBadges,
            accentColor: kOrange,
            onPlayAgain: () {
              Navigator.of(resultContext).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => MemoryMatchScreen(subject: widget.subject),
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

    if (_totalPairs < 2) {
      return AppPage(
        title: app.t('memory_match'),
        appBarColor: kOrange,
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
      title: app.t('memory_match'),
      appBarColor: kOrange,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 560 ? 4 : 3;
          final horizontalPadding = constraints.maxWidth >= 600 ? 24.0 : 16.0;

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  app.t('find_matching_pairs'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2B3245),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _CounterPill(
                        label: app.t('moves'),
                        value: '$_moves',
                        color: kIndigo,
                        icon: Icons.touch_app_rounded,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _CounterPill(
                        label: app.t('pairs'),
                        value: '$_pairsFound / $_totalPairs',
                        color: kGreen,
                        icon: Icons.check_circle_outline_rounded,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: GridView.builder(
                    itemCount: _cards.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: columns == 4 ? 1.05 : 0.92,
                    ),
                    itemBuilder: (context, index) {
                      final card = _cards[index];
                      return _MemoryTile(
                        card: card,
                        onTap: () => _onCardTap(index),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CounterPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _CounterPill({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 6),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '$label: $value',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemoryTile extends StatelessWidget {
  final _MemoryCard card;
  final VoidCallback onTap;

  const _MemoryTile({
    required this.card,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final revealed = card.isFaceUp || card.isMatched;

    final bgColor = card.isMatched
        ? kGreen.withValues(alpha: 0.16)
        : (card.isFaceUp ? Colors.white : kOrange);
    final borderColor = card.isMatched ? kGreen : kOrange;

    return Material(
      color: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: borderColor, width: card.isMatched ? 2.4 : 1.6),
      ),
      elevation: revealed ? 1 : 2.5,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: revealed
                ? FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      card.text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: card.isEmoji ? 38 : 30,
                        fontWeight: FontWeight.w900,
                        color: card.isMatched
                            ? kGreen
                            : const Color(0xFF1F2433),
                      ),
                    ),
                  )
                : const Icon(
                    Icons.help_outline_rounded,
                    color: Colors.white,
                    size: 36,
                  ),
          ),
        ),
      ),
    );
  }
}
