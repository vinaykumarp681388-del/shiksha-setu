import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final Subject subject;

  const QuizScreen({
    super.key,
    required this.subject,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> _questions;
  int _index = 0;
  int _correctCount = 0;
  int? _selectedOption;

  @override
  void initState() {
    super.initState();
    _questions = generateQuiz(widget.subject.id, count: 8);
  }

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) {
      return;
    }
    final question = _questions[_index];
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == question.answerIndex) {
        _correctCount += 1;
      }
    });
  }

  void _nextQuestion() {
    if (_index < _questions.length - 1) {
      setState(() {
        _index += 1;
        _selectedOption = null;
      });
      return;
    }

    final app = AppScope.of(context);
    final total = _questions.length;
    final newBadges = app.recordQuiz(
      widget.subject.id,
      _correctCount,
      total,
    );
    final ratio = total > 0 ? _correctCount / total : 0.0;
    final stars = ratio >= 0.8 ? 3 : (ratio >= 0.5 ? 2 : 1);

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (resultContext) => ResultScreen(
          title: '${app.t(widget.subject.nameKey)} - ${app.t('quiz')}',
          summaryText: '${app.t('correct_answers')}: $_correctCount / $total',
          stars: stars,
          pointsEarned: _correctCount * 10,
          newBadgeIds: newBadges,
          accentColor: widget.subject.color,
          onPlayAgain: () {
            Navigator.of(resultContext).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => QuizScreen(subject: widget.subject),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final color = widget.subject.color;

    if (_questions.isEmpty) {
      return AppPage(
        title: app.t('quiz'),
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

    final question = _questions[_index];
    final total = _questions.length;
    final answered = _selectedOption != null;
    final isCorrect = answered && _selectedOption == question.answerIndex;
    final isLast = _index == total - 1;
    final prompt = app.lang == Lang.kn ? question.promptKn : question.promptEn;

    return AppPage(
      title: '${app.t(widget.subject.nameKey)} - ${app.t('quiz')}',
      appBarColor: color,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final horizontalPadding = isWide ? 24.0 : 16.0;
          const spacing = 12.0;
          final optionWidth = ((constraints.maxWidth -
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
                // Counter + Live Score
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${app.t('question')} ${_index + 1} / $total',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: color,
                        ),
                      ),
                    ),
                    const Spacer(),
                    ScoreChip(score: _correctCount * 10),
                  ],
                ),
                const SizedBox(height: 12),
                SubjectProgressBar(
                  progress: (_index + 1) / total,
                  color: color,
                  height: 10,
                ),
                const SizedBox(height: 18),

                // Question Stimulus Card
                SoftCard(
                  color: Colors.white,
                  borderColor: color.withValues(alpha: 0.35),
                  borderWidth: 1.8,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 22,
                  ),
                  child: Column(
                    children: [
                      Text(
                        prompt,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2B3245),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          question.bigDisplay,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            color: color,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 2x2 Responsive Options Grid
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (var i = 0; i < question.options.length; i++)
                      SizedBox(
                        width: optionWidth,
                        child: _QuizOptionButton(
                          label: question.options[i],
                          fontSize: question.optionFontSize,
                          answered: answered,
                          isCorrect: i == question.answerIndex,
                          isSelected: i == _selectedOption,
                          accentColor: color,
                          onTap: () => _selectOption(i),
                        ),
                      ),
                  ],
                ),

                // Feedback Banner & Next Button
                if (answered) ...[
                  const SizedBox(height: 20),
                  SoftCard(
                    color: isCorrect
                        ? kGreen.withValues(alpha: 0.12)
                        : kRed.withValues(alpha: 0.1),
                    borderColor: isCorrect ? kGreen : kRed,
                    borderWidth: 1.6,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          isCorrect
                              ? Icons.check_circle_rounded
                              : Icons.info_rounded,
                          color: isCorrect ? kGreen : kRed,
                          size: 32,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isCorrect
                                    ? '${app.t('correct')} ${app.t('great_job')}'
                                    : app.t('try_again'),
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: isCorrect ? kGreen : kRed,
                                ),
                              ),
                              if (!isCorrect) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '${app.t('correct_answer_is')} ${question.options[question.answerIndex]}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF2B3245),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: kBigButton.copyWith(
                        backgroundColor: WidgetStatePropertyAll<Color>(
                          isLast ? kGreen : color,
                        ),
                      ),
                      onPressed: _nextQuestion,
                      icon: Icon(
                        isLast
                            ? Icons.emoji_events_rounded
                            : Icons.arrow_forward_rounded,
                      ),
                      label: Text(
                        isLast ? app.t('see_result') : app.t('next'),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _QuizOptionButton extends StatelessWidget {
  final String label;
  final double fontSize;
  final bool answered;
  final bool isCorrect;
  final bool isSelected;
  final Color accentColor;
  final VoidCallback onTap;

  const _QuizOptionButton({
    required this.label,
    required this.fontSize,
    required this.answered,
    required this.isCorrect,
    required this.isSelected,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var bgColor = Colors.white;
    var borderColor = accentColor.withValues(alpha: 0.35);
    var textColor = const Color(0xFF1F2433);
    Widget? statusIcon;

    if (answered) {
      if (isCorrect) {
        bgColor = kGreen.withValues(alpha: 0.14);
        borderColor = kGreen;
        textColor = kGreen;
        statusIcon = const Icon(Icons.check_circle_rounded, color: kGreen);
      } else if (isSelected) {
        bgColor = kRed.withValues(alpha: 0.12);
        borderColor = kRed;
        textColor = kRed;
        statusIcon = const Icon(Icons.cancel_rounded, color: kRed);
      } else {
        bgColor = const Color(0xFFF0F2F7);
        borderColor = const Color(0xFFD0D7E3);
        textColor = const Color(0xFF7A8296);
      }
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 74),
      child: SoftCard(
        color: bgColor,
        borderColor: borderColor,
        borderWidth: answered && (isCorrect || isSelected) ? 2.2 : 1.5,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        onTap: answered ? null : onTap,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                    ),
                  ),
                ),
              ),
              if (statusIcon != null) ...[
                const SizedBox(width: 6),
                statusIcon,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
