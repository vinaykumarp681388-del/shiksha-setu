import 'package:flutter/material.dart';

/// Education board identifier for curriculum records.
enum CurriculumBoard {
  karnatakaStateBoard(
    'ka_k-12',
    'ಕರ್ನಾಟಕ ರಾಜ್ಯ ಪಠ್ಯಕ್ರಮ',
    'Karnataka State Board',
  );

  final String frameworkId;
  final String titleKn;
  final String titleEn;

  const CurriculumBoard(this.frameworkId, this.titleKn, this.titleEn);
}

/// Textbook instruction medium, kept strictly independent of the UI language
/// (`Lang` in `strings.dart`).
///
/// For example, a student can use the app interface in Kannada (`Lang.kn`)
/// while studying from English-medium textbooks (`TextbookMedium.en`).
enum TextbookMedium {
  kn('kn', 'ಕನ್ನಡ ಮಾಧ್ಯಮ', 'Kannada Medium'),
  en('en', 'ಇಂಗ್ಲಿಷ್ ಮಾಧ್ಯಮ', 'English Medium'),
  bilingual('bilingual', 'ದ್ವಿಭಾಷಾ ಮಾಧ್ಯಮ', 'Bilingual Medium');

  final String code;
  final String titleKn;
  final String titleEn;

  const TextbookMedium(this.code, this.titleKn, this.titleEn);
}

/// Safely parses a stored [TextbookMedium] code (`'kn'`, `'en'`, or
/// `'bilingual'`). Returns `null` for missing, null, or unrecognized values.
TextbookMedium? tryParseTextbookMedium(Object? raw) {
  if (raw == null) {
    return null;
  }
  final normalized = raw.toString().trim().toLowerCase();
  if (normalized == 'kn') {
    return TextbookMedium.kn;
  }
  if (normalized == 'en') {
    return TextbookMedium.en;
  }
  if (normalized == 'bilingual') {
    return TextbookMedium.bilingual;
  }
  return null;
}

/// High-level curriculum category for a subject.
///
/// Note: Catalogue presence alone does not establish whether a subject is
/// compulsory under DSERT/KSEAB rules.
enum SubjectCategory {
  language,
  scholastic,
  coScholastic,
  vocational,
}

/// Language slot occupied by a language textbook.
/// Kept strictly separate from actual language subject IDs (e.g. `kannada`,
/// `english`, `hindi`, `sanskrit`, `urdu`, `marathi`).
enum LanguageSlot {
  firstLanguage('FL', 'ಪ್ರಥಮ ಭಾಷೆ', 'First Language'),
  secondLanguage('SL', 'ದ್ವಿತೀಯ ಭಾಷೆ', 'Second Language'),
  thirdLanguage('TL', 'ತೃತೀಯ ಭಾಷೆ', 'Third Language');

  final String code;
  final String titleKn;
  final String titleEn;

  const LanguageSlot(this.code, this.titleKn, this.titleEn);
}

/// Evidence verification status for catalogue records.
enum VerificationStatus {
  /// Opened directly on DIKSHA and confirmed metadata and/or TOC.
  verified,

  /// Observed in authenticated DIKSHA search results (not individually opened).
  listed,

  /// Incomplete/broken TOC, missing metadata, or awaiting DSERT/KSEAB proof.
  unverified,
}

/// Fine-grained verification status distinguishing catalogue discovery,
/// textbook metadata confirmation, and actual Table of Contents inspection.
enum TocVerificationStatus {
  /// Metadata found in catalogue search, contents not individually opened.
  catalogueListed,

  /// Textbook page/identifying metadata confirmed, TOC not verified.
  metadataVerified,

  /// Actual Table of Contents was opened and exact unit/chapter titles captured.
  tocVerified,

  /// Could not be confirmed (empty/broken TOC, error, or missing source).
  unverified,
}

/// Interactive activity types supported by a [CurriculumLesson].
enum ActivityType {
  flashcards,
  quiz,
  memoryMatch,
  dragMatch,
}

/// Difficulty tier for quiz questions, scaled relative to the student's class.
enum QuestionDifficulty {
  easy,
  medium,
  hard,
}

/// Pedagogical style of a quiz question so quizzes mix reasoning and recall.
enum QuestionType {
  conceptual,
  application,
  problemSolving,
  numerical,
}

/// Resolves which language medium should be used for *educational content*
/// (kept strictly separate from the UI language `Lang`).
///
/// Priority:
/// 1. Explicit student `textbookMedium` preference
/// 2. Selected textbook's own `medium`
/// 3. UI language fallback only when neither medium is set.
TextbookMedium resolveContentMedium({
  TextbookMedium? studentMedium,
  TextbookMedium? textbookMedium,
  required bool uiIsKannada,
}) {
  if (studentMedium != null) {
    return studentMedium;
  }
  if (textbookMedium != null) {
    return textbookMedium;
  }
  return uiIsKannada ? TextbookMedium.kn : TextbookMedium.en;
}

/// Formats educational text strictly according to [medium].
String formatForMedium(
  TextbookMedium medium, {
  required String kn,
  required String en,
  String separator = '\n',
}) {
  switch (medium) {
    case TextbookMedium.kn:
      return kn.isNotEmpty ? kn : en;
    case TextbookMedium.en:
      return en.isNotEmpty ? en : kn;
    case TextbookMedium.bilingual:
      if (kn.isEmpty) {
        return en;
      }
      if (en.isEmpty || kn.trim() == en.trim()) {
        return kn;
      }
      return '$kn$separator$en';
  }
}

/// Strict variant of [formatForMedium] that returns `null` instead of silently
/// substituting another language when the requested variant is empty/missing.
///
/// For [TextbookMedium.bilingual], returns Kannada-first (`kn + separator + en`)
/// when both exist, or `null` if neither is available. When only one variant
/// exists in bilingual mode, callers can compare with the raw values.
String? formatStrictForMedium(
  TextbookMedium medium, {
  String? kn,
  String? en,
  String separator = '\n',
}) {
  final cleanKn = (kn ?? '').trim();
  final cleanEn = (en ?? '').trim();
  switch (medium) {
    case TextbookMedium.kn:
      return cleanKn.isNotEmpty ? cleanKn : null;
    case TextbookMedium.en:
      return cleanEn.isNotEmpty ? cleanEn : null;
    case TextbookMedium.bilingual:
      if (cleanKn.isEmpty && cleanEn.isEmpty) {
        return null;
      }
      if (cleanKn.isEmpty) {
        return cleanEn;
      }
      if (cleanEn.isEmpty || cleanKn == cleanEn) {
        return cleanKn;
      }
      return '$cleanKn$separator$cleanEn';
  }
}

/// Source attribution metadata for textbook-aligned curriculum entries.
class TextbookSource {
  final String publisher;
  final String? titleKn;
  final String? titleEn;
  final String? academicYear;
  final String? edition;
  final String? sourceUrl;
  final String? dikshaId;
  final String? referenceNote;

  const TextbookSource({
    required this.publisher,
    this.titleKn,
    this.titleEn,
    this.academicYear,
    this.edition,
    this.sourceUrl,
    this.dikshaId,
    this.referenceNote,
  });
}

/// Ordered chapter reference captured from an inspected textbook TOC.
///
/// [order] always represents the sequential position (`1..N`) inside its
/// textbook record. [printedChapterNumber] stores the textbook's printed
/// chapter number separately when it differs from [order] (for example, in
/// Part 2 or reorganized editions).
class TextbookChapterRef {
  final int order;
  final String title;
  final int? printedChapterNumber;
  final String? pageRange;
  final String? dikshaId;

  const TextbookChapterRef({
    required this.order,
    required this.title,
    this.printedChapterNumber,
    this.pageRange,
    this.dikshaId,
  });
}

/// A single textbook edition / part / medium variant linked to a stable
/// [subjectId]. Storing editions separately avoids duplicating subjects.
class TextbookRecord {
  final String id;
  final CurriculumBoard board;
  final String subjectId;
  final int studentClass;
  final LanguageSlot? languageSlot;
  final TextbookMedium medium;
  final String? bilingualPair;
  final String title;
  final String? partLabel;
  final String? academicYear;
  final String? editionLabel;
  final String? publisher;
  final String? sourceUrl;
  final String? dikshaId;
  final List<TextbookChapterRef> chapters;
  final VerificationStatus verificationStatus;
  final TocVerificationStatus? tocStatus;
  final String? note;

  const TextbookRecord({
    required this.id,
    this.board = CurriculumBoard.karnatakaStateBoard,
    required this.subjectId,
    required this.studentClass,
    this.languageSlot,
    required this.medium,
    this.bilingualPair,
    required this.title,
    this.partLabel,
    this.academicYear,
    this.editionLabel,
    this.publisher,
    this.sourceUrl,
    this.dikshaId,
    this.chapters = const [],
    required this.verificationStatus,
    this.tocStatus,
    this.note,
  });

  /// Effective fine-grained verification status, falling back safely from
  /// [verificationStatus] for records where [tocStatus] is omitted.
  TocVerificationStatus get effectiveTocStatus {
    final explicit = tocStatus;
    if (explicit != null) {
      return explicit;
    }
    switch (verificationStatus) {
      case VerificationStatus.verified:
        return chapters.isNotEmpty
            ? TocVerificationStatus.tocVerified
            : TocVerificationStatus.metadataVerified;
      case VerificationStatus.listed:
        return TocVerificationStatus.catalogueListed;
      case VerificationStatus.unverified:
        return TocVerificationStatus.unverified;
    }
  }
}

/// Class- and medium-aware subject definition.
///
/// Existing subject IDs (`kannada`, `maths`, `english`, `evs`) must remain
/// stable so historical student progress maps stay intact.
class CurriculumSubject {
  final String id;
  final CurriculumBoard board;
  final SubjectCategory category;
  final String nameKey;
  final String titleKn;
  final String titleEn;
  final String descriptionKn;
  final String descriptionEn;
  final String emoji;
  final Color color;
  final int minClass;
  final int maxClass;
  final Set<TextbookMedium> mediums;
  final Set<LanguageSlot> supportedLanguageSlots;
  final VerificationStatus verificationStatus;

  const CurriculumSubject({
    required this.id,
    this.board = CurriculumBoard.karnatakaStateBoard,
    this.category = SubjectCategory.scholastic,
    required this.nameKey,
    required this.titleKn,
    required this.titleEn,
    this.descriptionKn = '',
    this.descriptionEn = '',
    required this.emoji,
    required this.color,
    this.minClass = 1,
    this.maxClass = 10,
    this.mediums = const {TextbookMedium.kn, TextbookMedium.en},
    this.supportedLanguageSlots = const {},
    this.verificationStatus = VerificationStatus.listed,
  });

  /// Whether this subject applies to [studentClass] (`1..10`).
  bool supportsClass(int studentClass) =>
      studentClass >= minClass && studentClass <= maxClass;

  /// Whether this subject is offered for [medium].
  bool supportsMedium(TextbookMedium medium) => mediums.contains(medium);
}

/// A chapter belonging to a specific subject, class (`1..10`), and textbook
/// medium.
class CurriculumChapter {
  final String id;
  final String subjectId;
  final int studentClass;
  final TextbookMedium medium;
  final int order;
  final String titleKn;
  final String titleEn;
  final String descriptionKn;
  final String descriptionEn;
  final String? academicYear;
  final TextbookSource? source;
  final List<CurriculumLesson> lessons;

  const CurriculumChapter({
    required this.id,
    required this.subjectId,
    required this.studentClass,
    required this.medium,
    required this.order,
    required this.titleKn,
    required this.titleEn,
    this.descriptionKn = '',
    this.descriptionEn = '',
    this.academicYear,
    this.source,
    this.lessons = const [],
  });
}

/// A lesson inside a [CurriculumChapter] carrying learning items, optional
/// curated quiz questions, and declared activity capabilities.
class CurriculumLesson {
  final String id;
  final String chapterId;
  final String subjectId;
  final int studentClass;
  final TextbookMedium medium;
  final int order;
  final String titleKn;
  final String titleEn;
  final String descriptionKn;
  final String descriptionEn;
  final List<LearningItem> items;
  final List<CurriculumQuestion> questions;
  final Set<ActivityType> supportedActivities;
  final String? academicYear;
  final TextbookSource? source;

  const CurriculumLesson({
    required this.id,
    required this.chapterId,
    required this.subjectId,
    required this.studentClass,
    required this.medium,
    required this.order,
    required this.titleKn,
    required this.titleEn,
    this.descriptionKn = '',
    this.descriptionEn = '',
    this.items = const [],
    this.questions = const [],
    this.supportedActivities = const {},
    this.academicYear,
    this.source,
  });
}

/// A reusable learning item compatible with flashcards and matching games.
class LearningItem {
  final String id;
  final String symbol;
  final String sound;
  final String word;
  final String meaning;
  final String emoji;
  final String? wordKn;
  final String? wordEn;
  final String? descriptionKn;
  final String? descriptionEn;

  const LearningItem({
    required this.id,
    required this.symbol,
    required this.sound,
    required this.word,
    required this.meaning,
    required this.emoji,
    this.wordKn,
    this.wordEn,
    this.descriptionKn,
    this.descriptionEn,
  });
}

/// A bilingual multiple-choice question scoped to a [CurriculumLesson].
class CurriculumQuestion {
  final String id;
  final String lessonId;
  final String promptKn;
  final String promptEn;
  final String bigDisplay;
  final String? displayKn;
  final String? displayEn;
  final List<String> options;
  final List<String>? optionsKn;
  final List<String>? optionsEn;
  final int answerIndex;
  final double optionFontSize;
  final String? explanationKn;
  final String? explanationEn;
  final QuestionDifficulty? difficulty;
  final QuestionType? type;

  const CurriculumQuestion({
    required this.id,
    required this.lessonId,
    required this.promptKn,
    required this.promptEn,
    required this.bigDisplay,
    this.displayKn,
    this.displayEn,
    required this.options,
    this.optionsKn,
    this.optionsEn,
    required this.answerIndex,
    this.optionFontSize = 20,
    this.explanationKn,
    this.explanationEn,
    this.difficulty,
    this.type,
  });

  /// Returns the display stimulus for [medium].
  String displayForMedium(TextbookMedium medium) {
    final kn = displayKn ?? bigDisplay;
    final en = displayEn ?? bigDisplay;
    return formatForMedium(medium, kn: kn, en: en);
  }

  /// Returns the answer option list formatted for [medium].
  List<String> optionsForMedium(TextbookMedium medium) {
    if (optionsKn == null && optionsEn == null) {
      return options;
    }
    final knList = optionsKn ?? options;
    final enList = optionsEn ?? options;
    if (medium == TextbookMedium.kn) {
      return knList;
    }
    if (medium == TextbookMedium.en) {
      return enList;
    }
    return [
      for (var i = 0; i < options.length; i++)
        formatForMedium(
          TextbookMedium.bilingual,
          kn: i < knList.length ? knList[i] : options[i],
          en: i < enList.length ? enList[i] : options[i],
          separator: ' / ',
        ),
    ];
  }
}

/// Filters [subjects] available for [studentClass] and [medium].
List<CurriculumSubject> filterSubjectsForClassAndMedium({
  required List<CurriculumSubject> subjects,
  required int studentClass,
  required TextbookMedium medium,
}) {
  if (studentClass < 1 || studentClass > 10) {
    return const [];
  }
  return subjects
      .where((s) => s.supportsClass(studentClass) && s.supportsMedium(medium))
      .toList();
}

/// Filters textbook edition records without mixing incompatible academic
/// years when [academicYear] is specified.
List<TextbookRecord> filterTextbooks({
  required List<TextbookRecord> records,
  String? subjectId,
  int? studentClass,
  TextbookMedium? medium,
  LanguageSlot? languageSlot,
  String? academicYear,
  VerificationStatus? verificationStatus,
  bool includeBilingual = true,
}) {
  if (studentClass != null && (studentClass < 1 || studentClass > 10)) {
    return const [];
  }
  return records.where((r) {
    if (subjectId != null && r.subjectId != subjectId) {
      return false;
    }
    if (studentClass != null && r.studentClass != studentClass) {
      return false;
    }
    if (medium != null) {
      final matchesExact = r.medium == medium;
      final matchesBilingual =
          includeBilingual && r.medium == TextbookMedium.bilingual;
      if (!matchesExact && !matchesBilingual) {
        return false;
      }
    }
    if (languageSlot != null && r.languageSlot != languageSlot) {
      return false;
    }
    if (academicYear != null && r.academicYear != academicYear) {
      return false;
    }
    if (verificationStatus != null &&
        r.verificationStatus != verificationStatus) {
      return false;
    }
    return true;
  }).toList();
}

/// Returns distinct confirmed academic years present in [records], sorted
/// newest first. Entries with `null` academic year are excluded.
List<String> availableAcademicYears(List<TextbookRecord> records) {
  final years = <String>{
    for (final r in records)
      if (r.academicYear != null && r.academicYear!.isNotEmpty) r.academicYear!,
  };
  final sorted = years.toList()..sort((a, b) => b.compareTo(a));
  return sorted;
}

/// Groups [records] by their academic year (`'unspecified'` for `null`) so
/// editions from different years are never silently mixed.
Map<String, List<TextbookRecord>> groupTextbooksByAcademicYear(
  List<TextbookRecord> records,
) {
  final grouped = <String, List<TextbookRecord>>{};
  for (final record in records) {
    final key = record.academicYear ?? 'unspecified';
    grouped.putIfAbsent(key, () => <TextbookRecord>[]).add(record);
  }
  return grouped;
}

/// Returns the ordered chapter references of [record].
List<TextbookChapterRef> orderedChaptersForTextbook(TextbookRecord record) {
  final sorted = List<TextbookChapterRef>.from(record.chapters);
  sorted.sort((a, b) => a.order.compareTo(b.order));
  return List<TextbookChapterRef>.unmodifiable(sorted);
}

/// Filters and sorts [chapters] matching [subjectId], [studentClass], and
/// [medium].
List<CurriculumChapter> filterChaptersForSubjectClassAndMedium({
  required List<CurriculumChapter> chapters,
  required String subjectId,
  required int studentClass,
  required TextbookMedium medium,
}) {
  if (studentClass < 1 || studentClass > 10) {
    return const [];
  }
  final matched = chapters
      .where(
        (c) =>
            c.subjectId == subjectId &&
            c.studentClass == studentClass &&
            c.medium == medium,
      )
      .toList();
  matched.sort((a, b) => a.order.compareTo(b.order));
  return matched;
}

/// Returns the lessons of [chapter] sorted by their [CurriculumLesson.order].
List<CurriculumLesson> lessonsForChapter(CurriculumChapter chapter) {
  final sorted = List<CurriculumLesson>.from(chapter.lessons);
  sorted.sort((a, b) => a.order.compareTo(b.order));
  return sorted;
}

/// Returns the curated quiz questions belonging to [lesson].
List<CurriculumQuestion> questionsForLesson(CurriculumLesson lesson) {
  return List<CurriculumQuestion>.unmodifiable(lesson.questions);
}

/// Returns the [ActivityType]s declared on [lesson] that actually have enough
/// data to run safely.
Set<ActivityType> supportedActivitiesForLesson(CurriculumLesson lesson) {
  final result = <ActivityType>{};
  for (final activity in lesson.supportedActivities) {
    switch (activity) {
      case ActivityType.flashcards:
        if (lesson.items.isNotEmpty) {
          result.add(activity);
        }
      case ActivityType.quiz:
        if (lesson.questions.isNotEmpty || lesson.items.length >= 4) {
          result.add(activity);
        }
      case ActivityType.memoryMatch:
      case ActivityType.dragMatch:
        if (lesson.items.length >= 2) {
          result.add(activity);
        }
    }
  }
  return result;
}

/// Safely parses a stored [LanguageSlot] code (`'FL'`, `'SL'`, or `'TL'`).
/// Returns `null` for missing, null, or unrecognized values.
LanguageSlot? tryParseLanguageSlot(Object? raw) {
  if (raw == null) {
    return null;
  }
  final normalized = raw.toString().trim().toUpperCase();
  if (normalized == 'FL') {
    return LanguageSlot.firstLanguage;
  }
  if (normalized == 'SL') {
    return LanguageSlot.secondLanguage;
  }
  if (normalized == 'TL') {
    return LanguageSlot.thirdLanguage;
  }
  return null;
}

/// Stores a student's chosen configuration for one stable [subjectId]:
/// optional [languageSlot] role (separate from subject ID) and chosen
/// [textbookIds] referencing `TextbookRecord.id` entries.
class SelectedSubjectConfig {
  final String subjectId;
  final LanguageSlot? languageSlot;
  final List<String> textbookIds;

  const SelectedSubjectConfig({
    required this.subjectId,
    this.languageSlot,
    this.textbookIds = const [],
  });

  SelectedSubjectConfig copyWith({
    String? subjectId,
    LanguageSlot? languageSlot,
    bool clearLanguageSlot = false,
    List<String>? textbookIds,
  }) {
    return SelectedSubjectConfig(
      subjectId: subjectId ?? this.subjectId,
      languageSlot: clearLanguageSlot
          ? null
          : (languageSlot ?? this.languageSlot),
      textbookIds: textbookIds ?? this.textbookIds,
    );
  }

  Map<String, dynamic> toJson() => {
    'subjectId': subjectId,
    'languageSlot': languageSlot?.code,
    'textbookIds': textbookIds,
  };

  factory SelectedSubjectConfig.fromJson(Map<String, dynamic> json) {
    final subjectId = (json['subjectId'] ?? '').toString().trim();
    final rawIds = json['textbookIds'];
    final ids = rawIds is List
        ? rawIds
              .map((e) => e.toString().trim())
              .where((s) => s.isNotEmpty)
              .toSet()
              .toList()
        : <String>[];

    return SelectedSubjectConfig(
      subjectId: subjectId,
      languageSlot: tryParseLanguageSlot(json['languageSlot']),
      textbookIds: ids,
    );
  }
}
