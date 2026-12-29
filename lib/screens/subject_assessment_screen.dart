import 'dart:async';

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../subject_assessment_models.dart';
import '../widgets.dart';
import 'chapter_learn_screen.dart';

const Color _kScienceAccent = Color(0xFF00838F);

void _openChapterFromAssessment(
  BuildContext context,
  AssessmentChapterRef chapter,
  Color accentColor,
) {
  TextbookRecord? textbook;
  for (final record in kKarnatakaTextbooks) {
    if (record.id == chapter.textbookId) {
      textbook = record;
      break;
    }
  }
  if (textbook == null) {
    return;
  }

  TextbookChapterRef? tbChapter;
  for (final ch in textbook.chapters) {
    if (ch.order == chapter.chapterOrder) {
      tbChapter = ch;
      break;
    }
  }
  if (tbChapter == null) {
    return;
  }

  final learning = findChapterLearningContent(
    textbookId: textbook.id,
    chapterOrder: tbChapter.order,
  );
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ChapterLearnScreen(
        textbook: textbook!,
        chapterRef: tbChapter!,
        content: learning,
        accentColor: accentColor,
      ),
    ),
  );
}

String _formatDuration(int totalSeconds) {
  final mins = totalSeconds ~/ 60;
  final secs = totalSeconds % 60;
  return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
}

String _shortDate(String iso) {
  if (iso.length >= 10) {
    return iso.substring(0, 10);
  }
  return iso;
}

String _difficultyLabel(AppState app, QuestionDifficulty d) {
  switch (d) {
    case QuestionDifficulty.easy:
      return app.t('diff_easy');
    case QuestionDifficulty.medium:
      return app.t('diff_medium');
    case QuestionDifficulty.hard:
      return app.t('diff_hard');
  }
}

Color _difficultyColor(QuestionDifficulty d) {
  switch (d) {
    case QuestionDifficulty.easy:
      return kGreen;
    case QuestionDifficulty.medium:
      return kOrange;
    case QuestionDifficulty.hard:
      return kRed;
  }
}

String _questionTypeLabel(AppState app, QuestionType type) {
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

/// Entry / overview screen for an optional [SubjectAssessmentSpec].
/// Lists covered chapters, shows the student's latest saved result (if any),
/// and launches a balanced randomised attempt.
class SubjectAssessmentIntroScreen extends StatelessWidget {
  final SubjectAssessmentSpec spec;
  final Color accentColor;

  const SubjectAssessmentIntroScreen({
    super.key,
    required this.spec,
    this.accentColor = _kScienceAccent,
  });

  void _startAssessment(BuildContext context) {
    final questions = buildBalancedAssessmentPaper(spec);
    if (questions.isEmpty) {
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SubjectAssessmentRunScreen(
          spec: spec,
          questions: questions,
          accentColor: accentColor,
        ),
      ),
    );
  }

  void _openLastResult(
    BuildContext context,
    SubjectAssessmentResult lastResult,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SubjectAssessmentResultScreen(
          spec: spec,
          result: lastResult,
          newBadgeIds: const [],
          accentColor: accentColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lastResult = app.latestAssessmentResult(spec.id);
    final basePerChapter = spec.chapters.isEmpty
        ? 0
        : spec.defaultQuestionCount ~/ spec.chapters.length;

    return AppPage(
      title: app.t('subject_assessment'),
      appBarColor: accentColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Banner
            SoftCard(
              color: accentColor.withValues(alpha: 0.08),
              borderColor: accentColor.withValues(alpha: 0.38),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _Pill(
                        label: app.t('subject_assessment_optional'),
                        color: kIndigo,
                      ),
                      _Pill(
                        label: 'Class ${spec.studentClass}',
                        color: accentColor,
                      ),
                      _Pill(
                        label: spec.medium.titleEn,
                        color: const Color(0xFF4F566B),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    spec.titleEn,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    spec.descriptionEn,
                    style: const TextStyle(
                      fontSize: 14.5,
                      height: 1.45,
                      color: Color(0xFF283044),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      _StatBadge(
                        icon: Icons.quiz_rounded,
                        label: '${spec.defaultQuestionCount} Questions',
                        color: accentColor,
                      ),
                      _StatBadge(
                        icon: Icons.schedule_rounded,
                        label: '~${spec.suggestedDurationMinutes} min',
                        color: kOrange,
                      ),
                      _StatBadge(
                        icon: Icons.menu_book_rounded,
                        label:
                            '${spec.chapters.length} Chapters ($basePerChapter each)',
                        color: kIndigo,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    app.t('optional_note'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5A6275),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: kBigButton.copyWith(
                      backgroundColor: WidgetStatePropertyAll<Color>(
                        accentColor,
                      ),
                    ),
                    onPressed: () => _startAssessment(context),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(app.t('start_assessment')),
                  ),
                ],
              ),
            ),

            // Last Saved Attempt Card
            if (lastResult != null) ...[
              const SizedBox(height: 18),
              SoftCard(
                color: Colors.white,
                borderColor: kIndigo.withValues(alpha: 0.35),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.history_rounded, color: kIndigo),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Last Attempt · ${_shortDate(lastResult.completedAt)}',
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                              color: kIndigo,
                            ),
                          ),
                        ),
                        Text(
                          '${lastResult.percentage}%',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: lastResult.percentage >= 60
                                ? kGreen
                                : kOrange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${lastResult.correctCount} / ${lastResult.totalQuestions} correct · '
                      '${_formatDuration(lastResult.durationSeconds)} · '
                      '+${lastResult.pointsEarned} pts',
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF4F566B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => _openLastResult(context, lastResult),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kIndigo,
                        side: const BorderSide(color: kIndigo),
                        shape: const StadiumBorder(),
                      ),
                      icon: const Icon(Icons.analytics_outlined, size: 18),
                      label: Text(app.t('view_last_result')),
                    ),
                  ],
                ),
              ),
            ],

            // Chapter Coverage List
            const SizedBox(height: 24),
            Row(
              children: [
                Icon(Icons.library_books_rounded, color: accentColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${app.t('chapters_covered')} (${spec.chapters.length})',
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2433),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            for (final ch in spec.chapters) ...[
              SoftCard(
                onTap: () => _openChapterFromAssessment(
                  context,
                  ch,
                  accentColor,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${ch.printedChapterNumber}',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: accentColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ch.titleEn,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1F2433),
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${ch.partLabel} · Pool: '
                            '${spec.questionsForChapter(ch.chapterKey).length} Qs',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5A6275),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: accentColor,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

/// Interactive runner for a balanced [SubjectAssessmentSpec] attempt.
/// Students can move forward/backward, jump via the Question Navigator,
/// change answers freely, and submit when ready.
class SubjectAssessmentRunScreen extends StatefulWidget {
  final SubjectAssessmentSpec spec;
  final List<AssessmentQuestion> questions;
  final Color accentColor;

  const SubjectAssessmentRunScreen({
    super.key,
    required this.spec,
    required this.questions,
    required this.accentColor,
  });

  @override
  State<SubjectAssessmentRunScreen> createState() =>
      _SubjectAssessmentRunScreenState();
}

class _SubjectAssessmentRunScreenState
    extends State<SubjectAssessmentRunScreen> {
  late final List<int?> _answers;
  int _index = 0;
  int _elapsedSeconds = 0;
  Timer? _timer;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _answers = List<int?>.filled(widget.questions.length, null);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          _elapsedSeconds += 1;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  int get _answeredCount => _answers.where((a) => a != null).length;

  void _openNavigator(AppState app) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${app.t('question_overview')} '
                  '($_answeredCount / ${widget.questions.length})',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2433),
                  ),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: SingleChildScrollView(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (var i = 0; i < widget.questions.length; i++)
                          InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              setState(() {
                                _index = i;
                              });
                              Navigator.of(sheetContext).pop();
                            },
                            child: Container(
                              width: 46,
                              height: 46,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: i == _index
                                    ? widget.accentColor
                                    : (_answers[i] != null
                                          ? kGreen.withValues(alpha: 0.16)
                                          : const Color(0xFFECEFF4)),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: i == _index
                                      ? widget.accentColor
                                      : (_answers[i] != null
                                            ? kGreen
                                            : const Color(0xFFCFD6E3)),
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                '${i + 1}',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: i == _index
                                      ? Colors.white
                                      : (_answers[i] != null
                                            ? const Color(0xFF1B5E20)
                                            : const Color(0xFF4F566B)),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _LegendDot(color: kGreen, label: app.t('answered')),
                    const SizedBox(width: 16),
                    _LegendDot(
                      color: const Color(0xFF9AA3B5),
                      label: app.t('unanswered'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmAndSubmit(AppState app) async {
    if (_submitting) {
      return;
    }
    final unanswered = widget.questions.length - _answeredCount;
    if (unanswered > 0) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Text(app.t('submit_confirm_title')),
          content: Text(
            '${app.t('submit_confirm_body')}\n\n'
            '${app.t('unanswered')}: $unanswered / ${widget.questions.length}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(app.t('cancel')),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kGreen,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(app.t('submit_assessment')),
            ),
          ],
        ),
      );
      if (proceed != true || !mounted) {
        return;
      }
    }

    _submitting = true;
    _timer?.cancel();
    final result = scoreSubjectAssessment(
      spec: widget.spec,
      questions: widget.questions,
      selectedAnswers: _answers,
      durationSeconds: _elapsedSeconds,
    );
    final newBadges = app.recordSubjectAssessment(result);

    if (!mounted) {
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SubjectAssessmentResultScreen(
          spec: widget.spec,
          result: result,
          newBadgeIds: newBadges,
          accentColor: widget.accentColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final total = widget.questions.length;
    if (total == 0) {
      return AppPage(
        title: app.t('subject_assessment'),
        appBarColor: widget.accentColor,
        body: Center(
          child: ElevatedButton(
            style: kBigButton,
            onPressed: () => Navigator.of(context).pop(),
            child: Text(app.t('back')),
          ),
        ),
      );
    }
    final question = widget.questions[_index];
    final chapter = widget.spec.findChapter(question.chapterKey);
    final selected = _answers[_index];
    final isLast = _index == total - 1;

    return AppPage(
      title: app.t('subject_assessment'),
      appBarColor: widget.accentColor,
      actions: [
        IconButton(
          tooltip: app.t('question_overview'),
          icon: const Icon(Icons.grid_view_rounded, color: Colors.white),
          onPressed: () => _openNavigator(app),
        ),
      ],
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top progress & timer row
                Row(
                  children: [
                    Text(
                      '${app.t('question')} ${_index + 1} / $total',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: widget.accentColor,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: const Color(0xFFDDE2EC)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.timer_outlined,
                            size: 16,
                            color: Color(0xFF4F566B),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatDuration(_elapsedSeconds),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F2433),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SubjectProgressBar(
                  progress: _answeredCount / total,
                  color: widget.accentColor,
                  height: 10,
                ),
                const SizedBox(height: 4),
                Text(
                  '${app.t('answered')}: $_answeredCount / $total',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF5A6275),
                  ),
                ),
                const SizedBox(height: 14),

                // Metadata pills
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _Pill(
                      label:
                          '${chapter?.partLabel ?? ''} · Ch. ${question.printedChapterNumber}',
                      color: widget.accentColor,
                    ),
                    _Pill(
                      label: _difficultyLabel(app, question.difficulty),
                      color: _difficultyColor(question.difficulty),
                    ),
                    _Pill(
                      label: _questionTypeLabel(app, question.type),
                      color: kIndigo,
                    ),
                    if (question.crossChapterRefs.length > 1)
                      _Pill(
                        label:
                            'Links Ch. ${question.crossChapterRefs.join(' & ')}',
                        color: const Color(0xFF6A1B9A),
                      ),
                  ],
                ),
                const SizedBox(height: 12),

                // Question Card
                SoftCard(
                  color: Colors.white,
                  borderColor: widget.accentColor.withValues(alpha: 0.35),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (question.contextDisplay.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: widget.accentColor.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            question.contextDisplay,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: widget.accentColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                      Text(
                        question.promptEn,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          height: 1.45,
                          color: Color(0xFF1F2433),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Answer Options
                for (var i = 0; i < question.options.length; i++) ...[
                  _AssessmentOptionTile(
                    letter: String.fromCharCode(65 + i),
                    label: question.options[i],
                    isSelected: selected == i,
                    accentColor: widget.accentColor,
                    onTap: () {
                      setState(() {
                        _answers[_index] = i;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 10),

                // Navigation buttons
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _index > 0
                          ? () => setState(() => _index -= 1)
                          : null,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(126, 50),
                        foregroundColor: widget.accentColor,
                        side: BorderSide(
                          color: _index > 0
                              ? widget.accentColor
                              : const Color(0xFFDDE2EC),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: Text(app.t('previous')),
                    ),
                    if (!isLast)
                      ElevatedButton.icon(
                        style: kBigButton.copyWith(
                          minimumSize: const WidgetStatePropertyAll<Size>(
                            Size(126, 50),
                          ),
                          backgroundColor: WidgetStatePropertyAll<Color>(
                            widget.accentColor,
                          ),
                        ),
                        onPressed: () => setState(() => _index += 1),
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: Text(app.t('next')),
                      )
                    else
                      ElevatedButton.icon(
                        style: kBigButton.copyWith(
                          minimumSize: const WidgetStatePropertyAll<Size>(
                            Size(160, 50),
                          ),
                          backgroundColor: const WidgetStatePropertyAll<Color>(
                            kGreen,
                          ),
                        ),
                        onPressed: () => _confirmAndSubmit(app),
                        icon: const Icon(Icons.check_circle_rounded),
                        label: Text(app.t('submit_assessment')),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: () => _confirmAndSubmit(app),
                  icon: const Icon(Icons.flag_outlined, size: 18),
                  label: Text(
                    '${app.t('submit_assessment')} ($_answeredCount / $total)',
                    style: const TextStyle(fontWeight: FontWeight.w700),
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

/// Comprehensive results screen showing score, difficulty breakdown,
/// chapter-wise performance, weak-chapter navigation, and answer explanations.
class SubjectAssessmentResultScreen extends StatefulWidget {
  final SubjectAssessmentSpec spec;
  final SubjectAssessmentResult result;
  final List<String> newBadgeIds;
  final Color accentColor;

  const SubjectAssessmentResultScreen({
    super.key,
    required this.spec,
    required this.result,
    required this.newBadgeIds,
    this.accentColor = _kScienceAccent,
  });

  @override
  State<SubjectAssessmentResultScreen> createState() =>
      _SubjectAssessmentResultScreenState();
}

class _SubjectAssessmentResultScreenState
    extends State<SubjectAssessmentResultScreen> {
  String _reviewFilter = 'all';

  void _retake() {
    final questions = buildBalancedAssessmentPaper(widget.spec);
    if (questions.isEmpty) {
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SubjectAssessmentRunScreen(
          spec: widget.spec,
          questions: questions,
          accentColor: widget.accentColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final r = widget.result;
    final pct = r.percentage;
    final stars = pct >= 80 ? 3 : (pct >= 50 ? 2 : 1);

    // Chapter analytics ordered by printed chapter number.
    final weakChapters = <AssessmentChapterRef>[];
    for (final ch in widget.spec.chapters) {
      final pair = r.chapterStats[ch.chapterKey];
      if (pair != null && pair[1] > 0) {
        final ratio = pair[0] / pair[1];
        if (ratio < 0.6) {
          weakChapters.add(ch);
        }
      }
    }

    // Reconstruct reviewed questions from persisted IDs.
    final reviewEntries =
        <({int number, AssessmentQuestion question, int? choice})>[];
    for (var i = 0; i < r.questionIds.length; i++) {
      final q = widget.spec.findQuestion(r.questionIds[i]);
      if (q == null) {
        continue;
      }
      final choice = i < r.selectedAnswers.length ? r.selectedAnswers[i] : null;
      final isRight = choice != null && choice == q.answerIndex;
      if (_reviewFilter == 'incorrect' && isRight) {
        continue;
      }
      if (_reviewFilter == 'correct' && !isRight) {
        continue;
      }
      reviewEntries.add((number: i + 1, question: q, choice: choice));
    }

    return AppPage(
      title: app.t('subject_assessment'),
      appBarColor: widget.accentColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Score Summary Card
            SoftCard(
              color: Colors.white,
              borderColor: widget.accentColor.withValues(alpha: 0.4),
              borderWidth: 1.8,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < 3; i++)
                        Icon(
                          Icons.star_rounded,
                          size: 40,
                          color: i < stars
                              ? const Color(0xFFFFB300)
                              : const Color(0xFFDDE2EC),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$pct%',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: pct >= 60 ? kGreen : kOrange,
                    ),
                  ),
                  Text(
                    '${r.correctCount} / ${r.totalQuestions} '
                    '(${app.t('score')}: +${r.pointsEarned} pts)',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F2433),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      _Pill(
                        label: '${app.t('correct')} ${r.correctCount}',
                        color: kGreen,
                      ),
                      _Pill(
                        label: '${app.t('incorrect')} ${r.incorrectCount}',
                        color: kRed,
                      ),
                      if (r.unansweredCount > 0)
                        _Pill(
                          label: '${app.t('unanswered')} ${r.unansweredCount}',
                          color: const Color(0xFF5A6275),
                        ),
                      _Pill(
                        label:
                            '${app.t('time_taken')}: '
                            '${_formatDuration(r.durationSeconds)}',
                        color: kIndigo,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Newly Earned Badges
            if (widget.newBadgeIds.isNotEmpty) ...[
              const SizedBox(height: 16),
              SoftCard(
                color: const Color(0xFFFFFBEB),
                borderColor: const Color(0xFFFFCA28),
                padding: const EdgeInsets.all(14),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      app.t('new_badge'),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF7A4F00),
                      ),
                    ),
                    for (final badgeId in widget.newBadgeIds)
                      if (findBadge(badgeId) != null)
                        _Pill(
                          label:
                              '${findBadge(badgeId)!.emoji} '
                              '${app.t(findBadge(badgeId)!.titleKey)}',
                          color: const Color(0xFFE65100),
                        ),
                  ],
                ),
              ),
            ],

            // Performance by Difficulty
            const SizedBox(height: 22),
            Text(
              app.t('performance_by_difficulty'),
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1F2433),
              ),
            ),
            const SizedBox(height: 10),
            SoftCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  for (final d in QuestionDifficulty.values) ...[
                    Builder(
                      builder: (_) {
                        final pair = r.difficultyStats[d.name] ?? const [0, 0];
                        final right = pair[0];
                        final tot = pair[1];
                        final ratio = tot > 0 ? right / tot : 0.0;
                        final dColor = _difficultyColor(d);

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _difficultyLabel(app, d),
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: dColor,
                                    ),
                                  ),
                                  Text(
                                    '$right / $tot (${(ratio * 100).round()}%)',
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF3E4659),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              SubjectProgressBar(
                                progress: ratio,
                                color: dColor,
                                height: 10,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),

            // Needs More Practice Highlight
            if (weakChapters.isNotEmpty) ...[
              const SizedBox(height: 22),
              SoftCard(
                color: const Color(0xFFFFF4EE),
                borderColor: kOrange.withValues(alpha: 0.45),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.priority_high_rounded, color: kOrange),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            app.t('needs_more_practice'),
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: kOrange,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    for (final ch in weakChapters) ...[
                      Builder(
                        builder: (_) {
                          final pair =
                              r.chapterStats[ch.chapterKey] ?? const [0, 0];
                          final chPct = pair[1] > 0
                              ? ((pair[0] / pair[1]) * 100).round()
                              : 0;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  'Ch. ${ch.printedChapterNumber}: '
                                  '${ch.titleEn} (${pair[0]}/${pair[1]} · $chPct%)',
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF4A2500),
                                  ),
                                ),
                                OutlinedButton.icon(
                                  onPressed: () => _openChapterFromAssessment(
                                    context,
                                    ch,
                                    widget.accentColor,
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: kOrange,
                                    side: const BorderSide(color: kOrange),
                                    shape: const StadiumBorder(),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.menu_book_rounded,
                                    size: 15,
                                  ),
                                  label: Text(
                                    app.t('review_chapter'),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],

            // All Chapters Performance Breakdown
            const SizedBox(height: 22),
            Text(
              app.t('chapter_wise_performance'),
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1F2433),
              ),
            ),
            const SizedBox(height: 10),
            for (final ch in widget.spec.chapters) ...[
              Builder(
                builder: (_) {
                  final pair = r.chapterStats[ch.chapterKey] ?? const [0, 0];
                  final right = pair[0];
                  final tot = pair[1];
                  final ratio = tot > 0 ? right / tot : 0.0;
                  final chPct = (ratio * 100).round();
                  final barColor = ratio >= 0.75
                      ? kGreen
                      : (ratio >= 0.5 ? kOrange : kRed);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: SoftCard(
                      onTap: () => _openChapterFromAssessment(
                        context,
                        ch,
                        widget.accentColor,
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Ch. ${ch.printedChapterNumber}: ${ch.titleEn}',
                                  style: const TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1F2433),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '$right / $tot ($chPct%)',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: barColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          SubjectProgressBar(
                            progress: ratio,
                            color: barColor,
                            height: 8,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                tot == 0
                                    ? ch.partLabel
                                    : '${ch.partLabel} · ${ratio >= 0.6 ? app.t('strong_area') : app.t('review_chapter')}',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: tot == 0
                                      ? const Color(0xFF5A6275)
                                      : (ratio >= 0.6 ? kGreen : kOrange),
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 12,
                                color: Color(0xFF8C96A8),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],

            // Answer Review Section
            if (r.questionIds.isNotEmpty) ...[
              const SizedBox(height: 18),
              Text(
                app.t('answer_review'),
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1F2433),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  ChoiceChip(
                    label: Text('All (${r.totalQuestions})'),
                    selected: _reviewFilter == 'all',
                    onSelected: (_) => setState(() => _reviewFilter = 'all'),
                  ),
                  ChoiceChip(
                    label: Text(
                      '${app.t('incorrect')} (${r.incorrectCount + r.unansweredCount})',
                    ),
                    selected: _reviewFilter == 'incorrect',
                    onSelected: (_) =>
                        setState(() => _reviewFilter = 'incorrect'),
                  ),
                  ChoiceChip(
                    label: Text('${app.t('correct')} (${r.correctCount})'),
                    selected: _reviewFilter == 'correct',
                    onSelected: (_) =>
                        setState(() => _reviewFilter = 'correct'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              for (final entry in reviewEntries) ...[
                _ReviewCard(
                  number: entry.number,
                  question: entry.question,
                  chosenIndex: entry.choice,
                  accentColor: widget.accentColor,
                ),
                const SizedBox(height: 10),
              ],
            ],

            // Action Buttons
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton.icon(
                  style: kBigButton.copyWith(
                    backgroundColor: WidgetStatePropertyAll<Color>(
                      widget.accentColor,
                    ),
                  ),
                  onPressed: _retake,
                  icon: const Icon(Icons.replay_rounded),
                  label: Text(app.t('retake_assessment')),
                ),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(120, 54),
                    foregroundColor: kIndigo,
                    side: const BorderSide(color: kIndigo, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: Text(
                    app.t('back'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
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

class _AssessmentOptionTile extends StatelessWidget {
  final String letter;
  final String label;
  final bool isSelected;
  final Color accentColor;
  final VoidCallback onTap;

  const _AssessmentOptionTile({
    required this.letter,
    required this.label,
    required this.isSelected,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? accentColor.withValues(alpha: 0.12) : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? accentColor : const Color(0xFFDDE2EC),
              width: isSelected ? 2 : 1.2,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? accentColor : const Color(0xFFECEFF4),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  letter,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: isSelected ? Colors.white : const Color(0xFF4F566B),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    color: const Color(0xFF1F2433),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final int number;
  final AssessmentQuestion question;
  final int? chosenIndex;
  final Color accentColor;

  const _ReviewCard({
    required this.number,
    required this.question,
    required this.chosenIndex,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final validChoice =
        (chosenIndex != null &&
            chosenIndex! >= 0 &&
            chosenIndex! < question.options.length)
        ? chosenIndex
        : null;
    final isRight = validChoice != null && validChoice == question.answerIndex;
    final statusColor = isRight ? kGreen : kRed;

    return SoftCard(
      color: isRight
          ? kGreen.withValues(alpha: 0.06)
          : kRed.withValues(alpha: 0.05),
      borderColor: statusColor.withValues(alpha: 0.4),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              _Pill(label: 'Q$number', color: statusColor),
              _Pill(
                label: 'Ch. ${question.printedChapterNumber}',
                color: accentColor,
              ),
              _Pill(
                label: _difficultyLabel(app, question.difficulty),
                color: _difficultyColor(question.difficulty),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            question.promptEn,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2433),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your answer: ${validChoice == null ? app.t('unanswered') : question.options[validChoice]}',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: isRight ? const Color(0xFF1B5E20) : kRed,
            ),
          ),
          if (!isRight) ...[
            const SizedBox(height: 4),
            Text(
              'Correct answer: ${question.options[question.answerIndex]}',
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1B5E20),
              ),
            ),
          ],
          const SizedBox(height: 6),
          Text(
            '${app.t('quiz_explanation')}: ${question.explanationEn}',
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: Color(0xFF3E4659),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final Color color;

  const _Pill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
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

class _StatBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StatBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF4F566B),
          ),
        ),
      ],
    );
  }
}
