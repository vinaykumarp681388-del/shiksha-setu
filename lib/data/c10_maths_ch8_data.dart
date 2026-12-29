import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Printed Chapter 8:
/// `Introduction to Trigonometry` (`ktbs_c10_en_maths_p2_2026_27`, `order: 1`,
/// DIKSHA `do_314673475132194816139`, PDF/printed pp. 1–20, QR `1062CH08`).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
/// Note: The 2026-27 KTBS edition omits complementary-angle (`90° − A`) ratios.
const ChapterLearningContent c10MathsCh8En = ChapterLearningContent(
  id: 'c10_en_maths_p2_2627_ch8',
  textbookId: 'ktbs_c10_en_maths_p2_2026_27',
  chapterOrder: 1,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 8: Introduction to Trigonometry',
  summaryKn: '',
  summaryEn:
      'Trigonometry (from Greek tri = three, gon = sides, metron = measure) '
      'studies relationships between the sides and angles of right-angled '
      'triangles. In this chapter, you will learn the six trigonometric ratios '
      'for an acute angle, their exact values at 0°, 30°, 45°, 60°, and 90°, '
      'their range bounds, and the three fundamental Pythagorean identities.',
  concepts: [
    ChapterConcept(
      emoji: '📐',
      titleKn: '',
      titleEn: '1. The Six Trigonometric Ratios (Sec. 8.2, pp. 2–5)',
      detailKn: '',
      detailEn:
          'In right △ABC (right-angled at B), for acute angle A:\n'
          '• Opposite side = BC | Adjacent side = AB | Hypotenuse = AC\n\n'
          'Primary ratios:\n'
          '• sin A = Opposite / Hypotenuse = BC / AC\n'
          '• cos A = Adjacent / Hypotenuse = AB / AC\n'
          '• tan A = Opposite / Adjacent = BC / AB\n\n'
          'Reciprocal & quotient relations:\n'
          '• cosec A = 1 / sin A = AC / BC\n'
          '• sec A = 1 / cos A = AC / AB\n'
          '• cot A = 1 / tan A = AB / BC\n'
          '• tan A = sin A / cos A  |  cot A = cos A / sin A\n\n'
          'Historical note (p. 4): Indian mathematician Aryabhata introduced '
          'ardha-jya (half-chord) in Aryabhatiyam (C.E. 476–550), which later '
          'evolved into modern "sine".',
    ),
    ChapterConcept(
      emoji: '📏',
      titleKn: '',
      titleEn: '2. Invariance, Notation & Value Bounds (pp. 4–6, 20)',
      detailKn: '',
      detailEn:
          '• Triangle size does NOT change the ratio! For any similar right '
          'triangles sharing acute angle A (△PAM ∼ △CAB), every trigonometric '
          'ratio of A stays constant.\n'
          '• Notation rule: write (sin A)² as sin²A (and similarly cos²A, tan²A). '
          'Do NOT confuse sin⁻¹A with (sin A)⁻¹ — sin⁻¹A denotes an inverse '
          'function studied in higher classes.\n'
          '• Range bounds for acute angle A (0° ≤ A ≤ 90°):\n'
          '  – 0 ≤ sin A ≤ 1  and  0 ≤ cos A ≤ 1\n'
          '  – sec A ≥ 1  and  cosec A ≥ 1\n'
          '  (So sin A = 4/3 is IMPOSSIBLE for any real angle A!)',
    ),
    ChapterConcept(
      emoji: '📊',
      titleKn: '',
      titleEn: '3. Exact Ratios of 0°, 30°, 45°, 60°, and 90° (Sec. 8.3, Table 8.1, pp. 9–13)',
      detailKn: '',
      detailEn:
          'How they are derived:\n'
          '• 45°: isosceles right triangle with equal sides a, a and hypotenuse a√2.\n'
          '• 30° & 60°: equilateral triangle of side 2a cut by an altitude of length a√3.\n'
          '• 0° & 90°: observing side lengths as acute angle A approaches 0° or 90°.\n\n'
          'Standard values (Table 8.1, p. 13):\n'
          '• sin:   0,   1/2,   1/√2,   √3/2,   1\n'
          '• cos:   1,   √3/2,  1/√2,   1/2,    0\n'
          '• tan:   0,   1/√3,  1,      √3,     Not defined\n'
          '• cosec: Not defined, 2, √2, 2/√3,   1\n'
          '• sec:   1,   2/√3,  √2,     2,      Not defined\n'
          '• cot:   Not defined, √3, 1, 1/√3,   0\n\n'
          'Pattern tip: As A increases from 0° to 90°, sin A increases from 0 to 1 '
          'while cos A decreases from 1 to 0.',
    ),
    ChapterConcept(
      emoji: '🔗',
      titleKn: '',
      titleEn: '4. The Three Trigonometric Identities (Sec. 8.4, pp. 16–17)',
      detailKn: '',
      detailEn:
          'Applying Pythagoras theorem AB² + BC² = AC² in right △ABC:\n\n'
          '1. Divide by AC²:\n'
          '   cos²A + sin²A = 1        (valid for 0° ≤ A ≤ 90°)\n\n'
          '2. Divide by AB²:\n'
          '   1 + tan²A = sec²A        (valid for 0° ≤ A < 90°)\n'
          '   Rearranged: sec²A − tan²A = 1\n\n'
          '3. Divide by BC²:\n'
          '   cot²A + 1 = cosec²A      (valid for 0° < A ≤ 90°)\n'
          '   Rearranged: cosec²A − cot²A = 1\n\n'
          'Tip: An identity holds true for ALL valid angles, letting us convert '
          'any trigonometric ratio into another and simplify complex expressions.',
    ),
    ChapterConcept(
      emoji: '🧠',
      titleKn: '',
      titleEn: '5. Strategy for Solving Identity Proofs (Sec. 8.4, pp. 17–20)',
      detailKn: '',
      detailEn:
          'Step-by-step method for proving LHS = RHS:\n'
          '1. Start with the more complex side (usually LHS).\n'
          '2. Convert sec, cosec, tan, and cot into sin and cos if stuck.\n'
          '3. Use algebraic identities: (a+b)², (a−b)², a²−b² = (a−b)(a+b).\n'
          '4. Apply the three Pythagorean identities to substitute 1 or cancel '
          'common factors cleanly.\n'
          '5. Avoid dividing by zero when stating angle restrictions.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m8_v1',
      symbol: 'sin · cos · tan',
      sound: 'SOH CAH TOA',
      word: 'O/H · A/H · O/A',
      wordKn: '',
      wordEn: 'O/H · A/H · O/A',
      meaning: 'Primary ratios in a right triangle',
      descriptionKn: '',
      descriptionEn: 'Independent of the triangle’s overall size',
      emoji: '📐',
    ),
    LearningItem(
      id: 'c10_m8_v2',
      symbol: 'Reciprocals',
      sound: 'Paired ratios',
      word: 'cosec=1/sin · sec=1/cos · cot=1/tan',
      wordKn: '',
      wordEn: 'cosec=1/sin · sec=1/cos · cot=1/tan',
      meaning: 'And tan A = sin A / cos A',
      descriptionKn: '',
      descriptionEn: 'Undefined whenever denominator equals 0',
      emoji: '🔄',
    ),
    LearningItem(
      id: 'c10_m8_v3',
      symbol: '0°–90°',
      sound: 'sin A',
      word: '0,  1/2,  1/√2,  √3/2,  1',
      wordKn: '',
      wordEn: '0,  1/2,  1/√2,  √3/2,  1',
      meaning: 'Reverse order gives cos A values',
      descriptionKn: '',
      descriptionEn: 'Easy trick: √0/2, √1/2, √2/2, √3/2, √4/2',
      emoji: '📊',
    ),
    LearningItem(
      id: 'c10_m8_v4',
      symbol: 'Bounds',
      sound: 'Valid ranges',
      word: '0 ≤ sin A, cos A ≤ 1',
      wordKn: '',
      wordEn: '0 ≤ sin A, cos A ≤ 1',
      meaning: 'sec A ≥ 1 · cosec A ≥ 1',
      descriptionKn: '',
      descriptionEn: 'Hypotenuse is always the longest side',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_m8_v5',
      symbol: 'sin²+cos²=1',
      sound: 'Identity 1',
      word: 'sin²A = 1 − cos²A',
      wordKn: '',
      wordEn: 'sin²A = 1 − cos²A',
      meaning: 'Valid for all 0° ≤ A ≤ 90°',
      descriptionKn: '',
      descriptionEn: 'Derived from AB² + BC² = AC²',
      emoji: '1️⃣',
    ),
    LearningItem(
      id: 'c10_m8_v6',
      symbol: '1+tan²=sec²',
      sound: 'Identity 2 & 3',
      word: 'Also: 1 + cot²A = cosec²A',
      wordKn: '',
      wordEn: 'Also: 1 + cot²A = cosec²A',
      meaning: 'sec²A − tan²A = 1',
      descriptionKn: '',
      descriptionEn: 'cosec²A − cot²A = 1',
      emoji: '🧩',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🔺',
      titleKn: '',
      titleEn: 'Example 1: Finding All Ratios From tan A = 4/3 (Ex. 1, p. 6)',
      bodyKn: '',
      bodyEn:
          'Take opposite BC = 4k and adjacent AB = 3k (k > 0).\n'
          'By Pythagoras: AC = √((4k)² + (3k)²) = √(25k²) = 5k.\n'
          'Therefore: sin A = 4/5, cos A = 3/5, cot A = 3/4, '
          'cosec A = 5/4, and sec A = 5/3.',
    ),
    ChapterExample(
      emoji: '📏',
      titleKn: '',
      titleEn: 'Example 2: Evaluating cos²θ − sin²θ (Ex. 3, p. 7)',
      bodyKn: '',
      bodyEn:
          'In right △ACB (∠C = 90°), AB = 29, BC = 21, ∠ABC = θ.\n'
          'AC = √(29² − 21²) = √(841 − 441) = √400 = 20.\n'
          'sin θ = 20/29, cos θ = 21/29.\n'
          '(i) cos²θ + sin²θ = (441 + 400)/841 = 1.\n'
          '(ii) cos²θ − sin²θ = (441 − 400)/841 = 41/841.',
    ),
    ChapterExample(
      emoji: '🧩',
      titleKn: '',
      titleEn: 'Example 3: Side-Difference Triangle (Ex. 5, p. 8)',
      bodyKn: '',
      bodyEn:
          'In right △OPQ (∠P = 90°), OP = 7 cm and OQ − PQ = 1 cm.\n'
          'Write OQ = 1 + PQ. By Pythagoras: (1 + PQ)² = PQ² + 7² ⇒ '
          '1 + 2PQ + PQ² = PQ² + 49 ⇒ 2PQ = 48 ⇒ PQ = 24 cm and OQ = 25 cm.\n'
          'Thus sin Q = 7/25 and cos Q = 24/25.',
    ),
    ChapterExample(
      emoji: '📐',
      titleKn: '',
      titleEn: 'Example 4: Solving Using Specific Angles (Ex. 6 & Ex. 8, pp. 13–14)',
      bodyKn: '',
      bodyEn:
          'Ex. 6: In △ABC (∠B = 90°), AB = 5 cm, ∠ACB = 30°:\n'
          '  tan 30° = 5/BC ⇒ BC = 5√3 cm;  sin 30° = 5/AC ⇒ AC = 10 cm.\n\n'
          'Ex. 8: Given sin(A − B) = 1/2 and cos(A + B) = 1/2 (0° < A+B ≤ 90°, A > B):\n'
          '  A − B = 30° and A + B = 60°. Adding gives 2A = 90° ⇒ A = 45°, B = 15°.',
    ),
    ChapterExample(
      emoji: '✅',
      titleKn: '',
      titleEn: 'Example 5: Identity Proof (Ex. 10, pp. 17–18)',
      bodyKn: '',
      bodyEn:
          'Prove: sec A (1 − sin A)(sec A + tan A) = 1.\n'
          'LHS = (1/cos A)(1 − sin A)((1 + sin A)/cos A)\n'
          '    = (1 − sin²A) / cos²A\n'
          '    = cos²A / cos²A = 1 = RHS.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] If sin A = 3/4, calculate cos A and tan A (Ex. 8.1 Q3).',
      hintKn: '',
      hintEn: 'Take opposite = 3k, hypotenuse = 4k and find adjacent via Pythagoras.',
      answerKn: '',
      answerEn:
          'Adjacent = √((4k)² − (3k)²) = √(16k² − 9k²) = k√7.\n'
          'So cos A = √7 / 4 and tan A = 3 / √7.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Evaluate 2 tan²45° + cos²30° − sin²60° (Ex. 8.2 Q1 ii).',
      hintKn: '',
      hintEn: 'Substitute tan 45° = 1, cos 30° = √3/2, and sin 60° = √3/2.',
      answerKn: '',
      answerEn:
          '2(1)² + (√3/2)² − (√3/2)² = 2 + 3/4 − 3/4 = 2.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Given 15 cot A = 8, find sin A and sec A (Ex. 8.1 Q4).',
      hintKn: '',
      hintEn: 'Write cot A = 8/15 = adjacent / opposite.',
      answerKn: '',
      answerEn:
          'Adjacent = 8k, opposite = 15k ⇒ hypotenuse = √(64k² + 225k²) = √(289k²) = 17k.\n'
          'Therefore sin A = 15/17 and sec A = 17/8.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Evaluate (5 cos²60° + 4 sec²30° − tan²45°) / (sin²30° + cos²30°) (Ex. 8.2 Q1 v).',
      hintKn: '',
      hintEn: 'Remember sin²30° + cos²30° = 1!',
      answerKn: '',
      answerEn:
          'Numerator = 5(1/4) + 4(4/3) − 1 = 5/4 + 16/3 − 1 = (15 + 64 − 12)/12 = 67/12.\n'
          'Denominator = 1. Final value = 67/12.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] If tan(A + B) = √3 and tan(A − B) = 1/√3 with 0° < A + B ≤ 90° and A > B, find A and B (Ex. 8.2 Q3).',
      hintKn: '',
      hintEn: 'Match √3 and 1/√3 with Table 8.1.',
      answerKn: '',
      answerEn:
          'A + B = 60° and A − B = 30°.\n'
          'Adding: 2A = 90° ⇒ A = 45°. Substituting: B = 15°.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] State whether sin(A + B) = sin A + sin B is true or false. Justify with an example (Ex. 8.2 Q4 i).',
      hintKn: '',
      hintEn: 'Try A = 60°, B = 30°.',
      answerKn: '',
      answerEn:
          'FALSE. For A = 60°, B = 30°: LHS = sin 90° = 1, whereas '
          'RHS = sin 60° + sin 30° = √3/2 + 1/2 ≈ 1.366 ≠ 1.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Express cos A, tan A, and sec A in terms of sin A (Ex. 9, p. 17).',
      hintKn: '',
      hintEn: 'Start with cos²A = 1 − sin²A.',
      answerKn: '',
      answerEn:
          'cos A = √(1 − sin²A)\n'
          'tan A = sin A / √(1 − sin²A)\n'
          'sec A = 1 / √(1 − sin²A)',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Prove: (cot A − cos A) / (cot A + cos A) = (cosec A − 1) / (cosec A + 1) (Ex. 11, p. 18).',
      hintKn: '',
      hintEn: 'Replace cot A with cos A / sin A and factor out cos A.',
      answerKn: '',
      answerEn:
          'LHS = ((cos A/sin A) − cos A) / ((cos A/sin A) + cos A)\n'
          '    = cos A (1/sin A − 1) / [cos A (1/sin A + 1)]\n'
          '    = (cosec A − 1) / (cosec A + 1) = RHS.',
    ),
  ],
  quizQuestions: [
    // --- Easy (5) ---
    CurriculumQuestion(
      id: 'c10m8_q1',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'In a right triangle ABC right-angled at B, what is sin A?',
      bigDisplay: '∠B = 90°',
      options: ['AB / AC', 'BC / AC', 'BC / AB', 'AC / BC'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'sin A = opposite side / hypotenuse = BC / AC.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q2',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'What is the value of sin 30° + cos 60°?',
      bigDisplay: 'Table 8.1',
      options: ['0', '1/2', '1', '√3'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'sin 30° = 1/2 and cos 60° = 1/2, so 1/2 + 1/2 = 1.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q3',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'Evaluate (1 − tan²45°) / (1 + tan²45°) (Ex. 8.2 Q2 ii).',
      bigDisplay: 'tan 45° = 1',
      options: ['tan 90°', '1', 'sin 45°', '0'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(1 − 1²) / (1 + 1²) = 0 / 2 = 0.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q4',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'Which value of sin θ is NOT possible for any acute angle θ?',
      bigDisplay: '0 ≤ sin θ ≤ 1',
      options: ['0', '1/2', '4/5', '4/3'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Since hypotenuse is the longest side, sin θ can never exceed 1 (4/3 > 1 is impossible).',
    ),
    CurriculumQuestion(
      id: 'c10m8_q5',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'Which trigonometric ratio is NOT defined at A = 0°?',
      bigDisplay: 'Table 8.1 (0°)',
      options: ['sin 0°', 'cos 0°', 'tan 0°', 'cosec 0°'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'cosec 0° = 1 / sin 0° = 1 / 0, which is not defined (same for cot 0°).',
    ),
    // --- Medium (5) ---
    CurriculumQuestion(
      id: 'c10m8_q6',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'Evaluate 9 sec²A − 9 tan²A (Ex. 8.3 Q3 i).',
      bigDisplay: 'Identity 2',
      options: ['1', '9', '8', '0'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '9(sec²A − tan²A) = 9 × 1 = 9.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q7',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'What does (2 tan 30°) / (1 + tan²30°) equal (Ex. 8.2 Q2 i)?',
      bigDisplay: 'tan 30° = 1/√3',
      options: ['sin 60°', 'cos 60°', 'tan 60°', 'sin 30°'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(2/√3) ÷ (4/3) = √3/2 = sin 60°.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q8',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'If 15 cot A = 8, what is the value of sin A?',
      bigDisplay: 'cot A = 8/15',
      options: ['8/17', '15/17', '17/15', '17/8'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Hypotenuse = √(8² + 15²) = 17, so sin A = opposite / hypotenuse = 15/17.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q9',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'If sin(A − B) = 1/2 and cos(A + B) = 1/2 (0° < A + B ≤ 90°, A > B), find A and B.',
      bigDisplay: 'Ex. 8',
      options: [
        'A = 30°, B = 15°',
        'A = 45°, B = 15°',
        'A = 60°, B = 30°',
        'A = 45°, B = 30°',
      ],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'A − B = 30° and A + B = 60° ⇒ 2A = 90° ⇒ A = 45°, B = 15°.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q10',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'Simplify (sec A + tan A)(1 − sin A) (Ex. 8.3 Q3 iii).',
      bigDisplay: 'Convert to sin/cos',
      options: ['sec A', 'sin A', 'cosec A', 'cos A'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '((1 + sin A)/cos A)(1 − sin A) = (1 − sin²A)/cos A = cos²A/cos A = cos A.',
    ),
    // --- Hard (5) ---
    CurriculumQuestion(
      id: 'c10m8_q11',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'What does (1 + tan²A) / (1 + cot²A) simplify to (Ex. 8.3 Q3 iv)?',
      bigDisplay: 'Identities 2 & 3',
      options: ['sec²A', '−1', 'cot²A', 'tan²A'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'sec²A / cosec²A = (1/cos²A) ÷ (1/sin²A) = sin²A/cos²A = tan²A.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q12',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'Evaluate (1 + tan θ + sec θ)(1 + cot θ − cosec θ) (Ex. 8.3 Q3 ii).',
      bigDisplay: 'Identity simplify',
      options: ['0', '1', '2', '−1'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Converting to sin/cos gives ((sin θ + cos θ)² − 1)/(sin θ cos θ) = (2 sin θ cos θ)/(sin θ cos θ) = 2.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q13',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'In right △OPQ (∠P = 90°), OP = 7 cm and OQ − PQ = 1 cm. What is sin Q?',
      bigDisplay: 'Ex. 5',
      options: ['7/24', '7/25', '24/25', '25/7'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(1 + PQ)² = PQ² + 49 ⇒ PQ = 24 cm, OQ = 25 cm ⇒ sin Q = 7/25.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q14',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'In right △ACB (∠C = 90°), AB = 29 and BC = 21 with ∠ABC = θ. Find cos²θ − sin²θ (Ex. 3).',
      bigDisplay: '21² + AC² = 29²',
      options: ['1', '41/841', '400/841', '20/29'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'AC = √(841 − 441) = 20 ⇒ cos²θ − sin²θ = (441 − 400)/841 = 41/841.',
    ),
    CurriculumQuestion(
      id: 'c10m8_q15',
      lessonId: 'c10_en_maths_p2_2627_ch8',
      promptKn: '',
      promptEn: 'What does (2 tan 30°) / (1 − tan²30°) equal (Ex. 8.2 Q2 iv)?',
      bigDisplay: 'Table 8.1',
      options: ['cos 60°', 'sin 60°', 'tan 60°', 'sin 30°'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(2/√3) ÷ (1 − 1/3) = (2/√3) × (3/2) = √3 = tan 60°.',
    ),
  ],
);
