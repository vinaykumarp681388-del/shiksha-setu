import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Chapter 3:
/// `Pair of Linear Equations in Two Variables`
/// (`ktbs_c10_en_maths_p1_2026_27`, `order: 3`, pp. 24–37).
/// KTBS/NCERT Rationalized Edition (2024-25 to 2026-27).
/// Note: Excludes Cross-Multiplication Method (removed in rationalized edition).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh3En = ChapterLearningContent(
  id: 'c10_en_maths_p1_2627_ch3',
  textbookId: 'ktbs_c10_en_maths_p1_2026_27',
  chapterOrder: 3,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 3: Pair of Linear Equations in Two Variables',
  summaryKn: '',
  summaryEn:
      'Two linear equations in x and y represent two straight lines in a plane. '
      'In this chapter, you will predict whether lines intersect, coincide, or '
      'run parallel using coefficient ratios, solve pairs graphically, and '
      'master the Substitution and Elimination methods for word problems.',
  concepts: [
    ChapterConcept(
      emoji: '📐',
      titleKn: '',
      titleEn: '1. General Form & Ratio Test (Sec. 3.1–3.2, pp. 24–30)',
      detailKn: '',
      detailEn:
          'General form: a₁x + b₁y + c₁ = 0 and a₂x + b₂y + c₂ = 0 '
          '(with a₁² + b₁² ≠ 0 and a₂² + b₂² ≠ 0).\n\n'
          'Ratio comparison (always put both equations in matching form first):\n'
          '1. a₁/a₂ ≠ b₁/b₂ → INTERSECTING lines · Unique (1) solution · Consistent.\n'
          '2. a₁/a₂ = b₁/b₂ = c₁/c₂ → COINCIDENT lines · Infinitely many solutions · Dependent (Consistent).\n'
          '3. a₁/a₂ = b₁/b₂ ≠ c₁/c₂ → PARALLEL lines · NO solution · Inconsistent.',
    ),
    ChapterConcept(
      emoji: '📊',
      titleKn: '',
      titleEn: '2. Graphical Method (4-Mark Exam Staple, pp. 25–30)',
      detailKn: '',
      detailEn:
          'Steps to solve graphically:\n'
          '1. Build a clean table of 3 coordinate points (x, y) for each line.\n'
          '2. Label x-axis, y-axis, origin, and chosen scale.\n'
          '3. Plot both straight lines and write each equation on its line.\n'
          '4. Read the intersection point (x, y) — that ordered pair satisfies '
          'BOTH equations simultaneously.\n'
          'Tip: Always substitute (x, y) back into both original equations to '
          'verify!',
    ),
    ChapterConcept(
      emoji: '🔄',
      titleKn: '',
      titleEn: '3. Substitution Method (Sec. 3.3.1, pp. 30–33)',
      detailKn: '',
      detailEn:
          'Steps:\n'
          '1. From one equation, express one variable in terms of the other.\n'
          '2. Substitute it into the second equation to get a 1-variable equation.\n'
          '3. Solve for that variable, then plug back to find the other.\n\n'
          'Special outcomes when the variable cancels out:\n'
          '• TRUE statement (e.g., 9 = 9 or 0 = 0) → Infinitely many solutions.\n'
          '• FALSE statement (e.g., 0 = 4) → NO solution (inconsistent).',
    ),
    ChapterConcept(
      emoji: '➖',
      titleKn: '',
      titleEn: '4. Elimination Method (Sec. 3.3.2, pp. 34–36)',
      detailKn: '',
      detailEn:
          'Steps:\n'
          '1. Multiply one or both equations by non-zero constants so the '
          'coefficients of x (or y) become numerically equal.\n'
          '2. Add or subtract the equations to eliminate that variable.\n'
          '3. Solve for the remaining variable and substitute back.\n\n'
          'Two-digit number trick for word problems:\n'
          'If tens digit = x and units digit = y, the number is 10x + y; '
          'reversing its digits gives 10y + x.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m3_v1',
      symbol: 'a₁/a₂ ≠ b₁/b₂',
      sound: 'Intersecting',
      word: 'Unique Solution (Consistent)',
      wordKn: '',
      wordEn: 'Unique Solution (Consistent)',
      meaning: 'Two lines meet at 1 point',
      descriptionKn: '',
      descriptionEn: 'Check matching equation forms first',
      emoji: '❌',
    ),
    LearningItem(
      id: 'c10_m3_v2',
      symbol: '= = =',
      sound: 'Coincident',
      word: 'Infinitely Many Solutions',
      wordKn: '',
      wordEn: 'Infinitely Many Solutions',
      meaning: 'Dependent & consistent pair',
      descriptionKn: '',
      descriptionEn: 'One equation is a multiple of other',
      emoji: '═',
    ),
    LearningItem(
      id: 'c10_m3_v3',
      symbol: '= ≠',
      sound: 'Parallel',
      word: 'No Solution (Inconsistent)',
      wordKn: '',
      wordEn: 'No Solution (Inconsistent)',
      meaning: 'Lines never intersect',
      descriptionKn: '',
      descriptionEn: 'Algebra gives false e.g. 0 = 4',
      emoji: '∥',
    ),
    LearningItem(
      id: 'c10_m3_v4',
      symbol: '10x + y',
      sound: '2-Digit Form',
      word: 'Reversed Digits: 10y + x',
      wordKn: '',
      wordEn: 'Reversed Digits: 10y + x',
      meaning: 'Tens = x · Units = y',
      descriptionKn: '',
      descriptionEn: 'Essential for Ex. 3.3 problems',
      emoji: '🔢',
    ),
    LearningItem(
      id: 'c10_m3_v5',
      symbol: 'Verify!',
      sound: 'Both Eqns',
      word: 'Plug (x, y) Back Into Both',
      wordKn: '',
      wordEn: 'Plug (x, y) Back Into Both',
      meaning: 'Catches sign mistakes instantly',
      descriptionKn: '',
      descriptionEn: 'Substitution & Elimination check',
      emoji: '✅',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🔄',
      titleKn: '',
      titleEn: 'Example 1: Substitution — 7x − 15y = 2 and x + 2y = 3',
      bodyKn: '',
      bodyEn:
          'From eq. (2): x = 3 − 2y.\n'
          'Substitute in (1): 7(3 − 2y) − 15y = 2 ⇒ 21 − 29y = 2 ⇒ y = 19/29.\n'
          'Back-substitute: x = 3 − 2(19/29) = (87 − 38)/29 = 49/29.\n'
          'Solution: (49/29, 19/29).',
    ),
    ChapterExample(
      emoji: '💰',
      titleKn: '',
      titleEn: 'Example 2: Elimination — 9x − 4y = 2000 & 7x − 3y = 2000',
      bodyKn: '',
      bodyEn:
          'Multiply (1) by 3 and (2) by 4:\n'
          '27x − 12y = 6000  and  28x − 12y = 8000.\n'
          'Subtract: x = 2000.\n'
          'In (1): 9(2000) − 4y = 2000 ⇒ 4y = 16000 ⇒ y = 4000.',
    ),
    ChapterExample(
      emoji: '🚕',
      titleKn: '',
      titleEn: 'Example 3: Taxi Fixed Charge + Per-km Rate',
      bodyKn: '',
      bodyEn:
          'Fixed charge = ₹x, rate/km = ₹y. If 10 km costs ₹105 and 15 km costs '
          '₹155: x + 10y = 105 and x + 15y = 155.\n'
          'Subtract: 5y = 50 ⇒ y = ₹10/km, x = ₹5 fixed.',
    ),
    ChapterExample(
      emoji: '💵',
      titleKn: '',
      titleEn: 'Example 4: Bank Currency Notes (₹50 & ₹100)',
      bodyKn: '',
      bodyEn:
          '25 notes total ₹2000: x + y = 25 and 50x + 100y = 2000 (⇒ x + 2y = 40).\n'
          'Subtract: y = 15 (₹100 notes) and x = 10 (₹50 notes).\n'
          'Check: 10×50 + 15×100 = 500 + 1500 = ₹2000 ✓.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Compare ratios a₁/a₂, b₁/b₂, c₁/c₂ for 5x − 4y + 8 = 0 and 7x + 6y − 9 = 0.',
      hintKn: '',
      hintEn: 'Compute 5/7 and −4/6.',
      answerKn: '',
      answerEn:
          '5/7 ≠ −2/3 ⇒ intersecting lines, unique solution, consistent pair.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What does a false statement like 0 = 4 mean when solving a pair of linear equations algebraically?',
      hintKn: '',
      hintEn: 'Parallel lines never intersect.',
      answerKn: '',
      answerEn: 'The pair has NO solution (parallel lines; inconsistent pair).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn: '[Medium] Solve by substitution: x + y = 14 and x − y = 4.',
      hintKn: '',
      hintEn: 'x = y + 4 into first equation.',
      answerKn: '',
      answerEn: '(y + 4) + y = 14 ⇒ 2y = 10 ⇒ y = 5, x = 9.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn: '[Medium] Solve by elimination: 3x + 4y = 10 and 2x − 2y = 2.',
      hintKn: '',
      hintEn: 'Multiply second equation by 2 and add.',
      answerKn: '',
      answerEn: '4x − 4y = 4 added to 3x + 4y = 10 ⇒ 7x = 14 ⇒ x = 2, y = 1.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] The larger of two supplementary angles exceeds the smaller by 18°. Find both angles.',
      hintKn: '',
      hintEn: 'x + y = 180 and x − y = 18.',
      answerKn: '',
      answerEn: '2x = 198 ⇒ x = 99°, y = 81°.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Classify the pair 9x + 3y + 12 = 0 and 18x + 6y + 24 = 0.',
      hintKn: '',
      hintEn: 'Check all three ratios.',
      answerKn: '',
      answerEn:
          '9/18 = 3/6 = 12/24 = 1/2 ⇒ coincident lines, infinitely many '
          'solutions, dependent (consistent) pair.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] For what value of k will kx + 3y − (k − 3) = 0 and 12x + ky − k = 0 have infinitely many solutions?',
      hintKn: '',
      hintEn: 'Use k/12 = 3/k = (k − 3)/k.',
      answerKn: '',
      answerEn:
          'k/12 = 3/k ⇒ k² = 36 ⇒ k = ±6.\n'
          'Check 3/k = (k − 3)/k ⇒ k − 3 = 3 ⇒ k = 6 (reject k = −6).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] The sum of digits of a two-digit number is 9. Nine times this number equals twice the number obtained by reversing its digits. Find the number.',
      hintKn: '',
      hintEn: 'x + y = 9 and 9(10x + y) = 2(10y + x).',
      answerKn: '',
      answerEn:
          '90x + 9y = 20y + 2x ⇒ 88x = 11y ⇒ y = 8x.\n'
          'With x + y = 9 ⇒ 9x = 9 ⇒ x = 1, y = 8. Number is 18 (9×18 = 162 = 2×81 ✓).',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m3_q1',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'When a₁/a₂ ≠ b₁/b₂, the pair of lines is:',
      bigDisplay: 'Ratio Test',
      options: ['Parallel', 'Coincident', 'Intersecting', 'Perpendicular always'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'a₁/a₂ ≠ b₁/b₂ gives intersecting lines with a unique solution.',
    ),
    CurriculumQuestion(
      id: 'c10m3_q2',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'A pair of linear equations that has NO solution is called:',
      bigDisplay: 'Parallel Lines',
      options: ['Consistent', 'Dependent', 'Inconsistent', 'Identical'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Parallel lines never meet and form an inconsistent pair.',
    ),
    CurriculumQuestion(
      id: 'c10m3_q3',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'Solve: x + y = 14 and x − y = 4.',
      bigDisplay: 'Quick Solve',
      options: ['(9, 5)', '(5, 9)', '(10, 4)', '(8, 6)'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Adding gives 2x = 18 ⇒ x = 9, y = 5.',
    ),
    CurriculumQuestion(
      id: 'c10m3_q4',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'If a two-digit number has tens digit x and units digit y, reversing its digits gives:',
      bigDisplay: 'Digit Form',
      options: ['x + y', '10x + y', '10y + x', 'xy'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Original number = 10x + y; reversed number = 10y + x.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m3_q5',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'What does the pair 6x − 3y + 10 = 0 and 2x − y + 9 = 0 represent graphically?',
      bigDisplay: 'Compare Ratios',
      options: [
        'Intersecting lines',
        'Coincident lines',
        'Parallel lines',
        'Same vertical line',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '6/2 = (−3)/(−1) = 3 ≠ 10/9 ⇒ parallel lines (no solution).',
    ),
    CurriculumQuestion(
      id: 'c10m3_q6',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'Two supplementary angles differ by 18°. What are the two angles?',
      bigDisplay: 'x + y = 180°',
      options: ['90° and 90°', '99° and 81°', '108° and 72°', '100° and 80°'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '99° + 81° = 180° and 99° − 81° = 18°.',
    ),
    CurriculumQuestion(
      id: 'c10m3_q7',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'Meena withdrew ₹2000 in 25 notes of ₹50 and ₹100 only. How many ₹50 and ₹100 notes did she get?',
      bigDisplay: 'x + y = 25',
      options: [
        '15 of ₹50 and 10 of ₹100',
        '10 of ₹50 and 15 of ₹100',
        '20 of ₹50 and 5 of ₹100',
        '5 of ₹50 and 20 of ₹100',
      ],
      answerIndex: 1,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '10(50) + 15(100) = 500 + 1500 = ₹2000 and 10 + 15 = 25.',
    ),
    CurriculumQuestion(
      id: 'c10m3_q8',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'Solve by elimination: 3x + 4y = 10 and 2x − 2y = 2.',
      bigDisplay: 'Eliminate y',
      options: ['x = 2, y = 1', 'x = 1, y = 2', 'x = 3, y = 0', 'x = 4, y = −1'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '3(2) + 4(1) = 10 and 2(2) − 2(1) = 2.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m3_q9',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'For what value of k do kx + 3y − (k − 3) = 0 and 12x + ky − k = 0 have infinitely many solutions?',
      bigDisplay: 'Dependent Pair',
      options: ['k = −6', 'k = 3', 'k = 6', 'k = 12'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'k/12 = 3/k gives k = ±6; checking 3/k = (k−3)/k keeps ONLY k = 6.',
    ),
    CurriculumQuestion(
      id: 'c10m3_q10',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'The sum of digits of a 2-digit number is 9, and 9 times the number equals twice its reverse. Find the number.',
      bigDisplay: 'Ex. 3.3',
      options: ['18', '27', '36', '81'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '9 × 18 = 162 and 2 × 81 = 162 (also 1 + 8 = 9).',
    ),
    CurriculumQuestion(
      id: 'c10m3_q11',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'In the solved example 9x − 4y = 2000 and 7x − 3y = 2000, what is (x, y)?',
      bigDisplay: 'Elimination',
      options: [
        '(4000, 2000)',
        '(2000, 4000)',
        '(1000, 3000)',
        '(2000, 2000)',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '9(2000) − 4(4000) = 2000 and 7(2000) − 3(4000) = 2000.',
    ),
    CurriculumQuestion(
      id: 'c10m3_q12',
      lessonId: 'c10_en_maths_p1_2627_ch3',
      promptKn: '',
      promptEn: 'For what value of p does 4x + py + 8 = 0 and 2x + 2y + 2 = 0 have a UNIQUE solution?',
      bigDisplay: 'a₁/a₂ ≠ b₁/b₂',
      options: ['Only p = 4', 'All values except p = 4', 'Only p = 2', 'Only p = 8'],
      answerIndex: 1,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: '4/2 ≠ p/2 ⇒ p ≠ 4 guarantees a unique solution.',
    ),
  ],
);
