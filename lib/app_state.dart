
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_helper.dart';
import 'content.dart';
import 'strings.dart';
import 'subject_assessment_models.dart';

/// Represents a single student profile and their offline progress.
class Student {
  final String id;
  String? loginId;
  String? passwordSalt;
  String? passwordHash;
  String name;
  String avatar;
  int? studentClass;
  TextbookMedium? textbookMedium;
  final Map<String, SelectedSubjectConfig> selectedSubjects;
  int score;
  int quizzes;
  int games;
  int streak;
  String lastActive;
  final Map<String, int> right;
  final Map<String, int> total;
  final Set<String> badges;
  final List<SubjectAssessmentResult> assessmentResults;

  Student({
    required this.id,
    this.loginId,
    this.passwordSalt,
    this.passwordHash,
    required this.name,
    required this.avatar,
    this.studentClass,
    this.textbookMedium,
    Map<String, SelectedSubjectConfig>? selectedSubjects,
    this.score = 0,
    this.quizzes = 0,
    this.games = 0,
    this.streak = 0,
    this.lastActive = '',
    Map<String, int>? right,
    Map<String, int>? total,
    Set<String>? badges,
    List<SubjectAssessmentResult>? assessmentResults,
  }) : selectedSubjects =
           selectedSubjects ?? <String, SelectedSubjectConfig>{},
       right = right ?? <String, int>{},
       total = total ?? <String, int>{},
       badges = badges ?? <String>{},
       assessmentResults = assessmentResults ?? <SubjectAssessmentResult>[];

  /// Whether this student account has a unique login ID and credential hash.
  bool get hasCredentials =>
      loginId != null &&
      loginId!.isNotEmpty &&
      passwordSalt != null &&
      passwordSalt!.isNotEmpty &&
      passwordHash != null &&
      passwordHash!.isNotEmpty;

  /// Student level increases every 100 points.
  int get level => (score ~/ 100) + 1;

  /// Accuracy ratio (0.0 to 1.0) for [subjectId].
  double mastery(String subjectId) {
    final asked = total[subjectId];
    if (asked == null || asked <= 0) {
      return 0.0;
    }
    final correct = right[subjectId] ?? 0;
    return (correct / asked).clamp(0.0, 1.0);
  }

  /// Overall accuracy ratio (0.0 to 1.0) across all subjects.
  double get overallAccuracy {
    var totalRight = 0;
    var totalAsked = 0;
    for (final entry in total.entries) {
      totalAsked += entry.value;
      totalRight += right[entry.key] ?? 0;
    }
    if (totalAsked <= 0) {
      return 0.0;
    }
    return (totalRight / totalAsked).clamp(0.0, 1.0);
  }

  /// Serializes this student to a JSON-compatible map.
  Map<String, dynamic> toJson() => {
    'id': id,
    'loginId': loginId,
    'passwordSalt': passwordSalt,
    'passwordHash': passwordHash,
    'name': name,
    'avatar': avatar,
    'studentClass': studentClass,
    'textbookMedium': textbookMedium?.code,
    'selectedSubjects': selectedSubjects.map(
      (key, value) => MapEntry(key, value.toJson()),
    ),
    'score': score,
    'quizzes': quizzes,
    'games': games,
    'streak': streak,
    'lastActive': lastActive,
    'right': right,
    'total': total,
    'badges': badges.toList(),
    'assessmentResults': assessmentResults.map((r) => r.toJson()).toList(),
  };

  /// Restores a [Student] from a decoded JSON map.
  /// Legacy records missing `studentClass` safely load with `null` (unassigned).
  factory Student.fromJson(Map<String, dynamic> json) {
    final rawRight = json['right'];
    final rawTotal = json['total'];
    final rawBadges = json['badges'];
    final rawAssessmentResults = json['assessmentResults'];
    final parsedAssessmentResults = <SubjectAssessmentResult>[];
    if (rawAssessmentResults is List) {
      for (final entry in rawAssessmentResults) {
        if (entry is Map) {
          parsedAssessmentResults.add(
            SubjectAssessmentResult.fromJson(Map<String, dynamic>.from(entry)),
          );
        }
      }
    }
    final rawClass = json['studentClass'];
    final parsedClass = rawClass is num ? rawClass.toInt() : null;
    final validClass =
        parsedClass != null &&
            parsedClass >= AppState.minClass &&
            parsedClass <= AppState.maxClass
        ? parsedClass
        : null;
    final parsedMedium = tryParseTextbookMedium(json['textbookMedium']);
    final rawSelected = json['selectedSubjects'];
    final parsedSelected = <String, SelectedSubjectConfig>{};
    if (rawSelected is Map) {
      for (final entry in rawSelected.entries) {
        final rawValue = entry.value;
        if (rawValue is Map) {
          final config = SelectedSubjectConfig.fromJson(
            Map<String, dynamic>.from(rawValue),
          );
          final key = config.subjectId.isNotEmpty
              ? config.subjectId
              : entry.key.toString().trim();
          if (key.isNotEmpty) {
            parsedSelected[key] = config.copyWith(subjectId: key);
          }
        }
      }
    }

    final rawLoginId = json['loginId']?.toString().trim();
    final rawSalt = json['passwordSalt']?.toString();
    final rawHash = json['passwordHash']?.toString();

    return Student(
      id: (json['id'] ?? '').toString(),
      loginId: (rawLoginId != null && rawLoginId.isNotEmpty) ? rawLoginId : null,
      passwordSalt: (rawSalt != null && rawSalt.isNotEmpty) ? rawSalt : null,
      passwordHash: (rawHash != null && rawHash.isNotEmpty) ? rawHash : null,
      name: (json['name'] ?? '').toString(),
      avatar: (json['avatar'] ?? '👧').toString(),
      studentClass: validClass,
      textbookMedium: parsedMedium,
      selectedSubjects: parsedSelected,
      score: (json['score'] as num?)?.toInt() ?? 0,
      quizzes: (json['quizzes'] as num?)?.toInt() ?? 0,
      games: (json['games'] as num?)?.toInt() ?? 0,
      streak: (json['streak'] as num?)?.toInt() ?? 0,
      lastActive: (json['lastActive'] ?? '').toString(),
      right: rawRight is Map
          ? rawRight.map(
              (k, v) => MapEntry(k.toString(), (v as num?)?.toInt() ?? 0),
            )
          : <String, int>{},
      total: rawTotal is Map
          ? rawTotal.map(
              (k, v) => MapEntry(k.toString(), (v as num?)?.toInt() ?? 0),
            )
          : <String, int>{},
      badges: rawBadges is List
          ? rawBadges.map((e) => e.toString()).toSet()
          : <String>{},
      assessmentResults: parsedAssessmentResults,
    );
  }
}

/// Metadata for an achievement badge displayed on Home and Result screens.
class BadgeInfo {
  final String id;
  final String titleKey;
  final String descKey;
  final String emoji;

  const BadgeInfo({
    required this.id,
    required this.titleKey,
    required this.descKey,
    required this.emoji,
  });
}

/// The 6 offline achievement badges students can earn.
const List<BadgeInfo> kBadges = [
  BadgeInfo(
    id: 'first',
    titleKey: 'badge_first_title',
    descKey: 'badge_first_desc',
    emoji: '🌟',
  ),
  BadgeInfo(
    id: 'perfect',
    titleKey: 'badge_perfect_title',
    descKey: 'badge_perfect_desc',
    emoji: '🏆',
  ),
  BadgeInfo(
    id: 'score100',
    titleKey: 'badge_score100_title',
    descKey: 'badge_score100_desc',
    emoji: '💯',
  ),
  BadgeInfo(
    id: 'streak3',
    titleKey: 'badge_streak3_title',
    descKey: 'badge_streak3_desc',
    emoji: '🔥',
  ),
  BadgeInfo(
    id: 'gamer',
    titleKey: 'badge_gamer_title',
    descKey: 'badge_gamer_desc',
    emoji: '🎮',
  ),
  BadgeInfo(
    id: 'allsubjects',
    titleKey: 'badge_allsubjects_title',
    descKey: 'badge_allsubjects_desc',
    emoji: '🌈',
  ),
];

/// Returns the [BadgeInfo] matching [id], or `null` if unknown.
BadgeInfo? findBadge(String id) {
  for (final badge in kBadges) {
    if (badge.id == id) {
      return badge;
    }
  }
  return null;
}

/// Application state persisted locally via `shared_preferences`.
class AppState extends ChangeNotifier {
  static const String teacherPin = '1234';
  static const int minClass = 1;
  static const int maxClass = 10;
  static const String _langKey = 'shiksha_lang';
  static const String _studentsKey = 'shiksha_students';
  static const String _activeStudentIdKey = 'shiksha_active_student_id';
  static const List<String> _requiredSubjects = [
    'kannada',
    'maths',
    'english',
    'evs',
  ];

  Lang lang = Lang.kn;
  List<Student> students = [];
  Student? current;
  String? _activeStudentId;

  SharedPreferences? _prefs;

  /// Returns the localized text for [key] in the active language.
  String t(String key) => tr(lang, key);

  /// Loads saved language and student profiles from local storage.
  /// Seeds 2 sample profiles on first launch.
  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    final savedLang = _prefs!.getString(_langKey);
    lang = savedLang == 'en' ? Lang.en : Lang.kn;

    final rawStudents = _prefs!.getString(_studentsKey);
    if (rawStudents != null && rawStudents.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawStudents);
        if (decoded is List) {
          students = decoded
              .whereType<Map<dynamic, dynamic>>()
              .map((entry) => Student.fromJson(Map<String, dynamic>.from(entry)))
              .toList();
        }
      } catch (_) {
        students = [];
      }
    }

    final savedActiveId = _prefs!.getString(_activeStudentIdKey);
    if (savedActiveId != null && savedActiveId.isNotEmpty) {
      for (final s in students) {
        if (s.id == savedActiveId) {
          current = s;
          _activeStudentId = s.id;
          break;
        }
      }
    }

    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    _prefs = prefs;
    await prefs.setString(_langKey, lang == Lang.en ? 'en' : 'kn');
    final encoded = jsonEncode(students.map((s) => s.toJson()).toList());
    await prefs.setString(_studentsKey, encoded);
    final activeId = _activeStudentId;
    if (activeId != null && activeId.isNotEmpty) {
      await prefs.setString(_activeStudentIdKey, activeId);
    } else {
      await prefs.remove(_activeStudentIdKey);
    }
  }

  void _changed() {
    notifyListeners();
    _save();
  }

  /// Toggles instantly between Kannada and English.
  void toggleLang() {
    lang = lang == Lang.kn ? Lang.en : Lang.kn;
    _changed();
  }

  /// Selects and persists the active student profile.
  void selectStudent(Student s) {
    current = s;
    _activeStudentId = s.id;
    _changed();
  }

  /// Returns `true` if a student account already uses [loginId]
  /// (case-insensitive).
  bool isLoginIdTaken(String loginId) {
    final normalized = AuthHelper.normalizeLoginId(loginId);
    if (normalized.isEmpty) {
      return false;
    }
    return students.any(
      (s) =>
          s.loginId != null &&
          AuthHelper.normalizeLoginId(s.loginId!) == normalized,
    );
  }

  /// Registers a new student account with a unique [loginId] and salted
  /// SHA-256 hashed [password], persists it locally, and logs the student in.
  ///
  /// Returns `null` if [loginId] is already taken or invalid.
  Student? registerStudentAccount({
    required String loginId,
    required String password,
    required String name,
    required String avatar,
    required int studentClass,
    TextbookMedium? textbookMedium,
  }) {
    final normalizedId = AuthHelper.normalizeLoginId(loginId);
    final trimmedName = name.trim();
    if (normalizedId.isEmpty ||
        password.length < 4 ||
        trimmedName.isEmpty ||
        isLoginIdTaken(normalizedId)) {
      return null;
    }
    _validateClass(studentClass);
    final salt = AuthHelper.generateSalt();
    final hash = AuthHelper.hashSecret(password, salt);
    final student = Student(
      id: 's_${DateTime.now().microsecondsSinceEpoch}',
      loginId: normalizedId,
      passwordSalt: salt,
      passwordHash: hash,
      name: trimmedName,
      avatar: avatar,
      studentClass: studentClass,
      textbookMedium: textbookMedium,
    );
    students.add(student);
    current = student;
    _activeStudentId = student.id;
    _changed();
    return student;
  }

  /// Authenticates a student using their unique [loginId] and [password].
  /// Returns the matching [Student] on success, or `null` if credentials are
  /// invalid or do not match any registered account.
  Student? loginStudent(String loginId, String password) {
    final normalizedId = AuthHelper.normalizeLoginId(loginId);
    if (normalizedId.isEmpty || password.isEmpty) {
      return null;
    }
    for (final s in students) {
      if (s.loginId == null || !s.hasCredentials) {
        continue;
      }
      if (AuthHelper.normalizeLoginId(s.loginId!) == normalizedId) {
        if (AuthHelper.verifySecret(
          password,
          s.passwordSalt!,
          s.passwordHash!,
        )) {
          current = s;
          _activeStudentId = s.id;
          _changed();
          return s;
        }
        return null;
      }
    }
    return null;
  }

  /// Logs out the currently active student session without deleting the
  /// student's account, profile, progress, quiz results, or assessments.
  void logoutStudent() {
    current = null;
    _activeStudentId = null;
    _changed();
  }

  /// Creates a new student profile, persists it, and sets it as the active
  /// student immediately (single-student onboarding flow).
  Student createAndActivateStudent(
    String name,
    String avatar, {
    required int studentClass,
    TextbookMedium? textbookMedium,
  }) {
    _validateClass(studentClass);
    final trimmed = name.trim();
    final student = Student(
      id: 's_${DateTime.now().microsecondsSinceEpoch}',
      name: trimmed,
      avatar: avatar,
      studentClass: studentClass,
      textbookMedium: textbookMedium,
    );
    students.add(student);
    current = student;
    _activeStudentId = student.id;
    _changed();
    return student;
  }

  /// Updates the personal profile fields (name, avatar, class) of the student
  /// matching [studentId] without altering other students or progress data.
  void updateStudentProfile(
    String studentId, {
    String? name,
    String? avatar,
    int? studentClass,
  }) {
    final index = students.indexWhere((s) => s.id == studentId);
    if (index == -1) {
      return;
    }
    final student = students[index];
    if (name != null) {
      final trimmed = name.trim();
      if (trimmed.isNotEmpty) {
        student.name = trimmed;
      }
    }
    if (avatar != null && avatar.isNotEmpty) {
      student.avatar = avatar;
    }
    if (studentClass != null) {
      _validateClass(studentClass);
      student.studentClass = studentClass;
    }
    _changed();
  }

  /// Returns all students assigned to [studentClass] (1 to 10).
  /// Throws a [RangeError] if [studentClass] is outside 1..10.
  List<Student> studentsInClass(int studentClass) {
    _validateClass(studentClass);
    return students.where((s) => s.studentClass == studentClass).toList();
  }

  /// Returns all students whose class has not yet been assigned (`null`).
  List<Student> get unassignedStudents =>
      students.where((s) => s.studentClass == null).toList();

  void _validateClass(int studentClass) {
    if (studentClass < minClass || studentClass > maxClass) {
      throw RangeError.range(
        studentClass,
        minClass,
        maxClass,
        'studentClass',
      );
    }
  }

  /// Updates the assigned class (`1..10`, or `null` for unassigned) of the
  /// student matching [studentId].
  void updateStudentClass(String studentId, int? studentClass) {
    if (studentClass != null) {
      _validateClass(studentClass);
    }
    final index = students.indexWhere((s) => s.id == studentId);
    if (index == -1) {
      return;
    }
    students[index].studentClass = studentClass;
    _changed();
  }

  /// Updates the textbook instruction medium preference ([TextbookMedium], or
  /// `null` if not set) for the student matching [studentId].
  /// Independent of the app interface language ([lang]).
  /// Does not delete previous subject selections or learning progress.
  void updateStudentMedium(String studentId, TextbookMedium? medium) {
    final index = students.indexWhere((s) => s.id == studentId);
    if (index == -1) {
      return;
    }
    students[index].textbookMedium = medium;
    _changed();
  }

  /// Finds a [CurriculumSubject] by its stable [subjectId] in the Karnataka
  /// catalogue, or `null` if unknown.
  CurriculumSubject? findCurriculumSubject(String subjectId) {
    for (final subject in kKarnatakaSubjects) {
      if (subject.id == subjectId) {
        return subject;
      }
    }
    return null;
  }

  /// Returns catalogue subjects available for [student]'s assigned class and
  /// textbook medium (returns empty if either is unset).
  List<CurriculumSubject> availableSubjectsForStudent(
    Student student, {
    TextbookMedium? mediumOverride,
  }) {
    final cls = student.studentClass;
    final medium = mediumOverride ?? student.textbookMedium;
    if (cls == null || medium == null) {
      return const [];
    }
    return getSubjectsFor(cls, medium);
  }

  /// Returns textbook edition records matching [student]'s class and medium
  /// (plus bilingual editions by default) for [subjectId].
  List<TextbookRecord> availableTextbooksForStudent(
    Student student,
    String subjectId, {
    TextbookMedium? mediumOverride,
    LanguageSlot? languageSlot,
    String? academicYear,
    bool includeBilingual = true,
  }) {
    final cls = student.studentClass;
    final medium = mediumOverride ?? student.textbookMedium;
    if (cls == null || medium == null) {
      return const [];
    }
    return getTextbooksFor(
      subjectId: subjectId,
      studentClass: cls,
      medium: medium,
      languageSlot: languageSlot,
      academicYear: academicYear,
      includeBilingual: includeBilingual,
    );
  }

  /// Saves validated textbook medium and subject/edition selections for
  /// [studentId]. Unknown subject IDs, unsupported language slots, and
  /// mismatched textbook IDs are safely dropped without losing historical
  /// `right`/`total` progress.
  void saveStudentCurriculum(
    String studentId, {
    TextbookMedium? medium,
    required Map<String, SelectedSubjectConfig> selections,
  }) {
    final index = students.indexWhere((s) => s.id == studentId);
    if (index == -1) {
      return;
    }

    final validTextbookMap = <String, TextbookRecord>{
      for (final record in kKarnatakaTextbooks) record.id: record,
    };

    final sanitized = <String, SelectedSubjectConfig>{};
    for (final entry in selections.entries) {
      final subject = findCurriculumSubject(entry.key);
      if (subject == null) {
        continue;
      }

      final rawSlot = entry.value.languageSlot;
      final validSlot =
          (rawSlot != null && subject.supportedLanguageSlots.contains(rawSlot))
          ? rawSlot
          : null;

      final validTextbookIds = entry.value.textbookIds
          .where((id) {
            final record = validTextbookMap[id];
            return record != null && record.subjectId == subject.id;
          })
          .toSet()
          .toList();

      sanitized[subject.id] = SelectedSubjectConfig(
        subjectId: subject.id,
        languageSlot: validSlot,
        textbookIds: validTextbookIds,
      );
    }

    final student = students[index];
    student.textbookMedium = medium;
    student.selectedSubjects
      ..clear()
      ..addAll(sanitized);
    _changed();
  }

  /// Adds a new student profile locally with an optional [studentClass]
  /// (`1..10`, or `null` for unassigned) and optional [textbookMedium].
  void addStudent(
    String name,
    String avatar, {
    int? studentClass,
    TextbookMedium? textbookMedium,
  }) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }
    if (studentClass != null) {
      _validateClass(studentClass);
    }
    final student = Student(
      id: 's_${DateTime.now().microsecondsSinceEpoch}',
      name: trimmed,
      avatar: avatar,
      studentClass: studentClass,
      textbookMedium: textbookMedium,
    );
    students.add(student);
    _changed();
  }

  /// Deletes the student matching [id] and clears [current] if deleted.
  void deleteStudent(String id) {
    students.removeWhere((s) => s.id == id);
    if (current?.id == id) {
      current = null;
      _activeStudentId = null;
    } else if (_activeStudentId == id) {
      _activeStudentId = null;
    }
    _changed();
  }

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  void _updateStreak(Student s) {
    final now = DateTime.now();
    final today = _formatDate(now);
    final yesterday = _formatDate(DateTime(now.year, now.month, now.day - 1));

    if (s.lastActive == today) {
      if (s.streak == 0) {
        s.streak = 1;
      }
      return;
    }

    if (s.lastActive == yesterday) {
      s.streak += 1;
    } else {
      s.streak = 1;
    }
    s.lastActive = today;
  }

  List<String> _award(Student s, {bool perfect = false}) {
    final newlyEarned = <String>[];

    void grant(String id) {
      if (s.badges.add(id)) {
        newlyEarned.add(id);
      }
    }

    if (s.quizzes >= 1) {
      grant('first');
    }
    if (perfect) {
      grant('perfect');
    }
    if (s.score >= 100) {
      grant('score100');
    }
    if (s.streak >= 3) {
      grant('streak3');
    }
    if (s.games >= 3) {
      grant('gamer');
    }
    final practicedAll = _requiredSubjects.every(
      (id) => (s.total[id] ?? 0) > 0,
    );
    if (practicedAll) {
      grant('allsubjects');
    }

    return newlyEarned;
  }

  /// Records a completed quiz for the current student.
  /// Returns the list of newly earned badge IDs.
  List<String> recordQuiz(String subjectId, int correct, int asked) {
    final s = current;
    if (s == null) {
      return const [];
    }
    _updateStreak(s);
    s.quizzes += 1;
    s.score += correct * 10;
    s.right[subjectId] = (s.right[subjectId] ?? 0) + correct;
    s.total[subjectId] = (s.total[subjectId] ?? 0) + asked;

    final newlyEarned = _award(s, perfect: asked > 0 && correct == asked);
    _changed();
    return newlyEarned;
  }

  /// Records a completed Subject Assessment for the current student, saving
  /// full chapter-wise and difficulty-wise analytics separately in
  /// [Student.assessmentResults] without altering chapter/legacy quiz accuracy
  /// maps (`right`, `total`, `quizzes`). Updates score, streak, and applicable
  /// badges (`score100`, `streak3`, `perfect`). Returns newly earned badge IDs.
  List<String> recordSubjectAssessment(SubjectAssessmentResult result) {
    final s = current;
    if (s == null || result.totalQuestions <= 0) {
      return const [];
    }
    _updateStreak(s);
    s.score += result.pointsEarned;
    s.assessmentResults.add(result);

    final newlyEarned = _award(
      s,
      perfect: result.correctCount == result.totalQuestions,
    );
    _changed();
    return newlyEarned;
  }

  /// Returns the latest saved [SubjectAssessmentResult] matching
  /// [assessmentId] for the active student, or `null` if none exists.
  SubjectAssessmentResult? latestAssessmentResult(String assessmentId) {
    final s = current;
    if (s == null) {
      return null;
    }
    for (var i = s.assessmentResults.length - 1; i >= 0; i--) {
      final entry = s.assessmentResults[i];
      if (entry.assessmentId == assessmentId) {
        return entry;
      }
    }
    return null;
  }

  /// Records a completed game for the current student.
  /// Returns the list of newly earned badge IDs.
  List<String> recordGame(String subjectId, int pointsEarned) {
    final s = current;
    if (s == null) {
      return const [];
    }
    _updateStreak(s);
    s.games += 1;
    s.score += pointsEarned;

    final newlyEarned = _award(s);
    _changed();
    return newlyEarned;
  }

  /// Generates a plain-text class progress report for WhatsApp or Excel.
  String generateTeacherReport() {
    final totalStudents = students.length;
    var totalQuizzes = 0;
    var totalGames = 0;
    var classRight = 0;
    var classAsked = 0;

    for (final s in students) {
      totalQuizzes += s.quizzes;
      totalGames += s.games;
      for (final entry in s.total.entries) {
        classAsked += entry.value;
        classRight += s.right[entry.key] ?? 0;
      }
    }

    final classAcc = classAsked > 0
        ? ((classRight / classAsked) * 100).round()
        : 0;
    final dateStr = _formatDate(DateTime.now());

    final buf = StringBuffer()
      ..writeln('Shiksha Setu (ಶಿಕ್ಷಾ ಸೇತು) - Progress Report ($dateStr)')
      ..writeln('========================================')
      ..writeln('Total Students: $totalStudents')
      ..writeln('Total Quizzes Played: $totalQuizzes')
      ..writeln('Total Games Played: $totalGames')
      ..writeln('Class Accuracy: $classAcc%')
      ..writeln('----------------------------------------');

    for (var i = 0; i < students.length; i++) {
      final s = students[i];
      final acc = (s.overallAccuracy * 100).round();
      final last = s.lastActive.isEmpty ? '-' : s.lastActive;
      final subjectStats = kSubjects
          .map((subj) {
            final r = s.right[subj.id] ?? 0;
            final tot = s.total[subj.id] ?? 0;
            final pct = (s.mastery(subj.id) * 100).round();
            return '${tr(Lang.en, subj.nameKey)}: $r/$tot ($pct%)';
          })
          .join(' | ');

      final classLabel = s.studentClass == null
          ? 'Unassigned'
          : 'Class ${s.studentClass}';
      final mediumSuffix = s.textbookMedium == null
          ? ''
          : ' · ${s.textbookMedium!.titleEn}';

      buf
        ..writeln('${i + 1}. ${s.avatar} ${s.name} ($classLabel$mediumSuffix)')
        ..writeln(
          '   Score: ${s.score} | Level: ${s.level} | Quizzes: ${s.quizzes} | '
          'Games: ${s.games} | Accuracy: $acc% | Streak: ${s.streak}d | '
          'Last Active: $last',
        )
        ..writeln('   Subjects: $subjectStats');

      if (s.assessmentResults.isNotEmpty) {
        final latest = s.assessmentResults.last;
        buf.writeln(
          '   Subject Assessments: ${s.assessmentResults.length} '
          '(Latest ${latest.subjectId}: ${latest.correctCount}/${latest.totalQuestions}, '
          '${latest.percentage}%)',
        );
      }
    }

    return buf.toString().trim();
  }

  /// Uploads a snapshot of student progress to Supabase.
  /// This is a one-way demonstration backup.
  Future<void> syncDemoBackup() async {
    // Save the latest student data locally first.
    await _save();

    // Convert all student records into JSON-compatible data.
    final snapshot = students.map((student) => student.toJson()).toList();

    // Upload the snapshot to Supabase.
    await Supabase.instance.client.from('demo_backups').insert({
      'backup_data': snapshot,
    });
  }
}

/// Exposes [AppState] to the widget tree via [InheritedNotifier].
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  /// Retrieves the nearest [AppState] and rebuilds when it changes.
  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found in widget tree.');
    return scope!.notifier!;
  }
}
