import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Chapter 2:
/// `Polynomials` (`ktbs_c10_en_maths_p1_2026_27`, `order: 2`, pp. 10–23).
/// KTBS/NCERT Rationalized Edition (2024-25 to 2026-27).
/// Note: Excludes Division Algorithm for Polynomials (removed in rationalized edition).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh2En = ChapterLearningContent(
  id: 'c10_en_maths_p1_2627_ch2',
  textbookId: 'ktbs_c10_en_maths_p1_2026_27',
  chapterOrder: 2,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 2: Polynomials',
  summaryKn: '',
  summaryEn:
      'A zero of a polynomial p(x) is a value of x where p(x) = 0 — visually, '
      'where the graph y = p(x) touches or crosses the x-axis. In this chapter, '
      'you will study degrees of polynomials, parabolic graphs, counting '
      'zeroes, and the exact sum/product formulas linking zeroes (α, β) to '
      'coefficients (a, b, c).',
  concepts: [
    ChapterConcept(
      emoji: '📏',
      titleKn: '',
      titleEn: '1. Degree & Zeroes of a Polynomial (Sec. 2.1, pp. 10–11)',
      detailKn: '',
      detailEn:
          'The degree of p(x) is the highest power of x:\n'
          '• Linear (degree 1): ax + b (a ≠ 0) → exactly 1 zero: x = −b/a.\n'
          '• Quadratic (degree 2): ax² + bx + c (a ≠ 0) → at most 2 zeroes.\n'
          '• Cubic (degree 3): ax³ + bx² + cx + d (a ≠ 0) → at most 3 zeroes.\n\n'
          'Definition: A real number k is a zero of p(x) if p(k) = 0.\n'
          'General rule: A polynomial of degree n has AT MOST n real zeroes.',
    ),
    ChapterConcept(
      emoji: '📈',
      titleKn: '',
      titleEn: '2. Geometrical Meaning of Zeroes (Sec. 2.2, pp. 11–17)',
      detailKn: '',
      detailEn:
          'When plotting y = p(x), zeroes are the x-coordinates of points where '
          'the graph intersects or touches the x-axis (since y = 0 there).\n\n'
          '• Linear graph y = 2x + 3: straight line cutting x-axis at (−3/2, 0).\n'
          '• Quadratic graph y = ax² + bx + c: U-shaped PARABOLA.\n'
          '  – If a > 0: opens UPWARD.   If a < 0: opens DOWNWARD.\n'
          '  – Cuts x-axis at 2 points → 2 distinct real zeroes (e.g. x² − 3x − 4).\n'
          '  – Touches x-axis at 1 point → 1 zero / 2 equal zeroes (e.g. x² − 4x + 4).\n'
          '  – Never meets x-axis → 0 real zeroes.\n'
          '• Cubic curve y = x³ − 4x cuts x-axis at (−2, 0), (0, 0), and (2, 0).',
    ),
    ChapterConcept(
      emoji: '🔗',
      titleKn: '',
      titleEn: '3. Zeroes & Coefficients of a Quadratic (Sec. 2.3, pp. 18–22)',
      detailKn: '',
      detailEn:
          'If α and β are the zeroes of p(x) = ax² + bx + c (a ≠ 0), then:\n'
          '  ax² + bx + c = k(x − α)(x − β) = k[x² − (α + β)x + αβ]\n\n'
          'Comparing coefficients gives:\n'
          '• Sum of zeroes:     α + β = −b/a = −(coefficient of x) / (coefficient of x²)\n'
          '• Product of zeroes: αβ = c/a = (constant term) / (coefficient of x²)\n\n'
          'Note: Always rewrite p(x) in standard descending order first! '
          '(Example: 6x² − 3 − 7x → 6x² − 7x − 3, so a = 6, b = −7, c = −3.)',
    ),
    ChapterConcept(
      emoji: '🛠️',
      titleKn: '',
      titleEn: '4. Constructing a Quadratic Polynomial (p. 21)',
      detailKn: '',
      detailEn:
          'When given the SUM S = α + β and PRODUCT P = αβ of zeroes:\n'
          '  p(x) = k[x² − Sx + P] = k[x² − (α + β)x + αβ],   (k ≠ 0)\n\n'
          'Example: S = −3, P = 2:\n'
          '  p(x) = k(x² − (−3)x + 2) = k(x² + 3x + 2).\n'
          'Taking k = 1 gives x² + 3x + 2.\n\n'
          'Informational cubic reference (not exam-focused):\n'
          'For ax³ + bx² + cx + d with α, β, γ:\n'
          'α + β + γ = −b/a  |  αβ + βγ + γα = c/a  |  αβγ = −d/a.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m2_v1',
      symbol: 'p(k) = 0',
      sound: 'Zero',
      word: 'x-Intercept on y = p(x)',
      wordKn: '',
      wordEn: 'x-Intercept on y = p(x)',
      meaning: 'Linear ax + b: x = −b/a',
      descriptionKn: '',
      descriptionEn: 'Count x-axis touches ONLY',
      emoji: '📍',
    ),
    LearningItem(
      id: 'c10_m2_v2',
      symbol: 'Parabola',
      sound: 'Degree 2',
      word: 'a > 0: Upward · a < 0: Downward',
      wordKn: '',
      wordEn: 'a > 0: Upward · a < 0: Downward',
      meaning: '0, 1, or 2 real zeroes possible',
      descriptionKn: '',
      descriptionEn: 'Never exceeds degree n',
      emoji: '📈',
    ),
    LearningItem(
      id: 'c10_m2_v3',
      symbol: '−b / a',
      sound: 'Sum α + β',
      word: '−(coeff. of x) / (coeff. of x²)',
      wordKn: '',
      wordEn: '−(coeff. of x) / (coeff. of x²)',
      meaning: 'Rewrite standard order first',
      descriptionKn: '',
      descriptionEn: 'Watch negative sign of b!',
      emoji: '➕',
    ),
    LearningItem(
      id: 'c10_m2_v4',
      symbol: 'c / a',
      sound: 'Product αβ',
      word: '(constant term) / (coeff. of x²)',
      wordKn: '',
      wordEn: '(constant term) / (coeff. of x²)',
      meaning: 'In t² − 15: a=1, b=0, c=−15',
      descriptionKn: '',
      descriptionEn: 'Product = −15, Sum = 0',
      emoji: '✖️',
    ),
    LearningItem(
      id: 'c10_m2_v5',
      symbol: 'x² − Sx + P',
      sound: 'Build p(x)',
      word: 'k(x² − (α+β)x + αβ)',
      wordKn: '',
      wordEn: 'k(x² − (α+β)x + αβ)',
      meaning: 'k is any non-zero real number',
      descriptionKn: '',
      descriptionEn: 'Clear fractions by picking k',
      emoji: '🛠️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '✅',
      titleKn: '',
      titleEn: 'Example 1: Verify Zeroes & Coefficients for x² + 7x + 10',
      bodyKn: '',
      bodyEn:
          'Split middle term: x² + 7x + 10 = (x + 2)(x + 5) ⇒ α = −2, β = −5.\n'
          'Here a = 1, b = 7, c = 10:\n'
          '• α + β = −2 + (−5) = −7 = −b/a ✓\n'
          '• αβ = (−2)(−5) = 10 = c/a ✓',
    ),
    ChapterExample(
      emoji: '⚠️',
      titleKn: '',
      titleEn: 'Example 2: Reordering Before Reading a, b, c',
      bodyKn: '',
      bodyEn:
          'For 6x² − 3 − 7x, rewrite as 6x² − 7x − 3 = (2x − 3)(3x + 1).\n'
          'Zeroes: α = 3/2, β = −1/3.\n'
          '• α + β = 9/6 − 2/6 = 7/6 = −(−7)/6 ✓\n'
          '• αβ = (3/2)(−1/3) = −1/2 = −3/6 ✓',
    ),
    ChapterExample(
      emoji: '🎯',
      titleKn: '',
      titleEn: 'Example 3: Special Binomial t² − 15',
      bodyKn: '',
      bodyEn:
          'Write t² − 15 = (t − √15)(t + √15) ⇒ zeroes are +√15 and −√15.\n'
          'Sum = 0 = −0/1 ✓   |   Product = (√15)(−√15) = −15 = −15/1 ✓',
    ),
    ChapterExample(
      emoji: '🔢',
      titleKn: '',
      titleEn: 'Example 4: Clearing Fractions When Building p(x)',
      bodyKn: '',
      bodyEn:
          'Given S = 1/4 and P = −1: p(x) = k(x² − (1/4)x − 1).\n'
          'Choosing k = 4 eliminates fractions cleanly: p(x) = 4x² − x − 4.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn: '[Easy] Find the zero of the linear polynomial p(x) = 2x + 3.',
      hintKn: '',
      hintEn: 'Set 2x + 3 = 0.',
      answerKn: '',
      answerEn: 'x = −3/2.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] A graph y = p(x) touches the x-axis at 1 point and crosses the y-axis at 2 points. Wait — can a function cross y-axis twice? If it cuts x-axis 3 times, how many real zeroes does it have?',
      hintKn: '',
      hintEn: 'Count only x-axis intersections.',
      answerKn: '',
      answerEn:
          'Only x-axis intersections count as zeroes of y = p(x): 1 touch → 1 '
          'zero; 3 intersections → 3 zeroes.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the zeroes of 4u² + 8u and verify the sum and product relations.',
      hintKn: '',
      hintEn: 'Factor out 4u.',
      answerKn: '',
      answerEn:
          '4u² + 8u = 4u(u + 2) = 0 ⇒ u = 0 or u = −2.\n'
          'Sum = −2 = −8/4 ✓  |  Product = 0 = 0/4 ✓.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find a quadratic polynomial whose sum of zeroes is √2 and product of zeroes is 1/3.',
      hintKn: '',
      hintEn: 'p(x) = k(x² − Sx + P); choose k = 3.',
      answerKn: '',
      answerEn:
          'p(x) = k(x² − √2x + 1/3). Taking k = 3 gives 3x² − 3√2x + 1.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the zeroes of x² − 2x − 8 and verify their relationship with coefficients.',
      hintKn: '',
      hintEn: 'Split −2 into −4 and +2.',
      answerKn: '',
      answerEn:
          '(x − 4)(x + 2) = 0 ⇒ α = 4, β = −2.\n'
          'α + β = 2 = −(−2)/1 ✓  |  αβ = −8 = −8/1 ✓.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] State the direction in which the parabola y = −x² + 5x + 6 opens and the maximum number of zeroes it can have.',
      hintKn: '',
      hintEn: 'Look at the sign of a = −1 and degree = 2.',
      answerKn: '',
      answerEn: 'Opens downward (since a = −1 < 0); at most 2 real zeroes.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] If one zero of the quadratic polynomial p(x) = 3x² − 8x + k is the reciprocal of the other, find k.',
      hintKn: '',
      hintEn: 'If α and 1/α are zeroes, product α·(1/α) = 1 = c/a.',
      answerKn: '',
      answerEn:
          'Product of zeroes = α × (1/α) = 1 = k/3 ⇒ k = 3.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] If α and β are zeroes of x² − 5x + 6, compute α² + β² without finding the individual zeroes first.',
      hintKn: '',
      hintEn: 'Use α² + β² = (α + β)² − 2αβ.',
      answerKn: '',
      answerEn:
          'α + β = 5, αβ = 6.\n'
          'α² + β² = 5² − 2(6) = 25 − 12 = 13.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m2_q1',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'What is the maximum number of real zeroes a quadratic polynomial can have?',
      bigDisplay: 'Degree = 2',
      options: ['1', '2', '3', 'Infinitely many'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'A polynomial of degree n has at most n real zeroes; for degree 2, at most 2.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q2',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'What is the zero of the linear polynomial p(x) = 2x + 3?',
      bigDisplay: 'ax + b = 0',
      options: ['3/2', '−3/2', '2/3', '−2/3'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'x = −b/a = −3/2.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q3',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'What is the shape of the graph of a quadratic polynomial y = ax² + bx + c (a ≠ 0)?',
      bigDisplay: 'Graph Shape',
      options: ['Straight line', 'Circle', 'Parabola', 'Triangle'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'A quadratic graph is a U-shaped curve called a parabola.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q4',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'For p(x) = x² + 7x + 10, what is the sum of its zeroes?',
      bigDisplay: 'α + β = −b/a',
      options: ['7', '−7', '10', '−10'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'α + β = −b/a = −7/1 = −7.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m2_q5',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'If the sum and product of zeroes of a quadratic polynomial are 1/4 and −1, which polynomial matches?',
      bigDisplay: 'k(x² − Sx + P)',
      options: [
        '4x² − x − 4',
        '4x² + x − 4',
        'x² − 4x − 1',
        '4x² − x + 4',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'k(x² − (1/4)x − 1); setting k = 4 gives 4x² − x − 4.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q6',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'What are the zeroes of t² − 15?',
      bigDisplay: 't² − 15 = 0',
      options: ['±15', '±√15', '0 and 15', '3 and 5'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 't² = 15 ⇒ t = +√15 or −√15.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q7',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'A parabola y = ax² + bx + c lies completely ABOVE the x-axis. How many real zeroes does it have?',
      bigDisplay: 'Geometrical Meaning',
      options: ['0', '1', '2', '3'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Zeroes occur where y = 0 (x-axis). No x-intercept means 0 real zeroes.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q8',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'Rewrite 6x² − 3 − 7x in standard form and find the product of its zeroes.',
      bigDisplay: 'Standard Order!',
      options: ['−7/6', '7/6', '−1/2', '1/2'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Standard form: 6x² − 7x − 3 ⇒ αβ = c/a = −3/6 = −1/2.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m2_q9',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'If one zero of p(x) = 3x² − 8x + k is the reciprocal of the other, what is k?',
      bigDisplay: 'α · (1/α) = 1',
      options: ['−3', '1/3', '3', '8'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Product = α(1/α) = 1 = c/a = k/3 ⇒ k = 3.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q10',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'If α and β are zeroes of x² − 5x + 6, what is α² + β²?',
      bigDisplay: '(α+β)² − 2αβ',
      options: ['11', '13', '25', '37'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'α + β = 5, αβ = 6 ⇒ α² + β² = 25 − 12 = 13.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q11',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'At which three points does the cubic curve y = x³ − 4x intersect the x-axis?',
      bigDisplay: 'x(x² − 4) = 0',
      options: [
        '(−4, 0), (0, 0), (4, 0)',
        '(−2, 0), (0, 0), (2, 0)',
        '(−1, 0), (0, 0), (1, 0)',
        '(0, −2), (0, 0), (0, 2)',
      ],
      answerIndex: 1,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'x³ − 4x = x(x − 2)(x + 2) = 0 ⇒ x = −2, 0, 2.',
    ),
    CurriculumQuestion(
      id: 'c10m2_q12',
      lessonId: 'c10_en_maths_p1_2627_ch2',
      promptKn: '',
      promptEn: 'If the zeroes themselves (NOT sum and product) are −2 and 5, which quadratic polynomial has these zeroes?',
      bigDisplay: '(x − α)(x − β)',
      options: [
        'x² − 3x − 10',
        'x² + 3x − 10',
        'x² − 2x + 5',
        'x² + 2x − 5',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'S = −2 + 5 = 3; P = (−2)(5) = −10 ⇒ x² − 3x − 10.',
    ),
  ],
);
