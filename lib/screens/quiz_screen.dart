import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final Subject subject;
  final QuestionDifficulty? initialDifficulty;

  const QuizScreen({
    super.key,
    required this.subject,
    this.initialDifficulty,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> _questions = const [];
  bool _initialized = false;
  int _index = 0;
  int _correctCount = 0;
  int? _selectedOption;
  QuestionDifficulty? _selectedDifficulty;

  @override
  void initState() {
    super.initState();
    _selectedDifficulty = widget.initialDifficulty;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _loadQuestions();
    }
  }

  TextbookMedium _resolveMedium(AppState app) => resolveContentMedium(
    studentMedium: app.current?.textbookMedium,
    uiIsKannada: app.lang == Lang.kn,
  );

  void _loadQuestions() {
    final app = AppScope.of(context);
    final medium = _resolveMedium(app);
    _questions = generateQuiz(
      widget.subject.id,
      count: 8,
      studentClass: app.current?.studentClass,
      medium: medium,
      difficulty: _selectedDifficulty,
    );
    _index = 0;
    _correctCount = 0;
    _selectedOption = null;
  }

  void _changeDifficulty(QuestionDifficulty? diff) {
    if (_selectedDifficulty == diff) {
      return;
    }
    setState(() {
      _selectedDifficulty = diff;
      _loadQuestions();
    });
  }

  String _difficultyLabel(AppState app, QuestionDifficulty? d) {
    if (d == null) {
      return app.t('diff_all');
    }
    switch (d) {
      case QuestionDifficulty.easy:
        return app.t('diff_easy');
      case QuestionDifficulty.medium:
        return app.t('diff_medium');
      case QuestionDifficulty.hard:
        return app.t('diff_hard');
    }
  }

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

  String _typeLabel(AppState app, QuestionType type) {
    switch (type) {
      case QuestionType.conceptual:
        return app.t('qtype_conceptual');
      case QuestionType.application:
        return app.t('qtype_application');
      case QuestionType.problemSolving:
        return app.t('qtype_problem_solving');
      case QuestionType.numerical:
        return app.t('qtype_numerical');
    }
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
                builder: (_) => QuizScreen(
                  subject: widget.subject,
                  initialDifficulty: _selectedDifficulty,
                ),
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
    final contentMedium = _resolveMedium(app);
    final isMaths = widget.subject.id == 'maths';
    final studentClass = app.current?.studentClass;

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

    // Educational content strictly follows resolved TextbookMedium (independent
    // of UI interface language `Lang`), while preserving fixed target-language
    // options for language-learning questions.
    final prompt = question.promptForMedium(contentMedium);
    final bigDisplay = question.displayForMedium(contentMedium);
    final displayOptions = question.preserveTargetOptions
        ? question.options
        : question.optionsForMedium(contentMedium);
    final explanation = question.explanationForMedium(contentMedium);

    // Educational feedback follows TextbookMedium while buttons keep UI `Lang`.
    String eduText(String key) => formatForMedium(
      contentMedium,
      kn: tr(Lang.kn, key),
      en: tr(Lang.en, key),
      separator: ' / ',
    );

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
                // Maths: Class / Content Medium context + Difficulty filter
                if (isMaths) ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _MetaBadge(
                        label: studentClass == null
                            ? app.t('general_maths_label')
                            : '${app.t('class_label')} $studentClass · '
                                  '${app.t('general_maths_label')}',
                        color: color,
                      ),
                      _MetaBadge(
                        label: _mediumLabel(app, contentMedium),
                        color: kIndigo,
                      ),
                      if (question.difficulty != null)
                        _MetaBadge(
                          label: _difficultyLabel(app, question.difficulty),
                          color: kOrange,
                        ),
                      if (question.type != null)
                        _MetaBadge(
                          label: _typeLabel(app, question.type!),
                          color: kGreen,
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final diff in <QuestionDifficulty?>[
                          null,
                          QuestionDifficulty.easy,
                          QuestionDifficulty.medium,
                          QuestionDifficulty.hard,
                        ]) ...[
                          ChoiceChip(
                            label: Text(
                              _difficultyLabel(app, diff),
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            selected: _selectedDifficulty == diff,
                            selectedColor: color.withValues(alpha: 0.2),
                            onSelected: (_) => _changeDifficulty(diff),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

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
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 16),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          bigDisplay,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 34,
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
                    for (var i = 0; i < displayOptions.length; i++)
                      SizedBox(
                        width: optionWidth,
                        child: _QuizOptionButton(
                          label: displayOptions[i],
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
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                    ? '${eduText('correct')} ${eduText('great_job')}'
                                    : eduText('try_again'),
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: isCorrect ? kGreen : kRed,
                                ),
                              ),
                              if (!isCorrect) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '${eduText('correct_answer_is')} '
                                  '${displayOptions[question.answerIndex]}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF2B3245),
                                  ),
                                ),
                              ],
                              if (explanation != null &&
                                  explanation.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  '${app.t('quiz_explanation')}: $explanation',
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: Color(0xFF2B3245),
                                    height: 1.35,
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

class _MetaBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _MetaBadge({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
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
