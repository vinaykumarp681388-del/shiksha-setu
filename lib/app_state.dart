
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'content.dart';
import 'strings.dart';

/// Represents a single student profile and their offline progress.
class Student {
  final String id;
  String name;
  String avatar;
  int score;
  int quizzes;
  int games;
  int streak;
  String lastActive;
  final Map<String, int> right;
  final Map<String, int> total;
  final Set<String> badges;

  Student({
    required this.id,
    required this.name,
    required this.avatar,
    this.score = 0,
    this.quizzes = 0,
    this.games = 0,
    this.streak = 0,
    this.lastActive = '',
    Map<String, int>? right,
    Map<String, int>? total,
    Set<String>? badges,
  }) : right = right ?? <String, int>{},
       total = total ?? <String, int>{},
       badges = badges ?? <String>{};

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
    'name': name,
    'avatar': avatar,
    'score': score,
    'quizzes': quizzes,
    'games': games,
    'streak': streak,
    'lastActive': lastActive,
    'right': right,
    'total': total,
    'badges': badges.toList(),
  };

  /// Restores a [Student] from a decoded JSON map.
  factory Student.fromJson(Map<String, dynamic> json) {
    final rawRight = json['right'];
    final rawTotal = json['total'];
    final rawBadges = json['badges'];

    return Student(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      avatar: (json['avatar'] ?? '👧').toString(),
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
  static const String _langKey = 'shiksha_lang';
  static const String _studentsKey = 'shiksha_students';
  static const List<String> _requiredSubjects = [
    'kannada',
    'maths',
    'english',
    'evs',
  ];

  Lang lang = Lang.kn;
  List<Student> students = [];
  Student? current;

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

    if (students.isEmpty) {
      students = [
        Student(id: 'sample_1', name: 'ಅನನ್ಯಾ', avatar: '👧'),
        Student(id: 'sample_2', name: 'ಕಾರ್ತಿಕ್', avatar: '👦'),
      ];
      await _save();
    }

    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    _prefs = prefs;
    await prefs.setString(_langKey, lang == Lang.en ? 'en' : 'kn');
    final encoded = jsonEncode(students.map((s) => s.toJson()).toList());
    await prefs.setString(_studentsKey, encoded);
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

  /// Selects the active student profile.
  void selectStudent(Student s) {
    current = s;
    notifyListeners();
  }

  /// Adds a new student profile locally.
  void addStudent(String name, String avatar) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }
    final student = Student(
      id: 's_${DateTime.now().microsecondsSinceEpoch}',
      name: trimmed,
      avatar: avatar,
    );
    students.add(student);
    _changed();
  }

  /// Deletes the student matching [id] and clears [current] if deleted.
  void deleteStudent(String id) {
    students.removeWhere((s) => s.id == id);
    if (current?.id == id) {
      current = null;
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

      buf
        ..writeln('${i + 1}. ${s.avatar} ${s.name}')
        ..writeln(
          '   Score: ${s.score} | Level: ${s.level} | Quizzes: ${s.quizzes} | '
          'Games: ${s.games} | Accuracy: $acc% | Streak: ${s.streak}d | '
          'Last Active: $last',
        )
        ..writeln('   Subjects: $subjectStats');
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
