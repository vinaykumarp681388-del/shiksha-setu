import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Physical Education (Field) —
/// Chapter 9: `Discus Throw`
/// (`do_3132345252106158081669`, `order: 9`, embedded PDF
/// `do_4313537351876558848115569`, pp. 107–112).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10PeCh9En = ChapterLearningContent(
  id: 'c10_en_pe_ch9',
  textbookId: 'do_3132345252106158081669',
  chapterOrder: 9,
  subjectId: 'physical_education',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 9: Discus Throw',
  summaryKn: '',
  summaryEn:
      'Rooted in ancient Greece and noted by the poet Homer (9th century BC), '
      'the discus throw tests strength, rotation balance, and release timing. '
      'In this chapter, you will learn discus weights, circle and sector '
      'measurements, foul rules, star throwers Vikas Gowda, Krishna Poonia, '
      'and Jürgen Schult, and key records.',
  concepts: [
    ChapterConcept(
      emoji: '🥏',
      titleKn: '',
      titleEn: '1. Discus Construction, Circle & Sector (pp. 107–108)',
      detailKn: '',
      detailEn:
          'Made of wood or suitable material with a metal rim (~6 mm wide); '
          'optional metal core.\n'
          '• Weights: Men 2.000 kg | Women & all juniors 1.000 kg.\n'
          '(Note: textbook table prints Youth/Junior men values swapped — '
          'consult World Athletics rules for official age-group weights.)\n\n'
          'Throwing circle & landing sector:\n'
          '• Circle inner diameter: 2.50 m (radius 1.25 m).\n'
          '• Rim: ≥ 6 mm thick, painted white.\n'
          '• Extension lines: ≥ 75 cm long × 5 cm wide on either side.\n'
          '• Sector angle: 34.92° (surface: cinder, mud, or grass).',
    ),
    ChapterConcept(
      emoji: '⚠️',
      titleKn: '',
      titleEn: '2. Competition & Foul Rules (p. 108)',
      detailKn: '',
      detailEn:
          'The athlete starts from a stationary position inside the circle '
          '(touching the inside of the rim is permitted).\n\n'
          'Three main fouls:\n'
          '1. Touching the ground outside the circle or the top of the rim '
          'after starting the throw.\n'
          '2. Discus’s initial landing mark falling on or outside the sector lines.\n'
          '3. Leaving the circle before the discus lands, or failing to exit '
          'behind the extended foul lines.',
    ),
    ChapterConcept(
      emoji: '🇮🇳',
      titleKn: '',
      titleEn: '3. Vikas Gowda & Krishna Poonia (pp. 109–110)',
      detailKn: '',
      detailEn:
          '• Vikas Gowda (Mysuru, KA; 6’9", 110 kg, Mathematics graduate; '
          'coached by John Godina, first teacher father Shive Gowda): 2004 '
          'Olympics 11th; 2010 Asian Games Bronze; 2010 CWG Silver; 2011 '
          'Worlds 7th; best throw 66.28 m (April 2012, Oklahoma; National & '
          'State Record).\n'
          '• Krishna Poonia (b. 1982, Agroha, Hisar, Haryana): 2010 Delhi CWG '
          'Gold (11 Oct 2010 — first Indian athletics CWG gold 52 yrs after '
          'Milkha Singh’s 1958 gold); Doha Asian Games Bronze; National Record '
          'table lists 64.76 m (2012). Awards: Arjuna (2010), Maharana Mewar, '
          'Bhavani Singh, Bheem (Haryana).',
    ),
    ChapterConcept(
      emoji: '🏆',
      titleKn: '',
      titleEn: '4. Jürgen Schult & Discus Throw Records (pp. 110–111)',
      detailKn: '',
      detailEn:
          '• Jürgen Schult (b. 11 May 1960, Amt Neuhaus, Germany): 1986 World '
          'Record 74.08 m (beat Soviet record by 2.22 m); 1988 Seoul Olympic '
          'Gold; 1992 Olympic & 1999 Worlds Silver; German T&F coach (2002).\n\n'
          'Records table (p. 111):\n'
          '• Men: WR Jürgen Schult 74.08 m (1986) | OR Virgilijus Alekna '
          '(Lithuania) 69.89 m (2004) | NR & SR Vikas Gowda 66.28 m (2012).\n'
          '• Women: WR Gabriele Reinsch (E. Germany) 76.80 m (1988) | OR '
          'Martina Hellmann (E. Germany) 72.30 m (1988) | NR Krishna Poonia '
          '64.76 m (2012) | SR S. Chitra 48.80 m (1995).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_pe9_v1',
      symbol: '2 kg / 1 kg',
      sound: 'Discus Weight',
      word: 'Men: 2.000 kg · Women: 1.000 kg',
      wordKn: '',
      wordEn: 'Men: 2.000 kg · Women: 1.000 kg',
      meaning: 'Metal rim ~6 mm wide',
      descriptionKn: '',
      descriptionEn: 'Ancient Greece · Homer (9th c. BC)',
      emoji: '🥏',
    ),
    LearningItem(
      id: 'c10_pe9_v2',
      symbol: '34.92°',
      sound: 'Sector Angle',
      word: 'Circle Diameter: 2.50 m (r=1.25 m)',
      wordKn: '',
      wordEn: 'Circle Diameter: 2.50 m (r=1.25 m)',
      meaning: 'Extension lines: ≥75 cm × 5 cm',
      descriptionKn: '',
      descriptionEn: 'White rim thickness ≥ 6 mm',
      emoji: '📐',
    ),
    LearningItem(
      id: 'c10_pe9_v3',
      symbol: '66.28 m',
      sound: 'Vikas Gowda',
      word: 'Mysuru · NR & State Record (2012)',
      wordKn: '',
      wordEn: 'Mysuru · NR & State Record (2012)',
      meaning: '2010 Asiad B · 2010 CWG S',
      descriptionKn: '',
      descriptionEn: '6’9", 110 kg · Coach: John Godina',
      emoji: '🇮🇳',
    ),
    LearningItem(
      id: 'c10_pe9_v4',
      symbol: '64.76 m',
      sound: 'Krishna Poonia',
      word: '2010 Delhi CWG Gold (11 Oct)',
      wordKn: '',
      wordEn: '2010 Delhi CWG Gold (11 Oct)',
      meaning: 'Arjuna 2010 · 52 yrs after Milkha',
      descriptionKn: '',
      descriptionEn: 'Haryana · Married Virendra Singh',
      emoji: '🥇',
    ),
    LearningItem(
      id: 'c10_pe9_v5',
      symbol: '74.08 m',
      sound: 'Jürgen Schult',
      word: 'Men’s WR (1986) · 1988 Gold',
      wordKn: '',
      wordEn: 'Men’s WR (1986) · 1988 Gold',
      meaning: 'Women WR: Reinsch 76.80 m (1988)',
      descriptionKn: '',
      descriptionEn: 'OR Men: Alekna 69.89 m (2004)',
      emoji: '🏆',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '📐',
      titleKn: '',
      titleEn: 'Example 1: Geometry of a Safe Throwing Sector',
      bodyKn: '',
      bodyEn:
          'A valid discus throw must land strictly inside the 34.92° sector '
          'extending forward from the 2.50 m circle (radius 1.25 m). Touching '
          'the sector line itself marks a foul.',
    ),
    ChapterExample(
      emoji: '🚪',
      titleKn: '',
      titleEn: 'Example 2: Exiting Properly After the Release',
      bodyKn: '',
      bodyEn:
          'Even after a massive throw lands cleanly inside the sector, the '
          'athlete must wait until the discus hits the ground and exit from '
          'BEHIND the 75 cm white extension lines — otherwise the throw is '
          'ruled a foul.',
    ),
    ChapterExample(
      emoji: '🥇',
      titleKn: '',
      titleEn: 'Example 3: Krishna Poonia Ends a 52-Year CWG Wait',
      bodyKn: '',
      bodyEn:
          'On 11 October 2010 in New Delhi, Krishna Poonia won India’s '
          'Commonwealth Games athletics gold — the first since Milkha Singh’s '
          'historic 1958 CWG gold medal 52 years earlier.',
    ),
    ChapterExample(
      emoji: '📏',
      titleKn: '',
      titleEn: 'Example 4: Consistency Over Decades',
      bodyKn: '',
      bodyEn:
          'Germany’s Jürgen Schult set the men’s world record of 74.08 m in '
          '1986 (breaking the previous mark by 2.22 m), captured 1988 Olympic '
          'gold, and still stood on podiums over a decade later (1999 Worlds '
          'silver).',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] State the inner diameter of the discus throwing circle, the sector angle, and the extension line dimensions.',
      hintKn: '',
      hintEn: '2.50 m, 34.92°, ≥75 cm × 5 cm.',
      answerKn: '',
      answerEn:
          'Diameter: 2.50 m | Sector angle: 34.92° | Extension lines: ≥75 cm '
          'long × 5 cm wide.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What are the standard discus weights for Men and for Women/all Juniors?',
      hintKn: '',
      hintEn: '2.000 kg and 1.000 kg.',
      answerKn: '',
      answerEn: 'Men: 2.000 kg | Women & all juniors: 1.000 kg.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] State all three foul-causing rule violations listed on p. 108.',
      hintKn: '',
      hintEn: 'Outside circle/top rim, sector line landing, early/front exit.',
      answerKn: '',
      answerEn:
          '1. Touching ground outside the circle or top of the rim after '
          'starting. 2. Discus’s first mark lands on or outside the sector '
          'lines. 3. Exiting before the discus lands or not exiting behind the '
          'extended foul lines.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Give the key details of Karnataka’s Vikas Gowda (home city, coaches, 2010–2012 achievements, and record throw).',
      hintKn: '',
      hintEn: 'Mysuru; Shive Gowda & John Godina; 66.28 m (April 2012).',
      answerKn: '',
      answerEn:
          'From Mysuru (6’9", 110 kg, Maths graduate); first coached by father '
          'Shive Gowda, then John Godina. Won 2010 Asiad Bronze, 2010 CWG '
          'Silver, 2011 Worlds 7th; NR/SR throw of 66.28 m (April 2012, '
          'Oklahoma).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Write a short note on Krishna Poonia’s birthplace, 2010 CWG milestone, and awards.',
      hintKn: '',
      hintEn: 'Agroha, Hisar (1982); 11 Oct 2010 gold; Arjuna/Bheem/Maharana Mewar.',
      answerKn: '',
      answerEn:
          'Born 1982 in Agroha, Hisar, Haryana. Won 2010 Delhi CWG Gold (11 Oct '
          '2010 — 52 yrs after Milkha Singh’s 1958 CWG gold). Awards: Arjuna '
          '(2010), Maharana Mewar, Bhavani Singh, and Bheem Award (Haryana).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Where was Jürgen Schult born, what distance did he throw for the 1986 World Record, and what Olympic medals did he win?',
      hintKn: '',
      hintEn: 'Amt Neuhaus, Germany; 74.08 m; 1988 Gold, 1992 Silver.',
      answerKn: '',
      answerEn:
          'Born 11 May 1960, Amt Neuhaus, Germany. Set 1986 World Record of '
          '74.08 m. Won 1988 Seoul Olympic Gold and 1992 Olympic Silver (plus '
          '1999 Worlds Silver).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Recall the Men’s and Women’s World, Olympic, National, and Karnataka State discus throw records from p. 111.',
      hintKn: '',
      hintEn: '74.08/69.89/66.28; 76.80/72.30/64.76/48.80.',
      answerKn: '',
      answerEn:
          'Men: WR Jürgen Schult 74.08 m (1986), OR Virgilijus Alekna 69.89 m '
          '(2004), NR & SR Vikas Gowda 66.28 m (2012).\n'
          'Women: WR Gabriele Reinsch 76.80 m (1988), OR Martina Hellmann '
          '72.30 m (1988), NR Krishna Poonia 64.76 m (2012), SR S. Chitra '
          '48.80 m (1995).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Explain the historical origin of discus throw and describe all construction details of the discus and throwing circle.',
      hintKn: '',
      hintEn: 'Homer (9th c. BC), wood + 6 mm metal rim, 2.50 m circle, 6 mm white rim.',
      answerKn: '',
      answerEn:
          'Origins: ancient Greece, mentioned by poet Homer (9th century BC).\n'
          'Discus: wood/suitable material with ~6 mm metal rim and optional '
          'metal core (Men 2 kg; Women/Juniors 1 kg).\n'
          'Circle: inner diameter 2.50 m (radius 1.25 m), white rim ≥ 6 mm '
          'thick, extension lines ≥ 75 cm × 5 cm.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10pe9_q1',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'What is the inner diameter of the standard discus throwing circle?',
      bigDisplay: 'Field Specs',
      options: ['1.25 m', '2.135 m', '2.50 m', '3.49 m'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'The throwing circle has an inner diameter of 2.50 m (radius 1.25 m).',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q2',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'What is the standard weight of a Men’s discus?',
      bigDisplay: 'Equipment',
      options: ['1.000 kg', '1.500 kg', '1.750 kg', '2.000 kg'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Men throw a 2.000 kg discus; women and all juniors throw 1.000 kg.',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q3',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'Which Mysuru athlete holds India’s Men’s Discus Throw National Record (66.28 m, 2012)?',
      bigDisplay: 'Karnataka Pride',
      options: [
        'Vikas Gowda',
        'Sheethal Kumar',
        'Gautham G.',
        'Siri Chand Ram',
      ],
      answerIndex: 0,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Vikas Gowda threw 66.28 m in April 2012 (Oklahoma).',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q4',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'Which ancient Greek poet referenced the discus throw in the 9th century BC?',
      bigDisplay: 'Origin',
      options: ['Socrates', 'Homer', 'Plato', 'Aristotle'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Discus throw dates back to ancient Greece and the poet Homer (9th c. BC).',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10pe9_q5',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'What is the official angle of the discus landing sector?',
      bigDisplay: 'Sector Geometry',
      options: ['29.00°', '34.92°', '45.00°', '60.00°'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'The discus landing sector angle is exactly 34.92°.',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q6',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'How long and wide are the white extension lines on either side of the discus throwing circle?',
      bigDisplay: 'Circle Markings',
      options: [
        '≥ 50 cm × 3 cm',
        '≥ 75 cm × 5 cm',
        '≥ 100 cm × 10 cm',
        '≥ 25 cm × 2 cm',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Extension lines measure at least 75 cm long by 5 cm wide.',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q7',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'Which athlete ended India’s 52-year wait for Commonwealth Games athletics gold on 11 October 2010?',
      bigDisplay: 'Delhi CWG 2010',
      options: [
        'P.T. Usha',
        'S. Chitra',
        'Krishna Poonia',
        'Priyanka G.S.',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Krishna Poonia won gold at the 2010 Delhi CWG, 52 years after Milkha Singh (1958).',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q8',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'What is Jürgen Schult’s Men’s World Record distance set in 1986?',
      bigDisplay: 'Germany',
      options: ['66.28 m', '69.89 m', '74.08 m', '76.80 m'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Jürgen Schult threw 74.08 m in 1986 (breaking the previous record by 2.22 m).',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10pe9_q9',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'Who holds the Women’s Discus Throw World Record (76.80 m, 1988) and Olympic Record (72.30 m, 1988) respectively?',
      bigDisplay: 'East Germany',
      options: [
        'Gabriele Reinsch & Martina Hellmann',
        'Martina Hellmann & Krishna Poonia',
        'Yuliya Pechonkina & Gabriele Reinsch',
        'S. Chitra & Niveditha Sawanth',
      ],
      answerIndex: 0,
      optionFontSize: 12.0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'WR: Gabriele Reinsch 76.80 m (1988); OR: Martina Hellmann 72.30 m (1988).',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q10',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'Who holds the Men’s Olympic Record in Discus Throw (69.89 m, 2004)?',
      bigDisplay: 'Lithuania',
      options: [
        'Jürgen Schult',
        'Virgilijus Alekna',
        'Vikas Gowda',
        'John Godina',
      ],
      answerIndex: 1,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Virgilijus Alekna of Lithuania set the 69.89 m Olympic record in 2004.',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q11',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'What minimum thickness must the discus circle’s white-painted rim and metal discus edge have?',
      bigDisplay: 'Construction Spec',
      options: ['~2 mm', '~6 mm', '~12 mm', '~25 mm'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Both the metal rim around the discus and the circle rim are ≥ 6 mm.',
    ),
    CurriculumQuestion(
      id: 'c10pe9_q12',
      lessonId: 'c10_en_pe_ch9',
      promptKn: '',
      promptEn: 'Which athlete holds the Karnataka Women’s State Record of 48.80 m (1995) listed on p. 111?',
      bigDisplay: 'State Record',
      options: [
        'S. Chitra',
        'Priyanka G.S.',
        'Niveditha Sawanth',
        'Krishna Poonia',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'S. Chitra holds the Karnataka State Record of 48.80 m (1995).',
    ),
  ],
);
