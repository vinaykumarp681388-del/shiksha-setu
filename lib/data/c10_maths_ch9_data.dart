import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Printed Chapter 9:
/// `Some Applications of Trigonometry` (`ktbs_c10_en_maths_p2_2026_27`,
/// `order: 2`, DIKSHA `do_3146734758368870401291`, QR `1062CH09`).
/// Note: PDF p. 1 prints `133` (legacy carryover); pp. 2–11 print `22–31`.
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh9En = ChapterLearningContent(
  id: 'c10_en_maths_p2_2627_ch9',
  textbookId: 'ktbs_c10_en_maths_p2_2026_27',
  chapterOrder: 2,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 9: Some Applications of Trigonometry',
  summaryKn: '',
  summaryEn:
      'Trigonometry lets us measure tall towers, trees, hills, and wide rivers '
      'indirectly without climbing or crossing them. In this chapter, you will '
      'learn line of sight, angle of elevation, angle of depression, and a '
      'step-by-step method to solve heights-and-distances problems using right '
      'triangles and standard angles (30°, 45°, 60°).',
  concepts: [
    ChapterConcept(
      emoji: '👁️',
      titleKn: '',
      titleEn: '1. Line of Sight, Angle of Elevation & Depression (Sec. 9.1, pp. 21–22)',
      detailKn: '',
      detailEn:
          '• Line of sight: the straight line drawn from the eye of an observer '
          'to the point on the object being viewed.\n'
          '• Angle of elevation: the angle formed by the line of sight with the '
          'HORIZONTAL when looking UP at a point above the horizontal level.\n'
          '• Angle of depression: the angle formed by the line of sight with the '
          'HORIZONTAL when looking DOWN at a point below the horizontal level.\n\n'
          'Key geometry link: Because the two horizontal lines (top and bottom) '
          'are parallel, the angle of depression from the top equals the angle of '
          'elevation from the bottom (alternate interior angles)!',
    ),
    ChapterConcept(
      emoji: '🪜',
      titleKn: '',
      titleEn: '2. 5-Step Strategy for Heights & Distances',
      detailKn: '',
      detailEn:
          '1. Draw a neat right-triangle sketch marking heights, distances, and '
          'the observer’s eye height (add it at the end if given!).\n'
          '2. Identify the known side and the unknown side relative to θ:\n'
          '   • Opposite & Adjacent → use tan θ (or cot θ)\n'
          '   • Opposite & Hypotenuse → use sin θ\n'
          '   • Adjacent & Hypotenuse → use cos θ\n'
          '3. Recall exact values:\n'
          '   tan 30° = 1/√3  |  tan 45° = 1  |  tan 60° = √3\n'
          '   sin 30° = 1/2   |  sin 45° = 1/√2 | sin 60° = √3/2\n'
          '4. Keep √3 exact unless a decimal approximation (e.g., √3 = 1.732) is asked.\n'
          '5. Check units (m or cm) and reasonableness of the answer.',
    ),
    ChapterConcept(
      emoji: '📐',
      titleKn: '',
      titleEn: '3. Two-Triangle & Moving-Observer Problems',
      detailKn: '',
      detailEn:
          'Many SSLC problems combine TWO right triangles sharing a common height '
          'or horizontal distance:\n'
          '• Flagstaff on a building (Ex. 4): write tan 30° and tan 45° using the '
          'same base distance.\n'
          '• Shadow lengthening (Ex. 5): let the shorter shadow be x and longer '
          'shadow be (x + 40), equate h from both triangles.\n'
          '• Two ships / two banks (Ex. 7 & Ex. 9.1 Q13): add horizontal distances '
          'when objects lie on opposite sides, subtract when on the same side!\n'
          '• Uniform-speed vehicle (Ex. 9.1 Q15): distance ∝ time!',
    ),
    ChapterConcept(
      emoji: '⚠️',
      titleKn: '',
      titleEn: '4. Common Mistakes to Avoid',
      detailKn: '',
      detailEn:
          '• Do NOT measure angles from the vertical wall — elevation and '
          'depression are ALWAYS measured from the HORIZONTAL.\n'
          '• Do NOT forget observer’s height (e.g., 1.5 m in Ex. 3) when finding '
          'the full height of a chimney or building from ground level.\n'
          '• Rationalise denominators cleanly (e.g., 30/√3 = 10√3 m).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m9_v1',
      symbol: 'Elevation',
      sound: 'Looking UP',
      word: 'Above horizontal level',
      wordKn: '',
      wordEn: 'Above horizontal level',
      meaning: 'Angle between horizontal & line of sight',
      descriptionKn: '',
      descriptionEn: 'Always measured from the horizontal line',
      emoji: '⬆️',
    ),
    LearningItem(
      id: 'c10_m9_v2',
      symbol: 'Depression',
      sound: 'Looking DOWN',
      word: 'Below horizontal level',
      wordKn: '',
      wordEn: 'Below horizontal level',
      meaning: 'Equals elevation from bottom point',
      descriptionKn: '',
      descriptionEn: 'By alternate interior angles of parallel lines',
      emoji: '⬇️',
    ),
    LearningItem(
      id: 'c10_m9_v3',
      symbol: 'tan 45°=1',
      sound: 'Equal legs',
      word: 'Height = Horizontal Distance',
      wordKn: '',
      wordEn: 'Height = Horizontal Distance',
      meaning: 'Shadow length equals object height at 45°',
      descriptionKn: '',
      descriptionEn: 'Instant check for 45° problems!',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_m9_v4',
      symbol: '30° / 60°',
      sound: 'Ratio √3',
      word: 'tan 30° = 1/√3 · tan 60° = √3',
      wordKn: '',
      wordEn: 'tan 30° = 1/√3 · tan 60° = √3',
      meaning: '60° is steeper (taller h) than 30°',
      descriptionKn: '',
      descriptionEn: 'Use √3 ≈ 1.732 when decimals are requested',
      emoji: '📐',
    ),
    LearningItem(
      id: 'c10_m9_v5',
      symbol: '2 Triangles',
      sound: 'Opposite/Same',
      word: 'Opposite: d₁ + d₂ · Same: d₂ − d₁',
      wordKn: '',
      wordEn: 'Opposite: d₁ + d₂ · Same: d₂ − d₁',
      meaning: 'Bridge banks add; ships same side subtract',
      descriptionKn: '',
      descriptionEn: 'Set up two trig equations and eliminate unknown',
      emoji: '🌉',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🗼',
      titleKn: '',
      titleEn: 'Example 1: Height of a Tower (Ex. 1, p. 23)',
      bodyKn: '',
      bodyEn:
          'A point on the ground is 15 m from the foot of a tower. Angle of '
          'elevation of the top is 60°.\n'
          'tan 60° = h / 15 ⇒ √3 = h / 15 ⇒ h = 15√3 m.',
    ),
    ChapterExample(
      emoji: '🏭',
      titleKn: '',
      titleEn: 'Example 2: Observer Eye Height Included (Ex. 3, p. 25)',
      bodyKn: '',
      bodyEn:
          'An observer 1.5 m tall stands 28.5 m from a chimney. Angle of elevation '
          'from her eyes to the top is 45°.\n'
          'Height above eye level: h₁ = 28.5 × tan 45° = 28.5 m.\n'
          'Total chimney height = 28.5 + 1.5 = 30 m.',
    ),
    ChapterExample(
      emoji: '☀️',
      titleKn: '',
      titleEn: 'Example 3: Shadow Lengthening (Ex. 5, pp. 26–27)',
      bodyKn: '',
      bodyEn:
          'A tower’s shadow on level ground is 40 m longer when the Sun’s altitude '
          'is 30° than when it is 60°.\n'
          'Let shorter shadow = x. From 60°: h = x√3.\n'
          'From 30°: h = (x + 40)/√3 ⇒ 3x = x + 40 ⇒ x = 20 m.\n'
          'Hence tower height h = 20√3 m.',
    ),
    ChapterExample(
      emoji: '🌉',
      titleKn: '',
      titleEn: 'Example 4: River Width From a Bridge (Ex. 7, pp. 28–29)',
      bodyKn: '',
      bodyEn:
          'From a point on a bridge 3 m above the river, the angles of depression '
          'of opposite banks are 30° and 45°.\n'
          'Bank distances: d₁ = 3 / tan 30° = 3√3 m, d₂ = 3 / tan 45° = 3 m.\n'
          'Total river width = 3√3 + 3 = 3(√3 + 1) m.',
    ),
    ChapterExample(
      emoji: '🏢',
      titleKn: '',
      titleEn: 'Example 5: Building Depressions (Ex. 6, pp. 27–28)',
      bodyKn: '',
      bodyEn:
          'From a tall building top, angles of depression to the top and bottom of '
          'an 8 m building are 30° and 45°. Let height = h and distance = d.\n'
          'From 45°: d = h. From 30°: (h − 8)/d = 1/√3 ⇒ h − 8 = h/√3.\n'
          'Solving gives h = 8√3/(√3 − 1) = 4(3 + √3) m (and d = 4(3 + √3) m).',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] A circus artist climbs a 20 m tight rope stretched from the ground to a vertical pole making 30° with the ground. Find the pole’s height (Ex. 9.1 Q1).',
      hintKn: '',
      hintEn: 'Use sin 30° = opposite / hypotenuse.',
      answerKn: '',
      answerEn: 'h = 20 × sin 30° = 20 × (1/2) = 10 m.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] The angle of elevation of the top of a tower from a ground point 30 m from its foot is 30°. Find the height of the tower (Ex. 9.1 Q4).',
      hintKn: '',
      hintEn: 'Use tan 30° = h / 30 and rationalise the denominator.',
      answerKn: '',
      answerEn: 'h = 30 × (1/√3) = (30√3)/3 = 10√3 m.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A tree breaks in a storm so its top touches the ground 8 m from the base at 30°. Find the original height of the tree (Ex. 9.1 Q2).',
      hintKn: '',
      hintEn: 'Add standing height (tan 30°) + broken slant part (cos 30°).',
      answerKn: '',
      answerEn:
          'Standing h₁ = 8 tan 30° = 8/√3 m. Broken h₂ = 8 / cos 30° = 16/√3 m.\n'
          'Original height = 8/√3 + 16/√3 = 24/√3 = 8√3 m.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A kite flies 60 m above the ground with its string inclined at 60° to the ground (no slack). Find the length of the string (Ex. 9.1 Q5).',
      hintKn: '',
      hintEn: 'Use sin 60° = 60 / string length.',
      answerKn: '',
      answerEn: 'Length = 60 / (√3/2) = 120 / √3 = 40√3 m.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] An electrician reaches a fault 1.3 m below the top of a 5 m pole using a ladder inclined at 60°. Find the ladder length and foot distance (√3 = 1.73, Ex. 2).',
      hintKn: '',
      hintEn: 'Working height = 5 − 1.3 = 3.7 m.',
      answerKn: '',
      answerEn:
          'Ladder length = 3.7 / sin 60° = 7.4 / 1.73 ≈ 4.28 m.\n'
          'Distance from foot = 3.7 / tan 60° = 3.7 / 1.73 ≈ 2.14 m.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] From the top of a 75 m lighthouse, two ships on the same side lie at depressions of 30° and 45°. Find the distance between them (Ex. 9.1 Q13).',
      hintKn: '',
      hintEn: 'Subtract the closer ship’s distance from the farther ship’s distance.',
      answerKn: '',
      answerEn:
          'Closer ship d₁ = 75 / tan 45° = 75 m.\n'
          'Farther ship d₂ = 75 / tan 30° = 75√3 m.\n'
          'Distance between ships = 75√3 − 75 = 75(√3 − 1) m.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Two poles of equal heights stand opposite each other across an 80 m wide road. From a point between them, elevations of their tops are 60° and 30°. Find the poles’ height and distances (Ex. 9.1 Q10).',
      hintKn: '',
      hintEn: 'Set x√3 = (80 − x)/√3.',
      answerKn: '',
      answerEn:
          '3x = 80 − x ⇒ 4x = 80 ⇒ x = 20 m (other distance = 60 m).\n'
          'Height of each pole h = 20√3 m.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] From a tower top, a car approaching at uniform speed changes depression from 30° to 60° in 6 seconds. Find the remaining time for the car to reach the foot (Ex. 9.1 Q15).',
      hintKn: '',
      hintEn: 'Express both horizontal distances in terms of tower height h.',
      answerKn: '',
      answerEn:
          'Distance at 30° = h√3; at 60° = h/√3.\n'
          'Distance travelled in 6 s = h√3 − h/√3 = 2h/√3.\n'
          'Remaining distance = h/√3 (half of 2h/√3), so time = 6 / 2 = 3 seconds.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m9_q1',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'When the height of a vertical pole equals the length of its shadow, what is the Sun’s angle of elevation?',
      bigDisplay: 'h = shadow',
      options: ['30°', '45°', '60°', '90°'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'tan θ = h / h = 1 ⇒ θ = 45°.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q2',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'A 20 m rope connects the ground to a vertical pole top at 30° with the ground. What is the pole’s height?',
      bigDisplay: 'Ex. 9.1 Q1',
      options: ['10 m', '10√3 m', '20√3 m', '40 m'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'h = 20 × sin 30° = 20 × 1/2 = 10 m.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q3',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'Angle of depression from the top of a tower to an object on the ground is ALWAYS measured with:',
      bigDisplay: 'Definition',
      options: [
        'The vertical tower wall',
        'The horizontal line through the observer’s eye',
        'The ground diagonal',
        'Any perpendicular to the line of sight',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Both angle of elevation and angle of depression are measured relative to the horizontal.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q4',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'A tower top is viewed at 60° elevation from a point 15 m away on level ground. What is its height (Ex. 1)?',
      bigDisplay: 'tan 60° = h / 15',
      options: ['5√3 m', '15 m', '15√3 m', '30 m'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'h = 15 × tan 60° = 15√3 m.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m9_q5',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'A 1.5 m tall observer stands 28.5 m from a chimney and sees its top at 45° elevation. What is the chimney’s height (Ex. 3)?',
      bigDisplay: 'Eye height = 1.5 m',
      options: ['27 m', '28.5 m', '30 m', '31.5 m'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '28.5 × tan 45° + 1.5 = 28.5 + 1.5 = 30 m.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q6',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'A kite flies 60 m high with its string inclined at 60° to the ground. Find the string length (Ex. 9.1 Q5).',
      bigDisplay: 'sin 60° = 60 / L',
      options: ['30√3 m', '40√3 m', '60√3 m', '120 m'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'L = 60 / (√3/2) = 120 / √3 = 40√3 m.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q7',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'From a bridge 3 m above a river, depressions of opposite banks are 30° and 45°. What is the river’s width (Ex. 7)?',
      bigDisplay: 'Two banks',
      options: ['3(√3 − 1) m', '3(√3 + 1) m', '6√3 m', '3√3 m'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '3 / tan 30° + 3 / tan 45° = 3√3 + 3 = 3(√3 + 1) m.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q8',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'A tree breaks so its top touches the ground 8 m away at 30°. What was the original height of the tree (Ex. 9.1 Q2)?',
      bigDisplay: 'h₁ + h₂',
      options: ['8√3 m', '16√3 m', '8/√3 m', '24 m'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '8/√3 + 16/√3 = 24/√3 = 8√3 m.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m9_q9',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'A tower’s shadow is 40 m longer when the Sun’s altitude is 30° than when it is 60°. What is the tower’s height (Ex. 5)?',
      bigDisplay: 'Δshadow = 40 m',
      options: ['10√3 m', '20 m', '20√3 m', '40√3 m'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '3x = x + 40 ⇒ x = 20 m ⇒ h = 20√3 m.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q10',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'Two equal poles stand opposite across an 80 m road. From a point between them, angles of elevation are 60° and 30°. What is each pole’s height (Ex. 9.1 Q10)?',
      bigDisplay: 'Road = 80 m',
      options: ['20√3 m', '40√3 m', '20 m', '60 m'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'x√3 = (80 − x)/√3 ⇒ x = 20 m ⇒ h = 20√3 m.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q11',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'A car approaches a tower at uniform speed. Its depression changes from 30° to 60° in 6 seconds. How much more time does it take to reach the tower foot (Ex. 9.1 Q15)?',
      bigDisplay: '30° → 60° in 6 s',
      options: ['2 s', '3 s', '4 s', '6 s'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Distance covered = 2h/√3 in 6 s; remaining distance = h/√3 takes half the time = 3 s.',
    ),
    CurriculumQuestion(
      id: 'c10m9_q12',
      lessonId: 'c10_en_maths_p2_2627_ch9',
      promptKn: '',
      promptEn: 'From a 75 m lighthouse, two ships on the same side sit at depressions 30° and 45°. Find the distance between the ships (Ex. 9.1 Q13).',
      bigDisplay: 'Same side',
      options: ['75(√3 − 1) m', '75(√3 + 1) m', '75√3 m', '150 m'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '75√3 − 75 = 75(√3 − 1) m.',
    ),
  ],
);
