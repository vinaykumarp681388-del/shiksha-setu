import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Chapter 5:
/// `Arithmetic Progressions` (`ktbs_c10_en_maths_p1_2026_27`, `order: 5`, pp. 48–71).
/// KTBS/NCERT Rationalized Edition (2024-25 to 2026-27).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh5En = ChapterLearningContent(
  id: 'c10_en_maths_p1_2627_ch5',
  textbookId: 'ktbs_c10_en_maths_p1_2026_27',
  chapterOrder: 5,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 5: Arithmetic Progressions',
  summaryKn: '',
  summaryEn:
      'An Arithmetic Progression (AP) grows or shrinks by a constant step '
      'called the common difference d. In this high-weightage chapter, you '
      'will identify APs, calculate the nth term from start or end, sum the '
      'first n terms using Gauss’s formula, and apply aₙ = Sₙ − Sₙ₋₁.',
  concepts: [
    ChapterConcept(
      emoji: '🔢',
      titleKn: '',
      titleEn: '1. AP Definition & Common Difference (Sec. 5.1–5.2, pp. 48–54)',
      detailKn: '',
      detailEn:
          'An AP is a list where each term is formed by adding a fixed number d '
          '(common difference — positive, negative, or zero) to the preceding '
          'term.\n'
          '• General form: a, a + d, a + 2d, a + 3d, ...\n'
          '• Test for AP: a₂ − a₁ = a₃ − a₂ = a₄ − a₃ = d (constant).\n'
          '• Finite AP has a last term l; Infinite AP continues endlessly.\n'
          '• Condition for a, b, c to be in AP: 2b = a + c (b = (a + c)/2).\n'
          '• Note: Compound interest (percentage growth) is NOT an AP!',
    ),
    ChapterConcept(
      emoji: '🎯',
      titleKn: '',
      titleEn: '2. nth Term of an AP (Sec. 5.3, pp. 55–61)',
      detailKn: '',
      detailEn:
          '• From the beginning:  aₙ = a + (n − 1)d\n'
          '• From the end (last term l):  l − (n − 1)d\n\n'
          'CRITICAL RULE: n is the POSITION of a term, so n MUST be a positive '
          'integer (1, 2, 3, ...). If solving for n yields a fraction or a '
          'negative number, that value is NOT a term of the AP!',
    ),
    ChapterConcept(
      emoji: '➕',
      titleKn: '',
      titleEn: '3. Sum of First n Terms (Gauss’s Method, Sec. 5.4, pp. 62–70)',
      detailKn: '',
      detailEn:
          'Adding Sₙ forward and backward gives 2Sₙ = n[2a + (n − 1)d], so:\n'
          '• Sₙ = (n/2)[2a + (n − 1)d]\n'
          '• When last term l = aₙ is known:  Sₙ = (n/2)(a + l)\n'
          '• Sum of first n positive integers:  Sₙ = n(n + 1) / 2',
    ),
    ChapterConcept(
      emoji: '🔗',
      titleKn: '',
      titleEn: '4. Linking aₙ and Sₙ + Handy Tricks (pp. 66–70)',
      detailKn: '',
      detailEn:
          '• Finding nth term from sum formula Sₙ:\n'
          '  aₙ = Sₙ − Sₙ₋₁  (for n ≥ 2),   and   a₁ = S₁.\n'
          '• Handy symmetric choice for 3 numbers in AP: (a − d), a, (a + d).\n'
          '• Exam tip: Always check whether a word problem asks for ONE '
          'specific term (aₙ) or a TOTAL/SUM (Sₙ), and check the sign of d when '
          'terms decrease (d < 0).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m5_v1',
      symbol: 'aₙ = a+(n−1)d',
      sound: 'General Term',
      word: 'Connects a, d, n & aₙ',
      wordKn: '',
      wordEn: 'Connects a, d, n & aₙ',
      meaning: 'n MUST be a positive integer',
      descriptionKn: '',
      descriptionEn: 'From end: l − (n − 1)d',
      emoji: '🎯',
    ),
    LearningItem(
      id: 'c10_m5_v2',
      symbol: 'Sₙ',
      sound: 'Gauss Formula',
      word: '(n/2)[2a + (n − 1)d]',
      wordKn: '',
      wordEn: '(n/2)[2a + (n − 1)d]',
      meaning: 'Or (n/2)(a + l) if l is known',
      descriptionKn: '',
      descriptionEn: 'First n integers: n(n + 1)/2',
      emoji: '➕',
    ),
    LearningItem(
      id: 'c10_m5_v3',
      symbol: 'Sₙ − Sₙ₋₁',
      sound: 'Gives aₙ',
      word: 'Common Exam Formula',
      wordKn: '',
      wordEn: 'Common Exam Formula',
      meaning: 'Valid for n ≥ 2; a₁ = S₁',
      descriptionKn: '',
      descriptionEn: 'e.g., if Sₙ = 4n − n²',
      emoji: '🔗',
    ),
    LearningItem(
      id: 'c10_m5_v4',
      symbol: '2b = a + c',
      sound: 'AP Condition',
      word: 'Three Terms in AP',
      wordKn: '',
      wordEn: 'Three Terms in AP',
      meaning: 'b is the arithmetic mean',
      descriptionKn: '',
      descriptionEn: 'Symmetric pick: a−d, a, a+d',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_m5_v5',
      symbol: 'd < 0',
      sound: 'Decreasing AP',
      word: 'Check Sign of d Carefully',
      wordKn: '',
      wordEn: 'Check Sign of d Carefully',
      meaning: '24, 21, 18, ... has d = −3',
      descriptionKn: '',
      descriptionEn: 'Compound interest ≠ AP',
      emoji: '📉',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🧩',
      titleKn: '',
      titleEn: 'Example 1: Determine AP Whose a₃ = 5 and a₇ = 9',
      bodyKn: '',
      bodyEn:
          'a + 2d = 5 and a + 6d = 9. Subtracting gives 4d = 4 ⇒ d = 1.\n'
          'Then a + 2(1) = 5 ⇒ a = 3.\n'
          'Required AP: 3, 4, 5, 6, 7, ...',
    ),
    ChapterExample(
      emoji: '💡',
      titleKn: '',
      titleEn: 'Example 2: Why Two Values of n Both Work! (24, 21, 18, ...)',
      bodyKn: '',
      bodyEn:
          'How many terms sum to 78? Here a = 24, d = −3:\n'
          '78 = (n/2)[48 − 3(n − 1)] ⇒ n² − 17n + 52 = 0 ⇒ (n − 4)(n − 13) = 0.\n'
          'Both n = 4 and n = 13 work because terms 5 through 13 cancel to 0!',
    ),
    ChapterExample(
      emoji: '🔢',
      titleKn: '',
      titleEn: 'Example 3: How Many 3-Digit Numbers Are Divisible by 7?',
      bodyKn: '',
      bodyEn:
          'First: 105, Last: 994, d = 7.\n'
          '994 = 105 + (n − 1)7 ⇒ 889 = 7(n − 1) ⇒ n − 1 = 127 ⇒ n = 128.',
    ),
    ChapterExample(
      emoji: '🌳',
      titleKn: '',
      titleEn: 'Example 4: Sum of First 15 Multiples of 8',
      bodyKn: '',
      bodyEn:
          'AP: 8, 16, 24, ..., with a = 8, d = 8, n = 15.\n'
          'S₁₅ = (15/2)[2(8) + 14(8)] = (15/2)(128) = 15 × 64 = 960.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] For the AP 3, 1, −1, −3, ..., write the first term a and common difference d.',
      hintKn: '',
      hintEn: 'd = a₂ − a₁.',
      answerKn: '',
      answerEn: 'a = 3, d = 1 − 3 = −2.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn: '[Easy] Find the sum of the first 100 positive integers.',
      hintKn: '',
      hintEn: 'Use n(n + 1)/2.',
      answerKn: '',
      answerEn: '100 × 101 / 2 = 5,050.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn: '[Medium] Find the 10th term of the AP: 2, 7, 12, ...',
      hintKn: '',
      hintEn: 'a = 2, d = 5, n = 10.',
      answerKn: '',
      answerEn: 'a₁₀ = 2 + (10 − 1)(5) = 2 + 45 = 47.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the 20th term from the LAST term of the AP: 3, 8, 13, ..., 253.',
      hintKn: '',
      hintEn: 'Use l − (n − 1)d with l = 253, d = 5, n = 20.',
      answerKn: '',
      answerEn: '253 − 19(5) = 253 − 95 = 158.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Check whether −150 is a term of the AP: 11, 8, 5, 2, ...',
      hintKn: '',
      hintEn: 'Solve 11 + (n − 1)(−3) = −150 for n.',
      answerKn: '',
      answerEn:
          '−161 = −3(n − 1) ⇒ n = 164/3 = 54⅔ (not an integer!). So −150 is '
          'NOT a term of this AP.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn: '[Medium] Find the sum of all odd numbers between 0 and 50.',
      hintKn: '',
      hintEn: '1, 3, 5, ..., 49 (25 terms).',
      answerKn: '',
      answerEn: 'S₂₅ = (25/2)(1 + 49) = 25 × 25 = 625.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] If the sum of the first n terms of an AP is Sₙ = 4n − n², find the first term, common difference, and 10th term.',
      hintKn: '',
      hintEn: 'a₁ = S₁, a₂ = S₂ − S₁, d = a₂ − a₁.',
      answerKn: '',
      answerEn:
          'S₁ = 4(1) − 1 = 3 ⇒ a = 3.\n'
          'S₂ = 8 − 4 = 4 ⇒ a₂ = 4 − 3 = 1 ⇒ d = 1 − 3 = −2.\n'
          'a₁₀ = 3 + 9(−2) = −15.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] For what value of n are the nth terms of the two APs 63, 65, 67, ... and 3, 10, 17, ... equal?',
      hintKn: '',
      hintEn: 'Set 63 + (n − 1)(2) = 3 + (n − 1)(7).',
      answerKn: '',
      answerEn:
          '61 + 2n = 7n − 4 ⇒ 65 = 5n ⇒ n = 13.\n'
          '(Check: both give 87 at n = 13 ✓.)',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m5_q1',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'What is the common difference d of the AP: 3, 1, −1, −3, ...?',
      bigDisplay: 'd = a₂ − a₁',
      options: ['2', '−2', '3', '−1'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'd = 1 − 3 = −2.',
    ),
    CurriculumQuestion(
      id: 'c10m5_q2',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'What is the 10th term of the AP: 2, 7, 12, ...?',
      bigDisplay: 'a + (n − 1)d',
      options: ['42', '47', '50', '52'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'a₁₀ = 2 + 9(5) = 47.',
    ),
    CurriculumQuestion(
      id: 'c10m5_q3',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'Which real-life growth pattern does NOT form an Arithmetic Progression?',
      bigDisplay: 'Section 5.1',
      options: [
        'Fixed annual salary raise of ₹500',
        'Rungs shrinking by 2 cm each step',
        'Compound interest growing by 8% per year',
        'Saving ₹20 more every week',
      ],
      answerIndex: 2,
      optionFontSize: 12.0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Percentage growth (compound interest) does not have a constant difference.',
    ),
    CurriculumQuestion(
      id: 'c10m5_q4',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'If a, b, c are three consecutive terms of an AP, which equation MUST hold?',
      bigDisplay: 'AP Condition',
      options: ['b = ac', '2b = a + c', 'b² = a + c', 'a = b + c'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'b − a = c − b ⇒ 2b = a + c.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m5_q5',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'Find the sum of the first 15 multiples of 8.',
      bigDisplay: '8, 16, 24, ...',
      options: ['640', '840', '960', '1,080'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'S₁₅ = (15/2)[16 + 14(8)] = (15/2)(128) = 960.',
    ),
    CurriculumQuestion(
      id: 'c10m5_q6',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'How many 3-digit numbers are divisible by 7?',
      bigDisplay: '105 to 994',
      options: ['126', '127', '128', '129'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '994 = 105 + 7(n − 1) ⇒ n − 1 = 127 ⇒ n = 128.',
    ),
    CurriculumQuestion(
      id: 'c10m5_q7',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'What is the 20th term from the LAST term of 3, 8, 13, ..., 253?',
      bigDisplay: 'l − (n − 1)d',
      options: ['153', '158', '163', '168'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '253 − 19(5) = 253 − 95 = 158.',
    ),
    CurriculumQuestion(
      id: 'c10m5_q8',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'What is the sum of all odd numbers between 0 and 50?',
      bigDisplay: '1 + 3 + ... + 49',
      options: ['500', '600', '625', '650'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'n = 25 terms ⇒ S₂₅ = (25/2)(1 + 49) = 625.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m5_q9',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'If Sₙ = 4n − n², what is the 10th term a₁₀ of the AP?',
      bigDisplay: 'aₙ = Sₙ − Sₙ₋₁',
      options: ['−15', '−13', '−17', '15'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'a₁ = S₁ = 3; a₂ = S₂ − S₁ = 4 − 3 = 1 ⇒ d = −2 ⇒ a₁₀ = 3 + 9(−2) = −15.',
    ),
    CurriculumQuestion(
      id: 'c10m5_q10',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'For what value of n are the nth terms of 63, 65, 67, ... and 3, 10, 17, ... equal?',
      bigDisplay: 'Two APs',
      options: ['11', '12', '13', '15'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '61 + 2n = 7n − 4 ⇒ 5n = 65 ⇒ n = 13 (both equal 87).',
    ),
    CurriculumQuestion(
      id: 'c10m5_q11',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'How many terms of the AP 24, 21, 18, ... sum to 78?',
      bigDisplay: 'Two Valid Answers!',
      options: ['4 only', '13 only', 'Either 4 or 13', 'Neither'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '(n − 4)(n − 13) = 0; terms 5 to 13 sum to 0, so both n = 4 and n = 13 work.',
    ),
    CurriculumQuestion(
      id: 'c10m5_q12',
      lessonId: 'c10_en_maths_p1_2627_ch5',
      promptKn: '',
      promptEn: 'Why is −150 NOT a term of the AP 11, 8, 5, 2, ...?',
      bigDisplay: 'Check n',
      options: [
        'Solving gives n = 164/3, not a positive integer',
        'An AP cannot contain negative numbers',
        'The common difference is positive',
        '11 is a prime number',
      ],
      answerIndex: 0,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'n = 164/3 = 54⅔ is not a positive integer, so −150 is not in the AP.',
    ),
  ],
);
