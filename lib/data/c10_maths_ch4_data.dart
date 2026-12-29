import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Chapter 4:
/// `Quadratic Equations` (`ktbs_c10_en_maths_p1_2026_27`, `order: 4`, pp. 38–47).
/// KTBS/NCERT Rationalized Edition (2024-25 to 2026-27).
/// Note: Excludes Completing the Square (removed in rationalized edition).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh4En = ChapterLearningContent(
  id: 'c10_en_maths_p1_2627_ch4',
  textbookId: 'ktbs_c10_en_maths_p1_2026_27',
  chapterOrder: 4,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 4: Quadratic Equations',
  summaryKn: '',
  summaryEn:
      'Any equation of degree 2 — ax² + bx + c = 0 (a ≠ 0) — is a quadratic '
      'equation. In this chapter, you will verify quadratic form, solve '
      'equations by factorisation and the Quadratic Formula, and determine the '
      'nature of roots using the discriminant D = b² − 4ac.',
  concepts: [
    ChapterConcept(
      emoji: '📐',
      titleKn: '',
      titleEn: '1. Standard Form & Roots (Sec. 4.1–4.2, pp. 38–41)',
      detailKn: '',
      detailEn:
          'Standard form: ax² + bx + c = 0, where a, b, c ∈ ℝ and a ≠ 0.\n'
          '• Always simplify both sides first — sometimes x² terms cancel out, '
          'leaving only a linear equation!\n'
          '• A real number α is a ROOT (solution) if aα² + bα + c = 0.\n'
          '• Roots of ax² + bx + c = 0 are the same as zeroes of the quadratic '
          'polynomial ax² + bx + c.\n\n'
          'Historical note: Indian mathematician Brahmagupta (598–665 CE) gave '
          'an explicit formula for solving quadratic equations; Sridharacharya '
          '(1025 CE) derived the quadratic formula.',
    ),
    ChapterConcept(
      emoji: '✂️',
      titleKn: '',
      titleEn: '2. Solution by Factorisation (Sec. 4.3, pp. 42–43)',
      detailKn: '',
      detailEn:
          'To solve ax² + bx + c = 0 by splitting the middle term:\n'
          '1. Compute the product a × c.\n'
          '2. Find two numbers whose sum is b and whose product is a × c.\n'
          '3. Split bx and factor into (px + q)(rx + s) = 0.\n'
          '4. Apply the zero-product property: px + q = 0 or rx + s = 0.\n\n'
          'Example: 2x² − 5x + 3 = 0\n'
          '• ac = 6, b = −5 → split into −2 and −3.\n'
          '• 2x(x − 1) − 3(x − 1) = 0 ⇒ (2x − 3)(x − 1) = 0 ⇒ x = 3/2 or x = 1.',
    ),
    ChapterConcept(
      emoji: '🧮',
      titleKn: '',
      titleEn: '3. Quadratic Formula & Discriminant (Sec. 4.4, pp. 44–46)',
      detailKn: '',
      detailEn:
          'The roots of ax² + bx + c = 0 (a ≠ 0) are given by:\n'
          '  x = [−b ± √(b² − 4ac)] / (2a),   provided b² − 4ac ≥ 0.\n\n'
          'The expression D = b² − 4ac is called the DISCRIMINANT:\n'
          '1. D > 0 → Two DISTINCT real roots.\n'
          '2. D = 0 → Two EQUAL real roots (each equal to −b / 2a).\n'
          '3. D < 0 → NO real roots.',
    ),
    ChapterConcept(
      emoji: '⚠️',
      titleKn: '',
      titleEn: '4. Word Problems & Constant k Traps (pp. 43–46)',
      detailKn: '',
      detailEn:
          '• In problems on length, age, or speed, always reject negative roots '
          'with a clear reason (e.g., "length cannot be negative").\n'
          '• When finding k for equal roots in kx(x − 2) + 6 = 0:\n'
          '  Expand first: kx² − 2kx + 6 = 0 (a = k, b = −2k, c = 6).\n'
          '  D = (−2k)² − 4(k)(6) = 4k² − 24k = 4k(k − 6) = 0 ⇒ k = 0 or k = 6.\n'
          '  Since k ≠ 0 for a quadratic equation, reject k = 0 → k = 6!',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m4_v1',
      symbol: 'a ≠ 0',
      sound: 'Standard Form',
      word: 'ax² + bx + c = 0',
      wordKn: '',
      wordEn: 'ax² + bx + c = 0',
      meaning: 'Simplify both sides before checking',
      descriptionKn: '',
      descriptionEn: 'If x² cancels, it is linear',
      emoji: '📐',
    ),
    LearningItem(
      id: 'c10_m4_v2',
      symbol: 'D = b² − 4ac',
      sound: 'Discriminant',
      word: 'Determines Nature of Roots',
      wordKn: '',
      wordEn: 'Determines Nature of Roots',
      meaning: 'D>0: 2 distinct · D=0: 2 equal',
      descriptionKn: '',
      descriptionEn: 'D<0: No real roots',
      emoji: '🔍',
    ),
    LearningItem(
      id: 'c10_m4_v3',
      symbol: '−b ± √D',
      sound: 'Over 2a',
      word: 'Quadratic Formula (Sridharacharya)',
      wordKn: '',
      wordEn: 'Quadratic Formula (Sridharacharya)',
      meaning: 'Works whenever D ≥ 0',
      descriptionKn: '',
      descriptionEn: 'Equal roots: each = −b / (2a)',
      emoji: '🧮',
    ),
    LearningItem(
      id: 'c10_m4_v4',
      symbol: 'sum=b, prod=ac',
      sound: 'Factorisation',
      word: 'Split the Middle Term',
      wordKn: '',
      wordEn: 'Split the Middle Term',
      meaning: 'Zero-product rule gives roots',
      descriptionKn: '',
      descriptionEn: 'e.g., (2x − 3)(x − 1) = 0',
      emoji: '✂️',
    ),
    LearningItem(
      id: 'c10_m4_v5',
      symbol: 'k ≠ 0',
      sound: 'Equal Roots',
      word: 'Reject Zero Leading Coeff.',
      wordKn: '',
      wordEn: 'Reject Zero Leading Coeff.',
      meaning: 'Reject negative lengths/ages',
      descriptionKn: '',
      descriptionEn: 'Check roots in original context',
      emoji: '⚠️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🏛️',
      titleKn: '',
      titleEn: 'Example 1: Prayer Hall Area Problem',
      bodyKn: '',
      bodyEn:
          'A prayer hall of area 300 m² has length = (2x + 1) m and breadth = '
          'x m. Thus x(2x + 1) = 300 ⇒ 2x² + x − 300 = 0.\n'
          'Factoring: (x − 12)(2x + 25) = 0 ⇒ x = 12 m (rejecting −12.5 m).',
    ),
    ChapterExample(
      emoji: '⚖️',
      titleKn: '',
      titleEn: 'Example 2: Clearing Fractions Before Computing D',
      bodyKn: '',
      bodyEn:
          'For 3x² − 2x + 1/3 = 0, multiply by 3: 9x² − 6x + 1 = 0.\n'
          'D = (−6)² − 4(9)(1) = 36 − 36 = 0 ⇒ two equal real roots:\n'
          'x = −(−6)/(2×9) = 6/18 = 1/3, 1/3.',
    ),
    ChapterExample(
      emoji: '🔑',
      titleKn: '',
      titleEn: 'Example 3: Finding k for Equal Roots (2x² + kx + 3 = 0)',
      bodyKn: '',
      bodyEn:
          'a = 2, b = k, c = 3. Set D = b² − 4ac = 0:\n'
          'k² − 4(2)(3) = 0 ⇒ k² = 24 ⇒ k = ±√24 = ±2√6.',
    ),
    ChapterExample(
      emoji: '📐',
      titleKn: '',
      titleEn: 'Example 4: Feasibility Check Using Discriminant',
      bodyKn: '',
      bodyEn:
          'Can a rectangular park have perimeter 80 m and area 400 m²?\n'
          'l + b = 40 ⇒ b = 40 − l ⇒ l(40 − l) = 400 ⇒ l² − 40l + 400 = 0.\n'
          'D = (−40)² − 4(1)(400) = 0 ≥ 0 → YES! A square of side 20 m × 20 m.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Find the discriminant of 2x² − 4x + 3 = 0 and state the nature of its roots.',
      hintKn: '',
      hintEn: 'Compute b² − 4ac.',
      answerKn: '',
      answerEn: 'D = (−4)² − 4(2)(3) = 16 − 24 = −8 < 0 ⇒ NO real roots.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn: '[Easy] Solve by factorisation: x² − 3x − 10 = 0.',
      hintKn: '',
      hintEn: 'Split −3 into −5 and +2.',
      answerKn: '',
      answerEn: '(x − 5)(x + 2) = 0 ⇒ x = 5 or x = −2.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Check whether (x − 2)² + 1 = 2x − 3 is a quadratic equation.',
      hintKn: '',
      hintEn: 'Expand (x − 2)² and collect all terms on LHS.',
      answerKn: '',
      answerEn:
          'x² − 4x + 4 + 1 = 2x − 3 ⇒ x² − 6x + 8 = 0. Since a = 1 ≠ 0, YES, '
          'it is a quadratic equation.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the roots of 2x² − 5x + 3 = 0 using factorisation.',
      hintKn: '',
      hintEn: 'ac = 6, b = −5 → −2 and −3.',
      answerKn: '',
      answerEn: '(2x − 3)(x − 1) = 0 ⇒ x = 3/2 or x = 1.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find two consecutive positive integers whose sum of squares is 365.',
      hintKn: '',
      hintEn: 'x² + (x + 1)² = 365.',
      answerKn: '',
      answerEn:
          '2x² + 2x − 364 = 0 ⇒ x² + x − 182 = 0 ⇒ (x + 14)(x − 13) = 0.\n'
          'Reject x = −14 ⇒ integers are 13 and 14 (169 + 196 = 365 ✓).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the value(s) of k so that 2x² + kx + 3 = 0 has two equal real roots.',
      hintKn: '',
      hintEn: 'D = k² − 24 = 0.',
      answerKn: '',
      answerEn: 'k² = 24 ⇒ k = ±2√6.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Find the value of k so that kx(x − 2) + 6 = 0 has two equal real roots. Why must k = 0 be rejected?',
      hintKn: '',
      hintEn: 'Expand to kx² − 2kx + 6 = 0 first.',
      answerKn: '',
      answerEn:
          'D = (−2k)² − 4(k)(6) = 4k(k − 6) = 0 ⇒ k = 0 or k = 6.\n'
          'Reject k = 0 because a = k must be non-zero in a quadratic equation. '
          'Thus k = 6.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Solve √2x² + 7x + 5√2 = 0 by factorisation.',
      hintKn: '',
      hintEn: 'Product ac = √2 × 5√2 = 10; split 7x into 2x + 5x.',
      answerKn: '',
      answerEn:
          '√2x² + 2x + 5x + 5√2 = 0 ⇒ √2x(x + √2) + 5(x + √2) = 0\n'
          '⇒ (x + √2)(√2x + 5) = 0 ⇒ x = −√2 or x = −5/√2.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m4_q1',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'What is the discriminant D of ax² + bx + c = 0?',
      bigDisplay: 'Formula',
      options: ['b² + 4ac', 'b² − 4ac', '−b / (2a)', '4ac − b²'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'The discriminant is D = b² − 4ac.',
    ),
    CurriculumQuestion(
      id: 'c10m4_q2',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'If D = b² − 4ac = 0, the quadratic equation has:',
      bigDisplay: 'Nature of Roots',
      options: [
        'No real roots',
        'Two distinct real roots',
        'Two equal real roots',
        'Three real roots',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'When D = 0, both roots equal −b/(2a) (two equal real roots).',
    ),
    CurriculumQuestion(
      id: 'c10m4_q3',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'What are the roots of x² − 3x − 10 = 0?',
      bigDisplay: 'Factorise',
      options: ['5 and −2', '−5 and 2', '5 and 2', '10 and −1'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(x − 5)(x + 2) = 0 ⇒ x = 5 or x = −2.',
    ),
    CurriculumQuestion(
      id: 'c10m4_q4',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'Which Indian mathematician is credited in the textbook with deriving the quadratic formula (1025 CE)?',
      bigDisplay: 'Historical Note',
      options: ['Euclid', 'Sridharacharya', 'Thales', 'Pythagoras'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Brahmagupta (598–665 CE) gave an explicit formula; Sridharacharya (1025 CE) derived the quadratic formula.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m4_q5',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'Find the nature of roots of 2x² − 4x + 3 = 0.',
      bigDisplay: 'D = (−4)² − 4(2)(3)',
      options: [
        'Two distinct real roots',
        'Two equal real roots',
        'No real roots',
        'One zero root',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'D = 16 − 24 = −8 < 0 ⇒ no real roots.',
    ),
    CurriculumQuestion(
      id: 'c10m4_q6',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'What are the equal roots of 3x² − 2x + 1/3 = 0?',
      bigDisplay: '9x² − 6x + 1 = 0',
      options: ['1/3 and 1/3', '3 and 3', '−1/3 and −1/3', '1/9 and 1/9'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'D = 0 ⇒ x = −b/(2a) = 6/18 = 1/3, 1/3.',
    ),
    CurriculumQuestion(
      id: 'c10m4_q7',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'Find k so that 2x² + kx + 3 = 0 has two equal real roots.',
      bigDisplay: 'D = 0',
      options: ['±4', '±2√6', '±6', '±12'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'k² − 24 = 0 ⇒ k = ±√24 = ±2√6.',
    ),
    CurriculumQuestion(
      id: 'c10m4_q8',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'Which of the following is NOT a quadratic equation after simplification?',
      bigDisplay: 'Check a ≠ 0',
      options: [
        '(x − 2)² + 1 = 2x − 3',
        'x(x + 1) + 8 = (x + 2)(x − 2)',
        '2x² + x − 300 = 0',
        'x² − 5x + 6 = 0',
      ],
      answerIndex: 1,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'x² + x + 8 = x² − 4 ⇒ x + 12 = 0 (linear, x² cancels!).',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m4_q9',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'For kx(x − 2) + 6 = 0 to have two equal real roots, what is the valid value of k?',
      bigDisplay: 'kx² − 2kx + 6 = 0',
      options: ['k = 0 only', 'k = 6 only', 'k = 0 or 6', 'k = −6 only'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '4k(k − 6) = 0 gives k = 0 or 6; reject k = 0 since a ≠ 0 ⇒ k = 6.',
    ),
    CurriculumQuestion(
      id: 'c10m4_q10',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'Two consecutive positive integers have a sum of squares equal to 365. What are they?',
      bigDisplay: 'x² + (x+1)² = 365',
      options: ['11 and 12', '12 and 13', '13 and 14', '14 and 15'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '13² + 14² = 169 + 196 = 365.',
    ),
    CurriculumQuestion(
      id: 'c10m4_q11',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'What are the roots of √2x² + 7x + 5√2 = 0?',
      bigDisplay: 'Surd Factoring',
      options: [
        '−√2 and −5/√2',
        '+√2 and +5/√2',
        '−2 and −5',
        '−√2 and −5√2',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '(x + √2)(√2x + 5) = 0 ⇒ x = −√2 or x = −5/√2.',
    ),
    CurriculumQuestion(
      id: 'c10m4_q12',
      lessonId: 'c10_en_maths_p1_2627_ch4',
      promptKn: '',
      promptEn: 'A rectangular park has perimeter 80 m and area 400 m². What are its dimensions?',
      bigDisplay: 'l² − 40l + 400 = 0',
      options: ['30 m × 10 m', '25 m × 15 m', '20 m × 20 m', 'Not possible'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'D = 1600 − 1600 = 0 ⇒ l = 20 m, b = 20 m.',
    ),
  ],
);
