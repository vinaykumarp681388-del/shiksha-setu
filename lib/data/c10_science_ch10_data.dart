import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 10:
/// `The Human Eye and the Colourful World` (`ktbs_c10_en_science_p2_2024_25`,
/// `order: 6`, DIKSHA `do_31467159212635750411597`, PDF/printed pp. 91–100,
/// QR `1064CH11`).
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh10En = ChapterLearningContent(
  id: 'c10_en_sci_p2_2425_ch10',
  textbookId: 'ktbs_c10_en_science_p2_2024_25',
  chapterOrder: 6,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 10: The Human Eye and the Colourful World',
  summaryKn: '',
  summaryEn:
      'The human eye acts as a remarkable natural optical instrument whose lens '
      'adapts to view near and distant objects clearly. In this chapter, you will '
      'study eye anatomy, accommodation, vision defects and corrective lenses, '
      'prism dispersion, rainbow formation, atmospheric refraction, and scattering.',
  concepts: [
    ChapterConcept(
      emoji: '👁️',
      titleKn: '',
      titleEn: '1. The Human Eye & Accommodation (Sec. 10.1, pp. 91–92)',
      detailKn: '',
      detailEn:
          'Eyeball diameter ≈ 2.3 cm (Fig. 10.1). Key parts:\n'
          '• Cornea: transparent curved front membrane doing most refraction.\n'
          '• Iris: muscular diaphragm controlling pupil size (light entry).\n'
          '• Crystalline lens: fine-tunes focus onto the RETINA.\n'
          '• Retina: light-sensitive screen with cells generating electrical '
          'signals sent via the optic nerve to the brain.\n\n'
          'Power of accommodation: ciliary muscles change the curvature (and focal '
          'length) of the eye lens so both far and near objects focus sharply on '
          'the retina. Normal near point = 25 cm; far point = infinity. Cataract '
          '(cloudy lens in old age) is treated by cataract surgery.',
    ),
    ChapterConcept(
      emoji: '👓',
      titleKn: '',
      titleEn: '2. Defects of Vision & Corrections (Sec. 10.2, pp. 92–95)',
      detailKn: '',
      detailEn:
          '1. Myopia (near-sightedness, Fig. 10.2): sees near clearly, far blurry. '
          'Image forms IN FRONT of the retina (excessive curvature or elongated '
          'eyeball). Corrected by a CONCAVE (diverging) lens.\n'
          '2. Hypermetropia (far-sightedness, Fig. 10.3): sees far clearly, near '
          'blurry. Image forms BEHIND the retina (long focal length or short '
          'eyeball). Corrected by a CONVEX (converging) lens.\n'
          '3. Presbyopia: weakening ciliary muscles and less flexible lens in old '
          'age reduce accommodation. Corrected using BI-FOCAL lenses (concave top '
          'for distant view, convex bottom for reading).\n\n'
          'Note: One pair of donated eyes can restore sight to up to two corneal-'
          'blind people (eye donation box, pp. 94–95).',
    ),
    ChapterConcept(
      emoji: '🔺',
      titleKn: '',
      titleEn: '3. Prism Refraction & Dispersion (Sec. 10.3–10.4, pp. 95–97)',
      detailKn: '',
      detailEn:
          'Activity 10.1 (Fig. 10.4): A triangular glass prism bends light twice '
          'between two inclined faces meeting at the angle of prism (∠A). The total '
          'bend between incident and emergent ray is the angle of deviation (∠D).\n\n'
          'Dispersion (Act. 10.2, Fig. 10.5): White light splits into 7 colours '
          '(spectrum: VIBGYOR — Violet bends MOST, Red bends LEAST).\n'
          '• Newton’s recombination (Fig. 10.6): placing a second inverted prism '
          'recombines the spectrum back into white light.\n'
          '• Rainbow (Fig. 10.7–10.8): natural spectrum caused by dispersion, '
          'internal reflection, and refraction of sunlight inside tiny raindrops '
          '(always formed opposite the Sun).',
    ),
    ChapterConcept(
      emoji: '✨',
      titleKn: '',
      titleEn: '4. Atmospheric Refraction (Sec. 10.5, pp. 97–99)',
      detailKn: '',
      detailEn:
          'Earth’s atmosphere has varying air density and refractive index, bending '
          'starlight continuously:\n'
          '• Twinkling of stars (Fig. 10.9): stars are tiny point sources; changing '
          'atmospheric conditions cause their apparent position and brightness to '
          'flicker.\n'
          '• Planets do NOT twinkle: planets are much closer and act as extended '
          'sources made of many point sources whose random shifts average out.\n'
          '• Advance sunrise & delayed sunset (Fig. 10.10): refraction makes the Sun '
          'visible ~2 minutes BEFORE actual sunrise and ~2 minutes AFTER actual '
          'sunset (adding ~4 minutes to daylight).',
    ),
    ChapterConcept(
      emoji: '🌤️',
      titleKn: '',
      titleEn: '5. Scattering of Light & Tyndall Effect (Sec. 10.6, pp. 99–100)',
      detailKn: '',
      detailEn:
          '• Tyndall Effect: scattering of light by colloidal particles makes a '
          'beam visible (e.g., sunlight entering a dusty room or misty forest canopy).\n'
          '• Particle size matters: very fine particles scatter shorter wavelengths '
          '(BLUE light) strongly; large particles scatter all wavelengths (WHITE).\n'
          '• Why clear sky is blue: fine air molecules scatter blue light more '
          'strongly than red (red wavelength is ~1.8× longer than blue). Without '
          'an atmosphere, outer space appears DARK to astronauts!\n'
          '• Danger signals are RED because red is least scattered by fog or smoke '
          'and stays visible from far away.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch10_v1',
      symbol: '25 cm → ∞',
      sound: 'Normal Vision',
      word: 'Near point 25 cm · Far point ∞',
      wordKn: '',
      wordEn: 'Near point 25 cm · Far point ∞',
      meaning: 'Eyeball diameter ≈ 2.3 cm',
      descriptionKn: '',
      descriptionEn: 'Ciliary muscles adjust lens curvature (accommodation)',
      emoji: '👁️',
    ),
    LearningItem(
      id: 'c10_ch10_v2',
      symbol: 'Myopia',
      sound: 'Near-sighted',
      word: 'Image before retina → Concave lens',
      wordKn: '',
      wordEn: 'Image before retina → Concave lens',
      meaning: 'Cannot see distant objects sharply',
      descriptionKn: '',
      descriptionEn: 'Power of correcting lens is negative (−D)',
      emoji: '➖',
    ),
    LearningItem(
      id: 'c10_ch10_v3',
      symbol: 'Hypermetropia',
      sound: 'Far-sighted',
      word: 'Image behind retina → Convex lens',
      wordKn: '',
      wordEn: 'Image behind retina → Convex lens',
      meaning: 'Cannot read near print sharply',
      descriptionKn: '',
      descriptionEn: 'Presbyopia uses bi-focal lenses',
      emoji: '➕',
    ),
    LearningItem(
      id: 'c10_ch10_v4',
      symbol: 'VIBGYOR',
      sound: 'Dispersion',
      word: 'Violet bends MOST · Red LEAST',
      wordKn: '',
      wordEn: 'Violet bends MOST · Red LEAST',
      meaning: 'Rainbow = dispersion + internal reflection',
      descriptionKn: '',
      descriptionEn: 'Inverted prism recombines light to white',
      emoji: '🌈',
    ),
    LearningItem(
      id: 'c10_ch10_v5',
      symbol: '+2 / +2 min',
      sound: 'Refraction',
      word: 'Advance Sunrise · Delayed Sunset',
      wordKn: '',
      wordEn: 'Advance Sunrise · Delayed Sunset',
      meaning: 'Stars twinkle; planets do not',
      descriptionKn: '',
      descriptionEn: 'Caused by varying air refractive index',
      emoji: '🌅',
    ),
    LearningItem(
      id: 'c10_ch10_v6',
      symbol: 'Tyndall',
      sound: 'Scattering',
      word: 'Blue scattered · Red travels far',
      wordKn: '',
      wordEn: 'Blue scattered · Red travels far',
      meaning: 'Red λ ≈ 1.8 × blue λ',
      descriptionKn: '',
      descriptionEn: 'Sky looks black from space (no atmosphere)',
      emoji: '🌤️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🧑‍🏫',
      titleKn: '',
      titleEn: 'Example 1: Student Unable to Read the Blackboard',
      bodyKn: '',
      bodyEn:
          'A student sitting on the last bench struggles to read distant writing '
          'clearly. This is myopia (near-sightedness), corrected with a concave '
          'lens of suitable negative power.',
    ),
    ChapterExample(
      emoji: '🌈',
      titleKn: '',
      titleEn: 'Example 2: Natural Rainbow After Rain',
      bodyKn: '',
      bodyEn:
          'Tiny suspended water droplets act as miniature prisms: they refract '
          'and disperse sunlight, reflect it internally, and refract it again '
          'toward our eyes — always in the sky opposite the Sun.',
    ),
    ChapterExample(
      emoji: '🌲',
      titleKn: '',
      titleEn: 'Example 3: Sunbeams Inside a Misty Forest Canopy',
      bodyKn: '',
      bodyEn:
          'Tiny water droplets in morning mist scatter sunlight passing through '
          'leaves, making visible glowing rays — a classic natural Tyndall effect.',
    ),
    ChapterExample(
      emoji: '🚦',
      titleKn: '',
      titleEn: 'Example 4: Why Danger Signals Are Red',
      bodyKn: '',
      bodyEn:
          'Because red light has a much longer wavelength (~1.8× blue), it is '
          'scattered least by fog or smoke and remains clearly visible from long '
          'distances.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What is meant by power of accommodation of the human eye?',
      hintKn: '',
      hintEn: 'Describe how ciliary muscles modify the crystalline lens.',
      answerKn: '',
      answerEn:
          'Power of accommodation is the ability of the eye lens to adjust its '
          'focal length (using ciliary muscles) so both near and distant objects '
          'focus sharply onto the retina.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What are the far point and near point of a human eye with normal vision?',
      hintKn: '',
      hintEn: 'Sec. 10.1.1 standard values.',
      answerKn: '',
      answerEn:
          'Near point (least distance of distinct vision) = 25 cm. '
          'Far point = infinity.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why do stars twinkle while planets do not twinkle?',
      hintKn: '',
      hintEn: 'Compare point sources vs. extended sources.',
      answerKn: '',
      answerEn:
          'Stars are very distant point sources whose light flickers randomly as '
          'atmospheric density fluctuates. Planets are much closer extended '
          'sources composed of many point-sized elements whose fluctuations cancel '
          'out to zero average.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why does the sky appear dark instead of blue to an astronaut in outer space?',
      hintKn: '',
      hintEn: 'Is there an atmosphere in space to scatter sunlight?',
      answerKn: '',
      answerEn:
          'There is no atmosphere at such high altitudes, so no scattering of '
          'sunlight occurs toward the astronaut’s eyes; therefore, the sky appears dark.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] What happens to the image distance in the eye when we increase the distance of an object from the eye (Ex. Q9)?',
      hintKn: '',
      hintEn: 'Where must every sharp image fall inside the eye?',
      answerKn: '',
      answerEn:
          'The image distance inside the eye remains CONSTANT (distance from lens '
          'to retina). Instead, ciliary muscles adjust the focal length of the eye '
          'lens to keep the sharp image on the retina.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] A person needs a lens of power −5.5 D for correcting distant vision and +1.5 D for near vision. Find the focal length of each lens (Ex. Q5).',
      hintKn: '',
      hintEn: 'Apply f = 1 / P separately.',
      answerKn: '',
      answerEn:
          'Distant vision: f = 1 / (−5.5) ≈ −0.182 m (−18.2 cm, concave lens).\n'
          'Near vision: f = 1 / (+1.5) ≈ +0.667 m (+66.7 cm, convex lens).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] The far point of a myopic person is 80 cm in front of the eye. What is the nature and power of the lens required to correct this defect (Ex. Q6)?',
      hintKn: '',
      hintEn: 'Object at ∞ must appear at v = −80 cm (−0.8 m).',
      answerKn: '',
      answerEn:
          'Concave (diverging) lens with focal length f = −80 cm = −0.8 m. '
          'Power P = 1 / (−0.8) = −1.25 D.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Explain why the Sun appears visible about 2 minutes before actual sunrise and 2 minutes after actual sunset.',
      hintKn: '',
      hintEn: 'Refer to Fig. 10.10 atmospheric refraction.',
      answerKn: '',
      answerEn:
          'Air density increases near Earth’s surface, so sunlight from slightly '
          'below the horizon bends downward toward the observer as it enters the '
          'atmosphere, making the Sun appear above the horizon ~2 minutes early at '
          'sunrise and ~2 minutes late at sunset.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10c10_q1',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'The human eye can focus objects at different distances by adjusting the focal length of the eye lens. This is due to (Ex. Q1):',
      bigDisplay: '👁️',
      options: [
        'Presbyopia',
        'Accommodation',
        'Near-sightedness',
        'Far-sightedness',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Accommodation adjusts eye-lens curvature via ciliary muscles (Ex. Q1).',
    ),
    CurriculumQuestion(
      id: 'c10c10_q2',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'The human eye forms the image of an object at its (Ex. Q2):',
      bigDisplay: 'Fig. 10.1',
      options: ['Cornea', 'Iris', 'Pupil', 'Retina'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'The light-sensitive retina acts as the image screen of the eye (Ex. Q2).',
    ),
    CurriculumQuestion(
      id: 'c10c10_q3',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'The least distance of distinct vision for a young adult with normal vision is about (Ex. Q3):',
      bigDisplay: 'Near Point',
      options: ['25 m', '2.5 cm', '25 cm', '2.5 m'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Normal near point is 25 cm (Ex. Q3).',
    ),
    CurriculumQuestion(
      id: 'c10c10_q4',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'The change in focal length of an eye lens is caused by the action of the (Ex. Q4):',
      bigDisplay: 'Accommodation',
      options: ['Pupil', 'Retina', 'Ciliary muscles', 'Iris'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Ciliary muscles relax/contract to alter lens thickness (Ex. Q4).',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10c10_q5',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'When white light passes through a glass prism, which colour bends the MOST?',
      bigDisplay: 'VIBGYOR',
      options: ['Red', 'Yellow', 'Green', 'Violet'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Violet light bends the most; red light bends the least.',
    ),
    CurriculumQuestion(
      id: 'c10c10_q6',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'Which defect of vision is corrected using bi-focal lenses?',
      bigDisplay: 'Corrective Lenses',
      options: ['Myopia only', 'Hypermetropia only', 'Presbyopia', 'Cataract'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Presbyopia combines weak accommodation for near and far vision, corrected by bi-focal lenses.',
    ),
    CurriculumQuestion(
      id: 'c10c10_q7',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'Which phenomenon makes sunlight visible as beams inside a dusty room or misty forest?',
      bigDisplay: 'Sec. 10.6.1',
      options: ['Dispersion', 'Tyndall effect', 'Accommodation', 'Internal reflection'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Scattering of light by tiny suspended particles is the Tyndall effect.',
    ),
    CurriculumQuestion(
      id: 'c10c10_q8',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'Which phenomena inside water droplets produce a rainbow?',
      bigDisplay: 'Fig. 10.8',
      options: [
        'Reflection only',
        'Scattering and polarisation',
        'Dispersion, internal reflection, and refraction',
        'Accommodation and diffraction',
      ],
      answerIndex: 2,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Sunlight undergoes refraction + dispersion, internal reflection, and refraction exiting the raindrop.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10c10_q9',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'The far point of a myopic person is 80 cm in front of the eye. What power lens is needed to see distant objects clearly (Ex. Q6)?',
      bigDisplay: 'P = 1 / f',
      options: ['+1.25 D', '−1.25 D', '−0.80 D', '+0.80 D'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'f = −80 cm = −0.8 m ⇒ P = 1/(−0.8) = −1.25 D (concave lens).',
    ),
    CurriculumQuestion(
      id: 'c10c10_q10',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'A student needs −5.5 D for distant vision. What is the focal length of this lens (Ex. Q5)?',
      bigDisplay: 'f = 1 / (−5.5)',
      options: ['−18.2 cm', '+18.2 cm', '−55.0 cm', '−66.7 cm'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'f = 1/(−5.5) ≈ −0.1818 m ≈ −18.2 cm.',
    ),
    CurriculumQuestion(
      id: 'c10c10_q11',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'Why is the wavelength of red light significant for danger signals?',
      bigDisplay: 'Red vs. Blue',
      options: [
        'Red is ~1.8× shorter and scatters most',
        'Red is ~1.8× longer and scatters least in fog/smoke',
        'Red travels faster in vacuum than blue',
        'Red cannot be refracted by glass',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Red wavelength (~1.8× blue) scatters least, staying visible through fog and smoke.',
    ),
    CurriculumQuestion(
      id: 'c10c10_q12',
      lessonId: 'c10_en_sci_p2_2425_ch10',
      promptKn: '',
      promptEn: 'By roughly how many total minutes does atmospheric refraction lengthen the visible duration of daylight each day?',
      bigDisplay: 'Sunrise + Sunset',
      options: ['About 1 minute', 'About 2 minutes', 'About 4 minutes', 'About 10 minutes'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '2 minutes advance sunrise + 2 minutes delayed sunset = ~4 minutes total.',
    ),
  ],
);
