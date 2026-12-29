import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Printed Chapter 13:
/// `Statistics` (`ktbs_c10_en_maths_p2_2026_27`, `order: 6`,
/// DIKSHA `do_31467347921544806411280`, QR `1062CH14`).
/// Note: PDF p. 1 prints `171` (legacy carryover); pp. 2–31 print `60–89`.
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh13En = ChapterLearningContent(
  id: 'c10_en_maths_p2_2627_ch13',
  textbookId: 'ktbs_c10_en_maths_p2_2026_27',
  chapterOrder: 6,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 13: Statistics',
  summaryKn: '',
  summaryEn:
      'Statistics turns large grouped tables into clear summary measures. In '
      'this chapter, you will learn three methods to find the Mean of grouped '
      'data (Direct, Assumed Mean, and Step-Deviation), how to calculate the '
      'Mode and Median of continuous classes, cumulative frequency tables, and '
      'the empirical relationship linking all three measures.',
  concepts: [
    ChapterConcept(
      emoji: '📊',
      titleKn: '',
      titleEn: '1. Class Mark & Three Mean Methods (Sec. 13.2, pp. 60–68)',
      detailKn: '',
      detailEn:
          'Representative midpoint of each class interval:\n'
          '• Class mark xᵢ = (Upper class limit + Lower class limit) / 2\n\n'
          'Three equivalent methods for Mean (x̄):\n'
          '1. Direct Method:  x̄ = Σ(fᵢxᵢ) / Σfᵢ  (best for small numbers)\n'
          '2. Assumed Mean Method:  x̄ = a + (Σfᵢdᵢ / Σfᵢ),  where dᵢ = xᵢ − a\n'
          '3. Step-Deviation Method:  x̄ = a + (Σfᵢuᵢ / Σfᵢ) × h,  where uᵢ = (xᵢ − a) / h\n'
          '   (best when xᵢ and fᵢ are large and classes share a common factor h!)',
    ),
    ChapterConcept(
      emoji: '🏆',
      titleKn: '',
      titleEn: '2. Mode of Grouped Data (Sec. 13.3, pp. 71–74)',
      detailKn: '',
      detailEn:
          'The MODAL CLASS is the class interval with the highest frequency.\n\n'
          'Formula:\n'
          '• Mode = l + ((f₁ − f₀) / (2f₁ − f₀ − f₂)) × h\n'
          '  where:\n'
          '  – l = lower limit of the modal class\n'
          '  – h = class size (assuming uniform width)\n'
          '  – f₁ = frequency of the modal class\n'
          '  – f₀ = frequency of the class PRECEDING the modal class\n'
          '  – f₂ = frequency of the class SUCCEEDING the modal class',
    ),
    ChapterConcept(
      emoji: '📍',
      titleKn: '',
      titleEn: '3. Median & Cumulative Frequency (Sec. 13.4, pp. 76–85)',
      detailKn: '',
      detailEn:
          'Cumulative frequency (cf) sums frequencies step by step ("less than" '
          'or "more than" type). Total observations n = Σfᵢ.\n'
          'The MEDIAN CLASS is the first class whose cumulative frequency is '
          'greater than or equal to n / 2.\n\n'
          'Formula:\n'
          '• Median = l + ((n/2 − cf) / f) × h\n'
          '  where:\n'
          '  – l = lower limit of the median class\n'
          '  – n = total number of observations\n'
          '  – cf = cumulative frequency of the class PRECEDING the median class\n'
          '  – f = frequency of the median class\n'
          '  – h = class size',
    ),
    ChapterConcept(
      emoji: '⚖️',
      titleKn: '',
      titleEn: '4. Empirical Relation & Continuous Intervals (pp. 85, 89)',
      detailKn: '',
      detailEn:
          '• Empirical relationship connecting the three measures:\n'
          '  3 Median = Mode + 2 Mean\n'
          '  (Lets you estimate any one measure when the other two are known!)\n\n'
          '• Important reader note (p. 89): Before applying the Mode or Median '
          'formulae, make sure class intervals are CONTINUOUS (exclusive). For '
          'discontinuous intervals like 118–126, 127–135 (gap = 1), subtract 0.5 '
          'from every lower limit and add 0.5 to every upper limit → 117.5–126.5, '
          '126.5–135.5.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m13_v1',
      symbol: 'xᵢ',
      sound: 'Class Mark',
      word: '(Upper + Lower) / 2',
      wordKn: '',
      wordEn: '(Upper + Lower) / 2',
      meaning: 'Midpoint representing a class interval',
      descriptionKn: '',
      descriptionEn: 'For 10–25, xᵢ = 17.5',
      emoji: '🎯',
    ),
    LearningItem(
      id: 'c10_m13_v2',
      symbol: 'x̄ (Mean)',
      sound: '3 Methods',
      word: 'Direct · Assumed · Step-dev',
      wordKn: '',
      wordEn: 'Direct · Assumed · Step-dev',
      meaning: 'All 3 yield the exact same mean',
      descriptionKn: '',
      descriptionEn: 'Step-dev: a + (Σfᵢuᵢ/Σfᵢ)×h',
      emoji: '📊',
    ),
    LearningItem(
      id: 'c10_m13_v3',
      symbol: 'Mode',
      sound: 'Peak Class',
      word: 'l + [(f₁−f₀)/(2f₁−f₀−f₂)]×h',
      wordKn: '',
      wordEn: 'l + [(f₁−f₀)/(2f₁−f₀−f₂)]×h',
      meaning: 'f₁ = highest frequency class',
      descriptionKn: '',
      descriptionEn: 'Check continuous limits first!',
      emoji: '🏆',
    ),
    LearningItem(
      id: 'c10_m13_v4',
      symbol: 'Median',
      sound: 'Middle (n/2)',
      word: 'l + [(n/2 − cf)/f] × h',
      wordKn: '',
      wordEn: 'l + [(n/2 − cf)/f] × h',
      meaning: 'cf is from the PRECEDING class',
      descriptionKn: '',
      descriptionEn: 'Find class where cf ≥ n/2',
      emoji: '📍',
    ),
    LearningItem(
      id: 'c10_m13_v5',
      symbol: '3Md=Mo+2M',
      sound: 'Empirical Rule',
      word: '3 Median = Mode + 2 Mean',
      wordKn: '',
      wordEn: '3 Median = Mode + 2 Mean',
      meaning: 'Links all 3 central tendencies',
      descriptionKn: '',
      descriptionEn: 'If Mean=20, Mode=26 → Median=22',
      emoji: '⚖️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🌿',
      titleKn: '',
      titleEn: 'Example 1: Mean by Direct Method (Ex. 13.1 Q1)',
      bodyKn: '',
      bodyEn:
          'Plants per house: 0–2(1), 2–4(2), 4–6(1), 6–8(5), 8–10(6), 10–12(2), '
          '12–14(3). Total houses Σfᵢ = 20.\n'
          'Class marks xᵢ = 1, 3, 5, 7, 9, 11, 13.\n'
          'Σfᵢxᵢ = 1 + 6 + 5 + 35 + 54 + 22 + 39 = 162.\n'
          'Mean x̄ = 162 / 20 = 8.1 plants per house.',
    ),
    ChapterExample(
      emoji: '🏠',
      titleKn: '',
      titleEn: 'Example 2: Mode of Family Sizes (Ex. 5, pp. 72–73)',
      bodyKn: '',
      bodyEn:
          'Modal class is 3–5 with highest frequency f₁ = 8 (f₀ = 7, f₂ = 2, l = 3, h = 2).\n'
          'Mode = 3 + ((8 − 7) / (2×8 − 7 − 2)) × 2\n'
          '     = 3 + (1/7) × 2 = 3 + 0.286 = 3.286.',
    ),
    ChapterExample(
      emoji: '📏',
      titleKn: '',
      titleEn: 'Example 3: Median Height of 51 Girls (Ex. 7, pp. 82–83)',
      bodyKn: '',
      bodyEn:
          'n = 51 ⇒ n/2 = 25.5. Cumulative frequencies show 145–150 is the median '
          'class (l = 145, cf = 11, f = 18, h = 5).\n'
          'Median = 145 + ((25.5 − 11) / 18) × 5 = 145 + (72.5 / 18) ≈ 149.03 cm.',
    ),
    ChapterExample(
      emoji: '🧩',
      titleKn: '',
      titleEn: 'Example 4: Finding Missing Frequencies x and y (Ex. 8, pp. 83–84)',
      bodyKn: '',
      bodyEn:
          'Total n = 100 gives 76 + x + y = 100 ⇒ x + y = 24.\n'
          'Median = 525 lies in class 500–600 (l = 500, cf = 36 + x, f = 20, h = 100).\n'
          '525 = 500 + ((50 − 36 − x) / 20) × 100 ⇒ 25 = 5(14 − x) ⇒ 14 − x = 5.\n'
          'Therefore x = 9 and y = 24 − 9 = 15.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Find the class mark of the interval 10–25 and state the empirical relation between Mean, Median, and Mode.',
      hintKn: '',
      hintEn: 'Average the two limits; recall 3 Median = ...',
      answerKn: '',
      answerEn:
          'Class mark = (10 + 25) / 2 = 17.5.\n'
          'Empirical relation: 3 Median = Mode + 2 Mean.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] If the Mean of a dataset is 20 and its Mode is 26, find the Median using the empirical formula.',
      hintKn: '',
      hintEn: 'Substitute into 3 Median = Mode + 2 Mean.',
      answerKn: '',
      answerEn: '3 Median = 26 + 2(20) = 66 ⇒ Median = 66 / 3 = 22.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Convert the discontinuous class intervals 118–126, 127–135, 136–144 into continuous exclusive intervals before finding the median (Ex. 13.3 Q4).',
      hintKn: '',
      hintEn: 'Gap between 126 and 127 is 1; split gap evenly (0.5).',
      answerKn: '',
      answerEn: '117.5–126.5,  126.5–135.5,  135.5–144.5.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Explain when the Step-Deviation method is preferred over the Direct method for finding Mean.',
      hintKn: '',
      hintEn: 'Think about large numbers and common class-size factors.',
      answerKn: '',
      answerEn:
          'When class marks (xᵢ) and frequencies (fᵢ) are large numbers and the '
          'deviations (xᵢ − a) share a common factor h, scaling by uᵢ = (xᵢ − a)/h '
          'keeps arithmetic small and reduces calculation errors.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] If the Median of a grouped distribution is 15 and the Mean is 12, estimate the Mode.',
      hintKn: '',
      hintEn: 'Rearrange: Mode = 3 Median − 2 Mean.',
      answerKn: '',
      answerEn: 'Mode = 3(15) − 2(12) = 45 − 24 = 21.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] In Ex. 1 (p. 65), marks of 30 students gave grouped mean 62 and mode 52. Interpret what each measure tells the teacher.',
      hintKn: '',
      hintEn: 'Average vs. most frequently occurring score.',
      answerKn: '',
      answerEn:
          'The average mark of a student is 62 (mean), while the mark obtained by '
          'the largest number of students is around 52 (mode).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] In a grouped distribution of n = 100, median = 525, median class = 500–600, f = 20, cf = 36 + x, and total known frequencies = 76 + x + y. Find x and y (Ex. 8).',
      hintKn: '',
      hintEn: 'Solve for x from the median equation first, then y = 24 − x.',
      answerKn: '',
      answerEn:
          '525 = 500 + ((50 − 36 − x) / 20) × 100 ⇒ 25 = 5(14 − x) ⇒ x = 9.\n'
          'Since 76 + x + y = 100 ⇒ y = 100 − 76 − 9 = 15.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Why do Direct, Assumed Mean, and Step-Deviation methods always produce the exact same Mean value?',
      hintKn: '',
      hintEn: 'Substitute dᵢ = xᵢ − a and uᵢ = (xᵢ − a)/h back into the formula.',
      answerKn: '',
      answerEn:
          'Each method only shifts the origin by a constant a and/or scales by h, '
          'then adds a back and multiplies by h at the end: '
          'a + (Σfᵢ(xᵢ − a)/(h Σfᵢ))×h = a + Σfᵢxᵢ/Σfᵢ − a = Σfᵢxᵢ/Σfᵢ.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m13_q1',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'What is the class mark of the class interval 10–25?',
      bigDisplay: '(L + U) / 2',
      options: ['15', '17.5', '18', '35'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(10 + 25) / 2 = 17.5.',
    ),
    CurriculumQuestion(
      id: 'c10m13_q2',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'Which empirical relationship correctly links Mean, Median, and Mode?',
      bigDisplay: 'Sec. 13.4',
      options: [
        'Mode = 2 Median − 3 Mean',
        '3 Median = Mode + 2 Mean',
        'Mean = 3 Median + Mode',
        '2 Median = Mode + 3 Mean',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: '3 Median = Mode + 2 Mean.',
    ),
    CurriculumQuestion(
      id: 'c10m13_q3',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'The modal class of a grouped frequency distribution is the class with:',
      bigDisplay: 'Sec. 13.3',
      options: [
        'Lowest frequency',
        'Highest frequency',
        'Smallest class width',
        'Largest upper limit',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'The modal class always holds the maximum frequency (f₁).',
    ),
    CurriculumQuestion(
      id: 'c10m13_q4',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'In the median formula l + ((n/2 − cf) / f) × h, what does cf represent?',
      bigDisplay: 'Sec. 13.4',
      options: [
        'Total frequency n',
        'Frequency of the modal class',
        'Cumulative frequency of the class preceding the median class',
        'Class size h',
      ],
      answerIndex: 2,
      optionFontSize: 13,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'cf is the cumulative frequency just BEFORE the median class.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m13_q5',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'If Mean = 20 and Mode = 26, what is the Median (using the empirical rule)?',
      bigDisplay: '3 Md = Mo + 2 M',
      options: ['21', '22', '23', '24'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '3 Median = 26 + 40 = 66 ⇒ Median = 22.',
    ),
    CurriculumQuestion(
      id: 'c10m13_q6',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'For discontinuous intervals 118–126 and 127–135, what is the continuous boundary shared by both classes?',
      bigDisplay: 'Continuity fix',
      options: ['126', '126.5', '127', '125.5'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '(126 + 127) / 2 = 126.5 → 117.5–126.5 and 126.5–135.5.',
    ),
    CurriculumQuestion(
      id: 'c10m13_q7',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'In Ex. 13.1 Q1, Σfᵢ = 20 houses and Σfᵢxᵢ = 162 plants. What is the mean number of plants per house?',
      bigDisplay: 'x̄ = Σfᵢxᵢ / Σfᵢ',
      options: ['7.1', '8.1', '8.5', '9.1'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '162 / 20 = 8.1 plants.',
    ),
    CurriculumQuestion(
      id: 'c10m13_q8',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'In the mode formula, a modal class 3–5 has f₁ = 8, f₀ = 7, f₂ = 2. Find the Mode (Ex. 5).',
      bigDisplay: 'l=3, h=2',
      options: ['3.286', '3.500', '3.714', '4.000'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '3 + ((8 − 7) / (16 − 7 − 2)) × 2 = 3 + 2/7 ≈ 3.286.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m13_q9',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'In Ex. 8 (n = 100, median = 525, class 500–600, f = 20, cf = 36 + x, 76 + x + y = 100), find x and y.',
      bigDisplay: 'Missing frequencies',
      options: [
        'x = 9, y = 15',
        'x = 15, y = 9',
        'x = 12, y = 12',
        'x = 10, y = 14',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '25 = 5(14 − x) ⇒ x = 9; y = 24 − 9 = 15.',
    ),
    CurriculumQuestion(
      id: 'c10m13_q10',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'For 51 girls (n/2 = 25.5), median class is 145–150 with cf = 11 and f = 18. Find the Median height (Ex. 7).',
      bigDisplay: 'l=145, h=5',
      options: ['147.50 cm', '148.03 cm', '149.03 cm', '150.00 cm'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '145 + (14.5 / 18) × 5 = 145 + 4.03 ≈ 149.03 cm.',
    ),
    CurriculumQuestion(
      id: 'c10m13_q11',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'If Median = 15 and Mean = 12, what is the estimated Mode?',
      bigDisplay: 'Mode = 3Md − 2M',
      options: ['18', '21', '24', '27'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '3(15) − 2(12) = 45 − 24 = 21.',
    ),
    CurriculumQuestion(
      id: 'c10m13_q12',
      lessonId: 'c10_en_maths_p2_2627_ch13',
      promptKn: '',
      promptEn: 'What defines the Step-Deviation variable uᵢ used to compute Mean?',
      bigDisplay: 'Sec. 13.2',
      options: [
        'uᵢ = xᵢ + a',
        'uᵢ = (xᵢ − a) × h',
        'uᵢ = (xᵢ − a) / h',
        'uᵢ = fᵢ / Σfᵢ',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'uᵢ = (xᵢ − a) / h scales deviations down by class size h.',
    ),
  ],
);
