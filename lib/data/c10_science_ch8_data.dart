import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 8:
/// `Heredity` (`ktbs_c10_en_science_p2_2024_25`, `order: 4`,
/// DIKSHA `do_3146715784257536001628`, QR `1064CH09`).
/// Note: PDF p. 1 prints `128` (anomaly); p. 3 has blank page oval; pp. 5–6 print `62–63`.
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh8En = ChapterLearningContent(
  id: 'c10_en_sci_p2_2425_ch8',
  textbookId: 'ktbs_c10_en_science_p2_2024_25',
  chapterOrder: 4,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 8: Heredity',
  summaryKn: '',
  summaryEn:
      'Heredity explains how traits pass from parents to offspring while small '
      'variations accumulate across generations. In this chapter, you will study '
      'inherited traits, Mendel’s pea-plant experiments (monohybrid and dihybrid '
      'crosses), how genes express traits, and sex determination.',
  concepts: [
    ChapterConcept(
      emoji: '🌱',
      titleKn: '',
      titleEn: '1. Accumulation of Variation & Inherited Traits (Sec. 8.1–8.2.1, pp. 58–59)',
      detailKn: '',
      detailEn:
          '• Asexual reproduction creates minor variations from DNA-copying errors '
          '(Fig. 8.1).\n'
          '• Sexual reproduction maximises diversity because two parents contribute '
          'traits in new combinations.\n'
          '• Inherited traits: passed through germ-cell DNA (e.g., free vs. attached '
          'earlobes surveyed in Activity 8.1, Fig. 8.2).\n'
          '• Survival advantage: variations help some individuals endure environmental '
          'change; a trait found in 60% of an asexually reproducing population likely '
          'arose earlier than one found in only 10%.',
    ),
    ChapterConcept(
      emoji: '🫛',
      titleKn: '',
      titleEn: '2. Mendel’s Monohybrid Cross (Sec. 8.2.2, pp. 59–61)',
      detailKn: '',
      detailEn:
          'Gregor Mendel studied contrasting garden-pea traits (tall/short, round/'
          'wrinkled, yellow/green).\n'
          '• Parental cross: pure tall (TT) × pure short (tt).\n'
          '• F₁ generation: ALL tall (Tt) — NO medium-height plants! Tallness is '
          'DOMINANT; shortness is RECESSIVE.\n'
          '• Selfing F₁ (Tt × Tt) → F₂ generation: 3/4 tall (TT, Tt, Tt) and 1/4 '
          'short (tt) → phenotypic ratio 3 : 1 (genotypic ratio 1 : 2 : 1).\n\n'
          'Key rule: A single copy of a dominant allele (T) suffices to express '
          'tallness; a recessive trait (t) appears only when BOTH copies are recessive (tt).',
    ),
    ChapterConcept(
      emoji: '🧮',
      titleKn: '',
      titleEn: '3. Dihybrid Cross & Independent Inheritance (Sec. 8.2.2, pp. 61–62)',
      detailKn: '',
      detailEn:
          'Mendel crossed TWO traits simultaneously (Fig. 8.5):\n'
          '• Parents: Round Green (RRyy) × Wrinkled Yellow (rrYY).\n'
          '• F₁ generation: ALL Round Yellow (RrYy).\n'
          '• Selfing F₁ → F₂ generation (556 seeds observed):\n'
          '  – 315 Round Yellow  (9)\n'
          '  – 108 Round Green   (3)\n'
          '  – 101 Wrinkled Yellow (3)\n'
          '  –  32 Wrinkled Green (1)\n'
          'Phenotypic ratio = 9 : 3 : 3 : 1.\n\n'
          'Conclusion: Traits are inherited INDEPENDENTLY of each other, creating '
          'new combinations (like Round Yellow and Wrinkled Green) absent in parents.',
    ),
    ChapterConcept(
      emoji: '🧪',
      titleKn: '',
      titleEn: '4. How Do Traits Get Expressed? (Sec. 8.2.3, p. 62)',
      detailKn: '',
      detailEn:
          'Cellular DNA is the information source for making PROTEINS. A section '
          'of DNA coding for one protein is called a GENE.\n\n'
          'Example — pea plant height:\n'
          '• Gene codes for an enzyme that synthesizes plant growth hormone.\n'
          '• Efficient enzyme → plenty of hormone → TALL plant.\n'
          '• Altered gene → less efficient enzyme → less hormone → SHORT plant.\n\n'
          'Each parent contributes an equal set of chromosomes (one gene copy per '
          'trait) to every offspring via gametes.',
    ),
    ChapterConcept(
      emoji: '⚧️',
      titleKn: '',
      titleEn: '5. Sex Determination (Sec. 8.2.4, pp. 62–63)',
      detailKn: '',
      detailEn:
          '• Environmental sex determination: in some reptiles, temperature of '
          'fertilised eggs determines sex; snails can change sex during life.\n'
          '• Genetic sex determination in humans (Fig. 8.6): humans have 23 pairs '
          'of chromosomes (22 pairs autosomes + 1 pair sex chromosomes).\n'
          '  – Females have XX (all eggs carry one X).\n'
          '  – Males have XY (half of sperms carry X, half carry Y).\n\n'
          'Result: Every child inherits an X from the mother. If the father’s '
          'sperm contributes X → XX (girl); if Y → XY (boy). Thus the FATHER’S '
          'chromosome determines the biological sex (50% chance each).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch8_v1',
      symbol: '3 : 1',
      sound: 'Monohybrid F₂',
      word: 'TT, Tt, Tt (tall) · tt (short)',
      wordKn: '',
      wordEn: 'TT, Tt, Tt (tall) · tt (short)',
      meaning: 'All F₁ tall; hidden short reappears in F₂',
      descriptionKn: '',
      descriptionEn: 'Genotypic ratio is 1 TT : 2 Tt : 1 tt',
      emoji: '🫛',
    ),
    LearningItem(
      id: 'c10_ch8_v2',
      symbol: '9:3:3:1',
      sound: 'Dihybrid F₂',
      word: '556 seeds: 315 · 108 · 101 · 32',
      wordKn: '',
      wordEn: '556 seeds: 315 · 108 · 101 · 32',
      meaning: 'Proves independent inheritance',
      descriptionKn: '',
      descriptionEn: 'Creates new trait combos in F₂',
      emoji: '🧮',
    ),
    LearningItem(
      id: 'c10_ch8_v3',
      symbol: 'Gene',
      sound: 'DNA → Protein',
      word: 'Enzyme → Hormone → Trait',
      wordKn: '',
      wordEn: 'Enzyme → Hormone → Trait',
      meaning: 'Controls observable characteristics',
      descriptionKn: '',
      descriptionEn: 'One gene copy inherited from each parent',
      emoji: '🧬',
    ),
    LearningItem(
      id: 'c10_ch8_v4',
      symbol: 'XX / XY',
      sound: 'Sex Chromosomes',
      word: 'Mother: X | Father: X or Y',
      wordKn: '',
      wordEn: 'Mother: X | Father: X or Y',
      meaning: 'XX = girl (50%) · XY = boy (50%)',
      descriptionKn: '',
      descriptionEn: '22 pairs autosomes + 1 pair sex chromosomes',
      emoji: '👶',
    ),
    LearningItem(
      id: 'c10_ch8_v5',
      symbol: 'Variation',
      sound: 'Diversity',
      word: 'Free vs. Attached Earlobes',
      wordKn: '',
      wordEn: 'Free vs. Attached Earlobes',
      meaning: 'Inherited trait (Activity 8.1)',
      descriptionKn: '',
      descriptionEn: 'Sexual reproduction boosts variation',
      emoji: '👂',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '👂',
      titleKn: '',
      titleEn: 'Example 1: Free vs. Attached Earlobes (Activity 8.1)',
      bodyKn: '',
      bodyEn:
          'Surveying classmates and their parents shows that earlobe shape is '
          'inherited in predictable patterns, illustrating how human traits come '
          'in two contrasting variants.',
    ),
    ChapterExample(
      emoji: '🐢',
      titleKn: '',
      titleEn: 'Example 2: Temperature-Dependent Sex in Reptiles',
      bodyKn: '',
      bodyEn:
          'Unlike humans who rely on XX/XY chromosomes, certain reptiles determine '
          'whether offspring develop as male or female based on the temperature '
          'at which fertilised eggs are incubated.',
    ),
    ChapterExample(
      emoji: '🌼',
      titleKn: '',
      titleEn: 'Example 3: Mendel’s Garden Pea Flower Cross (Ex. Q1)',
      bodyKn: '',
      bodyEn:
          'Crossing tall plants bearing violet flowers with short plants bearing '
          'white flowers gave all violet-flowered F₁ progeny, yet half were short — '
          'proving the tall parent was heterozygous (TtWW)!',
    ),
    ChapterExample(
      emoji: '⚖️',
      titleKn: '',
      titleEn: 'Example 4: Equal Genetic Contribution From Both Parents',
      bodyKn: '',
      bodyEn:
          'Both mother and father contribute exactly 23 chromosomes (one copy of '
          'every gene) to the zygote, ensuring equal genetic inheritance.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] If trait A exists in 10% of an asexually reproducing species and trait B exists in 60%, which trait is likely to have arisen earlier?',
      hintKn: '',
      hintEn: 'Older traits have had more generations to spread.',
      answerKn: '',
      answerEn:
          'Trait B (60%) likely arose earlier because it has spread across more '
          'generations than trait A (10%).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] How is the sex of a child determined in human beings?',
      hintKn: '',
      hintEn: 'Compare mother’s XX with father’s XY gametes.',
      answerKn: '',
      answerEn:
          'Every egg carries an X chromosome. Sperms carry either X or Y. '
          'An X-bearing sperm produces a girl (XX); a Y-bearing sperm produces '
          'a boy (XY). Thus, sex depends on which chromosome the father contributes.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How do Mendel’s experiments show that traits may be dominant or recessive?',
      hintKn: '',
      hintEn: 'Trace TT × tt into F₁ and F₂ generations.',
      answerKn: '',
      answerEn:
          'Crossing pure tall (TT) and pure short (tt) yielded all tall F₁ (Tt) '
          'plants, hiding shortness. Selfing F₁ brought short (tt) plants back in '
          'F₂ (3 tall : 1 short), showing tallness is dominant and shortness is recessive.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How do Mendel’s experiments show that traits are inherited independently?',
      hintKn: '',
      hintEn: 'Refer to the dihybrid cross ratio in F₂.',
      answerKn: '',
      answerEn:
          'Crossing round-green (RRyy) with wrinkled-yellow (rrYY) peas produced '
          'F₂ progeny in a 9 : 3 : 3 : 1 ratio, including brand-new combinations '
          '(round-yellow and wrinkled-green). This shows seed shape and colour '
          'are inherited independently.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A man with blood group A marries a woman with blood group O and their daughter has blood group O. Is this enough to tell which trait is dominant?',
      hintKn: '',
      hintEn: 'Check whether A could be AO or whether O could be recessive.',
      answerKn: '',
      answerEn:
          'No! Either blood group A is dominant (father AO, mother OO → child OO) '
          'OR blood group O is dominant (father AA/AO, mother OO → child OO). More '
          'family data is needed to be certain.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] How is equal genetic contribution of male and female parents ensured in the progeny?',
      hintKn: '',
      hintEn: 'Think about meiosis and chromosome pairs.',
      answerKn: '',
      answerEn:
          'During gamete formation (meiosis), chromosome number halves so each '
          'sperm and egg carries one complete set (23 chromosomes). Fertilisation '
          'combines both sets to restore 46 chromosomes (23 pairs), giving equal '
          'DNA contribution from each parent.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Explain how a gene actually controls a trait like plant height.',
      hintKn: '',
      hintEn: 'Trace DNA → enzyme → plant hormone → height.',
      answerKn: '',
      answerEn:
          'A gene codes for a specific enzyme that triggers growth-hormone '
          'production. A normal efficient enzyme produces plenty of hormone for '
          'tallness; a mutated gene makes a less efficient enzyme, less hormone, '
          'and a shorter plant.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Outline a project or cross to show whether light-coloured eyes are dominant or recessive.',
      hintKn: '',
      hintEn: 'Look at parents with the same trait having a child with the opposite trait.',
      answerKn: '',
      answerEn:
          'If two parents with dark eyes have a child with light eyes, light eyes '
          'are recessive (hidden in heterozygous parents). Conversely, if two '
          'light-eyed parents ever have a dark-eyed child, dark eyes would be recessive.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10c8_q1',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'How many pairs of chromosomes do normal human body cells contain?',
      bigDisplay: 'Sec. 8.2.4',
      options: ['22 pairs', '23 pairs', '46 pairs', '1 pair'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Humans have 23 pairs (22 pairs of autosomes + 1 pair of sex chromosomes).',
    ),
    CurriculumQuestion(
      id: 'c10c8_q2',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'Which sex-chromosome pair produces a human female?',
      bigDisplay: 'Fig. 8.6',
      options: ['XY', 'XX', 'YY', 'XO'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'XX develops as female; XY develops as male.',
    ),
    CurriculumQuestion(
      id: 'c10c8_q3',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'In Mendel’s monohybrid cross between pure tall (TT) and pure short (tt) peas, the F₁ generation was:',
      bigDisplay: 'TT × tt',
      options: [
        'All short',
        'All medium height',
        'All tall',
        'Half tall, half short',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Tallness is dominant, so every Tt plant in F₁ is tall.',
    ),
    CurriculumQuestion(
      id: 'c10c8_q4',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'A section of DNA providing information for one protein is called a:',
      bigDisplay: 'Sec. 8.2.3',
      options: ['Gamete', 'Gene', 'Zygote', 'Neuron'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'A gene is the functional segment of DNA coding for a protein.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10c8_q5',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'What is the phenotypic ratio in the F₂ generation of a dihybrid cross?',
      bigDisplay: 'Fig. 8.5',
      options: ['3 : 1', '1 : 2 : 1', '9 : 3 : 3 : 1', '1 : 1 : 1 : 1'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Out of 556 seeds, Mendel recorded 315 : 108 : 101 : 32 ≈ 9 : 3 : 3 : 1.',
    ),
    CurriculumQuestion(
      id: 'c10c8_q6',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'In humans, what is the probability of a newborn child inheriting a Y chromosome from the father?',
      bigDisplay: 'XX × XY',
      options: ['0%', '25%', '50%', '100%'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Half of a father’s sperms carry X and half carry Y (50% probability each).',
    ),
    CurriculumQuestion(
      id: 'c10c8_q7',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'Which statement explains why some reptiles do not rely on sex chromosomes?',
      bigDisplay: 'Sec. 8.2.4',
      options: [
        'Temperature of fertilised eggs decides sex',
        'Food supply decides sex',
        'All reptiles reproduce asexually',
        'Altitude decides sex',
      ],
      answerIndex: 0,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Some reptiles use environmental incubation temperature to determine sex.',
    ),
    CurriculumQuestion(
      id: 'c10c8_q8',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'When F₁ tall pea plants (Tt) self-pollinate, what fraction of F₂ plants are genetically homozygous recessive (tt)?',
      bigDisplay: 'Tt × Tt',
      options: ['1/4', '1/2', '3/4', '0'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Tt × Tt produces 1 TT : 2 Tt : 1 tt → 1/4 short (tt).',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10c8_q9',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'A Mendelian experiment bred tall pea plants bearing violet flowers with short plants bearing white flowers. All progeny had violet flowers, but almost half were short. The tall parent’s genetic makeup was (Ex. Q1):',
      bigDisplay: 'Ex. Q1',
      options: ['TTWW', 'TTww', 'TtWW', 'TtWw'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'All violet ⇒ parent is WW (no w passed); half short ⇒ parent is Tt (passes T or t equally) → TtWW (Ex. Q1).',
    ),
    CurriculumQuestion(
      id: 'c10c8_q10',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'In Mendel’s dihybrid cross (556 F₂ seeds), which phenotype had the smallest count (32 seeds)?',
      bigDisplay: 'F₂ = 556',
      options: [
        'Round yellow',
        'Round green',
        'Wrinkled yellow',
        'Wrinkled green',
      ],
      answerIndex: 3,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Double-recessive wrinkled green (rryy) appears in only 1/16 (~32/556) seeds.',
    ),
    CurriculumQuestion(
      id: 'c10c8_q11',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'Why did Mendel’s tall/short monohybrid cross produce NO medium-height plants in F₁?',
      bigDisplay: 'Dominance Rule',
      options: [
        'Tallness and shortness blended evenly',
        'A single T copy produces enough hormone for full tallness',
        'Short genes were destroyed during fertilisation',
        'Only mother’s genes passed to F₁',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'One functional copy of the tall gene yields enough growth enzyme/hormone for tallness.',
    ),
    CurriculumQuestion(
      id: 'c10c8_q12',
      lessonId: 'c10_en_sci_p2_2425_ch8',
      promptKn: '',
      promptEn: 'Which combination shows the correct genotypic ratio for a monohybrid F₂ cross (Tt × Tt)?',
      bigDisplay: 'Genotypes',
      options: [
        '3 TT : 1 tt',
        '1 TT : 2 Tt : 1 tt',
        '9 TT : 3 Tt : 3 tt : 1 t',
        '1 TT : 1 tt',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Phenotypic ratio is 3:1, while genotypic ratio is 1 TT : 2 Tt : 1 tt.',
    ),
  ],
);
