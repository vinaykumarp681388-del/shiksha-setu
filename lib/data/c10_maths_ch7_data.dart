import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Chapter 7:
/// `Coordinate Geometry` (`ktbs_c10_en_maths_p1_2026_27`, `order: 7`, pp. 98–111).
/// KTBS/NCERT Rationalized Edition (2024-25 to 2026-27).
/// Note: Excludes Area of a Triangle using coordinates (old Sec. 7.4 / Ex. 7.3,
/// removed in the rationalized edition).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh7En = ChapterLearningContent(
  id: 'c10_en_maths_p1_2627_ch7',
  textbookId: 'ktbs_c10_en_maths_p1_2026_27',
  chapterOrder: 7,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 7: Coordinate Geometry',
  summaryKn: '',
  summaryEn:
      'Coordinate geometry connects algebra with shapes on the Cartesian plane. '
      'In this chapter, you will master the Distance Formula (including '
      'distance from the origin), collinearity and quadrilateral tests, the '
      'Section Formula for internal division (plus the k : 1 ratio shortcut), '
      'trisection points, and the Mid-point Formula.',
  concepts: [
    ChapterConcept(
      emoji: '📏',
      titleKn: '',
      titleEn: '1. Cartesian Recap & Distance Formula (Sec. 7.1–7.2, pp. 98–105)',
      detailKn: '',
      detailEn:
          '• Abscissa = x-coordinate | Ordinate = y-coordinate | Origin = (0, 0).\n'
          '• Point on x-axis: (x, 0)  |  Point on y-axis: (0, y).\n\n'
          'Distance Formula between P(x₁, y₁) and Q(x₂, y₂):\n'
          '  PQ = √[(x₂ − x₁)² + (y₂ − y₁)²]\n'
          '  (Always non-negative; order does not matter since (x₁ − x₂)² = (x₂ − x₁)².)\n\n'
          'Special case — Distance of P(x, y) from Origin O(0, 0):\n'
          '  OP = √(x² + y²)',
    ),
    ChapterConcept(
      emoji: '🔷',
      titleKn: '',
      titleEn: '2. Testing Collinearity & Shapes with Distance (pp. 102–105)',
      detailKn: '',
      detailEn:
          '• Collinear points A, B, C: sum of the two smaller distances equals '
          'the largest (e.g., AB + BC = AC).\n'
          '• Triangle: sum of any two sides > third side. Check equal sides '
          '(isosceles/equilateral) or Pythagoras condition (right triangle).\n'
          '• Parallelogram: opposite sides equal (AB = CD and BC = AD).\n'
          '• Rectangle: opposite sides equal AND diagonals equal (AC = BD).\n'
          '• Rhombus: all four sides equal (AB = BC = CD = DA).\n'
          '• Square: all four sides equal AND diagonals equal (AC = BD).\n'
          '• Area of a rhombus = ½ × (product of its diagonals).',
    ),
    ChapterConcept(
      emoji: '✂️',
      titleKn: '',
      titleEn: '3. Section Formula & k : 1 Shortcut (Sec. 7.3, pp. 106–110)',
      detailKn: '',
      detailEn:
          'If P(x, y) divides the segment joining A(x₁, y₁) and B(x₂, y₂) '
          'internally in ratio m₁ : m₂ (PA : PB = m₁ : m₂):\n'
          '  x = (m₁x₂ + m₂x₁) / (m₁ + m₂)\n'
          '  y = (m₁y₂ + m₂y₁) / (m₁ + m₂)\n'
          '(Notice the cross-pairing: m₁ multiplies B’s coordinates, m₂ '
          'multiplies A’s coordinates.)\n\n'
          'Unknown Ratio Shortcut (assume k : 1):\n'
          '  P = ( (kx₂ + x₁)/(k + 1),  (ky₂ + y₁)/(k + 1) )',
    ),
    ChapterConcept(
      emoji: '🎯',
      titleKn: '',
      titleEn: '4. Mid-Point, Trisection & AP = (3/7)AB Trap (pp. 108–110)',
      detailKn: '',
      detailEn:
          '• Mid-point Formula (special case m₁ = m₂ = 1):\n'
          '  M(x, y) = ( (x₁ + x₂)/2,  (y₁ + y₂)/2 )\n'
          '• Parallelogram Diagonal Property: diagonals bisect each other '
          '(their mid-points coincide).\n'
          '• Trisection points P and Q divide AB into 3 equal parts:\n'
          '  P divides AB in 1 : 2   |   Q divides AB in 2 : 1.\n'
          '• ⚠️ Classic Ex. 7.2 Q8 Trap: If AP = (3/7)AB, then PB = AB − AP = '
          '4/7 AB, so ratio AP : PB = 3 : 4 (NOT 3 : 7!).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m7_v1',
      symbol: '√(Δx²+Δy²)',
      sound: 'Distance',
      word: 'PQ = √[(x₂−x₁)² + (y₂−y₁)²]',
      wordKn: '',
      wordEn: 'PQ = √[(x₂−x₁)² + (y₂−y₁)²]',
      meaning: 'From origin: OP = √(x² + y²)',
      descriptionKn: '',
      descriptionEn: 'Remember: (−4)² = +16',
      emoji: '📏',
    ),
    LearningItem(
      id: 'c10_m7_v2',
      symbol: 'AB+BC=AC',
      sound: 'Collinear',
      word: 'Check Diagonals for Squares!',
      wordKn: '',
      wordEn: 'Check Diagonals for Squares!',
      meaning: 'Equal diagonals turn rhombus→square',
      descriptionKn: '',
      descriptionEn: 'And parallelogram → rectangle',
      emoji: '🔷',
    ),
    LearningItem(
      id: 'c10_m7_v3',
      symbol: 'm₁:m₂',
      sound: 'Section Rule',
      word: '((m₁x₂+m₂x₁)/(m₁+m₂), ...)',
      wordKn: '',
      wordEn: '((m₁x₂+m₂x₁)/(m₁+m₂), ...)',
      meaning: 'Cross-multiply opposite ends',
      descriptionKn: '',
      descriptionEn: 'Ratio unknown? Use k : 1',
      emoji: '✂️',
    ),
    LearningItem(
      id: 'c10_m7_v4',
      symbol: 'M',
      sound: 'Mid-Point',
      word: '((x₁+x₂)/2, (y₁+y₂)/2)',
      wordKn: '',
      wordEn: '((x₁+x₂)/2, (y₁+y₂)/2)',
      meaning: 'Diagonals of ∥gm share mid-point',
      descriptionKn: '',
      descriptionEn: 'Circle centre = diameter mid-point',
      emoji: '🎯',
    ),
    LearningItem(
      id: 'c10_m7_v5',
      symbol: '3 : 4',
      sound: 'AP=(3/7)AB',
      word: 'Subtract 7 − 3 = 4 Parts!',
      wordKn: '',
      wordEn: 'Subtract 7 − 3 = 4 Parts!',
      meaning: 'Trisection: 1 : 2 and 2 : 1',
      descriptionKn: '',
      descriptionEn: 'Rhombus area = ½ × d₁ × d₂',
      emoji: '⚠️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '📍',
      titleKn: '',
      titleEn: 'Example 1: Equidistant Point on the y-Axis',
      bodyKn: '',
      bodyEn:
          'Find P(0, y) equidistant from A(6, 5) and B(−4, 3). Set PA² = PB²:\n'
          '36 + (5 − y)² = 16 + (3 − y)²\n'
          '61 − 10y + y² = 25 − 6y + y² ⇒ 36 = 4y ⇒ y = 9.\n'
          'Required point: (0, 9).',
    ),
    ChapterExample(
      emoji: '✂️',
      titleKn: '',
      titleEn: 'Example 2: Section Formula in Ratio 3 : 1',
      bodyKn: '',
      bodyEn:
          'Divide (4, −3) and (8, 5) internally in ratio 3 : 1:\n'
          'x = (3×8 + 1×4)/(3 + 1) = 28/4 = 7\n'
          'y = (3×5 + 1×(−3))/(3 + 1) = 12/4 = 3.\n'
          'Required point: (7, 3).',
    ),
    ChapterExample(
      emoji: '🔑',
      titleKn: '',
      titleEn: 'Example 3: Finding Ratio Using k : 1',
      bodyKn: '',
      bodyEn:
          'In what ratio does (−4, 6) divide A(−6, 10) and B(3, −8)?\n'
          'Equate x: −4 = (3k − 6)/(k + 1) ⇒ −4k − 4 = 3k − 6 ⇒ 7k = 2 ⇒ k = 2/7.\n'
          'Check y: (−8(2/7) + 10)/(9/7) = (54/7)/(9/7) = 6 ✓.\n'
          'Ratio is 2 : 7.',
    ),
    ChapterExample(
      emoji: '🏫',
      titleKn: '',
      titleEn: 'Example 4: Distance Between Two Towns (Ex. 7.1)',
      bodyKn: '',
      bodyEn:
          'Town B lies 36 km east and 15 km north of Town A(0, 0), giving '
          'B(36, 15). Distance AB = √(36² + 15²) = √(1296 + 225) = √1521 = 39 km.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Find the distance of the point P(3, 4) from the origin O(0, 0).',
      hintKn: '',
      hintEn: 'Use OP = √(x² + y²).',
      answerKn: '',
      answerEn: 'OP = √(3² + 4²) = √(9 + 16) = √25 = 5 units.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Find the distance between the symbolic points (a, b) and (−a, −b).',
      hintKn: '',
      hintEn: 'Δx = −2a, Δy = −2b.',
      answerKn: '',
      answerEn:
          '√[(−2a)² + (−2b)²] = √(4a² + 4b²) = 2√(a² + b²).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the distance between the two towns located at (0, 0) and (36, 15).',
      hintKn: '',
      hintEn: 'Compute √(36² + 15²).',
      answerKn: '',
      answerEn: '√(1296 + 225) = √1521 = 39 units.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the values of y for which the distance between P(2, −3) and Q(10, y) is 10 units.',
      hintKn: '',
      hintEn: '8² + (y + 3)² = 100.',
      answerKn: '',
      answerEn: '(y + 3)² = 36 ⇒ y + 3 = ±6 ⇒ y = 3 or y = −9.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the coordinates of point A, where AB is a diameter of a circle with centre (2, −3) and B(1, 4).',
      hintKn: '',
      hintEn: 'Centre is the mid-point of A(x, y) and B(1, 4).',
      answerKn: '',
      answerEn:
          '(x + 1)/2 = 2 ⇒ x = 3; (y + 4)/2 = −3 ⇒ y = −10. So A = (3, −10).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the ratio in which the x-axis divides the line segment joining A(1, −5) and B(−4, 5).',
      hintKn: '',
      hintEn: 'On x-axis, y = 0; assume ratio k : 1.',
      answerKn: '',
      answerEn: '0 = (5k − 5)/(k + 1) ⇒ k = 1 ⇒ ratio is 1 : 1.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] If A(−2, −2) and B(2, −4), find the coordinates of P such that AP = (3/7)AB and P lies on segment AB.',
      hintKn: '',
      hintEn: 'Convert AP = (3/7)AB into AP : PB = 3 : 4 first!',
      answerKn: '',
      answerEn:
          'x = (3×2 + 4×(−2))/7 = −2/7\n'
          'y = (3×(−4) + 4×(−2))/7 = −20/7.\n'
          'So P = (−2/7, −20/7).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Find the area of a rhombus whose vertices taken in order are (3, 0), (4, 5), (−1, 4), and (−2, −1).',
      hintKn: '',
      hintEn: 'Compute both diagonals d₁ and d₂; Area = ½ × d₁ × d₂.',
      answerKn: '',
      answerEn:
          'd₁ = √[(−1 − 3)² + (4 − 0)²] = √32 = 4√2.\n'
          'd₂ = √[(−2 − 4)² + (−1 − 5)²] = √72 = 6√2.\n'
          'Area = ½ × 4√2 × 6√2 = 24 sq. units.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m7_q1',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'What is the distance of the point P(3, 4) from the origin O(0, 0)?',
      bigDisplay: 'OP = √(x² + y²)',
      options: ['3', '4', '5', '7'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'OP = √(3² + 4²) = √25 = 5.',
    ),
    CurriculumQuestion(
      id: 'c10m7_q2',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'What is the standard form of ANY point lying on the y-axis?',
      bigDisplay: 'Axes',
      options: ['(x, 0)', '(0, y)', '(x, x)', '(1, y)'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Every point on the y-axis has x-coordinate (abscissa) = 0: (0, y).',
    ),
    CurriculumQuestion(
      id: 'c10m7_q3',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'What is the mid-point of the segment joining (2, 6) and (8, 4)?',
      bigDisplay: 'Mid-Point',
      options: ['(5, 5)', '(6, 2)', '(10, 10)', '(4, 6)'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'M = ((2 + 8)/2, (6 + 4)/2) = (5, 5).',
    ),
    CurriculumQuestion(
      id: 'c10m7_q4',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'What is the distance between the two towns located at (0, 0) and (36, 15)?',
      bigDisplay: 'Ex. 7.1',
      options: ['21 units', '36 units', '39 units', '51 units'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '√(36² + 15²) = √(1296 + 225) = √1521 = 39.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m7_q5',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'Find the point dividing (4, −3) and (8, 5) internally in the ratio 3 : 1.',
      bigDisplay: 'Section Formula',
      options: ['(5, −1)', '(6, 1)', '(7, 3)', '(8, 5)'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'x = (24 + 4)/4 = 7; y = (15 − 3)/4 = 3 → (7, 3).',
    ),
    CurriculumQuestion(
      id: 'c10m7_q6',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'What is the distance between the symbolic points (a, b) and (−a, −b)?',
      bigDisplay: 'Distance Formula',
      options: [
        '√(a² + b²)',
        '2√(a² + b²)',
        '4(a² + b²)',
        '0',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '√[(−2a)² + (−2b)²] = √(4(a² + b²)) = 2√(a² + b²).',
    ),
    CurriculumQuestion(
      id: 'c10m7_q7',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'Which point on the y-axis is equidistant from A(6, 5) and B(−4, 3)?',
      bigDisplay: 'PA = PB',
      options: ['(0, 5)', '(0, 7)', '(0, 9)', '(9, 0)'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '61 − 10y = 25 − 6y ⇒ 4y = 36 ⇒ y = 9 → (0, 9).',
    ),
    CurriculumQuestion(
      id: 'c10m7_q8',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'If P(2, −3) and Q(10, y) are 10 units apart, which values of y satisfy this?',
      bigDisplay: 'PQ = 10',
      options: ['y = 3 or −9', 'y = −3 or 9', 'y = 6 or −6', 'y = 10 or −10'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '64 + (y + 3)² = 100 ⇒ y + 3 = ±6 ⇒ y = 3 or y = −9.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m7_q9',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'In what ratio does (−4, 6) divide the segment joining A(−6, 10) and B(3, −8)?',
      bigDisplay: 'k : 1 Method',
      options: ['1 : 2', '2 : 5', '2 : 7', '3 : 4'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '−4 = (3k − 6)/(k + 1) ⇒ 7k = 2 ⇒ ratio 2 : 7.',
    ),
    CurriculumQuestion(
      id: 'c10m7_q10',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'If AP = (3/7)AB with P on segment AB, what ratio AP : PB must be substituted into the Section Formula?',
      bigDisplay: 'Common Trap!',
      options: ['3 : 7', '3 : 4', '4 : 3', '7 : 3'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'PB = AB − AP = 7 − 3 = 4 parts ⇒ AP : PB = 3 : 4 (not 3 : 7!).',
    ),
    CurriculumQuestion(
      id: 'c10m7_q11',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'What is the area of the rhombus with vertices (3, 0), (4, 5), (−1, 4), and (−2, −1)?',
      bigDisplay: '½ × d₁ × d₂',
      options: ['12 sq. units', '24 sq. units', '32 sq. units', '48 sq. units'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'd₁ = 4√2, d₂ = 6√2 ⇒ Area = ½ × 4√2 × 6√2 = 24 sq. units.',
    ),
    CurriculumQuestion(
      id: 'c10m7_q12',
      lessonId: 'c10_en_maths_p1_2627_ch7',
      promptKn: '',
      promptEn: 'To prove four vertices form a SQUARE (and NOT merely a rhombus), what extra check is REQUIRED beyond showing all four sides are equal?',
      bigDisplay: 'Shape Test',
      options: [
        'Compare both diagonals (AC = BD)',
        'Check one angle is acute',
        'Verify sum of sides > 0',
        'Check coordinates are positive',
      ],
      answerIndex: 0,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'A square requires all 4 sides equal AND both diagonals equal (AC = BD).',
    ),
  ],
);
