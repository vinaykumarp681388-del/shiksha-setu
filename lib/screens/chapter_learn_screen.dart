import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'result_screen.dart';

/// Displays chapter-wise learning content (explanation, concepts, real-life
/// examples, visual cards, practice questions, and MCQ quiz launch) or a clear
/// "not available yet" state when [content] is `null`.
///
/// Educational content language strictly follows the resolved [TextbookMedium]
/// (`kn` / `en` / `bilingual`), kept independent from the UI language (`Lang`).
class ChapterLearnScreen extends StatefulWidget {
  final TextbookRecord textbook;
  final TextbookChapterRef chapterRef;
  final ChapterLearningContent? content;
  final Color accentColor;

  const ChapterLearnScreen({
    super.key,
    required this.textbook,
    required this.chapterRef,
    required this.content,
    required this.accentColor,
  });

  @override
  State<ChapterLearnScreen> createState() => _ChapterLearnScreenState();
}

class _ChapterLearnScreenState extends State<ChapterLearnScreen> {
  final Set<int> _shownHints = {};
  final Set<int> _shownAnswers = {};
  QuestionDifficulty? _selectedDifficulty;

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

  List<CurriculumQuestion> _questionsForSelection(
    ChapterLearningContent content,
  ) {
    final diff = _selectedDifficulty;
    if (diff == null) {
      return content.quizQuestions;
    }
    final filtered = content.quizQuestions
        .where((q) => q.difficulty == diff)
        .toList();
    return filtered.isNotEmpty ? filtered : content.quizQuestions;
  }

  void _openQuiz(
    ChapterLearningContent content,
    TextbookMedium contentMedium,
  ) {
    final selectedQuestions = _questionsForSelection(content);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _ChapterQuizScreen(
          textbook: widget.textbook,
          content: content,
          questions: selectedQuestions,
          difficulty: _selectedDifficulty,
          contentMedium: contentMedium,
          accentColor: widget.accentColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final content = widget.content;
    final isEnglishOnlyContent =
        widget.textbook.medium == TextbookMedium.en &&
        content != null &&
        content.summaryKn.trim().isEmpty;
    final contentMedium = resolveContentMedium(
      studentMedium: isEnglishOnlyContent
          ? TextbookMedium.en
          : app.current?.textbookMedium,
      textbookMedium: widget.textbook.medium,
      uiIsKannada: app.lang == Lang.kn,
    );
    final color = widget.accentColor;

    // Honest empty state when learning content has not been authored yet.
    if (content == null) {
      return AppPage(
        title: '${app.t('chapter')} ${widget.chapterRef.order}',
        appBarColor: color,
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: SoftCard(
              color: Colors.white,
              borderColor: const Color(0xFFDDE2EC),
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🚧', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 12),
                  Text(
                    widget.chapterRef.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2433),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    app.t('content_not_available_title'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    app.t('content_not_available_desc'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14.5,
                      color: Color(0xFF5A6275),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: kBigButton.copyWith(
                      backgroundColor: WidgetStatePropertyAll<Color>(color),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: Text(app.t('back')),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final chapterTitle = formatForMedium(
      contentMedium,
      kn: content.titleKn,
      en: content.titleEn,
      separator: ' · ',
    );
    final quizPoolCount = _questionsForSelection(content).length;

    return AppPage(
      title: formatForMedium(
        contentMedium,
        kn: content.titleKn,
        en: content.titleEn,
        separator: ' / ',
      ),
      appBarColor: color,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header & Simple Explanation
            SoftCard(
              color: color.withValues(alpha: 0.08),
              borderColor: color.withValues(alpha: 0.35),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '${app.t('chapter')} ${widget.chapterRef.order}',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: color,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: kIndigo.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '${app.t('content_language_label')}: '
                          '${_mediumLabel(app, contentMedium)}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: kIndigo,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    chapterTitle,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    app.t('original_content_note'),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5A6275),
                    ),
                  ),
                  const Divider(height: 24),
                  Text(
                    app.t('explanation'),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2433),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    formatForMedium(
                      contentMedium,
                      kn: content.summaryKn,
                      en: content.summaryEn,
                      separator: '\n\n',
                    ),
                    style: const TextStyle(
                      fontSize: 15.5,
                      height: 1.5,
                      color: Color(0xFF283044),
                    ),
                  ),
                ],
              ),
            ),

            // Key Concepts
            if (content.concepts.isNotEmpty) ...[
              const SizedBox(height: 24),
              _SectionHeading(
                icon: Icons.lightbulb_rounded,
                title: app.t('key_concepts'),
                color: color,
              ),
              const SizedBox(height: 12),
              for (final concept in content.concepts) ...[
                SoftCard(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          concept.emoji,
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              formatForMedium(
                                contentMedium,
                                kn: concept.titleKn,
                                en: concept.titleEn,
                                separator: ' · ',
                              ),
                              style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                                color: color,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              formatForMedium(
                                contentMedium,
                                kn: concept.detailKn,
                                en: concept.detailEn,
                                separator: '\n\n',
                              ),
                              style: const TextStyle(
                                fontSize: 14.5,
                                height: 1.45,
                                color: Color(0xFF283044),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],

            // Visual Reference Cards
            if (content.learningItems.isNotEmpty) ...[
              const SizedBox(height: 18),
              _SectionHeading(
                icon: Icons.style_rounded,
                title: app.t('visual_cards'),
                color: kIndigo,
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 560 ? 2 : 1;
                  const gap = 12.0;
                  final cardWidth = ((constraints.maxWidth - (gap * (cols - 1))) /
                          cols)
                      .floorToDouble();
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final item in content.learningItems)
                        SizedBox(
                          width: cardWidth,
                          child: SoftCard(
                            color: Colors.white,
                            borderColor: kIndigo.withValues(alpha: 0.25),
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Text(
                                  item.emoji,
                                  style: const TextStyle(fontSize: 30),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.symbol,
                                        style: TextStyle(
                                          fontSize: item.symbol.length > 8
                                              ? 15.5
                                              : 22,
                                          fontWeight: FontWeight.w900,
                                          color: kIndigo,
                                        ),
                                      ),
                                      Text(
                                        (item.wordKn != null ||
                                                item.wordEn != null)
                                            ? (formatStrictForMedium(
                                                    contentMedium,
                                                    kn: item.wordKn,
                                                    en: item.wordEn,
                                                    separator: ' / ',
                                                  ) ??
                                                  app.t(
                                                    'content_not_available_title',
                                                  ))
                                            : item.word,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF1F2433),
                                        ),
                                      ),
                                      Text(
                                        formatStrictForMedium(
                                          contentMedium,
                                          kn: item.descriptionKn,
                                          en: item.descriptionEn,
                                          separator: ' / ',
                                        ) ??
                                            app.t(
                                              'content_not_available_title',
                                            ),
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: Color(0xFF5A6275),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],

            // Real-Life Examples
            if (content.examples.isNotEmpty) ...[
              const SizedBox(height: 24),
              _SectionHeading(
                icon: Icons.explore_rounded,
                title: app.t('real_life_examples'),
                color: kOrange,
              ),
              const SizedBox(height: 12),
              for (final ex in content.examples) ...[
                SoftCard(
                  color: const Color(0xFFFFF8F1),
                  borderColor: kOrange.withValues(alpha: 0.35),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ex.emoji, style: const TextStyle(fontSize: 30)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              formatForMedium(
                                contentMedium,
                                kn: ex.titleKn,
                                en: ex.titleEn,
                                separator: ' · ',
                              ),
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF8A4500),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              formatForMedium(
                                contentMedium,
                                kn: ex.bodyKn,
                                en: ex.bodyEn,
                                separator: '\n\n',
                              ),
                              style: const TextStyle(
                                fontSize: 14.5,
                                height: 1.45,
                                color: Color(0xFF3A2C1D),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],

            // Interactive Practice Questions
            if (content.practiceQuestions.isNotEmpty) ...[
              const SizedBox(height: 24),
              _SectionHeading(
                icon: Icons.edit_note_rounded,
                title: app.t('practice_questions'),
                color: kGreen,
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < content.practiceQuestions.length; i++) ...[
                _PracticeCard(
                  index: i,
                  question: content.practiceQuestions[i],
                  contentMedium: contentMedium,
                  showHint: _shownHints.contains(i),
                  showAnswer: _shownAnswers.contains(i),
                  onToggleHint: () {
                    setState(() {
                      if (!_shownHints.add(i)) {
                        _shownHints.remove(i);
                      }
                    });
                  },
                  onToggleAnswer: () {
                    setState(() {
                      if (!_shownAnswers.add(i)) {
                        _shownAnswers.remove(i);
                      }
                    });
                  },
                ),
                const SizedBox(height: 10),
              ],
            ],

            // Chapter MCQ Quiz Call-to-Action with Difficulty Selector
            if (content.quizQuestions.isNotEmpty) ...[
              const SizedBox(height: 24),
              SoftCard(
                color: kIndigo.withValues(alpha: 0.08),
                borderColor: kIndigo.withValues(alpha: 0.4),
                borderWidth: 1.6,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text('📝', style: TextStyle(fontSize: 38)),
                    const SizedBox(height: 8),
                    Text(
                      app.t('chapter_quiz'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: kIndigo,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${app.t('chapter_quiz_desc')} ($quizPoolCount)',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF4F566B),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      app.t('difficulty'),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF3E4659),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        for (final diff in <QuestionDifficulty?>[
                          null,
                          QuestionDifficulty.easy,
                          QuestionDifficulty.medium,
                          QuestionDifficulty.hard,
                        ])
                          ChoiceChip(
                            label: Text(_difficultyLabel(app, diff)),
                            selected: _selectedDifficulty == diff,
                            selectedColor: kIndigo.withValues(alpha: 0.2),
                            onSelected: (_) {
                              setState(() {
                                _selectedDifficulty = diff;
                              });
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      style: kBigButton.copyWith(
                        backgroundColor:
                            const WidgetStatePropertyAll<Color>(kIndigo),
                      ),
                      onPressed: () => _openQuiz(content, contentMedium),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(app.t('start_quiz')),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _SectionHeading({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1F2433),
            ),
          ),
        ),
      ],
    );
  }
}

class _PracticeCard extends StatelessWidget {
  final int index;
  final ChapterPracticeQuestion question;
  final TextbookMedium contentMedium;
  final bool showHint;
  final bool showAnswer;
  final VoidCallback onToggleHint;
  final VoidCallback onToggleAnswer;

  const _PracticeCard({
    required this.index,
    required this.question,
    required this.contentMedium,
    required this.showHint,
    required this.showAnswer,
    required this.onToggleHint,
    required this.onToggleAnswer,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final promptText = formatForMedium(
      contentMedium,
      kn: question.promptKn,
      en: question.promptEn,
      separator: '\n',
    );
    final hintText = formatForMedium(
      contentMedium,
      kn: question.hintKn,
      en: question.hintEn,
      separator: '\n',
    );
    final answerText = formatForMedium(
      contentMedium,
      kn: question.answerKn,
      en: question.answerEn,
      separator: '\n',
    );

    return SoftCard(
      color: Colors.white,
      borderColor: kGreen.withValues(alpha: 0.35),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${index + 1}. $promptText',
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2433),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (hintText.isNotEmpty)
                OutlinedButton.icon(
                  onPressed: onToggleHint,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: kOrange,
                    side: const BorderSide(color: kOrange),
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  icon: const Icon(Icons.tips_and_updates_outlined, size: 17),
                  label: Text(
                    showHint ? app.t('hide_hint') : app.t('show_hint'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ElevatedButton.icon(
                onPressed: onToggleAnswer,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      showAnswer ? const Color(0xFF5A6275) : kGreen,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                ),
                icon: Icon(
                  showAnswer
                      ? Icons.visibility_off_rounded
                      : Icons.check_circle_outline_rounded,
                  size: 17,
                ),
                label: Text(
                  showAnswer ? app.t('hide_answer') : app.t('show_answer'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          if (showHint && hintText.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFFE082)),
              ),
              child: Text(
                '${app.t('hint')}: $hintText',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF6B4C00),
                ),
              ),
            ),
          ],
          if (showAnswer) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kGreen.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: kGreen.withValues(alpha: 0.35)),
              ),
              child: Text(
                '${app.t('answer')}: $answerText',
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1B5E20),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Focused MCQ quiz runner for a chapter's curated [CurriculumQuestion] list.
class _ChapterQuizScreen extends StatefulWidget {
  final TextbookRecord textbook;
  final ChapterLearningContent content;
  final List<CurriculumQuestion> questions;
  final QuestionDifficulty? difficulty;
  final TextbookMedium contentMedium;
  final Color accentColor;

  const _ChapterQuizScreen({
    required this.textbook,
    required this.content,
    required this.questions,
    required this.difficulty,
    required this.contentMedium,
    required this.accentColor,
  });

  @override
  State<_ChapterQuizScreen> createState() => _ChapterQuizScreenState();
}

class _ChapterQuizScreenState extends State<_ChapterQuizScreen> {
  int _index = 0;
  int _correct = 0;
  int? _picked;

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

  String _mediumLabel(AppState app, TextbookMedium m) {
    switch (m) {
      case TextbookMedium.kn:
        return app.t('medium_kn');
      case TextbookMedium.en:
        return app.t('medium_en');
      case TextbookMedium.bilingual:
        return app.t('medium_bilingual');
    }
  }

  void _selectOption(int optionIndex) {
    if (_picked != null) {
      return;
    }
    final question = widget.questions[_index];
    setState(() {
      _picked = optionIndex;
      if (optionIndex == question.answerIndex) {
        _correct += 1;
      }
    });
  }

  void _nextQuestion() {
    final questions = widget.questions;
    if (_index < questions.length - 1) {
      setState(() {
        _index += 1;
        _picked = null;
      });
      return;
    }

    final app = AppScope.of(context);
    final total = questions.length;
    final newBadges = app.recordQuiz(
      widget.textbook.subjectId,
      _correct,
      total,
    );
    final ratio = total > 0 ? _correct / total : 0.0;
    final stars = ratio >= 0.8 ? 3 : (ratio >= 0.5 ? 2 : 1);
    final points = _correct * 10;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ResultScreen(
          title: app.t('chapter_quiz'),
          summaryText: '$_correct / $total',
          stars: stars,
          pointsEarned: points,
          newBadgeIds: newBadges,
          accentColor: widget.accentColor,
          onPlayAgain: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => _ChapterQuizScreen(
                  textbook: widget.textbook,
                  content: widget.content,
                  questions: widget.questions,
                  difficulty: widget.difficulty,
                  contentMedium: widget.contentMedium,
                  accentColor: widget.accentColor,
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
    final contentMedium = widget.contentMedium;
    final questions = widget.questions;
    final question = questions[_index];
    final total = questions.length;
    final answered = _picked != null;
    final isRight = answered && _picked == question.answerIndex;
    final displayOptions = question.optionsForMedium(contentMedium);
    final explanationKn = question.explanationKn ?? '';
    final explanationEn = question.explanationEn ?? '';
    final explanation = (explanationKn.isEmpty && explanationEn.isEmpty)
        ? ''
        : (formatStrictForMedium(
                contentMedium,
                kn: explanationKn,
                en: explanationEn,
                separator: '\n',
              ) ??
              '');

    String eduText(String key) => formatForMedium(
      contentMedium,
      kn: tr(Lang.kn, key),
      en: tr(Lang.en, key),
      separator: ' / ',
    );

    return AppPage(
      title: app.t('chapter_quiz'),
      appBarColor: widget.accentColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 500;
          const gap = 12.0;
          final btnWidth = isWide
              ? ((constraints.maxWidth - 32 - gap) / 2).floorToDouble()
              : constraints.maxWidth - 32;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Medium & Difficulty metadata pills
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _InfoPill(
                      label: _mediumLabel(app, contentMedium),
                      color: kIndigo,
                    ),
                    _InfoPill(
                      label: _difficultyLabel(app, question.difficulty),
                      color: widget.accentColor,
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Progress row
                Row(
                  children: [
                    Expanded(
                      child: SubjectProgressBar(
                        progress: (_index + 1) / total,
                        color: widget.accentColor,
                        height: 12,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${app.t('question')} ${_index + 1} / $total',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: widget.accentColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Prompt card (strictly in resolved textbook medium)
                SoftCard(
                  color: Colors.white,
                  borderColor: widget.accentColor.withValues(alpha: 0.3),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        formatForMedium(
                          contentMedium,
                          kn: question.promptKn,
                          en: question.promptEn,
                          separator: '\n',
                        ),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F2433),
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 14),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          question.displayForMedium(contentMedium),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: widget.accentColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // 4 Option Buttons
                Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (var i = 0; i < displayOptions.length; i++)
                      SizedBox(
                        width: btnWidth,
                        child: _QuizOptionButton(
                          label: displayOptions[i],
                          fontSize: question.optionFontSize,
                          answered: answered,
                          isSelected: _picked == i,
                          isCorrect: i == question.answerIndex,
                          accentColor: widget.accentColor,
                          onTap: () => _selectOption(i),
                        ),
                      ),
                  ],
                ),

                if (answered) ...[
                  const SizedBox(height: 18),
                  SoftCard(
                    color: isRight
                        ? kGreen.withValues(alpha: 0.12)
                        : kRed.withValues(alpha: 0.1),
                    borderColor: isRight ? kGreen : kRed,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isRight
                              ? '🎉 ${eduText('correct')} ${eduText('great_job')}'
                              : '💡 ${eduText('try_again')} — '
                                    '${eduText('correct_answer_is')} '
                                    '${displayOptions[question.answerIndex]}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: isRight ? const Color(0xFF1B5E20) : kRed,
                          ),
                        ),
                        if (explanation.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            '${app.t('quiz_explanation')}: $explanation',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF283044),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: kBigButton.copyWith(
                      backgroundColor: WidgetStatePropertyAll<Color>(
                        _index == total - 1 ? kGreen : widget.accentColor,
                      ),
                    ),
                    onPressed: _nextQuestion,
                    icon: Icon(
                      _index == total - 1
                          ? Icons.emoji_events_rounded
                          : Icons.arrow_forward_rounded,
                    ),
                    label: Text(
                      _index == total - 1
                          ? app.t('see_result')
                          : app.t('next'),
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

class _InfoPill extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoPill({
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
  final bool isSelected;
  final bool isCorrect;
  final Color accentColor;
  final VoidCallback onTap;

  const _QuizOptionButton({
    required this.label,
    required this.fontSize,
    required this.answered,
    required this.isSelected,
    required this.isCorrect,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bg = Colors.white;
    Color border = accentColor.withValues(alpha: 0.35);
    Color fg = const Color(0xFF1F2433);

    if (answered) {
      if (isCorrect) {
        bg = kGreen;
        border = kGreen;
        fg = Colors.white;
      } else if (isSelected) {
        bg = kRed;
        border = kRed;
        fg = Colors.white;
      } else {
        bg = const Color(0xFFF3F5FA);
        border = const Color(0xFFDDE2EC);
        fg = const Color(0xFF7B8499);
      }
    }

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: answered ? null : onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 62),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: border, width: 1.8),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              color: fg,
            ),
          ),
        ),
      ),
    );
  }
}
