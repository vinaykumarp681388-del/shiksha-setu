import 'dart:math';

import 'curriculum_models.dart';

/// Reference to a single verified chapter included in a [SubjectAssessmentSpec].
/// Always maps strictly to the registered `(textbookId, chapterOrder)` pair.
class AssessmentChapterRef {
  final String textbookId;
  final int chapterOrder;
  final int printedChapterNumber;
  final String partLabel;
  final String titleEn;
  final String titleKn;

  const AssessmentChapterRef({
    required this.textbookId,
    required this.chapterOrder,
    required this.printedChapterNumber,
    required this.partLabel,
    required this.titleEn,
    this.titleKn = '',
  });

  String get chapterKey => '$textbookId#$chapterOrder';
}

/// An original, curriculum-aligned MCQ authored specifically for a
/// [SubjectAssessmentSpec] (separate from chapter quiz questions).
class AssessmentQuestion {
  final String id;
  final String textbookId;
  final int chapterOrder;
  final int printedChapterNumber;
  final String promptEn;
  final String promptKn;
  final String contextDisplay;
  final List<String> options;
  final int answerIndex;
  final QuestionDifficulty difficulty;
  final QuestionType type;
  final String explanationEn;
  final String explanationKn;
  final List<int> crossChapterRefs;

  const AssessmentQuestion({
    required this.id,
    required this.textbookId,
    required this.chapterOrder,
    required this.printedChapterNumber,
    required this.promptEn,
    this.promptKn = '',
    this.contextDisplay = '',
    required this.options,
    required this.answerIndex,
    required this.difficulty,
    required this.type,
    required this.explanationEn,
    this.explanationKn = '',
    this.crossChapterRefs = const [],
  });

  String get chapterKey => '$textbookId#$chapterOrder';
}

/// Definition of a reusable, optional subject-level assessment spanning
/// multiple verified chapters and potentially multiple textbook parts.
class SubjectAssessmentSpec {
  final String id;
  final String subjectId;
  final int studentClass;
  final TextbookMedium medium;
  final String titleEn;
  final String titleKn;
  final String descriptionEn;
  final String descriptionKn;
  final List<AssessmentChapterRef> chapters;
  final List<AssessmentQuestion> questions;
  final int defaultQuestionCount;
  final int suggestedDurationMinutes;

  const SubjectAssessmentSpec({
    required this.id,
    required this.subjectId,
    required this.studentClass,
    required this.medium,
    required this.titleEn,
    this.titleKn = '',
    required this.descriptionEn,
    this.descriptionKn = '',
    required this.chapters,
    required this.questions,
    this.defaultQuestionCount = 26,
    this.suggestedDurationMinutes = 26,
  });

  /// Returns the [AssessmentChapterRef] matching [chapterKey], or `null`.
  AssessmentChapterRef? findChapter(String chapterKey) {
    for (final ch in chapters) {
      if (ch.chapterKey == chapterKey) {
        return ch;
      }
    }
    return null;
  }

  /// Returns the [AssessmentQuestion] matching [questionId], or `null`.
  AssessmentQuestion? findQuestion(String questionId) {
    for (final q in questions) {
      if (q.id == questionId) {
        return q;
      }
    }
    return null;
  }

  /// Returns all assessment questions assigned to [chapterKey].
  List<AssessmentQuestion> questionsForChapter(String chapterKey) {
    return questions.where((q) => q.chapterKey == chapterKey).toList();
  }
}

/// Persisted summary and answer record for one completed Subject Assessment.
class SubjectAssessmentResult {
  final String id;
  final String assessmentId;
  final String subjectId;
  final int studentClass;
  final String mediumCode;
  final String completedAt;
  final int totalQuestions;
  final int correctCount;
  final int incorrectCount;
  final int unansweredCount;
  final int durationSeconds;
  final int pointsEarned;

  /// Maps `chapterKey` (`textbookId#chapterOrder`) to `[correct, total]`.
  final Map<String, List<int>> chapterStats;

  /// Maps difficulty name (`easy`, `medium`, `hard`) to `[correct, total]`.
  final Map<String, List<int>> difficultyStats;

  /// Ordered list of question IDs presented in this attempt (for full review).
  final List<String> questionIds;

  /// Parallel list of student's chosen option indices (`null` if unanswered).
  final List<int?> selectedAnswers;

  const SubjectAssessmentResult({
    required this.id,
    required this.assessmentId,
    required this.subjectId,
    required this.studentClass,
    required this.mediumCode,
    required this.completedAt,
    required this.totalQuestions,
    required this.correctCount,
    required this.incorrectCount,
    required this.unansweredCount,
    required this.durationSeconds,
    required this.pointsEarned,
    required this.chapterStats,
    required this.difficultyStats,
    this.questionIds = const [],
    this.selectedAnswers = const [],
  });

  double get ratio =>
      totalQuestions > 0 ? (correctCount / totalQuestions).clamp(0.0, 1.0) : 0.0;

  int get percentage => (ratio * 100).round();

  Map<String, dynamic> toJson() => {
    'id': id,
    'assessmentId': assessmentId,
    'subjectId': subjectId,
    'studentClass': studentClass,
    'mediumCode': mediumCode,
    'completedAt': completedAt,
    'totalQuestions': totalQuestions,
    'correctCount': correctCount,
    'incorrectCount': incorrectCount,
    'unansweredCount': unansweredCount,
    'durationSeconds': durationSeconds,
    'pointsEarned': pointsEarned,
    'chapterStats': chapterStats,
    'difficultyStats': difficultyStats,
    'questionIds': questionIds,
    'selectedAnswers': selectedAnswers,
  };

  factory SubjectAssessmentResult.fromJson(Map<String, dynamic> json) {
    Map<String, List<int>> parsePairMap(Object? raw) {
      final out = <String, List<int>>{};
      if (raw is Map) {
        for (final entry in raw.entries) {
          final value = entry.value;
          if (value is List && value.length >= 2) {
            out[entry.key.toString()] = [
              (value[0] as num?)?.toInt() ?? 0,
              (value[1] as num?)?.toInt() ?? 0,
            ];
          }
        }
      }
      return out;
    }

    final rawQIds = json['questionIds'];
    final rawSelected = json['selectedAnswers'];

    return SubjectAssessmentResult(
      id: (json['id'] ?? '').toString(),
      assessmentId: (json['assessmentId'] ?? '').toString(),
      subjectId: (json['subjectId'] ?? '').toString(),
      studentClass: (json['studentClass'] as num?)?.toInt() ?? 0,
      mediumCode: (json['mediumCode'] ?? '').toString(),
      completedAt: (json['completedAt'] ?? '').toString(),
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      correctCount: (json['correctCount'] as num?)?.toInt() ?? 0,
      incorrectCount: (json['incorrectCount'] as num?)?.toInt() ?? 0,
      unansweredCount: (json['unansweredCount'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      pointsEarned: (json['pointsEarned'] as num?)?.toInt() ?? 0,
      chapterStats: parsePairMap(json['chapterStats']),
      difficultyStats: parsePairMap(json['difficultyStats']),
      questionIds: rawQIds is List
          ? rawQIds.map((e) => e.toString()).toList()
          : const [],
      selectedAnswers: rawSelected is List
          ? rawSelected.map((e) => e is num ? e.toInt() : null).toList()
          : const [],
    );
  }
}

/// Builds a balanced, randomised question paper from [spec].
///
/// Guarantees:
/// - Every chapter in [spec.chapters] receives `targetCount ~/ chapters.length`
///   questions (e.g., 26 / 13 = **2 per chapter**) before any remainder is
///   distributed.
/// - Every question ID appears at most once.
/// - For the standard 13-chapter × 2-per-chapter = 26-question layout (pools
///   containing Easy, Medium, and Hard), enforces an exact paper-wide
///   difficulty split of **8 Easy / 10 Medium / 8 Hard** by assigning
///   `5× (E,M)`, `5× (M,H)`, and `3× (E,H)` across shuffled chapters — ensuring
///   two distinct difficulty levels inside every single chapter AND a balanced
///   overall paper across repeated attempts.
/// - Final sequence is shuffled while separating consecutive questions from the
///   same chapter wherever possible.
List<AssessmentQuestion> buildBalancedAssessmentPaper(
  SubjectAssessmentSpec spec, {
  int? count,
  Random? random,
}) {
  final rng = random ?? Random();
  if (spec.questions.isEmpty || spec.chapters.isEmpty) {
    return const [];
  }
  final totalTarget = (count ?? spec.defaultQuestionCount).clamp(
    1,
    spec.questions.length,
  );
  final chapterKeys = spec.chapters.map((c) => c.chapterKey).toList();

  final byChapter = <String, List<AssessmentQuestion>>{};
  for (final key in chapterKeys) {
    final pool = spec.questionsForChapter(key)..shuffle(rng);
    byChapter[key] = pool;
  }

  final shuffledKeys = List<String>.from(chapterKeys)..shuffle(rng);
  final picked = <AssessmentQuestion>[];
  final usedIds = <String>{};

  // Helper to pick a single unused question of a desired difficulty from [key].
  AssessmentQuestion? takeByDifficulty(
    String key,
    QuestionDifficulty difficulty,
  ) {
    final pool = byChapter[key] ?? const [];
    for (final q in pool) {
      if (!usedIds.contains(q.id) && q.difficulty == difficulty) {
        usedIds.add(q.id);
        return q;
      }
    }
    return null;
  }

  // Exact guaranteed difficulty-pair plan for 13 chapters × 2 questions = 26:
  // 5× (Easy, Medium) + 5× (Medium, Hard) + 3× (Easy, Hard) = 8E / 10M / 8H.
  final canUseExact26Plan =
      chapterKeys.length == 13 &&
      totalTarget == 26 &&
      chapterKeys.every((key) {
        final pool = byChapter[key] ?? const [];
        return pool.any((q) => q.difficulty == QuestionDifficulty.easy) &&
            pool.any((q) => q.difficulty == QuestionDifficulty.medium) &&
            pool.any((q) => q.difficulty == QuestionDifficulty.hard);
      });

  if (canUseExact26Plan) {
    final pairPlan = <List<QuestionDifficulty>>[
      for (var i = 0; i < 5; i++)
        [QuestionDifficulty.easy, QuestionDifficulty.medium],
      for (var i = 0; i < 5; i++)
        [QuestionDifficulty.medium, QuestionDifficulty.hard],
      for (var i = 0; i < 3; i++)
        [QuestionDifficulty.easy, QuestionDifficulty.hard],
    ]..shuffle(rng);

    for (var i = 0; i < shuffledKeys.length; i++) {
      final key = shuffledKeys[i];
      for (final targetDiff in pairPlan[i]) {
        final q = takeByDifficulty(key, targetDiff);
        if (q != null) {
          picked.add(q);
        }
      }
    }
  } else {
    // General balanced fallback for other chapter/question counts.
    final baseQuota = totalTarget ~/ chapterKeys.length;
    final remainder = totalTarget % chapterKeys.length;
    final globalCounts = <QuestionDifficulty, int>{
      QuestionDifficulty.easy: 0,
      QuestionDifficulty.medium: 0,
      QuestionDifficulty.hard: 0,
    };

    for (var i = 0; i < shuffledKeys.length; i++) {
      final key = shuffledKeys[i];
      final quota = baseQuota + (i < remainder ? 1 : 0);
      final pool = byChapter[key] ?? const [];
      final available = pool.where((q) => !usedIds.contains(q.id)).toList();
      final usedDiffs = <QuestionDifficulty>{};

      for (var taken = 0; taken < quota && available.isNotEmpty; taken++) {
        // Prefer distinct difficulties inside the chapter, and lowest global count.
        available.sort((a, b) {
          final aUsed = usedDiffs.contains(a.difficulty) ? 1 : 0;
          final bUsed = usedDiffs.contains(b.difficulty) ? 1 : 0;
          if (aUsed != bUsed) {
            return aUsed.compareTo(bUsed);
          }
          final aCount = globalCounts[a.difficulty] ?? 0;
          final bCount = globalCounts[b.difficulty] ?? 0;
          return aCount.compareTo(bCount);
        });
        final chosen = available.removeAt(0);
        picked.add(chosen);
        usedIds.add(chosen.id);
        usedDiffs.add(chosen.difficulty);
        globalCounts[chosen.difficulty] =
            (globalCounts[chosen.difficulty] ?? 0) + 1;
      }
    }
  }

  // If any chapter had fewer questions than its quota, top up without duplicates.
  if (picked.length < totalTarget) {
    final leftovers =
        spec.questions.where((q) => !usedIds.contains(q.id)).toList()
          ..shuffle(rng);
    for (final q in leftovers) {
      if (picked.length >= totalTarget) {
        break;
      }
      picked.add(q);
      usedIds.add(q.id);
    }
  }

  // Shuffle order while avoiding adjacent questions from the same chapter.
  picked.shuffle(rng);
  for (var i = 1; i < picked.length; i++) {
    if (picked[i].chapterKey == picked[i - 1].chapterKey) {
      for (var j = i + 1; j < picked.length; j++) {
        if (picked[j].chapterKey != picked[i - 1].chapterKey) {
          final tmp = picked[i];
          picked[i] = picked[j];
          picked[j] = tmp;
          break;
        }
      }
    }
  }

  return picked;
}

/// Evaluates a completed attempt and produces a persistable
/// [SubjectAssessmentResult] with chapter-wise and difficulty-wise analytics.
SubjectAssessmentResult scoreSubjectAssessment({
  required SubjectAssessmentSpec spec,
  required List<AssessmentQuestion> questions,
  required List<int?> selectedAnswers,
  required int durationSeconds,
  DateTime? completedAt,
}) {
  var correct = 0;
  var incorrect = 0;
  var unanswered = 0;
  final chapterStats = <String, List<int>>{};
  final difficultyStats = <String, List<int>>{
    QuestionDifficulty.easy.name: [0, 0],
    QuestionDifficulty.medium.name: [0, 0],
    QuestionDifficulty.hard.name: [0, 0],
  };

  for (var i = 0; i < questions.length; i++) {
    final q = questions[i];
    final rawChoice = i < selectedAnswers.length ? selectedAnswers[i] : null;
    final choice =
        (rawChoice != null && rawChoice >= 0 && rawChoice < q.options.length)
        ? rawChoice
        : null;
    final isRight = choice != null && choice == q.answerIndex;

    if (choice == null) {
      unanswered += 1;
    } else if (isRight) {
      correct += 1;
    } else {
      incorrect += 1;
    }

    final chPair = chapterStats.putIfAbsent(q.chapterKey, () => [0, 0]);
    chPair[1] += 1;
    if (isRight) {
      chPair[0] += 1;
    }

    final dPair = difficultyStats.putIfAbsent(q.difficulty.name, () => [0, 0]);
    dPair[1] += 1;
    if (isRight) {
      dPair[0] += 1;
    }
  }

  final now = completedAt ?? DateTime.now();
  final safeDuration = durationSeconds < 0 ? 0 : durationSeconds;
  return SubjectAssessmentResult(
    id: 'sa_${now.microsecondsSinceEpoch}',
    assessmentId: spec.id,
    subjectId: spec.subjectId,
    studentClass: spec.studentClass,
    mediumCode: spec.medium.code,
    completedAt: now.toIso8601String(),
    totalQuestions: questions.length,
    correctCount: correct,
    incorrectCount: incorrect,
    unansweredCount: unanswered,
    durationSeconds: safeDuration,
    pointsEarned: correct * 10,
    chapterStats: chapterStats,
    difficultyStats: difficultyStats,
    questionIds: questions.map((q) => q.id).toList(),
    selectedAnswers: List<int?>.from(selectedAnswers),
  );
}
