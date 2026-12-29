import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Printed Chapter 11:
/// `Areas Related to Circles` (`ktbs_c10_en_maths_p2_2026_27`, `order: 4`,
/// DIKSHA `do_31467347746227814411098`, QR `1062CH12`).
/// Note: PDF p. 1 prints `154` (legacy carryover); pp. 2–7 print `43–48`.
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh11En = ChapterLearningContent(
  id: 'c10_en_maths_p2_2627_ch11',
  textbookId: 'ktbs_c10_en_maths_p2_2026_27',
  chapterOrder: 4,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 11: Areas Related to Circles',
  summaryKn: '',
  summaryEn:
      'Many everyday objects—clocks, umbrellas, car wipers, brooches, and round '
      'table covers—use circular arcs, sectors, and segments. In this chapter, '
      'you will learn how to compute arc lengths, minor and major sector areas, '
      'and minor and major segment areas using central angle θ and radius r.',
  concepts: [
    ChapterConcept(
      emoji: '🥧',
      titleKn: '',
      titleEn: '1. Sectors & Arc Length (Sec. 11.1, pp. 42–44)',
      detailKn: '',
      detailEn:
          'A SECTOR is the region enclosed by two radii and the corresponding arc.\n'
          '• Minor sector has central angle θ (< 180°).\n'
          '• Major sector has central angle (360° − θ).\n\n'
          'Formulas (angle θ in degrees, radius r):\n'
          '• Length of arc:  l = (θ / 360°) × 2πr\n'
          '• Area of minor sector:  A = (θ / 360°) × πr²\n'
          '• Area of major sector = πr² − Area of minor sector\n'
          '• Tip: When θ = 90° (quadrant), A = πr²/4; when θ = 180° (semicircle), A = πr²/2.',
    ),
    ChapterConcept(
      emoji: '🌗',
      titleKn: '',
      titleEn: '2. Segments of a Circle (Sec. 11.1, pp. 43–45)',
      detailKn: '',
      detailEn:
          'A SEGMENT is the region enclosed between a chord and its corresponding arc.\n'
          '• Minor segment area = Area of minor sector − Area of △OAB\n'
          '• Major segment area = πr² − Area of minor segment\n\n'
          'Quick triangle area formulas inside circle of radius r:\n'
          '• When θ = 60° (equilateral △OAB): Area = (√3 / 4) r²\n'
          '• When θ = 90° (right isosceles △OAB): Area = (1 / 2) r²\n'
          '• When θ = 120°: drop perpendicular OM ⊥ AB to find height r/2 and '
          'base r√3 ⇒ Area = (√3 / 4) r²!',
    ),
    ChapterConcept(
      emoji: '⏱️',
      titleKn: '',
      titleEn: '3. Everyday Angle Shortcuts (Ex. 11.1, pp. 46–47)',
      detailKn: '',
      detailEn:
          '• Clock minute hand: sweeps 360° in 60 min ⇒ 6° per minute '
          '(so 5 min = 30°, 15 min = 90°).\n'
          '• Equally spaced umbrella ribs (n ribs): angle between adjacent ribs = 360° / n '
          '(for 8 ribs: 45°).\n'
          '• Value of π: use 22/7 when radius is a multiple of 7, or 3.14 when '
          'specified in the problem.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m11_v1',
      symbol: 'l=(θ/360)2πr',
      sound: 'Arc Length',
      word: 'Fraction of circumference',
      wordKn: '',
      wordEn: 'Fraction of circumference',
      meaning: 'Proportional to central angle θ',
      descriptionKn: '',
      descriptionEn: 'For θ = 60°, arc = 1/6 of 2πr',
      emoji: '➰',
    ),
    LearningItem(
      id: 'c10_m11_v2',
      symbol: '(θ/360)πr²',
      sound: 'Sector Area',
      word: 'Minor sector formula',
      wordKn: '',
      wordEn: 'Minor sector formula',
      meaning: 'Major sector = πr² − Minor sector',
      descriptionKn: '',
      descriptionEn: 'Also written (θ/720) × 2πr²',
      emoji: '🥧',
    ),
    LearningItem(
      id: 'c10_m11_v3',
      symbol: 'Segment',
      sound: 'Sector − △',
      word: 'Area = Sector − Area(△OAB)',
      wordKn: '',
      wordEn: 'Area = Sector − Area(△OAB)',
      meaning: 'Major segment = πr² − Minor segment',
      descriptionKn: '',
      descriptionEn: 'Remember 60°/120° △ area = (√3/4)r²',
      emoji: '🌗',
    ),
    LearningItem(
      id: 'c10_m11_v4',
      symbol: '6° / min',
      sound: 'Clock Hand',
      word: '5 min = 30° · 10 min = 60°',
      wordKn: '',
      wordEn: '5 min = 30° · 10 min = 60°',
      meaning: 'Minute hand sweeps 360° in 60 min',
      descriptionKn: '',
      descriptionEn: 'Swept region is a circular sector',
      emoji: '🕰️',
    ),
    LearningItem(
      id: 'c10_m11_v5',
      symbol: 'Quadrant',
      sound: 'θ = 90°',
      word: 'Area = πr² / 4',
      wordKn: '',
      wordEn: 'Area = πr² / 4',
      meaning: 'One-fourth of a full circle',
      descriptionKn: '',
      descriptionEn: 'Common in corner-tied animal problems',
      emoji: '📐',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🥧',
      titleKn: '',
      titleEn: 'Example 1: Minor & Major Sector (Ex. 1, p. 44)',
      bodyKn: '',
      bodyEn:
          'Circle radius r = 4 cm, θ = 30°, π = 3.14.\n'
          'Minor sector = (30/360) × 3.14 × 4² = 50.24 / 12 ≈ 4.19 cm².\n'
          'Major sector = πr² − 4.19 = 50.24 − 4.19 = 46.05 cm² ≈ 46.1 cm².',
    ),
    ChapterExample(
      emoji: '🌗',
      titleKn: '',
      titleEn: 'Example 2: Segment With 120° Angle (Ex. 2, pp. 44–45)',
      bodyKn: '',
      bodyEn:
          'r = 21 cm, ∠AOB = 120°, π = 22/7.\n'
          'Sector area = (120/360) × (22/7) × 21² = 22 × 21 = 462 cm².\n'
          'Drop OM ⊥ AB: OM = 21/2, AM = 21√3/2 ⇒ AB = 21√3.\n'
          'Area(△OAB) = 1/2 × 21√3 × 21/2 = 441√3/4 cm².\n'
          'Segment area = 462 − 441√3/4 = (21/4)(88 − 21√3) cm².',
    ),
    ChapterExample(
      emoji: '🕰️',
      titleKn: '',
      titleEn: 'Example 3: Area Swept by Minute Hand (Ex. 11.1 Q3)',
      bodyKn: '',
      bodyEn:
          'Length r = 14 cm, time = 5 min.\n'
          'Angle θ = (5/60) × 360° = 30°.\n'
          'Area = (30/360) × (22/7) × 14 × 14 = (1/12) × 616 = 154/3 cm².',
    ),
    ChapterExample(
      emoji: '🐴',
      titleKn: '',
      titleEn: 'Example 4: Grazing Area Increase (Ex. 11.1 Q8)',
      bodyKn: '',
      bodyEn:
          'A horse tied at a corner of a 15 m square field sweeps a 90° quadrant (π = 3.14):\n'
          'With 5 m rope: (1/4) × 3.14 × 25 = 19.625 m².\n'
          'With 10 m rope: (1/4) × 3.14 × 100 = 78.5 m².\n'
          'Increase in grazing area = 78.5 − 19.625 = 58.875 m².',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Find the area of a sector of a circle with radius 6 cm if angle of the sector is 60° (Ex. 11.1 Q1).',
      hintKn: '',
      hintEn: 'Use (θ/360°) × (22/7) × r².',
      answerKn: '',
      answerEn: '(60/360) × (22/7) × 36 = (1/6) × (792/7) = 132/7 cm².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Find the area of a quadrant of a circle whose circumference is 22 cm (Ex. 11.1 Q2).',
      hintKn: '',
      hintEn: 'First find r from 2πr = 22.',
      answerKn: '',
      answerEn:
          '2 × (22/7) × r = 22 ⇒ r = 7/2 cm.\n'
          'Quadrant area = (1/4) × (22/7) × (49/4) = 77/8 cm² (9.625 cm²).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A chord of a circle of radius 10 cm subtends a right angle at the centre. Find the area of the minor segment and major sector (π = 3.14, Ex. 11.1 Q4).',
      hintKn: '',
      hintEn: 'Minor sector = πr²/4; right △OAB = r²/2.',
      answerKn: '',
      answerEn:
          'Minor sector = (1/4) × 3.14 × 100 = 78.5 cm².\n'
          'Area(△OAB) = 1/2 × 10 × 10 = 50 cm².\n'
          'Minor segment = 78.5 − 50 = 28.5 cm².\n'
          'Major sector = 314 − 78.5 = 235.5 cm².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] In a circle of radius 21 cm, an arc subtends 60° at the centre. Find (i) arc length, (ii) sector area, and (iii) minor segment area (Ex. 11.1 Q5).',
      hintKn: '',
      hintEn: 'At 60°, △OAB is equilateral with area (√3/4)r².',
      answerKn: '',
      answerEn:
          '(i) Arc = (60/360) × 2 × (22/7) × 21 = 22 cm.\n'
          '(ii) Sector = (60/360) × (22/7) × 441 = 231 cm².\n'
          '(iii) Segment = (231 − 441√3/4) cm².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] An umbrella has 8 equally spaced ribs forming a flat circle of radius 45 cm. Find the area between two consecutive ribs (Ex. 11.1 Q10).',
      hintKn: '',
      hintEn: 'Central angle between consecutive ribs = 360° / 8 = 45°.',
      answerKn: '',
      answerEn: 'Area = (1/8) × (22/7) × 45² = (11 × 2025) / 28 = 22275/28 cm².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Write the expression for the area of a sector of angle p (in degrees) of a circle with radius R (Ex. 11.1 Q14).',
      hintKn: '',
      hintEn: 'Multiply and divide (p/360)πR² by 2 if needed to match options.',
      answerKn: '',
      answerEn: '(p / 360) × πR² = (p / 720) × 2πR².',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] A brooch of diameter 35 mm is made with silver wire around its rim and 5 diameters dividing it into 10 equal sectors. Find total wire length and each sector’s area.',
      hintKn: '',
      hintEn: 'Wire = circumference + 5 × diameter.',
      answerKn: '',
      answerEn:
          'Wire length = (22/7) × 35 + 5 × 35 = 110 + 175 = 285 mm.\n'
          'Area of each sector = (1/10) × (22/7) × (35/2)² = 385/4 mm² (96.25 mm²).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Two non-overlapping car wipers of length 25 cm sweep through 115°. Find the total area cleaned in one sweep (π = 22/7, Ex. 11.1 Q11).',
      hintKn: '',
      hintEn: 'Multiply the single-sector area by 2.',
      answerKn: '',
      answerEn:
          'Area = 2 × (115/360) × (22/7) × 625 = (23 × 11 × 625) / (18 × 7) = 158125/126 cm².',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m11_q1',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'Area of a sector of angle p (in degrees) of a circle with radius R is (Ex. 11.1 Q14):',
      bigDisplay: 'Formula',
      options: [
        '(p / 180) × 2πR',
        '(p / 180) × πR²',
        '(p / 360) × 2πR',
        '(p / 720) × 2πR²',
      ],
      answerIndex: 3,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: '(p / 720) × 2πR² simplifies directly to (p / 360) × πR².',
    ),
    CurriculumQuestion(
      id: 'c10m11_q2',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'What angle does the minute hand of a clock sweep in 5 minutes?',
      bigDisplay: '60 min = 360°',
      options: ['15°', '30°', '45°', '60°'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(5 / 60) × 360° = 30°.',
    ),
    CurriculumQuestion(
      id: 'c10m11_q3',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'Find the area of a sector of radius 6 cm and central angle 60° (π = 22/7, Ex. 11.1 Q1).',
      bigDisplay: 'r = 6, θ = 60°',
      options: ['132/7 cm²', '66/7 cm²', '22 cm²', '36 cm²'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(60/360) × (22/7) × 36 = 132/7 cm².',
    ),
    CurriculumQuestion(
      id: 'c10m11_q4',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'The area of a minor segment equals:',
      bigDisplay: 'Definition',
      options: [
        'Minor sector + Area(△OAB)',
        'Minor sector − Area(△OAB)',
        'Circumference − chord length',
        'πr² / 2',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Removing the central triangle from the sector leaves the minor segment.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m11_q5',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'Find the area of a quadrant of a circle whose circumference is 22 cm (Ex. 11.1 Q2).',
      bigDisplay: '2πr = 22 cm',
      options: ['77/8 cm²', '77/4 cm²', '77/2 cm²', '154 cm²'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'r = 7/2 cm ⇒ (1/4)(22/7)(49/4) = 77/8 cm².',
    ),
    CurriculumQuestion(
      id: 'c10m11_q6',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'A 14 cm clock minute hand sweeps for 5 minutes. What area does it describe (Ex. 11.1 Q3)?',
      bigDisplay: 'r = 14, θ = 30°',
      options: ['154/3 cm²', '154 cm²', '77/3 cm²', '22/3 cm²'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(30/360) × (22/7) × 196 = 154/3 cm².',
    ),
    CurriculumQuestion(
      id: 'c10m11_q7',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'An arc in a circle of radius 21 cm subtends 60° at the centre. What is the length of the arc (Ex. 11.1 Q5)?',
      bigDisplay: 'l = (θ/360)2πr',
      options: ['11 cm', '22 cm', '44 cm', '231 cm'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(60/360) × 2 × (22/7) × 21 = 22 cm.',
    ),
    CurriculumQuestion(
      id: 'c10m11_q8',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'A chord of radius 10 cm subtends 90° at the centre. Find the minor segment area (π = 3.14, Ex. 11.1 Q4).',
      bigDisplay: 'r = 10, θ = 90°',
      options: ['28.5 cm²', '50 cm²', '78.5 cm²', '235.5 cm²'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '78.5 − 50 = 28.5 cm².',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m11_q9',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'A horse is tied at a corner of a square field with a 5 m rope. If the rope doubles to 10 m, by how much does grazing area increase (π = 3.14, Ex. 11.1 Q8)?',
      bigDisplay: 'Quadrant r: 5 → 10',
      options: ['19.625 m²', '39.25 m²', '58.875 m²', '78.5 m²'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '78.5 − 19.625 = 58.875 m².',
    ),
    CurriculumQuestion(
      id: 'c10m11_q10',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'Find the area of the segment of a circle of radius 21 cm if ∠AOB = 120° (Ex. 2).',
      bigDisplay: 'r = 21, θ = 120°',
      options: [
        '(21/4)(88 − 21√3) cm²',
        '(21/4)(88 + 21√3) cm²',
        '462 cm²',
        '231 cm²',
      ],
      answerIndex: 0,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Sector 462 − triangle 441√3/4 = (21/4)(88 − 21√3) cm².',
    ),
    CurriculumQuestion(
      id: 'c10m11_q11',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'A circular brooch of diameter 35 mm uses 5 diameters of silver wire across it plus the rim. Find total wire length (Ex. 11.1 Q9).',
      bigDisplay: 'C + 5d',
      options: ['110 mm', '175 mm', '285 mm', '385 mm'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Circumference (22/7)×35 = 110 mm + 5×35 = 175 mm → 285 mm.',
    ),
    CurriculumQuestion(
      id: 'c10m11_q12',
      lessonId: 'c10_en_maths_p2_2627_ch11',
      promptKn: '',
      promptEn: 'An umbrella has 8 equally spaced ribs of radius 45 cm. What is the area between two adjacent ribs (Ex. 11.1 Q10)?',
      bigDisplay: 'θ = 360° / 8 = 45°',
      options: ['22275/28 cm²', '22275/14 cm²', '45 × 22/7 cm²', '2025/8 cm²'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(1/8) × (22/7) × 2025 = 22275/28 cm².',
    ),
  ],
);
