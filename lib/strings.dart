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
  'subj_science': ['ವಿಜ್ಞಾನ', 'Science'],
  'subj_social_science': ['ಸಮಾಜ ವಿಜ್ಞಾನ', 'Social Science'],
  'subj_sanskrit': ['ಸಂಸ್ಕೃತ', 'Sanskrit'],
  'subj_hindi': ['ಹಿಂದಿ', 'Hindi'],
  'subj_urdu': ['ಉರ್ದು', 'Urdu'],
  'subj_marathi': ['ಮರಾಠಿ', 'Marathi'],
  'subj_physical_education': ['ದೈಹಿಕ ಶಿಕ್ಷಣ', 'Physical Education'],
  'subj_drawing': ['ಚಿತ್ರಕಲೆ', 'Drawing'],
  'subj_craft': ['ವೃತ್ತಿಶಿಕ್ಷಣ', 'Craft'],
  'subj_drama': ['ನಾಟಕ', 'Drama'],

  // Curriculum setup & textbook configuration
  'my_subjects': ['ನನ್ನ ವಿಷಯಗಳು', 'My Subjects'],
  'available_subjects': ['ಲಭ್ಯವಿರುವ ವಿಷಯಗಳು', 'Available Subjects'],
  'configure_subjects': ['ವಿಷಯಗಳನ್ನು ಹೊಂದಿಸಿ', 'Configure Subjects'],
  'edit_subjects': ['ವಿಷಯಗಳನ್ನು ಬದಲಿಸಿ', 'Edit Subjects'],
  'save_subjects': ['ವಿಷಯಗಳನ್ನು ಉಳಿಸಿ', 'Save Subjects'],
  'subjects_saved': ['ವಿಷಯಗಳ ಆಯ್ಕೆ ಉಳಿಸಲಾಗಿದೆ!', 'Subjects saved!'],
  'no_subjects_selected': [
    'ಇನ್ನೂ ಯಾವುದೇ ವಿಷಯಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿಲ್ಲ.',
    'No subjects selected yet.',
  ],
  'setup_hint': [
    'ನಿಮ್ಮ ತರಗತಿ ಮತ್ತು ಪಠ್ಯಪುಸ್ತಕ ಮಾಧ್ಯಮಕ್ಕೆ ತಕ್ಕಂತೆ ನೀವು ಓದುವ ವಿಷಯಗಳನ್ನು ಆಯ್ಕೆಮಾಡಿ.',
    'Select the subjects and textbook editions you actually study.',
  ],
  'textbook_medium': ['ಪಠ್ಯಪುಸ್ತಕ ಮಾಧ್ಯಮ', 'Textbook Medium'],
  'medium_not_set': ['ಆಯ್ಕೆಮಾಡಿಲ್ಲ', 'Not set'],
  'medium_kn': ['ಕನ್ನಡ ಮಾಧ್ಯಮ', 'Kannada Medium'],
  'medium_en': ['ಇಂಗ್ಲಿಷ್ ಮಾಧ್ಯಮ', 'English Medium'],
  'medium_bilingual': ['ದ್ವಿಭಾಷಾ ಮಾಧ್ಯಮ', 'Bilingual Medium'],
  'medium_required': [
    'ದಯವಿಟ್ಟು ಪಠ್ಯಪುಸ್ತಕ ಮಾಧ್ಯಮವನ್ನು ಆಯ್ಕೆಮಾಡಿ.',
    'Please choose a textbook medium.',
  ],
  'medium_independent_note': [
    'ಆ್ಯಪ್ ಭಾಷೆ ಮತ್ತು ಪಠ್ಯಪುಸ್ತಕ ಮಾಧ್ಯಮ ಪರಸ್ಪರ ಸ್ವತಂತ್ರವಾಗಿವೆ.',
    'App language and textbook medium are independent.',
  ],
  'class_unassigned_curriculum': [
    'ಮೊದಲು ಶಿಕ್ಷಕರ ವಿಭಾಗದಿಂದ ವಿದ್ಯಾರ್ಥಿಗೆ ತರಗತಿಯನ್ನು ನಿಗದಿಮಾಡಿ.',
    'Ask your teacher to assign a class (1–10) first.',
  ],
  'student_unavailable': [
    'ಈ ವಿದ್ಯಾರ್ಥಿಯ ವಿವರ ಲಭ್ಯವಿಲ್ಲ. ದಯವಿಟ್ಟು ಹಿಂದಿರುಗಿ ಮತ್ತೊಂದು ವಿದ್ಯಾರ್ಥಿಯನ್ನು ಆರಿಸಿ.',
    'This student profile is no longer available. Please go back and select another student.',
  ],
  'no_subjects_for_filter': [
    'ಈ ತರಗತಿ ಮತ್ತು ಮಾಧ್ಯಮಕ್ಕೆ ಪಟ್ಟಿ ಮಾಡಿದ ವಿಷಯಗಳಿಲ್ಲ.',
    'No catalogued subjects match this class and medium.',
  ],
  'cat_language': ['ಭಾಷೆ', 'Language'],
  'cat_scholastic': ['ಶೈಕ್ಷಣಿಕ', 'Scholastic'],
  'cat_co_scholastic': ['ಸಹ-ಶೈಕ್ಷಣಿಕ', 'Co-scholastic'],
  'cat_vocational': ['ವೃತ್ತಿಪರ', 'Vocational'],
  'language_slot': ['ಭಾಷಾ ಹಂತ', 'Language Slot'],
  'slot_fl': ['ಪ್ರಥಮ ಭಾಷೆ', 'First Language'],
  'slot_sl': ['ದ್ವಿತೀಯ ಭಾಷೆ', 'Second Language'],
  'slot_tl': ['ತೃತೀಯ ಭಾಷೆ', 'Third Language'],
  'slot_none': ['ನಿಗದಿಯಾಗಿಲ್ಲ', 'None'],
  'duplicate_slot_warning': [
    'ಎಚ್ಚರಿಕೆ: ಒಂದೇ ಭಾಷಾ ಹಂತವನ್ನು ಒಂದಕ್ಕಿಂತ ಹೆಚ್ಚು ಭಾಷೆಗಳಿಗೆ ಆಯ್ಕೆಮಾಡಲಾಗಿದೆ.',
    'Note: The same language slot is selected for multiple languages.',
  ],
  'textbook_editions': ['ಪಠ್ಯಪುಸ್ತಕ ಆವೃತ್ತಿಗಳು', 'Textbook Editions'],
  'choose_edition_hint': [
    'ಅನ್ವಯಿಸುವ ಪಠ್ಯಪುಸ್ತಕ ಆವೃತ್ತಿಯನ್ನು ಆರಿಸಿ:',
    'Choose the textbook edition(s) you use:',
  ],
  'no_textbooks_available': [
    'ಈ ಆಯ್ಕೆಗೆ DIKSHA ಪಟ್ಟಿಯಲ್ಲಿ ಪಠ್ಯಪುಸ್ತಕಗಳು ಲಭ್ಯವಿಲ್ಲ.',
    'No catalogued textbook records match this selection.',
  ],
  'year_unspecified': ['ವರ್ಷ ತಿಳಿದಿಲ್ಲ', 'Year unspecified'],
  'academic_year': ['ಶೈಕ್ಷಣಿಕ ವರ್ಷ', 'Academic year'],
  'status_verified': ['ಪರಿಶೀಲಿಸಲಾಗಿದೆ', 'Verified'],
  'status_listed': ['ಪಟ್ಟಿಯಲ್ಲಿದೆ', 'Listed'],
  'status_unverified': ['ಅಪರಿಶೀಲಿತ', 'Unverified'],
  'preserved_selections_title': [
    'ಉಳಿಸಿಕೊಂಡಿರುವ ಹಿಂದಿನ ಆಯ್ಕೆಗಳು',
    'Preserved Earlier Selections',
  ],
  'preserved_selections_note': [
    'ಈ ವಿಷಯಗಳು ಪ್ರಸ್ತುತ ತರಗತಿ/ಮಾಧ್ಯಮ ಫಿಲ್ಟರ್‌ನಲ್ಲಿಲ್ಲ. ಅವುಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಅಳಿಸಲಾಗಿಲ್ಲ.',
    'These subjects are outside the current class/medium filter and were not removed automatically.',
  ],
  'remove': ['ತೆಗೆದುಹಾಕಿ', 'Remove'],
  'selected_count': ['ಆಯ್ಕೆಮಾಡಿದ ವಿಷಯಗಳು', 'Selected subjects'],
  'editions_selected': ['ಆವೃತ್ತಿಗಳು', 'edition(s)'],
  'practice_subjects': ['ಅಭ್ಯಾಸ ವಿಷಯಗಳು', 'Practice Subjects'],

  // Class selection screen
  'select_class': ['ನಿಮ್ಮ ತರಗತಿಯನ್ನು ಆರಿಸಿ', 'Select your class'],
  'class_label': ['ತರಗತಿ', 'Class'],
  'no_students_in_class': [
    'ಈ ತರಗತಿಯಲ್ಲಿ ಇನ್ನೂ ವಿದ್ಯಾರ್ಥಿಗಳಿಲ್ಲ.',
    'No students in this class yet.',
  ],
  'ask_teacher_add_student': [
    'ವಿದ್ಯಾರ್ಥಿಗಳನ್ನು ಸೇರಿಸಲು ಶಿಕ್ಷಕರ ವಿಭಾಗವನ್ನು ಬಳಸಿ.',
    'Ask your teacher to add or assign students.',
  ],
  'change_class': ['ತರಗತಿ ಬದಲಿಸಿ', 'Change Class'],
  'students_count': ['ವಿದ್ಯಾರ್ಥಿಗಳು', 'students'],
  'student_singular': ['ವಿದ್ಯಾರ್ಥಿ', 'student'],
  'all_classes': ['ಎಲ್ಲಾ ತರಗತಿಗಳು', 'All Classes'],
  'unassigned_students': [
    'ತರಗತಿ ನಿಗದಿಯಾಗದ ವಿದ್ಯಾರ್ಥಿಗಳು',
    'Unassigned Students',
  ],
  'unassigned': ['ನಿಗದಿಯಾಗಿಲ್ಲ', 'Unassigned'],
  'filter_by_class': ['ತರಗತಿ ಆಯ್ಕೆಮಾಡಿ', 'Filter by class'],
  'class_required': [
    'ದಯವಿಟ್ಟು ತರಗತಿಯನ್ನು ಆಯ್ಕೆಮಾಡಿ',
    'Please select a class',
  ],
  'select_class_hint': ['ತರಗತಿ 1–10 ಆರಿಸಿ', 'Choose Class 1–10'],
  'assign_class': ['ತರಗತಿ ನಿಗದಿಮಾಡಿ', 'Assign Class'],
  'assign': ['ನಿಗದಿಮಾಡಿ', 'Assign'],
  'class_assigned': ['ತರಗತಿ ನಿಗದಿಮಾಡಲಾಗಿದೆ!', 'Class assigned!'],
  'no_unassigned_students': [
    'ತರಗತಿ ನಿಗದಿಯಾಗದ ವಿದ್ಯಾರ್ಥಿಗಳಿಲ್ಲ.',
    'No unassigned students.',
  ],

  // Single-student setup, login, logout & My Profile
  'student_login_title': ['ವಿದ್ಯಾರ್ಥಿ ಲಾಗಿನ್', 'Student Login'],
  'student_login_subtitle': [
    'ಮುಂದುವರಿಯಲು ನಿಮ್ಮ ವಿದ್ಯಾರ್ಥಿ ಐಡಿ ಮತ್ತು ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ.',
    'Sign in with your Student ID and password to continue.',
  ],
  'student_name_label': ['ವಿದ್ಯಾರ್ಥಿಯ ಹೆಸರು', 'Student Name'],
  'login_id_label': ['ವಿದ್ಯಾರ್ಥಿ ಐಡಿ', 'Student ID'],
  'login_id_hint': ['ಉದಾ: st101, 2026-045', 'e.g. st101, 2026-045'],
  'login_id_required': [
    'ದಯವಿಟ್ಟು ವಿದ್ಯಾರ್ಥಿ ಐಡಿ ನಮೂದಿಸಿ',
    'Please enter a Student ID',
  ],
  'login_id_taken': [
    'ಈ ವಿದ್ಯಾರ್ಥಿ ಐಡಿ ಈಗಾಗಲೇ ಬಳಕೆಯಲ್ಲಿದೆ. ಬೇರೊಂದು ನಮೂದಿಸಿ.',
    'This Student ID is already registered. Please enter another.',
  ],
  'login_id_invalid': [
    'ವಿದ್ಯಾರ್ಥಿ ಐಡಿಯಲ್ಲಿ ಅಕ್ಷರಗಳು, ಸಂಖ್ಯೆಗಳು, . _ - ಮಾತ್ರ ಬಳಸಿ (ಕನಿಷ್ಠ 3 ಅಕ್ಷರ).',
    'Use at least 3 characters (letters, numbers, . _ - only).',
  ],
  'password_label': ['ಪಾಸ್‌ವರ್ಡ್', 'Password'],
  'password_hint': ['ಕನಿಷ್ಠ 4 ಅಕ್ಷರಗಳು', 'At least 4 characters'],
  'password_required': [
    'ದಯವಿಟ್ಟು ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ (ಕನಿಷ್ಠ 4 ಅಕ್ಷರ)',
    'Please enter a password (at least 4 characters)',
  ],
  'confirm_password_label': ['ಪಾಸ್‌ವರ್ಡ್ ದೃಢೀಕರಿಸಿ', 'Confirm Password'],
  'password_mismatch': [
    'ಪಾಸ್‌ವರ್ಡ್‌ಗಳು ಹೊಂದಾಣಿಕೆಯಾಗುತ್ತಿಲ್ಲ',
    'Passwords do not match',
  ],
  'login_button': ['ಲಾಗಿನ್', 'Log In'],
  'invalid_credentials': [
    'ತಪ್ಪು ವಿದ್ಯಾರ್ಥಿ ಐಡಿ ಅಥವಾ ಪಾಸ್‌ವರ್ಡ್.',
    'Incorrect Student ID or password.',
  ],
  'no_account_register': [
    'ಹೊಸ ವಿದ್ಯಾರ್ಥಿಯೇ? ಖಾತೆ ರಚಿಸಿ',
    'New student? Create account',
  ],
  'have_account_login': [
    'ಈಗಾಗಲೇ ಖಾತೆ ಇದೆಯೇ? ಲಾಗಿನ್ ಮಾಡಿ',
    'Already have an account? Log in',
  ],
  'logout': ['ಲಾಗ್ ಔಟ್', 'Log Out'],
  'confirm_logout_title': ['ಲಾಗ್ ಔಟ್ ಮಾಡಬೇಕೇ?', 'Log Out?'],
  'confirm_logout_msg': [
    'ನಿಮ್ಮ ಖಾತೆ, ಅಂಕಗಳು ಮತ್ತು ಕಲಿಕಾ ಪ್ರಗತಿ ಸುರಕ್ಷಿತವಾಗಿ ಉಳಿಯುತ್ತವೆ. ಮತ್ತೊಂದು ಖಾತೆಯಿಂದ ಲಾಗಿನ್ ಮಾಡಲು ನೀವು ಲಾಗ್ ಔಟ್ ಆಗುತ್ತೀರಿ.',
    'Your account, scores, and learning progress will stay saved. You will return to the login screen so you or another student can sign in.',
  ],
  'offline_auth_note': [
    'ಖಾತೆಗಳು ಈ ಸಾಧನದಲ್ಲಿ ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ಉಳಿಯುತ್ತವೆ. ಪಾಸ್‌ವರ್ಡ್‌ಗಳನ್ನು ಸುರಕ್ಷಿತ ಹ್ಯಾಶ್ ರೂಪದಲ್ಲಿ ಮಾತ್ರ ಸಂಗ್ರಹಿಸಲಾಗುತ್ತದೆ.',
    'Accounts are stored offline on this device. Passwords are stored as salted hashes, not plaintext.',
  ],
  'student_setup_title': ['ವಿದ್ಯಾರ್ಥಿ ನೋಂದಣಿ', 'Student Registration'],
  'student_setup_subtitle': [
    'ನಿಮ್ಮ ವೈಯಕ್ತಿಕ ಕಲಿಕಾ ಪ್ರೊಫೈಲ್ ರಚಿಸಿ ಪ್ರಾರಂಭಿಸಿ.',
    'Create your personal learning profile to get started.',
  ],
  'start_learning': ['ಕಲಿಯಲು ಪ್ರಾರಂಭಿಸಿ', 'Start Learning'],
  'my_profile': ['ನನ್ನ ಪ್ರೊಫೈಲ್', 'My Profile'],
  'my_progress': ['ನನ್ನ ಪ್ರಗತಿ', 'My Progress'],
  'edit_profile': ['ಪ್ರೊಫೈಲ್ ಬದಲಿಸಿ', 'Edit Profile'],
  'save': ['ಉಳಿಸಿ', 'Save'],
  'profile_updated': ['ಪ್ರೊಫೈಲ್ ನವೀಕರಿಸಲಾಗಿದೆ!', 'Profile updated!'],
  'setup_required_msg': [
    'ಮುಂದುವರಿಯಲು ನಿಮ್ಮ ವಿದ್ಯಾರ್ಥಿ ಖಾತೆಗೆ ಲಾಗಿನ್ ಮಾಡಿ.',
    'Please log in to your student account to continue.',
  ],
  'go_to_setup': ['ಲಾಗಿನ್ ಪುಟಕ್ಕೆ ಹೋಗಿ', 'Go to Login'],
  'subject_wise_progress': ['ವಿಷಯವಾರು ಪ್ರಗತಿ', 'Subject-wise Progress'],
  'badges_earned_count': ['ಗಳಿಸಿದ ಪದಕಗಳು', 'Badges Earned'],
  'assessments_completed': ['ಪೂರ್ಣಗೊಳಿಸಿದ ಮೌಲ್ಯಮಾಪನಗಳು', 'Assessments Taken'],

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

  // Stage 3 Part 2: Textbook & chapter-wise learning
  'textbooks': ['ಪಠ್ಯಪುಸ್ತಕಗಳು', 'Textbooks'],
  'selected_edition': ['ಆಯ್ಕೆಮಾಡಿದ ಆವೃತ್ತಿ', 'Selected'],
  'other_available_editions': [
    'ಇತರೆ ಲಭ್ಯವಿರುವ ಆವೃತ್ತಿಗಳು',
    'Other available editions',
  ],
  'no_matching_textbooks': [
    'ಈ ತರಗತಿ ಮತ್ತು ಮಾಧ್ಯಮಕ್ಕೆ ಪಠ್ಯಪುಸ್ತಕಗಳು ಲಭ್ಯವಿಲ್ಲ.',
    'No textbooks match this class and medium yet.',
  ],
  'configure_class_medium_hint': [
    'ಪಠ್ಯಪುಸ್ತಕಗಳನ್ನು ನೋಡಲು ತರಗತಿ ಮತ್ತು ಮಾಧ್ಯಮವನ್ನು ಆಯ್ಕೆಮಾಡಿ.',
    'Set your class and textbook medium to view matching textbooks.',
  ],
  'chapters': ['ಅಧ್ಯಾಯಗಳು', 'Chapters'],
  'chapter': ['ಅಧ್ಯಾಯ', 'Chapter'],
  'chapters_count': ['ಅಧ್ಯಾಯಗಳು', 'chapters'],
  'no_chapters_yet': [
    'ಈ ಪಠ್ಯಪುಸ್ತಕದ ಪರಿಶೀಲಿಸಿದ ಅಧ್ಯಾಯ ಪಟ್ಟಿ ಇನ್ನೂ ಲಭ್ಯವಿಲ್ಲ.',
    'A verified chapter list is not available for this textbook yet.',
  ],
  'status_toc_verified': ['ಅಧ್ಯಾಯ ಪಟ್ಟಿ ಪರಿಶೀಲಿತ', 'TOC verified'],
  'status_metadata_verified': ['ವಿವರ ಪರಿಶೀಲಿತ', 'Metadata verified'],
  'status_catalogue_listed': ['ಪಟ್ಟಿಯಲ್ಲಿದೆ', 'Catalogue listed'],
  'content_ready': ['ಕಲಿಯಲು ಸಿದ್ಧ', 'Ready to learn'],
  'content_coming_soon': ['ಶೀಘ್ರದಲ್ಲೇ', 'Coming soon'],
  'content_not_available_title': [
    'ಕಲಿಕಾ ವಿಷಯ ಇನ್ನೂ ಲಭ್ಯವಿಲ್ಲ',
    'Learning content not available yet',
  ],
  'content_not_available_desc': [
    'ಈ ಅಧ್ಯಾಯದ ವಿವರಣೆ ಮತ್ತು ಅಭ್ಯಾಸ ಪ್ರಶ್ನೆಗಳನ್ನು ಇನ್ನೂ ಸೇರಿಸಲಾಗಿಲ್ಲ. ದಯವಿಟ್ಟು ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
    'The explanation and practice questions for this chapter have not been added yet. Please check back later.',
  ],
  'explanation': ['ಸರಳ ವಿವರಣೆ', 'Simple Explanation'],
  'key_concepts': ['ಮುಖ್ಯ ಪರಿಕಲ್ಪನೆಗಳು', 'Key Concepts'],
  'real_life_examples': ['ನಿತ್ಯಜೀವನದ ಉದಾಹರಣೆಗಳು', 'Real-Life Examples'],
  'visual_cards': ['ಚಿತ್ರ ಕಾರ್ಡ್‌ಗಳು', 'Key Visual Cards'],
  'practice_questions': ['ಅಭ್ಯಾಸ ಪ್ರಶ್ನೆಗಳು', 'Practice Questions'],
  'hint': ['ಸುಳಿವು', 'Hint'],
  'show_hint': ['ಸುಳಿವು ನೋಡಿ', 'Show Hint'],
  'hide_hint': ['ಸುಳಿವು ಮರೆಮಾಡಿ', 'Hide Hint'],
  'show_answer': ['ಉತ್ತರ ನೋಡಿ', 'Show Answer'],
  'hide_answer': ['ಉತ್ತರ ಮರೆಮಾಡಿ', 'Hide Answer'],
  'answer': ['ಉತ್ತರ', 'Answer'],
  'chapter_quiz': ['ಅಧ್ಯಾಯ ರಸಪ್ರಶ್ನೆ', 'Chapter Quiz'],
  'chapter_quiz_desc': [
    'ಈ ಅಧ್ಯಾಯದಿಂದ ನಿಮ್ಮ ಕಲಿಕೆಯನ್ನು ಪರೀಕ್ಷಿಸಿ',
    'Check what you learned in this chapter',
  ],
  'start_quiz': ['ರಸಪ್ರಶ್ನೆ ಪ್ರಾರಂಭಿಸಿ', 'Start Quiz'],
  'quiz_explanation': ['ವಿವರಣೆ', 'Why?'],
  'open_textbook_hint': [
    'ಅಧ್ಯಾಯಗಳನ್ನು ನೋಡಲು ಪಠ್ಯಪುಸ್ತಕವನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ',
    'Tap a textbook to view its chapters',
  ],
  'tap_chapter_hint': [
    'ಕಲಿಯಲು ಅಧ್ಯಾಯವನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ',
    'Tap a chapter to open it',
  ],
  'original_content_note': [
    'ಮೂಲ ಶಿಕ್ಷಣ ವಿಷಯ (ಪಠ್ಯಪುಸ್ತಕ ಅಧ್ಯಾಯದ ಆಧಾರದ ಮೇಲೆ)',
    'Original learning content aligned to this chapter',
  ],
  'difficulty': ['ಕಠಿಣತೆಯ ಮಟ್ಟ', 'Difficulty'],
  'diff_all': ['ಎಲ್ಲಾ ಮಟ್ಟಗಳು', 'Mixed'],
  'diff_easy': ['ಸುಲಭ', 'Easy'],
  'diff_medium': ['ಮಧ್ಯಮ', 'Medium'],
  'diff_hard': ['ಕಠಿಣ', 'Hard'],
  'general_maths_label': ['ಸಾಮಾನ್ಯ ಗಣಿತ ಅಭ್ಯಾಸ', 'General Maths Practice'],
  'content_language_label': ['ವಿಷಯದ ಮಾಧ್ಯಮ', 'Content Medium'],
  'qtype_conceptual': ['ಪರಿಕಲ್ಪನೆ', 'Concept'],
  'qtype_application': ['ಅನ್ವಯ', 'Application'],
  'qtype_problem_solving': ['ಸಮಸ್ಯೆ ಪರಿಹಾರ', 'Problem Solving'],
  'qtype_numerical': ['ಸಂಖ್ಯಾತ್ಮಕ', 'Numerical'],
  'no_questions_for_difficulty': [
    'ಈ ಮಟ್ಟಕ್ಕೆ ಪ್ರಶ್ನೆಗಳು ಲಭ್ಯವಿಲ್ಲ. ಮಿಶ್ರ ಪ್ರಶ್ನೆಗಳನ್ನು ತೋರಿಸಲಾಗುತ್ತಿದೆ.',
    'Not enough questions for this level. Showing mixed questions.',
  ],
  // Subject Assessment
  'subject_assessment': ['ವಿಷಯ ಮೌಲ್ಯಮಾಪನ', 'Subject Assessment'],
  'subject_assessment_optional': ['ಐಚ್ಛಿಕ', 'Optional'],
  'subject_assessment_desc': [
    'ಪೂರ್ಣ ವಿಷಯದ ನಿಮ್ಮ ತಿಳುವಳಿಕೆಯನ್ನು ಪರೀಕ್ಷಿಸಿ',
    'Evaluate your understanding across the full subject',
  ],
  'open_assessment': ['ಮೌಲ್ಯಮಾಪನ ತೆರೆಯಿರಿ', 'Open Assessment'],
  'start_assessment': ['ಮೌಲ್ಯಮಾಪನ ಪ್ರಾರಂಭಿಸಿ', 'Start Assessment'],
  'retake_assessment': ['ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ', 'Retake Assessment'],
  'submit_assessment': ['ಸಲ್ಲಿಸಿ', 'Submit Assessment'],
  'view_last_result': ['ಕೊನೆಯ ಫಲಿತಾಂಶ ನೋಡಿ', 'View Last Results'],
  'previous': ['ಹಿಂದಿನದು', 'Previous'],
  'question_overview': ['ಪ್ರಶ್ನೆಗಳ ಪಟ್ಟಿ', 'Question Navigator'],
  'answered': ['ಉತ್ತರಿಸಲಾಗಿದೆ', 'Answered'],
  'unanswered': ['ಉತ್ತರಿಸಲಾಗಿಲ್ಲ', 'Unanswered'],
  'incorrect': ['ತಪ್ಪು', 'Incorrect'],
  'percentage': ['ಶೇಕಡಾವಾರು', 'Percentage'],
  'time_taken': ['ತೆಗೆದುಕೊಂಡ ಸಮಯ', 'Time Taken'],
  'chapters_covered': ['ಅಧ್ಯಾಯಗಳು', 'Chapters Covered'],
  'performance_by_difficulty': [
    'ಕಠಿಣತೆಯ ಮಟ್ಟದ ಪ್ರದರ್ಶನ',
    'Performance by Difficulty',
  ],
  'chapter_wise_performance': [
    'ಅಧ್ಯಾಯವಾರು ಪ್ರದರ್ಶನ',
    'Chapter-wise Performance',
  ],
  'needs_more_practice': [
    'ಹೆಚ್ಚಿನ ಅಭ್ಯಾಸ ಅಗತ್ಯವಿರುವ ಅಧ್ಯಾಯಗಳು',
    'Chapters Needing More Practice',
  ],
  'review_chapter': ['ಅಧ್ಯಾಯ ಪುನರಾವರ್ತನೆ', 'Review Chapter'],
  'answer_review': ['ಉತ್ತರಗಳ ಪರಿಶೀಲನೆ', 'Answer Review'],
  'strong_area': ['ಉತ್ತಮ', 'Strong'],
  'submit_confirm_title': ['ಮೌಲ್ಯಮಾಪನ ಸಲ್ಲಿಸಬೇಕೇ?', 'Submit Assessment?'],
  'submit_confirm_body': [
    'ಕೆಲವು ಪ್ರಶ್ನೆಗಳಿಗೆ ಇನ್ನೂ ಉತ್ತರಿಸಲಾಗಿಲ್ಲ. ಆದರೂ ಸಲ್ಲಿಸಬೇಕೇ?',
    'Some questions are still unanswered. Do you want to submit now?',
  ],
  'optional_note': [
    'ಐಚ್ಛಿಕ: ಅಧ್ಯಾಯ ಕಲಿಕೆ ಮತ್ತು ಅಧ್ಯಾಯ ರಸಪ್ರಶ್ನೆಗಳನ್ನು ಇದನ್ನು ಮಾಡದೆಯೇ ಬಳಸಬಹುದು.',
    'Optional: you can learn chapters and take chapter quizzes without completing this assessment.',
  ],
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
