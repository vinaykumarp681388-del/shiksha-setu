import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Chapter 6:
/// `Triangles` (`ktbs_c10_en_maths_p1_2026_27`, `order: 6`, pp. 72–96).
/// KTBS/NCERT Rationalized Edition (2024-25 to 2026-27).
/// Note: Excludes Areas of Similar Triangles and Pythagoras Theorem proof
/// (removed in the rationalized edition).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh6En = ChapterLearningContent(
  id: 'c10_en_maths_p1_2627_ch6',
  textbookId: 'ktbs_c10_en_maths_p1_2026_27',
  chapterOrder: 6,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 6: Triangles',
  summaryKn: '',
  summaryEn:
      'Similar figures share the same shape even when their sizes differ. In '
      'this chapter, you will contrast similarity with congruence, prove and '
      'apply the Basic Proportionality Theorem (Thales Theorem) and its '
      'converse, and master the AAA/AA, SSS, and SAS criteria for triangle '
      'similarity.',
  concepts: [
    ChapterConcept(
      emoji: '🔷',
      titleKn: '',
      titleEn: '1. Similar vs. Congruent Figures (Sec. 6.1–6.2, pp. 72–77)',
      detailKn: '',
      detailEn:
          '• Congruent figures: same shape AND same size.\n'
          '• Similar figures (~): same shape, NOT necessarily the same size.\n'
          '• Every pair of congruent figures is similar, but similar figures '
          'need not be congruent.\n'
          '• Always similar: ALL circles, ALL squares, ALL equilateral triangles.\n\n'
          'Two polygons with the same number of sides are similar if BOTH hold:\n'
          '(i) Corresponding angles are equal, AND\n'
          '(ii) Corresponding sides are in the same ratio (scale factor).\n'
          '(A square and rhombus have proportional sides but unequal angles → '
          'NOT similar; a square and rectangle have equal angles but unequal '
          'ratios → NOT similar.)',
    ),
    ChapterConcept(
      emoji: '📐',
      titleKn: '',
      titleEn: '2. BPT / Thales Theorem & Converse (Sec. 6.3, pp. 78–84)',
      detailKn: '',
      detailEn:
          '• Theorem 6.1 (Basic Proportionality Theorem / Thales Theorem): If a '
          'line is drawn parallel to one side of a triangle to intersect the '
          'other two sides in distinct points, the other two sides are divided '
          'in the same ratio.\n'
          '  In △ABC, if DE ∥ BC (D on AB, E on AC):\n'
          '    AD / DB = AE / EC\n'
          '  Corollaries (adding 1 to both sides):\n'
          '    AD / AB = AE / AC   and   DB / AB = EC / AC\n\n'
          '• Theorem 6.2 (Converse of BPT): If a line divides any two sides of '
          'a triangle in the same ratio (AD / DB = AE / EC), then the line is '
          'parallel to the third side (DE ∥ BC).',
    ),
    ChapterConcept(
      emoji: '📏',
      titleKn: '',
      titleEn: '3. Formal Proof of Thales Theorem (4–5 Marks Exam Classic)',
      detailKn: '',
      detailEn:
          'Given: △ABC with DE ∥ BC intersecting AB at D and AC at E.\n'
          'To Prove: AD / DB = AE / EC.\n'
          'Construction: Join BE and CD; draw DM ⊥ AC and EN ⊥ AB.\n\n'
          'Proof:\n'
          '1. Area(△ADE) / Area(△BDE) = [(½)·AD·EN] / [(½)·DB·EN] = AD / DB.\n'
          '2. Area(△ADE) / Area(△DEC) = [(½)·AE·DM] / [(½)·EC·DM] = AE / EC.\n'
          '3. △BDE and △DEC stand on the same base DE and between the same '
          'parallels DE and BC ⇒ Area(△BDE) = Area(△DEC).\n'
          '4. From (1), (2), and (3): AD / DB = AE / EC. (Hence proved.)',
    ),
    ChapterConcept(
      emoji: '✅',
      titleKn: '',
      titleEn: '4. Three Similarity Criteria for Triangles (Sec. 6.4, pp. 84–95)',
      detailKn: '',
      detailEn:
          'For triangles, checking just one of these three criteria suffices:\n'
          '• Theorem 6.3 — AAA (or AA) Criterion: If corresponding angles are '
          'equal (even 2 pairs, since the 3rd automatically follows from 180°), '
          'then corresponding sides are proportional and the triangles are similar.\n'
          '• Theorem 6.4 — SSS Criterion: If all three pairs of corresponding '
          'sides are proportional, the corresponding angles are equal and the '
          'triangles are similar.\n'
          '• Theorem 6.5 — SAS Criterion: If one angle of a triangle equals one '
          'angle of another and the sides INCLUDING these angles are '
          'proportional, then the triangles are similar.\n\n'
          '⚠️ Vertex order matters strictly! Writing △ABC ∼ △PQR means '
          '∠A = ∠P, ∠B = ∠Q, ∠C = ∠R and AB/PQ = BC/QR = CA/RP.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m6_v1',
      symbol: '~',
      sound: 'Similarity',
      word: 'Same Shape, Proportional Sides',
      wordKn: '',
      wordEn: 'Same Shape, Proportional Sides',
      meaning: 'All circles, squares, equilat. △',
      descriptionKn: '',
      descriptionEn: 'Vertex order matters strictly!',
      emoji: '🔷',
    ),
    LearningItem(
      id: 'c10_m6_v2',
      symbol: 'AD/DB = AE/EC',
      sound: 'Thales / BPT',
      word: 'Theorem 6.1 (When DE ∥ BC)',
      wordKn: '',
      wordEn: 'Theorem 6.1 (When DE ∥ BC)',
      meaning: 'Corollaries: AD/AB = AE/AC',
      descriptionKn: '',
      descriptionEn: 'Converse (Thm 6.2) proves DE ∥ BC',
      emoji: '📐',
    ),
    LearningItem(
      id: 'c10_m6_v3',
      symbol: 'AAA / AA',
      sound: 'Theorem 6.3',
      word: 'Two Equal Angle Pairs Suffice',
      wordKn: '',
      wordEn: 'Two Equal Angle Pairs Suffice',
      meaning: '3rd angle = 180° − sum of two',
      descriptionKn: '',
      descriptionEn: 'Used in shadow & height problems',
      emoji: '📏',
    ),
    LearningItem(
      id: 'c10_m6_v4',
      symbol: 'SSS',
      sound: 'Theorem 6.4',
      word: 'All 3 Sides Proportional',
      wordKn: '',
      wordEn: 'All 3 Sides Proportional',
      meaning: 'AB/PQ = BC/QR = CA/RP',
      descriptionKn: '',
      descriptionEn: 'Implies corresponding angles equal',
      emoji: '🔺',
    ),
    LearningItem(
      id: 'c10_m6_v5',
      symbol: 'SAS',
      sound: 'Theorem 6.5',
      word: 'Included Angle Must Match',
      wordKn: '',
      wordEn: 'Included Angle Must Match',
      meaning: '2 sides proportional + angle between',
      descriptionKn: '',
      descriptionEn: 'Watch which angle is included!',
      emoji: '🎯',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '💡',
      titleKn: '',
      titleEn: 'Example 1: Girl Walking Past a Lamp-Post (AA Similarity)',
      bodyKn: '',
      bodyEn:
          'A girl (height 90 cm = 0.9 m) walks away from a 3.6 m lamp-post at '
          '1.2 m/s. After 4 s, distance BD = 1.2 × 4 = 4.8 m.\n'
          'Let shadow DE = x m. Since △ABE ∼ △CDE (AA: right angles + common ∠E):\n'
          '(4.8 + x)/x = 3.6/0.9 = 4 ⇒ 4.8 + x = 4x ⇒ 3x = 4.8 ⇒ x = 1.6 m.',
    ),
    ChapterExample(
      emoji: '🗼',
      titleKn: '',
      titleEn: 'Example 2: Tower Height from a Vertical Pole’s Shadow',
      bodyKn: '',
      bodyEn:
          'At the same time of day, a 6 m vertical pole casts a 4 m shadow '
          'while a tower casts a 28 m shadow. By AA similarity:\n'
          'h / 28 = 6 / 4 ⇒ h = (6 × 28) / 4 = 42 m.',
    ),
    ChapterExample(
      emoji: '📐',
      titleKn: '',
      titleEn: 'Example 3: Applying BPT to Find Missing Segment EC',
      bodyKn: '',
      bodyEn:
          'In △ABC with DE ∥ BC, if AD = 1.5 cm, DB = 3 cm, and AE = 1 cm:\n'
          'AD/DB = AE/EC ⇒ 1.5/3 = 1/EC ⇒ 1/2 = 1/EC ⇒ EC = 2 cm.',
    ),
    ChapterExample(
      emoji: '🔦',
      titleKn: '',
      titleEn: 'Example 4: Cardboard Shadow Activity (Sec. 6.2)',
      bodyKn: '',
      bodyEn:
          'Holding a cardboard quadrilateral under a lighted bulb casts a '
          'larger shadow of the exact same shape on a table — angles stay '
          'equal and all sides scale by the same scale factor, demonstrating '
          'polygon similarity.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] State the two conditions required for two polygons with the same number of sides to be similar.',
      hintKn: '',
      hintEn: 'Corresponding angles and corresponding sides.',
      answerKn: '',
      answerEn:
          '(i) Their corresponding angles are equal, AND\n'
          '(ii) Their corresponding sides are in the same ratio (proportional).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Explain why a square of side 3 cm and a rhombus of side 3 cm with a 60° angle are NOT similar.',
      hintKn: '',
      hintEn: 'Check both similarity conditions.',
      answerKn: '',
      answerEn:
          'Although all corresponding sides are in the same ratio (1 : 1), '
          'their corresponding angles are NOT equal (90° vs 60°/120°).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] In △ABC, DE ∥ BC with AD = 1.5 cm, DB = 3 cm, and AE = 1 cm. Find EC.',
      hintKn: '',
      hintEn: 'Apply Thales Theorem: AD/DB = AE/EC.',
      answerKn: '',
      answerEn: '1.5 / 3 = 1 / EC ⇒ 1/2 = 1/EC ⇒ EC = 2 cm.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] In △PQR, E and F lie on PQ and PR with PE = 3.9 cm, EQ = 3 cm, PF = 3.6 cm, and FR = 2.4 cm. Is EF ∥ QR?',
      hintKn: '',
      hintEn: 'Compare PE/EQ and PF/FR using Converse of BPT.',
      answerKn: '',
      answerEn:
          'PE/EQ = 3.9/3 = 1.3; PF/FR = 3.6/2.4 = 1.5.\n'
          'Since 1.3 ≠ 1.5, EF is NOT parallel to QR.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A vertical pole of length 6 m casts a shadow 4 m long; at the same time a tower casts a shadow 28 m long. Find the tower’s height.',
      hintKn: '',
      hintEn: 'Use AA similarity: h/28 = 6/4.',
      answerKn: '',
      answerEn: 'h = (6 × 28) / 4 = 42 m.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] If △ABC ∼ △DEF with AB = 4 cm, DE = 6 cm, and perimeter of △ABC = 18 cm, find the perimeter of △DEF.',
      hintKn: '',
      hintEn: 'Perimeters of similar triangles are in the same ratio as corresponding sides.',
      answerKn: '',
      answerEn: '4/6 = 18/P ⇒ P = (18 × 6)/4 = 27 cm.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Write out the key steps proving Theorem 6.1 (Basic Proportionality Theorem / Thales Theorem) in △ABC with DE ∥ BC.',
      hintKn: '',
      hintEn: 'Join BE, CD; draw DM ⊥ AC, EN ⊥ AB; compare triangle areas.',
      answerKn: '',
      answerEn:
          '1. Area(△ADE)/Area(△BDE) = AD/DB (altitude EN).\n'
          '2. Area(△ADE)/Area(△DEC) = AE/EC (altitude DM).\n'
          '3. △BDE and △DEC share base DE between parallels DE ∥ BC ⇒ equal areas.\n'
          '4. Therefore AD/DB = AE/EC.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] A girl of height 90 cm walks away from a 3.6 m lamp-post at 1.2 m/s. Find the length of her shadow after 4 seconds.',
      hintKn: '',
      hintEn: 'Distance = 4.8 m; set shadow = x m and apply AA similarity.',
      answerKn: '',
      answerEn:
          'In 4 s, distance BD = 4.8 m; height CD = 0.9 m; lamp AB = 3.6 m.\n'
          '(4.8 + x)/x = 3.6/0.9 = 4 ⇒ 4.8 + x = 4x ⇒ x = 1.6 m.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m6_q1',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'Which statement is ALWAYS true about two similar triangles?',
      bigDisplay: '△ABC ∼ △PQR',
      options: [
        'They must have equal areas',
        'Corresponding angles are equal and sides are proportional',
        'They must be congruent',
        'They must be right-angled',
      ],
      answerIndex: 1,
      optionFontSize: 12.0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Similar triangles have equal corresponding angles and proportional corresponding sides.',
    ),
    CurriculumQuestion(
      id: 'c10m6_q2',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'Which group of figures are ALWAYS similar to each other?',
      bigDisplay: 'Sec. 6.2',
      options: [
        'All rectangles',
        'All triangles',
        'All equilateral triangles',
        'All rhombuses',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'All equilateral triangles (and all circles, all squares) are always similar.',
    ),
    CurriculumQuestion(
      id: 'c10m6_q3',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'In △ABC, if DE ∥ BC with AD = 1.5 cm, DB = 3 cm, and AE = 1 cm, what is EC?',
      bigDisplay: 'BPT / Thales',
      options: ['1.5 cm', '2 cm', '3 cm', '4.5 cm'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'AD/DB = AE/EC ⇒ 1.5/3 = 1/EC ⇒ EC = 2 cm.',
    ),
    CurriculumQuestion(
      id: 'c10m6_q4',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'Which theorem proves that DE ∥ BC whenever AD/DB = AE/EC in △ABC?',
      bigDisplay: 'Theorem 6.2',
      options: [
        'AAA Similarity',
        'Converse of BPT',
        'SAS Similarity',
        'SSS Similarity',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Theorem 6.2 is the Converse of the Basic Proportionality Theorem.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m6_q5',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'A 6 m pole casts a 4 m shadow while a tower casts a 28 m shadow at the same time. What is the tower’s height?',
      bigDisplay: 'AA Similarity',
      options: ['36 m', '40 m', '42 m', '48 m'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'h/28 = 6/4 ⇒ h = 6 × 7 = 42 m.',
    ),
    CurriculumQuestion(
      id: 'c10m6_q6',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'Why are a square and a rhombus with equal side lengths NOT necessarily similar?',
      bigDisplay: 'Polygon Rule',
      options: [
        'Their side ratios differ',
        'Their corresponding angles may differ',
        'Squares have 5 sides',
        'Rhombuses cannot have equal sides',
      ],
      answerIndex: 1,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Similarity of polygons requires BOTH proportional sides AND equal corresponding angles.',
    ),
    CurriculumQuestion(
      id: 'c10m6_q7',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'If △ABC ∼ △DEF, AB = 4 cm, DE = 6 cm, and perimeter(△ABC) = 18 cm, find perimeter(△DEF).',
      bigDisplay: 'Scale Factor',
      options: ['24 cm', '27 cm', '30 cm', '36 cm'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '4/6 = 18/P ⇒ P = (18 × 6)/4 = 27 cm.',
    ),
    CurriculumQuestion(
      id: 'c10m6_q8',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'In △PQR, PE = 3.9 cm, EQ = 3 cm, PF = 3.6 cm, and FR = 2.4 cm. Which is true about EF and QR?',
      bigDisplay: 'Check Ratios',
      options: [
        'EF ∥ QR (ratios both 1.3)',
        'EF ∥ QR (ratios both 1.5)',
        'EF is NOT parallel to QR (1.3 ≠ 1.5)',
        'EF = QR',
      ],
      answerIndex: 2,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'PE/EQ = 3.9/3 = 1.3 while PF/FR = 3.6/2.4 = 1.5 ⇒ not parallel.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m6_q9',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'A 90 cm girl walks away from a 3.6 m lamp-post at 1.2 m/s. How long is her shadow after 4 seconds?',
      bigDisplay: 'Classic Problem',
      options: ['1.2 m', '1.6 m', '2.0 m', '2.4 m'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '(4.8 + x)/x = 3.6/0.9 = 4 ⇒ 3x = 4.8 ⇒ x = 1.6 m.',
    ),
    CurriculumQuestion(
      id: 'c10m6_q10',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'In the formal proof of BPT (Theorem 6.1), why is Area(△BDE) = Area(△DEC)?',
      bigDisplay: 'Proof Step 3',
      options: [
        'They are congruent by SSS',
        'Same base DE and between the same parallels DE ∥ BC',
        'Both are right-angled triangles',
        'Their perimeters are equal',
      ],
      answerIndex: 1,
      optionFontSize: 12.0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Triangles on the same base and between the same parallels have equal areas.',
    ),
    CurriculumQuestion(
      id: 'c10m6_q11',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'For two triangles △ABC and △DEF, if ∠B = ∠E and AB/DE = BC/EF, which criterion proves △ABC ∼ △DEF?',
      bigDisplay: 'Included Angle',
      options: ['AAA', 'SSS', 'SAS', 'RHS'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: '∠B and ∠E are the angles INCLUDED between AB, BC and DE, EF respectively → SAS (Theorem 6.5).',
    ),
    CurriculumQuestion(
      id: 'c10m6_q12',
      lessonId: 'c10_en_maths_p1_2627_ch6',
      promptKn: '',
      promptEn: 'If in △ABC, DE ∥ BC with AD = 2 cm and AB = 6 cm, what is the ratio AE : AC?',
      bigDisplay: 'BPT Corollary',
      options: ['1 : 2', '1 : 3', '2 : 3', '3 : 1'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'By BPT corollary: AE/AC = AD/AB = 2/6 = 1/3 (i.e., 1 : 3).',
    ),
  ],
);
