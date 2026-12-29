import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Printed Chapter 10:
/// `Circles` (`ktbs_c10_en_maths_p2_2026_27`, `order: 3`,
/// DIKSHA `do_3146734767202140161146`, QR `1062CH10`).
/// Note: PDF p. 1 prints `144` (legacy carryover); pp. 2–10 print `33–41`.
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh10En = ChapterLearningContent(
  id: 'c10_en_maths_p2_2627_ch10',
  textbookId: 'ktbs_c10_en_maths_p2_2026_27',
  chapterOrder: 3,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 10: Circles',
  summaryKn: '',
  summaryEn:
      'A line touching a circle at exactly one point is a tangent. In this '
      'chapter, you will study secants and tangents, the number of tangents '
      'possible from a point inside, on, or outside a circle, and the two core '
      'tangent theorems (Theorem 10.1 and Theorem 10.2) used in proofs and '
      'numerical problems.',
  concepts: [
    ChapterConcept(
      emoji: '⭕',
      titleKn: '',
      titleEn: '1. Secant, Tangent & Point of Contact (Sec. 10.2, pp. 33–34)',
      detailKn: '',
      detailEn:
          'Three possible positions of a line relative to a circle:\n'
          '1. Non-intersecting line: 0 common points.\n'
          '2. Secant: intersects the circle in 2 distinct points.\n'
          '3. Tangent: intersects the circle in EXACTLY 1 point (special case of '
          'a secant when both chord endpoints coincide; Activity 1, p. 33).\n\n'
          '• The unique common point is the POINT OF CONTACT.\n'
          '• Word "tangent" (Latin tangere = to touch) was introduced by Thomas '
          'Fineke in 1583.\n'
          '• Activity 2 (p. 34): a circle can have at most TWO parallel tangents '
          '(at the endpoints of a diameter).',
    ),
    ChapterConcept(
      emoji: '📐',
      titleKn: '',
      titleEn: '2. Theorem 10.1: Tangent ⊥ Radius (pp. 34–35)',
      detailKn: '',
      detailEn:
          'Statement: The tangent at any point of a circle is perpendicular to the '
          'radius through the point of contact.\n\n'
          'Proof outline: Take any other point Q on the tangent XY besides contact '
          'point P. Since Q lies outside the circle, OQ > OP (radius). Thus OP is '
          'the shortest distance from centre O to line XY, proving OP ⊥ XY.\n\n'
          'Result: Right triangle OPQ satisfies OQ² = OP² + PQ²! The line through '
          'the radius at P is also called the NORMAL to the circle.',
    ),
    ChapterConcept(
      emoji: '✌️',
      titleKn: '',
      titleEn: '3. Number of Tangents From a Point (Sec. 10.3, Act. 3, pp. 36–37)',
      detailKn: '',
      detailEn:
          'Depending on where point P lies:\n'
          '• Inside the circle → 0 tangents.\n'
          '• On the circle → EXACTLY 1 tangent.\n'
          '• Outside the circle → EXACTLY 2 tangents (PQ and PR).\n\n'
          'Length of a tangent: distance from external point P to the point of '
          'contact (Q or R).',
    ),
    ChapterConcept(
      emoji: '⚖️',
      titleKn: '',
      titleEn: '4. Theorem 10.2: Equal Tangent Lengths (p. 37)',
      detailKn: '',
      detailEn:
          'Statement: The lengths of tangents drawn from an external point to a '
          'circle are EQUAL (PQ = PR).\n\n'
          'Proof (RHS congruence):\n'
          '• ∠OQP = ∠ORP = 90° (Theorem 10.1)\n'
          '• OQ = OR (radii of the same circle)\n'
          '• OP = OP (common hypotenuse)\n'
          '⇒ △OQP ≅ △ORP (RHS) ⇒ PQ = PR and ∠OPQ = ∠OPR.\n\n'
          'Also note: In cyclic-like kite OPTQ, ∠POQ + ∠PTQ = 180° (supplementary)!',
    ),
    ChapterConcept(
      emoji: '🧩',
      titleKn: '',
      titleEn: '5. Key Geometric Consequences (Ex. 10.2, pp. 37–40)',
      detailKn: '',
      detailEn:
          '• Tangents at the ends of a diameter are parallel (90° alternate angles).\n'
          '• In a circumscribed quadrilateral ABCD: AB + CD = AD + BC (sum of '
          'opposite sides are equal, using Theorem 10.2 at each vertex).\n'
          '• A parallelogram circumscribing a circle must be a RHOMBUS.\n'
          '• For two concentric circles, a chord of the larger circle touching the '
          'smaller circle is bisected at the point of contact (Ex. 1).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m10_v1',
      symbol: '0 · 1 · 2',
      sound: 'Line-circle',
      word: 'Non-intersecting · Tangent · Secant',
      wordKn: '',
      wordEn: 'Non-intersecting · Tangent · Secant',
      meaning: 'Common points with a circle',
      descriptionKn: '',
      descriptionEn: 'Max 2 parallel tangents per circle',
      emoji: '⭕',
    ),
    LearningItem(
      id: 'c10_m10_v2',
      symbol: 'OP ⊥ XY',
      sound: 'Theorem 10.1',
      word: 'Tangent ⊥ Radius at contact',
      wordKn: '',
      wordEn: 'Tangent ⊥ Radius at contact',
      meaning: 'Creates right △OPQ (OQ² = r² + PQ²)',
      descriptionKn: '',
      descriptionEn: 'OP is the shortest distance from O to XY',
      emoji: '📐',
    ),
    LearningItem(
      id: 'c10_m10_v3',
      symbol: 'PQ = PR',
      sound: 'Theorem 10.2',
      word: 'Equal tangents from external P',
      wordKn: '',
      wordEn: 'Equal tangents from external P',
      meaning: 'Proved via RHS: △OQP ≅ △ORP',
      descriptionKn: '',
      descriptionEn: 'OP bisects ∠QPR and ∠QOR',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_m10_v4',
      symbol: '180°',
      sound: 'Supplementary',
      word: '∠POQ + ∠PTQ = 180°',
      wordKn: '',
      wordEn: '∠POQ + ∠PTQ = 180°',
      meaning: 'In quadrilateral OPTQ (∠P = ∠Q = 90°)',
      descriptionKn: '',
      descriptionEn: 'Also ∠PTQ = 2 ∠OPQ (Ex. 2)',
      emoji: '🔄',
    ),
    LearningItem(
      id: 'c10_m10_v5',
      symbol: 'AB+CD',
      sound: 'Quad rule',
      word: 'AB + CD = AD + BC',
      wordKn: '',
      wordEn: 'AB + CD = AD + BC',
      meaning: 'For any quadrilateral around a circle',
      descriptionKn: '',
      descriptionEn: 'Circumscribed parallelogram → Rhombus',
      emoji: '◇',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🎯',
      titleKn: '',
      titleEn: 'Example 1: Concentric Circles Chord (Ex. 1, pp. 37–38)',
      bodyKn: '',
      bodyEn:
          'Two concentric circles have radii 5 cm and 3 cm. A chord of the larger '
          'circle touches the smaller circle at P (Ex. 10.2 Q7).\n'
          'By Theorem 10.1, OP ⊥ AB, so P bisects AB.\n'
          'AP = √(5² − 3²) = √(25 − 9) = 4 cm ⇒ chord AB = 2 × 4 = 8 cm.',
    ),
    ChapterExample(
      emoji: '📐',
      titleKn: '',
      titleEn: 'Example 2: Prove ∠PTQ = 2 ∠OPQ (Ex. 2, p. 38)',
      bodyKn: '',
      bodyEn:
          'Let ∠PTQ = θ. By Theorem 10.2, TP = TQ so △TPQ is isosceles.\n'
          'Thus ∠TPQ = (180° − θ)/2 = 90° − θ/2.\n'
          'Since ∠OPT = 90° (Theorem 10.1): ∠OPQ = 90° − (90° − θ/2) = θ/2.\n'
          'Hence ∠PTQ = 2 ∠OPQ.',
    ),
    ChapterExample(
      emoji: '🧮',
      titleKn: '',
      titleEn: 'Example 3: Tangent Length From Chord (Ex. 3, pp. 38–39)',
      bodyKn: '',
      bodyEn:
          'PQ is a chord of length 8 cm of a circle of radius 5 cm. Tangents at P '
          'and Q meet at T. Find TP.\n'
          'OT bisects PQ perpendicularly at R: PR = 4 cm, OR = √(5² − 4²) = 3 cm.\n'
          'Let TR = x, TP = y. From △TPR: y² = x² + 16. From △OPT: (x + 3)² = y² + 25.\n'
          'Substituting: x² + 6x + 9 = x² + 41 ⇒ x = 16/3.\n'
          'Thus y² = 256/9 + 144/9 = 400/9 ⇒ TP = 20/3 cm.',
    ),
    ChapterExample(
      emoji: '🔺',
      titleKn: '',
      titleEn: 'Example 4: Circumscribed Triangle Sides (Ex. 10.2 Q12)',
      bodyKn: '',
      bodyEn:
          '△ABC is drawn around a circle of radius 4 cm with BD = 8 cm, DC = 6 cm. '
          'Let AF = AE = x. Sides are a = 14, b = x + 6, c = x + 8, s = x + 14.\n'
          'Area = r × s = 4(x + 14); by Heron’s formula = √(48x(x + 14)).\n'
          'Squaring: 48x(x + 14) = 16(x + 14)² ⇒ 3x = x + 14 ⇒ x = 7 cm.\n'
          'So AB = 15 cm and AC = 13 cm.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] How many tangents can a circle have in total, and how many parallel tangents can it have at most (Ex. 10.1 Q1–Q2)?',
      hintKn: '',
      hintEn: 'One tangent at every point; parallel pairs sit across diameters.',
      answerKn: '',
      answerEn:
          'A circle can have infinitely many tangents in total, and at most TWO '
          'parallel tangents at any one time.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] A tangent PQ at point P of a circle of radius 5 cm meets a line through centre O at Q such that OQ = 12 cm. Find PQ (Ex. 10.1 Q3).',
      hintKn: '',
      hintEn: 'Right triangle at P: PQ² = OQ² − OP².',
      answerKn: '',
      answerEn: 'PQ = √(12² − 5²) = √(144 − 25) = √119 cm.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] From a point Q, the length of the tangent to a circle is 24 cm and the distance of Q from the centre is 25 cm. Find the radius (Ex. 10.2 Q1).',
      hintKn: '',
      hintEn: 'Use Pythagorean triple (7, 24, 25).',
      answerKn: '',
      answerEn: 'r = √(25² − 24²) = √(625 − 576) = √49 = 7 cm.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] If TP and TQ are two tangents to a circle with centre O such that ∠POQ = 110°, find ∠PTQ (Ex. 10.2 Q2).',
      hintKn: '',
      hintEn: 'Sum of angles in quadrilateral OPTQ is 360°.',
      answerKn: '',
      answerEn: '∠PTQ = 360° − (90° + 90° + 110°) = 70°.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] If tangents PA and PB from P to a circle with centre O are inclined to each other at 80°, find ∠POA (Ex. 10.2 Q3).',
      hintKn: '',
      hintEn: 'First find ∠AOB, then halve it (OP bisects ∠AOB).',
      answerKn: '',
      answerEn: '∠AOB = 180° − 80° = 100° ⇒ ∠POA = 100° / 2 = 50°.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Prove that the tangents drawn at the ends of a diameter of a circle are parallel (Ex. 10.2 Q4).',
      hintKn: '',
      hintEn: 'Compare the alternate interior angles at both endpoints.',
      answerKn: '',
      answerEn:
          'At endpoints A and B of diameter AB, Theorem 10.1 gives ∠OAP = 90° and '
          '∠OBQ = 90°. Since alternate interior angles are equal, both tangents are parallel.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Prove that a quadrilateral ABCD drawn to circumscribe a circle satisfies AB + CD = AD + BC (Ex. 10.2 Q8).',
      hintKn: '',
      hintEn: 'Apply Theorem 10.2 at all four vertices A, B, C, D and add.',
      answerKn: '',
      answerEn:
          'Let contact points be P (AB), Q (BC), R (CD), S (DA).\n'
          'By Theorem 10.2: AP = AS, BP = BQ, CR = CQ, DR = DS.\n'
          'Adding: (AP + BP) + (CR + DR) = (AS + DS) + (BQ + CQ) ⇒ AB + CD = AD + BC.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Prove that the parallelogram circumscribing a circle is a rhombus (Ex. 10.2 Q11).',
      hintKn: '',
      hintEn: 'Combine opposite-sides-equal with AB + CD = AD + BC.',
      answerKn: '',
      answerEn:
          'In parallelogram ABCD, AB = CD and AD = BC.\n'
          'From AB + CD = AD + BC ⇒ 2AB = 2AD ⇒ AB = AD.\n'
          'Thus all four sides are equal: AB = BC = CD = DA, so ABCD is a rhombus.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m10_q1',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'How many tangents can be drawn to a circle from a point lying INSIDE the circle?',
      bigDisplay: 'Activity 3',
      options: ['0', '1', '2', 'Infinitely many'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Every line through an interior point intersects the circle twice (secant), so 0 tangents exist.',
    ),
    CurriculumQuestion(
      id: 'c10m10_q2',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'What angle does a tangent make with the radius through the point of contact?',
      bigDisplay: 'Theorem 10.1',
      options: ['45°', '60°', '90°', '180°'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Theorem 10.1 proves the tangent is perpendicular (90°) to the radius at the contact point.',
    ),
    CurriculumQuestion(
      id: 'c10m10_q3',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'A tangent PQ at P (radius 5 cm) meets line OQ at Q with OQ = 12 cm. Find PQ (Ex. 10.1 Q3).',
      bigDisplay: 'OQ² = r² + PQ²',
      options: ['12 cm', '13 cm', '8.5 cm', '√119 cm'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'PQ = √(12² − 5²) = √(144 − 25) = √119 cm.',
    ),
    CurriculumQuestion(
      id: 'c10m10_q4',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'At most how many parallel tangents can a single circle have at the same time?',
      bigDisplay: 'Activity 2',
      options: ['1', '2', '3', '4'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'At most 2 parallel tangents exist (one at each end of a diameter).',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m10_q5',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'From point Q, the tangent length is 24 cm and OQ = 25 cm. Find the circle’s radius (Ex. 10.2 Q1).',
      bigDisplay: 'r² + 24² = 25²',
      options: ['7 cm', '12 cm', '15 cm', '24.5 cm'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'r = √(625 − 576) = √49 = 7 cm.',
    ),
    CurriculumQuestion(
      id: 'c10m10_q6',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'If TP and TQ are tangents with ∠POQ = 110°, what is ∠PTQ (Ex. 10.2 Q2)?',
      bigDisplay: '∠POQ + ∠PTQ = 180°',
      options: ['60°', '70°', '80°', '90°'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '180° − 110° = 70°.',
    ),
    CurriculumQuestion(
      id: 'c10m10_q7',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'Tangents PA and PB from external P meet at 80°. Find ∠POA (Ex. 10.2 Q3).',
      bigDisplay: '∠APB = 80°',
      options: ['50°', '60°', '70°', '80°'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '∠AOB = 180° − 80° = 100° ⇒ ∠POA = 50°.',
    ),
    CurriculumQuestion(
      id: 'c10m10_q8',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'Two concentric circles have radii 5 cm and 3 cm. Find the length of the chord of the larger circle touching the smaller circle (Ex. 10.2 Q7).',
      bigDisplay: 'r₁ = 5, r₂ = 3',
      options: ['4 cm', '6 cm', '8 cm', '10 cm'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Half-chord = √(5² − 3²) = 4 cm ⇒ full chord = 8 cm.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m10_q9',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'A chord PQ = 8 cm lies in a circle of radius 5 cm. Tangents at P and Q meet at T. Find TP (Ex. 3).',
      bigDisplay: 'PQ = 8, r = 5',
      options: ['16/3 cm', '20/3 cm', '15/4 cm', '6 cm'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'OR = 3 cm, TR = 16/3 cm, TP = √((16/3)² + 4²) = √(400/9) = 20/3 cm.',
    ),
    CurriculumQuestion(
      id: 'c10m10_q10',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'A parallelogram drawn to circumscribe a circle must always be a:',
      bigDisplay: 'Ex. 10.2 Q11',
      options: ['Rectangle', 'Rhombus', 'Trapezium', 'Kite only'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Opposite sides equal + AB + CD = AD + BC ⇒ AB = AD ⇒ all four sides equal (rhombus).',
    ),
    CurriculumQuestion(
      id: 'c10m10_q11',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: '△ABC circumscribes a circle of radius 4 cm with BD = 8 cm and DC = 6 cm. Find sides AB and AC (Ex. 10.2 Q12).',
      bigDisplay: 'r = 4, BD = 8, DC = 6',
      options: [
        'AB = 13 cm, AC = 15 cm',
        'AB = 15 cm, AC = 13 cm',
        'AB = 14 cm, AC = 12 cm',
        'AB = 12 cm, AC = 16 cm',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Solving 48x(x + 14) = 16(x + 14)² yields x = 7 ⇒ AB = 7 + 8 = 15 cm, AC = 7 + 6 = 13 cm.',
    ),
    CurriculumQuestion(
      id: 'c10m10_q12',
      lessonId: 'c10_en_maths_p2_2627_ch10',
      promptKn: '',
      promptEn: 'If tangents TP and TQ meet at T, then ∠PTQ is always equal to:',
      bigDisplay: 'Ex. 2',
      options: ['∠OPQ', '2 ∠OPQ', '90° − ∠OPQ', '1/2 ∠OPQ'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'In isosceles △TPQ, ∠OPQ = 90° − (90° − θ/2) = θ/2 ⇒ ∠PTQ = 2 ∠OPQ.',
    ),
  ],
);
