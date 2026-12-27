/// Language options supported by Shiksha Setu.
/// Kannada ([Lang.kn]) is the default language.
enum Lang { kn, en }

/// Maps every UI key to `[Kannada text, English text]`.
const Map<String, List<String>> _texts = {
  // App & common actions
  'app_title': ['ಶಿಕ್ಷಾ ಸೇತು', 'Shiksha Setu'],
  'lang_toggle': ['EN', 'ಕನ್ನಡ'],
  'lang_name': ['ಕನ್ನಡ', 'English'],
  'cancel': ['ರದ್ದುಮಾಡಿ', 'Cancel'],
  'add': ['ಸೇರಿಸಿ', 'Add'],
  'back': ['ಹಿಂದೆ', 'Back'],
  'next': ['ಮುಂದೆ', 'Next'],
  'done': ['ಮುಗಿಯಿತು', 'Done'],
  'ok': ['ಸರಿ', 'OK'],
  'close': ['ಮುಚ್ಚಿ', 'Close'],
  'delete': ['ಅಳಿಸಿ', 'Delete'],
  'yes': ['ಹೌದು', 'Yes'],
  'no': ['ಇಲ್ಲ', 'No'],
  'loading': ['ಲೋಡ್ ಆಗುತ್ತಿದೆ...', 'Loading...'],

  // Subjects
  'subj_kannada': ['ಕನ್ನಡ', 'Kannada'],
  'subj_maths': ['ಗಣಿತ', 'Maths'],
  'subj_english': ['ಇಂಗ್ಲಿಷ್', 'English'],
  'subj_evs': ['ಪರಿಸರ ಅಧ್ಯಯನ', 'EVS'],

  // Profile screen
  'who_is_learning': ['ಇಂದು ಯಾರು ಕಲಿಯುತ್ತಿದ್ದಾರೆ?', 'Who is learning today?'],
  'add_student': ['ವಿದ್ಯಾರ್ಥಿಯನ್ನು ಸೇರಿಸಿ', 'Add Student'],
  'enter_name': ['ಹೆಸರನ್ನು ನಮೂದಿಸಿ', 'Enter Name'],
  'name_hint': ['ಉದಾ: ಅನನ್ಯ, ರವಿ', 'e.g. Ananya, Ravi'],
  'name_required': ['ದಯವಿಟ್ಟು ಹೆಸರನ್ನು ಬರೆಯಿರಿ', 'Please enter a name'],
  'choose_avatar': ['ಚಿತ್ರವನ್ನು ಆರಿಸಿ', 'Choose Avatar'],
  'no_students': [
    'ಇನ್ನೂ ವಿದ್ಯಾರ್ಥಿಗಳಿಲ್ಲ. ಪ್ರಾರಂಭಿಸಲು ಸೇರಿಸಿ!',
    'No students yet. Add a student to start!',
  ],
  'switch_student': ['ವಿದ್ಯಾರ್ಥಿ ಬದಲಿಸಿ', 'Switch Student'],
  'teacher_area': ['ಶಿಕ್ಷಕರ ವಿಭಾಗ', 'Teacher Area'],

  // Home screen
  'hello': ['ನಮಸ್ಕಾರ', 'Hello'],
  'keep_learning': ['ಇಂದು ಕಲಿಯೋಣ ಬನ್ನಿ!', 'Let us learn today!'],
  'score': ['ಅಂಕಗಳು', 'Score'],
  'points': ['ಅಂಕಗಳು', 'Points'],
  'level': ['ಹಂತ', 'Level'],
  'streak': ['ದಿನಗಳ ಸರಣಿ', 'Day Streak'],
  'days': ['ದಿನಗಳು', 'Days'],
  'subjects': ['ವಿಷಯಗಳು', 'Subjects'],
  'badges': ['ಪದಕಗಳು', 'Badges'],
  'earned': ['ಗಳಿಸಲಾಗಿದೆ', 'Earned'],
  'locked': ['ಲಾಕ್ ಆಗಿದೆ', 'Locked'],

  // Badges (6 badges: title & short description)
  'badge_first_title': ['ಮೊದಲ ರಸಪ್ರಶ್ನೆ', 'First Quiz'],
  'badge_first_desc': [
    'ನಿಮ್ಮ ಮೊದಲ ರಸಪ್ರಶ್ನೆ ಪೂರ್ಣಗೊಳಿಸಿ',
    'Complete your first quiz',
  ],
  'badge_perfect_title': ['ಪೂರ್ಣ ಅಂಕ', 'Perfect Score'],
  'badge_perfect_desc': [
    'ರಸಪ್ರಶ್ನೆಯಲ್ಲಿ ಎಲ್ಲಾ ಉತ್ತರ ಸರಿ ಮಾಡಿ',
    'Get every answer right in a quiz',
  ],
  'badge_score100_title': ['ಶತಕ ತಾರೆ', 'Century Star'],
  'badge_score100_desc': [
    'ಒಟ್ಟು 100 ಅಥವಾ ಹೆಚ್ಚು ಅಂಕ ಗಳಿಸಿ',
    'Earn 100 or more total points',
  ],
  'badge_streak3_title': ['3 ದಿನಗಳ ಸರಣಿ', '3-Day Streak'],
  'badge_streak3_desc': [
    '3 ದಿನಗಳ ಕಾಲ ಸತತವಾಗಿ ಕಲಿಯಿರಿ',
    'Learn for 3 days in a row',
  ],
  'badge_gamer_title': ['ಆಟದ ವೀರ', 'Game Champ'],
  'badge_gamer_desc': [
    '3 ಅಥವಾ ಹೆಚ್ಚು ಆಟಗಳನ್ನು ಆಡಿ',
    'Play 3 or more learning games',
  ],
  'badge_allsubjects_title': ['ಸರ್ವತೋಮುಖ', 'All-Rounder'],
  'badge_allsubjects_desc': [
    'ಎಲ್ಲಾ 4 ವಿಷಯಗಳಲ್ಲಿ ಅಭ್ಯಾಸ ಮಾಡಿ',
    'Practice all 4 subjects',
  ],

  // Subject screen
  'learn': ['ಕಲಿಯಿರಿ', 'Learn'],
  'lessons': ['ಪಾಠಗಳು', 'Lessons'],
  'activities': ['ಚಟುವಟಿಕೆಗಳು', 'Activities'],
  'quiz': ['ರಸಪ್ರಶ್ನೆ', 'Quiz'],
  'quiz_desc': ['8 ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಿಸಿ', 'Answer 8 questions'],
  'memory_match': ['ನೆನಪಿನ ಆಟ', 'Memory Match'],
  'memory_match_desc': [
    'ಹೊಂದುವ ಜೋಡಿಗಳನ್ನು ಹುಡುಕಿ',
    'Find matching card pairs',
  ],
  'drag_match': ['ಎಳೆದು ಹೊಂದಿಸಿ', 'Drag and Match'],
  'drag_match_desc': [
    'ಹೆಸರನ್ನು ಚಿತ್ರಕ್ಕೆ ಎಳೆಯಿರಿ',
    'Drag each label to its picture',
  ],
  'items_count': ['ಅಂಶಗಳು', 'items'],
  'cards_count': ['ಕಾರ್ಡ್‌ಗಳು', 'cards'],
  'completed': ['ಪೂರ್ಣಗೊಂಡಿದೆ', 'Completed'],

  // Flash cards (Learn screen)
  'sound': ['ಉಚ್ಚಾರಣೆ', 'Sound'],
  'word': ['ಪದ', 'Word'],
  'meaning': ['ಅರ್ಥ', 'Meaning'],
  'card': ['ಕಾರ್ಡ್', 'Card'],
  'of': ['ರಲ್ಲಿ', 'of'],
  'lesson_complete': ['ಪಾಠ ಮುಗಿಯಿತು!', 'Lesson Complete!'],

  // Quiz screen
  'question': ['ಪ್ರಶ್ನೆ', 'Question'],
  'correct': ['ಸರಿ!', 'Correct!'],
  'great_job': ['ಶಹಬ್ಬಾಸ್!', 'Great job!'],
  'try_again': ['ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ', 'Try again'],
  'correct_answer_is': ['ಸರಿಯಾದ ಉತ್ತರ:', 'Correct answer is:'],
  'see_result': ['ಫಲಿತಾಂಶ ನೋಡಿ', 'See Result'],

  // Memory match screen
  'moves': ['ನಡೆಗಳು', 'Moves'],
  'pairs': ['ಜೋಡಿಗಳು', 'Pairs'],
  'find_matching_pairs': [
    'ಹೊಂದುವ ಜೋಡಿಗಳನ್ನು ಹುಡುಕಿ',
    'Find matching pairs',
  ],

  // Drag and match screen
  'drag_instruction': [
    'ಪ್ರತಿ ಹೆಸರನ್ನು ಅದರ ಚಿತ್ರಕ್ಕೆ ಎಳೆಯಿರಿ',
    'Drag each label to its picture',
  ],
  'matched': ['ಹೊಂದಿಕೆಯಾಯಿತು!', 'Matched!'],
  'drop_here': ['ಇಲ್ಲಿ ಇಡಿ', 'Drop here'],
  'all_matched': ['ಎಲ್ಲವೂ ಹೊಂದಿಕೆಯಾಯಿತು!', 'All matched!'],

  // Result screen
  'well_done': ['ಶಹಬ್ಬಾಸ್!', 'Well done!'],
  'keep_trying': ['ಒಳ್ಳೆಯ ಪ್ರಯತ್ನ!', 'Good try!'],
  'points_earned': ['ಗಳಿಸಿದ ಅಂಕಗಳು', 'Points Earned'],
  'new_badge': ['ಹೊಸ ಪದಕ!', 'New Badge!'],
  'play_again': ['ಮತ್ತೆ ಆಡಿ', 'Play Again'],
  'accuracy': ['ನಿಖರತೆ', 'Accuracy'],
  'correct_answers': ['ಸರಿಯಾದ ಉತ್ತರಗಳು', 'Correct Answers'],

  // Teacher PIN dialog & Teacher Dashboard
  'teacher_pin_title': ['ಶಿಕ್ಷಕರ ಪಿನ್', 'Teacher PIN'],
  'teacher_pin_subtitle': [
    'ಮುಂದುವರಿಯಲು ಶಿಕ್ಷಕರ ಪಿನ್ ನಮೂದಿಸಿ',
    'Enter the teacher PIN to continue',
  ],
  'enter_pin': ['ಪಿನ್ ನಮೂದಿಸಿ', 'Enter PIN'],
  'pin_hint': ['4 ಅಂಕಿಗಳ ಪಿನ್', '4-digit PIN'],
  'wrong_pin': [
    'ತಪ್ಪು ಪಿನ್! ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
    'Wrong PIN! Please try again.',
  ],
  'unlock': ['ತೆರೆಯಿರಿ', 'Unlock'],
  'teacher_dashboard': ['ಶಿಕ್ಷಕರ ಡ್ಯಾಶ್‌ಬೋರ್ಡ್', 'Teacher dashboard'],
  'total_students': ['ವಿದ್ಯಾರ್ಥಿಗಳು', 'Students'],
  'quizzes_played': ['ಆಡಿದ ರಸಪ್ರಶ್ನೆಗಳು', 'Quizzes played'],
  'class_accuracy': ['ತರಗತಿಯ ನಿಖರತೆ', 'Class accuracy'],
  'quizzes_short': ['ರಸಪ್ರಶ್ನೆ', 'Quizzes'],
  'streak_short': ['ಸರಣಿ', 'Streak'],
  'games': ['ಆಟಗಳು', 'Games'],
  'games_played': ['ಆಡಿದ ಆಟಗಳು', 'Games Played'],
  'last_active': ['ಕೊನೆಯದಾಗಿ', 'Last active'],
  'never': ['ಇನ್ನೂ ಇಲ್ಲ', '-'],
  'today': ['ಇಂದು', 'Today'],
  'yesterday': ['ನಿನ್ನೆ', 'Yesterday'],
  'teacher_evs': ['ಪರಿಸರ', 'Environment'],
  'copy_report': [
    'Excel / WhatsApp ಗಾಗಿ ವರದಿ ನಕಲಿಸಿ',
    'Copy report for Excel / WhatsApp',
  ],
  'report_copied': ['ವರದಿಯನ್ನು ನಕಲಿಸಲಾಗಿದೆ!', 'Report Copied!'],
  'confirm_delete': ['ಅಳಿಸಲು ಖಚಿತವೇ?', 'Confirm Delete'],
  'confirm_delete_msg': [
    'ಈ ವಿದ್ಯಾರ್ಥಿಯ ವಿವರಗಳನ್ನು ಅಳಿಸಬೇಕೇ?',
    'Are you sure you want to delete this student?',
  ],
  'student_progress': ['ವಿದ್ಯಾರ್ಥಿಗಳ ಪ್ರಗತಿ', 'Student Progress'],
  'no_activity': ['ಇನ್ನೂ ಚಟುವಟಿಕೆ ಇಲ್ಲ', 'No activity yet'],
};

/// Returns the localized string for [key] in [lang].
/// Falls back to [key] when no entry exists.
String tr(Lang lang, String key) {
  final pair = _texts[key];
  if (pair == null || pair.length < 2) {
    return key;
  }
  return lang == Lang.kn ? pair[0] : pair[1];
}
