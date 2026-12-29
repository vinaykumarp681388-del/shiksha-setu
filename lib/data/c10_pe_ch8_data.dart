import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Physical Education (Track) —
/// Chapter 8: `Race Walking`
/// (`do_3132345252106158081669`, `order: 8`, embedded PDF
/// `do_4313537351576174592113677`, pp. 102–106).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10PeCh8En = ChapterLearningContent(
  id: 'c10_en_pe_ch8',
  textbookId: 'do_3132345252106158081669',
  chapterOrder: 8,
  subjectId: 'physical_education',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 8: Race Walking',
  summaryKn: '',
  summaryEn:
      'Race walking is an Olympic endurance event where athletes must keep '
      'continuous contact with the ground and straighten their supporting leg. '
      'In this chapter, you will learn its history, fundamental rules, '
      'disqualifying fouls, race distances, start/safety arrangements, and '
      'star athletes including Siri Chand Ram, Gurmeet Singh, Jared Tallent, '
      'and Jane Saville.',
  concepts: [
    ChapterConcept(
      emoji: '📜',
      titleKn: '',
      titleEn: '1. History & Olympic Milestones (p. 102)',
      detailKn: '',
      detailEn:
          'Started in England roughly 400 years ago.\n'
          '• 1904 Olympics: 880 yards (inside Decathlon).\n'
          '• 1906: unofficial 3,000 m race walk.\n'
          '• 1908 Olympics: official 1,500 m & 3,000 m.\n'
          '• 1932: finalised as 50 km & 20 km for men.\n'
          '• 1992: 10 km introduced for women.\n'
          '• 2000: changed to 20 km for women.\n'
          '• Note: Bengaluru has also hosted an international walking race.',
    ),
    ChapterConcept(
      emoji: '⚖️',
      titleKn: '',
      titleEn: '2. Fundamental Rules & Disqualifying Fouls (pp. 102–103)',
      detailKn: '',
      detailEn:
          'Three fundamental rules:\n'
          '1. Rear toe must NOT leave the ground before the front heel touches '
          'the ground (continuous contact).\n'
          '2. Supporting/front leg must be straight from ground contact until '
          'the body passes directly over it; body remains erect.\n'
          '3. Walking style/technique must not change.\n\n'
          'Disqualifying fouls:\n'
          '• Changing walking style/technique.\n'
          '• Loss of contact ("floating"/running) or bent supporting leg — '
          '3 warnings from 3 different judges = Disqualification.\n'
          '• Blocking or elbowing another competitor.',
    ),
    ChapterConcept(
      emoji: '🏁',
      titleKn: '',
      titleEn: '3. Race Distances, Start & Safety (p. 103)',
      detailKn: '',
      detailEn:
          '• Age-group distances (Below 18 yrs & Below 16 yrs): Men/Boys 5 km; '
          'Women/Girls 3 km. Conducted on track and road.\n'
          '• Start: bunch start behind the starting line; gun fired after '
          '"on your marks".\n'
          '• Safety & medical care: medical facilities on site, plus adequate '
          'water and light food at start and finish.',
    ),
    ChapterConcept(
      emoji: '🌟',
      titleKn: '',
      titleEn: '4. National & International Race Walkers (pp. 104–105)',
      detailKn: '',
      detailEn:
          '• Siri Chand Ram (India, b. 26 Jan 1958): 1982 New Delhi Asian '
          'Games 20 km Gold; 1984 LA Olympics. Awards: Arjuna & Padma Shri.\n'
          '• Gurmeet Singh (India): National Record holder; 6th at 18th Dublin '
          'Intl Grand Prix (2011) in 1:22:07 (passing 2012 London Olympics "A" '
          'mark of 1:22:30). Uses Yogasana in training.\n'
          '• Jared Tallent (b. 17 Oct 1984, Ballarat, Australia): 2008 Beijing '
          'Olympics — 20 km Bronze & 50 km Silver (1st Australian since 1972 '
          'with 2 athletics medals at one Games); 2010 Delhi CWG Gold.\n'
          '• Jane Saville (Australia): 2004 Athens Olympic Bronze & World #1 '
          '(IAAF 2004); 2002 Manchester CWG 20 km Gold; DQ’d at 2000 Sydney '
          'Olympics just 150 m from the finish.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_pe8_v1',
      symbol: '3 Judges',
      sound: 'DQ Rule',
      word: '3 Warnings = Disqualification',
      wordKn: '',
      wordEn: '3 Warnings = Disqualification',
      meaning: 'No loss of contact · Straight knee',
      descriptionKn: '',
      descriptionEn: 'Front heel lands before rear toe lifts',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_pe8_v2',
      symbol: '5 km / 3 km',
      sound: 'U-16 & U-18',
      word: 'Youth Race Walk Distances',
      wordKn: '',
      wordEn: 'Youth Race Walk Distances',
      meaning: 'Boys 5 km · Girls 3 km',
      descriptionKn: '',
      descriptionEn: 'Senior men: 20/50 km · Women: 20 km',
      emoji: '🏁',
    ),
    LearningItem(
      id: 'c10_pe8_v3',
      symbol: '1982 Gold',
      sound: 'Siri Chand Ram',
      word: 'New Delhi Asian Games 20 km',
      wordKn: '',
      wordEn: 'New Delhi Asian Games 20 km',
      meaning: 'Arjuna & Padma Shri Awardee',
      descriptionKn: '',
      descriptionEn: '1984 Los Angeles Olympian',
      emoji: '🇮🇳',
    ),
    LearningItem(
      id: 'c10_pe8_v4',
      symbol: '1:22:07',
      sound: 'Gurmeet Singh',
      word: 'Dublin Grand Prix (2011)',
      wordKn: '',
      wordEn: 'Dublin Grand Prix (2011)',
      meaning: 'Beat 2012 "A" mark (1:22:30)',
      descriptionKn: '',
      descriptionEn: 'Uses Yogasana in training',
      emoji: '⏱️',
    ),
    LearningItem(
      id: 'c10_pe8_v5',
      symbol: 'Tallent / Saville',
      sound: 'Australia',
      word: '2008 2× Medals · 2004 Bronze',
      wordKn: '',
      wordEn: '2008 2× Medals · 2004 Bronze',
      meaning: 'Tallent: 20 km B & 50 km S (2008)',
      descriptionKn: '',
      descriptionEn: 'Saville: DQ’d 150 m out in 2000',
      emoji: '🇦🇺',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🚶',
      titleKn: '',
      titleEn: 'Example 1: Walking vs. Running — The Contact Rule',
      bodyKn: '',
      bodyEn:
          'Unlike running (where both feet leave the ground briefly), race '
          'walking requires the rear toe to stay on the ground until the front '
          'heel contacts, keeping the supporting leg straight until the body '
          'passes over it.',
    ),
    ChapterExample(
      emoji: '😢',
      titleKn: '',
      titleEn: 'Example 2: Jane Saville’s Heartbreak & Comeback (2000–2004)',
      bodyKn: '',
      bodyEn:
          'At the 2000 Sydney Olympics, Jane Saville was disqualified for '
          'lifting both feet just 150 m from the finish before ~80,000 home '
          'fans. She bounced back to win 2002 CWG Gold and 2004 Athens Olympic '
          'Bronze.',
    ),
    ChapterExample(
      emoji: '🧘',
      titleKn: '',
      titleEn: 'Example 3: Yogasana Supporting Endurance Training',
      bodyKn: '',
      bodyEn:
          'India’s national record holder Gurmeet Singh integrates Yogasana '
          'into training for flexibility, breath control, and posture — helping '
          'him clock 1:22:07 to qualify for the 2012 London Olympics.',
    ),
    ChapterExample(
      emoji: '🌅',
      titleKn: '',
      titleEn: 'Example 4: Daily 20-Minute Walk Habit',
      bodyKn: '',
      bodyEn:
          'Chapter 8’s activity encourages students and parents to walk at '
          'least 20 minutes daily — building stamina, heart health, and steady '
          'posture safely.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Where did race walking originate, and which distances were finalised for men in 1932 and women in 2000?',
      hintKn: '',
      hintEn: 'England (~400 yrs ago); Men 50/20 km, Women 20 km.',
      answerKn: '',
      answerEn:
          'England (~400 years ago). Men (1932): 50 km & 20 km. Women (2000): '
          '20 km (previously 10 km in 1992).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What race-walk distances apply to Under-16 and Under-18 Boys and Girls?',
      hintKn: '',
      hintEn: '5 km and 3 km.',
      answerKn: '',
      answerEn: 'Boys/Men: 5 km | Girls/Women: 3 km (held on track and road).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] State the three fundamental rules of race walking.',
      hintKn: '',
      hintEn: 'Continuous contact, straight supporting leg, unchanged style.',
      answerKn: '',
      answerEn:
          '1. Rear toe must not leave the ground before the front heel touches.\n'
          '2. Front/supporting leg must stay straight from contact until the '
          'body passes directly over it (erect posture).\n'
          '3. Walking style/technique must not change.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How many warnings from how many different judges cause disqualification for loss of contact or bent knee?',
      hintKn: '',
      hintEn: '3 warnings from 3 different judges.',
      answerKn: '',
      answerEn: '3 warnings from 3 different judges result in disqualification.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Describe how a race walking event starts and what safety/medical arrangements are needed.',
      hintKn: '',
      hintEn: 'Bunch start + gun; medical care, water & light food.',
      answerKn: '',
      answerEn:
          'Start: bunch start behind the starting line; gun fired after "on '
          'your marks".\n'
          'Safety: medical facilities plus adequate water and light food at '
          'both start and finish.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Match each athlete with their key milestone: Siri Chand Ram, Gurmeet Singh, Jared Tallent, Jane Saville.',
      hintKn: '',
      hintEn: '1982 Gold/Arjuna, London 2012 A-mark, 2008 2× medals, 2004 Bronze.',
      answerKn: '',
      answerEn:
          'Siri Chand Ram → 1982 Asiad 20 km Gold & Arjuna/Padma Shri | Gurmeet '
          'Singh → 1:22:07 London 2012 qualifier | Jared Tallent → 2008 Olympic '
          '2× medalist | Jane Saville → 2004 Olympic Bronze & World #1.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Write a short note on Jared Tallent’s date/place of birth and major medals (2008–2011).',
      hintKn: '',
      hintEn: '17 Oct 1984, Ballarat; 2008 Beijing (20 km B, 50 km S), 2010 Delhi CWG Gold.',
      answerKn: '',
      answerEn:
          'Born 17 October 1984 in Ballarat, Australia. Won 20 km Bronze and '
          '50 km Silver at 2008 Beijing Olympics (1st Australian since 1972 '
          'with 2 athletics medals at one Games); 2010 World Cup Chihuahua '
          'Bronze; 2010 Delhi CWG Gold; 2011 Australian 20 km Gold.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Summarize Jane Saville’s career turnaround from the 2000 Sydney Olympics to the 2004 Athens Olympics.',
      hintKn: '',
      hintEn: 'DQ’d 150 m out in 2000 → 2002 CWG Gold → 2004 Athens Bronze & IAAF #1.',
      answerKn: '',
      answerEn:
          'In 2000 Sydney, Saville was disqualified for lifting just 150 m from '
          'the finish in front of ~80,000 home fans. She recovered to win 2002 '
          'Manchester CWG 20 km Gold, broke her own Australian record (2004 '
          'World Cup), won 2004 Athens Olympic Bronze, and topped the IAAF '
          '2004 marathon-walker ranking.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10pe8_q1',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'In which country did competitive race walking originate roughly 400 years ago?',
      bigDisplay: 'History',
      options: ['France', 'England', 'Greece', 'Australia'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Race walking started in England about 400 years ago.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q2',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'How many warnings from different judges lead to disqualification for loss of contact or a bent supporting leg?',
      bigDisplay: 'DQ Rule',
      options: ['1 warning', '2 warnings', '3 warnings', '5 warnings'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Three warnings from 3 different judges result in disqualification.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q3',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'Which Indian race walker won 20 km Gold at the 1982 New Delhi Asian Games?',
      bigDisplay: 'Arjuna & Padma Shri',
      options: [
        'Gurmeet Singh',
        'Siri Chand Ram',
        'Vikas Gowda',
        'P.T. Vasudas',
      ],
      answerIndex: 1,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Siri Chand Ram won 20 km gold at the 1982 New Delhi Asian Games.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q4',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'What race-walking distance is set for Under-16 and Under-18 Girls?',
      bigDisplay: 'Track & Road',
      options: ['1.5 km', '3 km', '5 km', '20 km'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Girls/Women U-16 & U-18 walk 3 km; Boys/Men walk 5 km.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10pe8_q5',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'In which year was the Women’s Olympic race walk distance changed from 10 km to 20 km?',
      bigDisplay: 'Olympic History',
      options: ['1932', '1984', '1992', '2000'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '10 km began in 1992; it changed to 20 km in 2000.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q6',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'Which time did Gurmeet Singh clock at the 2011 Dublin Grand Prix to beat the 2012 London Olympics "A" mark (1:22:30)?',
      bigDisplay: 'National Record',
      options: ['1:20:00', '1:22:07', '1:24:15', '1:30:00'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Gurmeet Singh finished 6th in 1:22:07, qualifying for London 2012.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q7',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'Which two Olympic medals did Australia’s Jared Tallent win at the 2008 Beijing Games?',
      bigDisplay: 'Ballarat, Australia',
      options: [
        '20 km Gold & 50 km Gold',
        '20 km Bronze & 50 km Silver',
        '10 km Silver & 20 km Bronze',
        '50 km Gold & 20 km Bronze',
      ],
      answerIndex: 1,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Jared Tallent won 20 km Bronze and 50 km Silver at Beijing 2008.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q8',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'Which type of start is used in race walking behind the starting line?',
      bigDisplay: 'Race Procedure',
      options: [
        'Bunch start',
        'Flying start',
        'Block sprint start',
        'Relay baton start',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Competitors take a bunch start behind the starting line; the gun sounds after "on your marks".',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10pe8_q9',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'How far from the finish line was Jane Saville disqualified at the 2000 Sydney Olympics?',
      bigDisplay: 'Sydney 2000',
      options: ['50 m', '150 m', '400 m', '1 km'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Saville was DQ’d 150 m from the finish before ~80,000 home fans.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q10',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'Which Indian city is noted in the Chapter 8 "You should know" box for hosting an international walking race?',
      bigDisplay: 'Garden City',
      options: ['New Delhi', 'Mumbai', 'Bengaluru', 'Chennai'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Bengaluru ("garden city") hosted an international walking race.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q11',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'Which traditional Indian practice does Gurmeet Singh incorporate into his race-walking training?',
      bigDisplay: 'Training Secret',
      options: ['Archery', 'Yogasana', 'Swimming', 'Weightlifting'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Gurmeet Singh uses Yogasana in his training.',
    ),
    CurriculumQuestion(
      id: 'c10pe8_q12',
      lessonId: 'c10_en_pe_ch8',
      promptKn: '',
      promptEn: 'In which year were the Men’s 50 km and 20 km Olympic race-walk events finalised?',
      bigDisplay: '1908 → 1932',
      options: ['1904', '1908', '1932', '1982'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'They were finalised as 50 km and 20 km in 1932.',
    ),
  ],
);
