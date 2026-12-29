import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 9:
/// `Light – Reflection and Refraction` (`ktbs_c10_en_science_p2_2024_25`,
/// `order: 5`, DIKSHA `do_3146715881721282561629`, QR `1064CH10`).
/// Note: PDF p. 1 prints `134` (anomaly); PDF pp. 2–27 print `65–90`.
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh9En = ChapterLearningContent(
  id: 'c10_en_sci_p2_2425_ch9',
  textbookId: 'ktbs_c10_en_science_p2_2024_25',
  chapterOrder: 5,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 9: Light – Reflection and Refraction',
  summaryKn: '',
  summaryEn:
      'Light travels in straight lines and interacts with mirrors and lenses via '
      'reflection and refraction. In this chapter, you will master spherical '
      'mirror and lens image rules, sign convention, the mirror formula, Snell’s '
      'law, refractive index, the lens formula, magnification, and lens power.',
  concepts: [
    ChapterConcept(
      emoji: '🪞',
      titleKn: '',
      titleEn: '1. Reflection & Spherical Mirrors (Sec. 9.1–9.2, pp. 64–67)',
      detailKn: '',
      detailEn:
          'Laws of reflection: (1) ∠i = ∠r; (2) incident ray, normal, and '
          'reflected ray all lie in the same plane. Plane mirrors form virtual, '
          'erect, laterally inverted images of the same size.\n\n'
          'Spherical mirror terms (Act. 9.1–9.2):\n'
          '• Pole (P), Centre of curvature (C), Radius (R), Principal axis, '
          'Principal focus (F), Focal length (f), Aperture (MN).\n'
          '• For small apertures: R = 2f.\n'
          '• Concave mirror (converging, reflects inward) & convex mirror '
          '(diverging, reflects outward).',
    ),
    ChapterConcept(
      emoji: '📐',
      titleKn: '',
      titleEn: '2. Images & Uses of Spherical Mirrors (Sec. 9.2.1–9.2.2, pp. 67–72)',
      detailKn: '',
      detailEn:
          'Concave mirror (Act. 9.3–9.4, Table 9.1):\n'
          '• Object beyond C → real, inverted, diminished (between F & C).\n'
          '• Object at C → real, inverted, SAME size (at C).\n'
          '• Object between C & F → real, inverted, enlarged (beyond C).\n'
          '• Object at F → real, inverted, highly enlarged (at infinity).\n'
          '• Object between P & F → VIRTUAL, erect, enlarged (behind mirror).\n'
          'Uses: torches, headlights, shaving mirrors, dentists’ mirrors, solar furnaces.\n\n'
          'Convex mirror (Act. 9.5–9.6, Table 9.2):\n'
          '• ALWAYS forms a virtual, erect, diminished image behind the mirror.\n'
          '• Uses: vehicle rear-view mirrors (wider field of view + erect image).',
    ),
    ChapterConcept(
      emoji: '🧮',
      titleKn: '',
      titleEn: '3. Sign Convention, Mirror Formula & Magnification (Sec. 9.2.3–9.2.4, pp. 72–75)',
      detailKn: '',
      detailEn:
          'New Cartesian Sign Convention (origin at P):\n'
          '• Object placed on the LEFT → u is ALWAYS negative.\n'
          '• Distances along incident light (+x) positive; opposite (−x) negative.\n'
          '• Heights above axis (+y) positive; below axis (−y) negative.\n'
          '• Concave mirror: f is negative | Convex mirror: f is positive.\n\n'
          'Formulas:\n'
          '• Mirror formula (Eq. 9.1): 1/v + 1/u = 1/f\n'
          '• Magnification (Eq. 9.2–9.3): m = h′/h = −v/u\n'
          '(Negative m = real, inverted image; positive m = virtual, erect image.)',
    ),
    ChapterConcept(
      emoji: '🌊',
      titleKn: '',
      titleEn: '4. Refraction, Glass Slab & Snell’s Law (Sec. 9.3.1–9.3.2, pp. 75–80)',
      detailKn: '',
      detailEn:
          'Refraction is the bending of light when it travels obliquely from one '
          'transparent medium to another (Act. 9.7–9.10):\n'
          '• Rarer → denser medium: bends TOWARD the normal (speed decreases).\n'
          '• Denser → rarer medium: bends AWAY from the normal (speed increases).\n'
          '• Through a rectangular glass slab (Fig. 9.10), the emergent ray is '
          'parallel to the incident ray but laterally shifted.\n\n'
          'Laws of refraction & Snell’s Law:\n'
          '• sin i / sin r = constant = n₂₁ = v₁ / v₂\n'
          '• Absolute refractive index: nₘ = c / v (where c = 3 × 10⁸ m s⁻¹).\n'
          '• Table 9.3: Air 1.0003, Water 1.33, Glass ~1.52, Diamond 2.42 (highest!).',
    ),
    ChapterConcept(
      emoji: '🔍',
      titleKn: '',
      titleEn: '5. Spherical Lenses & Ray Diagrams (Sec. 9.3.3–9.3.5, pp. 80–85)',
      detailKn: '',
      detailEn:
          '• Convex (converging) lens (Act. 9.11–9.12, Table 9.4): thicker at '
          'centre. Forms real, inverted images for objects beyond F₁ (same size at '
          '2F₁, enlarged between F₁ & 2F₁), and a VIRTUAL, erect, enlarged image '
          'when object lies between optical centre O and F₁ (magnifying glass).\n'
          '• Concave (diverging) lens (Act. 9.13, Table 9.5): thinner at centre. '
          'ALWAYS forms a virtual, erect, diminished image on the same side as '
          'the object.',
    ),
    ChapterConcept(
      emoji: '👓',
      titleKn: '',
      titleEn: '6. Lens Formula, Magnification & Power (Sec. 9.3.6–9.3.8, pp. 85–88)',
      detailKn: '',
      detailEn:
          'Sign Convention: origin at optical centre O.\n'
          '• Convex lens: f is positive (+) | Concave lens: f is negative (−).\n\n'
          'Formulas:\n'
          '• Lens formula (Eq. 9.8): 1/v − 1/u = 1/f\n'
          '• Magnification (Eq. 9.9–9.10): m = h′/h = v/u\n'
          '• Power of a lens (Eq. 9.11): P = 1 / f (with f in metres!)\n'
          '  – SI unit: dioptre (D), where 1 D = 1 m⁻¹.\n'
          '  – Convex lens has +P; concave lens has −P.\n'
          '  – Lenses in contact: net power P = P₁ + P₂ + P₃ + ...',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch9_v1',
      symbol: 'R = 2f',
      sound: 'Spherical Mirrors',
      word: '1/v + 1/u = 1/f',
      wordKn: '',
      wordEn: '1/v + 1/u = 1/f',
      meaning: 'Mirror magnification m = −v / u',
      descriptionKn: '',
      descriptionEn: 'Concave f < 0 | Convex f > 0',
      emoji: '🪞',
    ),
    LearningItem(
      id: 'c10_ch9_v2',
      symbol: 'Convex Mirror',
      sound: 'Rear-view',
      word: 'Always Virtual, Erect, Diminished',
      wordKn: '',
      wordEn: 'Always Virtual, Erect, Diminished',
      meaning: 'Gives a very wide field of view',
      descriptionKn: '',
      descriptionEn: 'Used safely on cars, scooters & blind turns',
      emoji: '🚗',
    ),
    LearningItem(
      id: 'c10_ch9_v3',
      symbol: 'Snell Law',
      sound: 'Refraction',
      word: 'sin i / sin r = n₂₁ = v₁ / v₂',
      wordKn: '',
      wordEn: 'sin i / sin r = n₂₁ = v₁ / v₂',
      meaning: 'nₘ = c / v (c = 3 × 10⁸ m/s)',
      descriptionKn: '',
      descriptionEn: 'Diamond n = 2.42 | Water n = 1.33',
      emoji: '💎',
    ),
    LearningItem(
      id: 'c10_ch9_v4',
      symbol: '1/v−1/u',
      sound: 'Lens Formula',
      word: '1/v − 1/u = 1/f  ·  m = v/u',
      wordKn: '',
      wordEn: '1/v − 1/u = 1/f  ·  m = v/u',
      meaning: 'Convex f > 0 | Concave f < 0',
      descriptionKn: '',
      descriptionEn: 'Notice sign flip vs. mirror formula!',
      emoji: '🔍',
    ),
    LearningItem(
      id: 'c10_ch9_v5',
      symbol: 'P = 1/f',
      sound: 'Dioptre (D)',
      word: '1 D = 1 m⁻¹  ·  P = P₁ + P₂',
      wordKn: '',
      wordEn: '1 D = 1 m⁻¹  ·  P = P₁ + P₂',
      meaning: '+D = convex | −D = concave',
      descriptionKn: '',
      descriptionEn: 'Always convert f to metres first',
      emoji: '👓',
    ),
    LearningItem(
      id: 'c10_ch9_v6',
      symbol: 'Slab',
      sound: 'Lateral shift',
      word: 'Emergent ray ∥ Incident ray',
      wordKn: '',
      wordEn: 'Emergent ray ∥ Incident ray',
      meaning: 'Bends toward normal entering glass',
      descriptionKn: '',
      descriptionEn: 'Bends away exiting glass back to air',
      emoji: '🧊',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🚗',
      titleKn: '',
      titleEn: 'Example 1: Convex Rear-View Mirror (Ex. 9.1)',
      bodyKn: '',
      bodyEn:
          'A bus stands u = −5.00 m behind a convex mirror of R = +3.00 m '
          '(f = +1.50 m). Using 1/v = 1/1.50 − 1/(−5.00) = 13/15 gives '
          'v = +1.15 m behind the mirror and m = +0.23 (virtual, erect, 0.23× size).',
    ),
    ChapterExample(
      emoji: '🕯️',
      titleKn: '',
      titleEn: 'Example 2: Concave Mirror Real Image (Ex. 9.2)',
      bodyKn: '',
      bodyEn:
          'A 4.0 cm object sits u = −25.0 cm before a concave mirror of '
          'f = −15.0 cm. Solving 1/v = −1/15 + 1/25 = −2/75 yields v = −37.5 cm. '
          'Size h′ = (−v/u) × h = −1.5 × 4.0 = −6.0 cm (real, inverted, enlarged).',
    ),
    ChapterExample(
      emoji: '🔭',
      titleKn: '',
      titleEn: 'Example 3: Concave Lens Object Distance (Ex. 9.3)',
      bodyKn: '',
      bodyEn:
          'A concave lens (f = −15 cm) forms an image at v = −10 cm. From '
          '1/u = 1/v − 1/f = −1/10 + 1/15 = −1/30, the object sits at u = −30 cm '
          'with magnification m = v/u = +0.33 (erect, virtual, one-third size).',
    ),
    ChapterExample(
      emoji: '🔬',
      titleKn: '',
      titleEn: 'Example 4: Convex Lens Image Formation (Ex. 9.4)',
      bodyKn: '',
      bodyEn:
          'A 2.0 cm object at u = −15 cm before a convex lens (f = +10 cm) '
          'satisfies 1/v = 1/10 − 1/15 = 1/30 ⇒ v = +30 cm. Magnification '
          'm = 30/(−15) = −2, so h′ = −4.0 cm (real, inverted, 2× enlarged).',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Why do we prefer a convex mirror as a rear-view mirror in vehicles?',
      hintKn: '',
      hintEn: 'Mention image orientation and field of view.',
      answerKn: '',
      answerEn:
          'Convex mirrors always form an erect (though diminished) image and '
          'curve outward to give drivers a much wider field of view than plane '
          'mirrors, enabling safe rear traffic checks.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Define 1 dioptre of power of a lens.',
      hintKn: '',
      hintEn: 'Use P = 1 / f in SI units.',
      answerKn: '',
      answerEn:
          '1 dioptre (1 D) is the power of a lens whose focal length is 1 metre '
          '(1 D = 1 m⁻¹).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] The radius of curvature of a spherical mirror is 20 cm. What is its focal length? Find the power of a concave lens of focal length 2 m.',
      hintKn: '',
      hintEn: 'Use R = 2f and P = 1/f (remember negative sign for concave lens!).',
      answerKn: '',
      answerEn:
          'Focal length f = R/2 = 20/2 = 10 cm. Power of concave lens '
          '(f = −2 m): P = 1/(−2) = −0.5 D.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Light enters from air into glass having refractive index 1.50. What is the speed of light in glass? (c = 3 × 10⁸ m/s)',
      hintKn: '',
      hintEn: 'Rearrange n = c / v.',
      answerKn: '',
      answerEn:
          'v = c / n = (3 × 10⁸) / 1.50 = 2 × 10⁸ m/s.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] What does “the refractive index of diamond is 2.42” mean?',
      hintKn: '',
      hintEn: 'Relate it to the ratio of speeds of light.',
      answerKn: '',
      answerEn:
          'It means the ratio of the speed of light in vacuum to the speed of '
          'light in diamond is 2.42 — light travels 2.42 times slower in diamond '
          'than in vacuum.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] One-half of a convex lens is covered with black paper. Will this lens produce a complete image of the object? Verify your reasoning.',
      hintKn: '',
      hintEn: 'How many rays from the object still pass through the uncovered half?',
      answerKn: '',
      answerEn:
          'Yes, it forms a COMPLETE image of the same size and position, because '
          'rays from every point of the object pass through the uncovered half '
          'to converge at the image. However, the image brightness decreases.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] A convex lens forms a real and inverted image of a needle at 50 cm from it. Where is the needle placed if the image equals the object size? Also find the lens power.',
      hintKn: '',
      hintEn: 'Same-size real image occurs at 2F₁ and 2F₂.',
      answerKn: '',
      answerEn:
          'Object distance u = −50 cm (at 2F₁). Therefore 2f = 50 cm ⇒ f = 25 cm '
          '= +0.25 m. Power P = 1 / 0.25 = +4 D.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] A doctor prescribes a corrective lens of power +1.5 D. Find its focal length and state whether it is converging or diverging.',
      hintKn: '',
      hintEn: 'Positive P indicates converging (convex).',
      answerKn: '',
      answerEn:
          'f = 1 / P = 1 / 1.5 = +0.667 m (+66.7 cm). Since f and P are positive, '
          'it is a converging (convex) lens.',
    ),
  ],
  quizQuestions: [
    // --- Easy (5) ---
    CurriculumQuestion(
      id: 'c10c9_q1',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'Which material CANNOT be used to make a lens (Ex. Q1)?',
      bigDisplay: 'Transparent?',
      options: ['Water', 'Glass', 'Plastic', 'Clay'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Clay is opaque and cannot refract light through it (Ex. Q1).',
    ),
    CurriculumQuestion(
      id: 'c10c9_q2',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'The image formed by a concave mirror is virtual, erect, and larger than the object when the object is placed (Ex. Q2):',
      bigDisplay: 'Table 9.1',
      options: [
        'Between F and C',
        'At C',
        'Beyond C',
        'Between pole P and principal focus F',
      ],
      answerIndex: 3,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Placing an object inside F of a concave mirror creates a virtual, erect, magnified image (used by dentists).',
    ),
    CurriculumQuestion(
      id: 'c10c9_q3',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'Where should an object be placed in front of a convex lens to get a real image of the exact same size (Ex. Q3)?',
      bigDisplay: 'Table 9.4',
      options: [
        'At the principal focus',
        'At twice the focal length (2F₁)',
        'At infinity',
        'Between optical centre and focus',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'At u = 2F₁, a convex lens forms a real, inverted, same-size image at 2F₂.',
    ),
    CurriculumQuestion(
      id: 'c10c9_q4',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'What is the SI unit of the power of a lens?',
      bigDisplay: 'P = 1 / f',
      options: ['Watt', 'Dioptre', 'Metre', 'Hertz'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Power of a lens is measured in dioptres (1 D = 1 m⁻¹).',
    ),
    CurriculumQuestion(
      id: 'c10c9_q5',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'No matter how far you stand from a mirror, your image appears erect. The mirror is likely (Ex. Q5):',
      bigDisplay: 'Ex. Q5',
      options: ['Only plane', 'Only concave', 'Only convex', 'Either plane or convex'],
      answerIndex: 3,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Both plane and convex mirrors always produce erect virtual images.',
    ),
    // --- Medium (5) ---
    CurriculumQuestion(
      id: 'c10c9_q6',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'A spherical mirror and a thin spherical lens each have focal length −15 cm. Both are likely (Ex. Q4):',
      bigDisplay: 'f = −15 cm',
      options: [
        'Both concave',
        'Both convex',
        'Concave mirror, convex lens',
        'Convex mirror, concave lens',
      ],
      answerIndex: 0,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'By Cartesian sign convention, both concave mirror and concave lens have negative f.',
    ),
    CurriculumQuestion(
      id: 'c10c9_q7',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'Which material listed in Table 9.3 has the highest optical density (refractive index = 2.42)?',
      bigDisplay: 'Table 9.3',
      options: ['Water', 'Crown glass', 'Ruby', 'Diamond'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Diamond has the highest refractive index (2.42) in Table 9.3.',
    ),
    CurriculumQuestion(
      id: 'c10c9_q8',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'Light travels from air into glass of refractive index 1.50. What is its speed in glass?',
      bigDisplay: 'n = c / v',
      options: ['1.5 × 10⁸ m/s', '2.0 × 10⁸ m/s', '3.0 × 10⁸ m/s', '4.5 × 10⁸ m/s'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'v = c/n = (3 × 10⁸)/1.50 = 2.0 × 10⁸ m/s.',
    ),
    CurriculumQuestion(
      id: 'c10c9_q9',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'Which lens is best suited to read small letters found in a dictionary (Ex. Q6)?',
      bigDisplay: 'Magnifying Glass',
      options: [
        'Convex lens of f = 50 cm',
        'Concave lens of f = 50 cm',
        'Convex lens of f = 5 cm',
        'Concave lens of f = 5 cm',
      ],
      answerIndex: 2,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'A short-focal-length convex lens (5 cm) gives higher magnification (Ex. Q6).',
    ),
    CurriculumQuestion(
      id: 'c10c9_q10',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'What is the power of a concave lens having focal length 2 m?',
      bigDisplay: 'P = 1 / f',
      options: ['+0.5 D', '−0.5 D', '+2.0 D', '−2.0 D'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Concave lens has negative focal length: P = 1/(−2 m) = −0.5 D.',
    ),
    // --- Hard (5) ---
    CurriculumQuestion(
      id: 'c10c9_q11',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'A convex lens forms a real, inverted, same-size image of a needle 50 cm away. What is the power of the lens?',
      bigDisplay: '2f = 50 cm',
      options: ['+2 D', '+4 D', '−2 D', '−4 D'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Same-size real image ⇒ v = 2f = 50 cm ⇒ f = +0.25 m ⇒ P = 1/0.25 = +4 D.',
    ),
    CurriculumQuestion(
      id: 'c10c9_q12',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'A concave mirror (f = −15 cm) views a 4 cm object at u = −25 cm. Where is the sharp screen image formed (Ex. 9.2)?',
      bigDisplay: '1/v + 1/u = 1/f',
      options: ['−18.5 cm', '−30.0 cm', '−37.5 cm', '+37.5 cm'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '1/v = −1/15 − 1/(−25) = (−5+3)/75 = −2/75 ⇒ v = −37.5 cm.',
    ),
    CurriculumQuestion(
      id: 'c10c9_q13',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'A concave lens of f = −15 cm forms an image at v = −10 cm. How far is the object placed (Ex. 9.3)?',
      bigDisplay: '1/v − 1/u = 1/f',
      options: ['−20 cm', '−25 cm', '−30 cm', '−6 cm'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '1/u = −1/10 + 1/15 = −1/30 ⇒ u = −30 cm.',
    ),
    CurriculumQuestion(
      id: 'c10c9_q14',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'Two thin lenses of powers +3.5 D and −1.5 D are placed in contact. What is the net power and focal length?',
      bigDisplay: 'P = P₁ + P₂',
      options: [
        '+2.0 D, +0.5 m',
        '+5.0 D, +0.2 m',
        '−2.0 D, −0.5 m',
        '+2.0 D, +2.0 m',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'P = +3.5 + (−1.5) = +2.0 D; f = 1 / 2.0 = +0.5 m.',
    ),
    CurriculumQuestion(
      id: 'c10c9_q15',
      lessonId: 'c10_en_sci_p2_2425_ch9',
      promptKn: '',
      promptEn: 'What does a plane-mirror magnification value of m = +1 tell you?',
      bigDisplay: 'm = h′ / h',
      options: [
        'Real, inverted, same size',
        'Virtual, erect, same size',
        'Virtual, inverted, enlarged',
        'Real, erect, diminished',
      ],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Positive sign = virtual & erect; magnitude 1 = image size equals object size.',
    ),
  ],
);
