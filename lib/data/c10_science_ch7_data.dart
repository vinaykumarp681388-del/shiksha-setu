import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 7:
/// `How do Organisms Reproduce?` (`ktbs_c10_en_science_p2_2024_25`, `order: 3`,
/// DIKSHA `do_3146715755936235521201`, PDF/printed pp. 43–57, QR `1064CH08`).
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh7En = ChapterLearningContent(
  id: 'c10_en_sci_p2_2425_ch7',
  textbookId: 'ktbs_c10_en_science_p2_2024_25',
  chapterOrder: 3,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 7: How do Organisms Reproduce?',
  summaryKn: '',
  summaryEn:
      'Reproduction creates new individuals resembling their parents and keeps a '
      'species continuing across generations. In this chapter, you will study '
      'DNA copying and variation, asexual modes used by single organisms, '
      'sexual reproduction in flowering plants and humans, and reproductive health.',
  concepts: [
    ChapterConcept(
      emoji: '🧬',
      titleKn: '',
      titleEn: '1. DNA Copying & Importance of Variation (Sec. 7.1, pp. 43–44)',
      detailKn: '',
      detailEn:
          'DNA inside the nucleus carries the blueprint for body design and '
          'proteins. Reproduction creates a copy of DNA along with additional '
          'cellular apparatus so daughter cells can survive.\n\n'
          'No biochemical copying is 100% exact, producing subtle VARIATIONS.\n'
          '• Consistent DNA copying preserves body-design suitability for a niche.\n'
          '• Variations help some individuals survive sudden environmental shifts '
          '(e.g., heat-tolerant bacteria surviving warmed water), ensuring long-term '
          'survival of the species.',
    ),
    ChapterConcept(
      emoji: '🦠',
      titleKn: '',
      titleEn: '2. Asexual Reproduction Modes (Sec. 7.2, pp. 45–49)',
      detailKn: '',
      detailEn:
          'Single-parent reproduction without gamete fusion:\n'
          '• Fission: binary in Amoeba (any plane, Act. 7.3) & Leishmania (fixed '
          'orientation); multiple fission in Plasmodium (malaria parasite).\n'
          '• Fragmentation: Spirogyra breaks into pieces that grow into new '
          'filaments (Act. 7.4).\n'
          '• Regeneration: Hydra and Planaria regrow whole organisms from cut body '
          'parts using specialised cells (NOT the same as reproduction).\n'
          '• Budding: Yeast (Act. 7.1) and Hydra grow buds that detach as new individuals.\n'
          '• Vegetative propagation: roots, stems, or leaves grow into new plants '
          '(Bryophyllum leaf buds, potato eyes Act. 7.5, money-plant cuttings Act. '
          '7.6, layering, grafting, tissue culture). Produces genetically identical '
          'plants rapidly and works for seedless crops (banana, orange, rose).\n'
          '• Spore formation: Rhizopus bread mould (Act. 7.2) produces thick-walled '
          'spores in sporangia that resist harsh conditions until moisture returns.',
    ),
    ChapterConcept(
      emoji: '🔀',
      titleKn: '',
      titleEn: '3. Why Sexual Reproduction? (Sec. 7.3.1, pp. 49–50)',
      detailKn: '',
      detailEn:
          'Sexual reproduction combines DNA from TWO parents, creating far more '
          'variation than asexual copying.\n'
          'To prevent chromosome number from doubling every generation, gametes '
          '(germ-cells) undergo a special division called MEIOSIS that halves '
          'chromosome count. One motile male gamete fuses with a larger, '
          'food-storing female gamete to restore the full chromosome number in '
          'the zygote.',
    ),
    ChapterConcept(
      emoji: '🌸',
      titleKn: '',
      titleEn: '4. Sexual Reproduction in Flowering Plants (Sec. 7.3.2, pp. 50–51)',
      detailKn: '',
      detailEn:
          'Flower parts (Fig. 7.7):\n'
          '• Stamen (male): anther (produces pollen) + filament.\n'
          '• Pistil/Carpel (female): stigma (sticky top) + style + ovary (contains ovules).\n'
          '• Unisexual flowers (papaya, watermelon) have either stamen or pistil; '
          'bisexual flowers (hibiscus, mustard) have both.\n\n'
          'Process: Pollination (self or cross via wind/water/animals) → pollen '
          'tube grows down style to ovule (Fig. 7.8) → fertilisation forms zygote '
          '→ embryo inside seed (cotyledons, plumule → shoot, radicle → root, '
          'Act. 7.7). Ovary ripens into FRUIT; ovule becomes SEED.',
    ),
    ChapterConcept(
      emoji: '👶',
      titleKn: '',
      titleEn: '5. Human Reproductive Systems & Placenta (Sec. 7.3.3 a–c, pp. 52–55)',
      detailKn: '',
      detailEn:
          'Male system (Fig. 7.10): testes (in scrotum, cooler temp for sperm & '
          'testosterone) → vas deferens → urethra (joined by prostate & seminal '
          'vesicle fluids for nutrition/transport).\n'
          'Female system (Fig. 7.11): ovaries (eggs & oestrogen) → oviduct/fallopian '
          'tube (site of fertilisation) → uterus → cervix → vagina.\n\n'
          'If fertilised: embryo implants in thickened uterine lining and receives '
          'glucose/O₂ and removes wastes across the disc-like PLACENTA (with villi).\n'
          'If NOT fertilised: uterine lining breaks down and exits as blood and '
          'mucus over ~2–8 days (menstruation, monthly cycle).',
    ),
    ChapterConcept(
      emoji: '🏥',
      titleKn: '',
      titleEn: '6. Reproductive Health & Contraception (Sec. 7.3.3 d, pp. 55–56)',
      detailKn: '',
      detailEn:
          'Sexually transmitted diseases (STDs): bacterial (gonorrhoea, syphilis) '
          'and viral (warts, HIV-AIDS).\n\n'
          'Four main contraceptive categories:\n'
          '1. Mechanical barrier: condoms (also prevent STD transmission).\n'
          '2. Chemical/hormonal: oral pills (alter hormonal balance; can have side effects).\n'
          '3. Intrauterine devices: Loop or Copper-T (prevents pregnancy in uterus).\n'
          '4. Surgical methods: blocking vas deferens (males) or fallopian tubes '
          '(females) for safe, long-term prevention.\n'
          'Note: Prenatal sex determination is illegal in India to prevent female '
          'foeticide and maintain a healthy child sex ratio.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch7_v1',
      symbol: 'DNA Copy',
      sound: 'Variation',
      word: 'Blueprint + Small Errors',
      wordKn: '',
      wordEn: 'Blueprint + Small Errors',
      meaning: 'Helps species survive changing habitats',
      descriptionKn: '',
      descriptionEn: 'More variation arises in sexual reproduction',
      emoji: '🧬',
    ),
    LearningItem(
      id: 'c10_ch7_v2',
      symbol: 'Asexual',
      sound: '6 Modes',
      word: 'Fission · Frag · Regen · Bud · Veg · Spore',
      wordKn: '',
      wordEn: 'Fission · Frag · Regen · Bud · Veg · Spore',
      meaning: 'Single parent, rapid multiplication',
      descriptionKn: '',
      descriptionEn: 'Amoeba, Spirogyra, Planaria, Hydra, Bryophyllum, Rhizopus',
      emoji: '🦠',
    ),
    LearningItem(
      id: 'c10_ch7_v3',
      symbol: 'Flower',
      sound: 'Fig. 7.7',
      word: 'Ovary → Fruit · Ovule → Seed',
      wordKn: '',
      wordEn: 'Ovary → Fruit · Ovule → Seed',
      meaning: 'Plumule = shoot | Radicle = root',
      descriptionKn: '',
      descriptionEn: 'Stamen = male | Pistil = female',
      emoji: '🌺',
    ),
    LearningItem(
      id: 'c10_ch7_v4',
      symbol: 'Meiosis',
      sound: 'Half DNA',
      word: 'Gamete + Gamete → Zygote',
      wordKn: '',
      wordEn: 'Gamete + Gamete → Zygote',
      meaning: 'Keeps chromosome number constant',
      descriptionKn: '',
      descriptionEn: 'Occurs in specialised germ-cells',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_ch7_v5',
      symbol: 'Placenta',
      sound: 'Mother ↔ Embryo',
      word: 'Villi exchange O₂, glucose & waste',
      wordKn: '',
      wordEn: 'Villi exchange O₂, glucose & waste',
      meaning: 'Nourishes embryo inside uterus',
      descriptionKn: '',
      descriptionEn: 'Unfertilised egg triggers menstruation',
      emoji: '🤱',
    ),
    LearningItem(
      id: 'c10_ch7_v6',
      symbol: 'Safety',
      sound: 'Health',
      word: 'Barrier · Pills · Copper-T · Surgical',
      wordKn: '',
      wordEn: 'Barrier · Pills · Copper-T · Surgical',
      meaning: 'Only barrier (condoms) blocks STDs',
      descriptionKn: '',
      descriptionEn: 'Sex-selective abortion is strictly illegal',
      emoji: '🛡️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🍌',
      titleKn: '',
      titleEn: 'Example 1: Growing Seedless Crops Like Banana & Rose',
      bodyKn: '',
      bodyEn:
          'Plants that have lost the capacity to produce viable seeds (banana, '
          'orange, rose, jasmine) are multiplied reliably via vegetative '
          'propagation using stem cuttings, layering, or grafting.',
    ),
    ChapterExample(
      emoji: '🍞',
      titleKn: '',
      titleEn: 'Example 2: Bread Mould (Rhizopus) in Damp Weather',
      bodyKn: '',
      bodyEn:
          'Moist bread kept in a dark place grows hyphae topped with round '
          'sporangia (Activity 7.2). Protective spore walls let Rhizopus survive '
          'dryness until landing on another moist surface.',
    ),
    ChapterExample(
      emoji: '🌱',
      titleKn: '',
      titleEn: 'Example 3: Sprouting Bengal Gram (Chana) Seeds',
      bodyKn: '',
      bodyEn:
          'Soaked gram seeds wrapped in a wet cloth reveal two food-storing '
          'cotyledons, a tiny plumule (future shoot), and a radicle (future root) '
          'during germination (Activity 7.7).',
    ),
    ChapterExample(
      emoji: '🌡️',
      titleKn: '',
      titleEn: 'Example 4: Why Testes Sit Outside the Abdomen',
      bodyKn: '',
      bodyEn:
          'Sperm formation requires a slightly lower temperature than normal '
          'body temperature, which is why testes are located inside the scrotum '
          'outside the abdominal cavity.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] How does binary fission differ from multiple fission?',
      hintKn: '',
      hintEn: 'Compare Amoeba vs. Plasmodium.',
      answerKn: '',
      answerEn:
          'In binary fission (e.g., Amoeba, Leishmania), one parent cell divides '
          'into two daughter cells. In multiple fission (e.g., Plasmodium), a '
          'single cell divides into many daughter cells simultaneously.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] List the functions performed by the testis in human beings.',
      hintKn: '',
      hintEn: 'One function produces cells; the other produces a hormone.',
      answerKn: '',
      answerEn:
          '1. Produces male gametes (sperms). 2. Secretes the hormone testosterone, '
          'which regulates sperm production and puberty changes in boys.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why is variation beneficial to the species but not necessarily for the individual?',
      hintKn: '',
      hintEn: 'Think about a heat wave hitting a bacterial population.',
      answerKn: '',
      answerEn:
          'A single individual may not benefit immediately, but if the environment '
          'changes drastically (e.g., higher water temperature), a few variants '
          'survive and repopulate, protecting the whole species from extinction.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How does the embryo get nourishment inside the mother’s body?',
      hintKn: '',
      hintEn: 'Describe the disc-like tissue and villi.',
      answerKn: '',
      answerEn:
          'Through the placenta — a special disc-shaped tissue embedded in the '
          'uterine wall containing villi that transfer glucose and oxygen from '
          'mother’s blood to the embryo and carry wastes back.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How is pollination different from fertilisation?',
      hintKn: '',
      hintEn: 'Transfer of pollen vs. fusion of gametes.',
      answerKn: '',
      answerEn:
          'Pollination is the transfer of pollen grains from anther to stigma. '
          'Fertilisation is the fusion of male and female germ-cells inside the '
          'ovule to form a zygote.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Why does menstruation occur in human females?',
      hintKn: '',
      hintEn: 'What happens to the uterine lining when no egg is fertilised?',
      answerKn: '',
      answerEn:
          'Every month the uterus prepares a thick, blood-rich lining to receive '
          'a fertilised egg. If fertilisation does not occur, the lining is no '
          'longer needed and sheds slowly through the vagina as blood and mucus '
          'over roughly 2–8 days.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] What are the different methods of contraception, and which one also helps protect against STDs?',
      hintKn: '',
      hintEn: 'Review all 4 categories in Sec. 7.3.3(d).',
      answerKn: '',
      answerEn:
          '1. Mechanical barriers (condoms — also prevent STDs like HIV-AIDS, '
          'gonorrhoea, syphilis). 2. Hormonal/oral pills. 3. Intrauterine devices '
          '(Copper-T / loop). 4. Surgical blocking of vas deferens or oviducts.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Why is vegetative propagation practised for growing certain types of plants?',
      hintKn: '',
      hintEn: 'List advantages for seedless crops and consistency.',
      answerKn: '',
      answerEn:
          'It allows propagation of plants that cannot make viable seeds (banana, '
          'rose, orange), helps plants bear flowers and fruits earlier than '
          'seed-grown plants, and keeps offspring genetically identical to the parent.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10c7_q1',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Asexual reproduction takes place through budding in:',
      bigDisplay: 'Ex. Q1',
      options: ['Amoeba', 'Yeast', 'Plasmodium', 'Leishmania'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Yeast (and Hydra) reproduce asexually by budding (Ex. Q1).',
    ),
    CurriculumQuestion(
      id: 'c10c7_q2',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Which of the following is NOT a part of the female reproductive system in human beings?',
      bigDisplay: 'Ex. Q2',
      options: ['Ovary', 'Uterus', 'Vas deferens', 'Fallopian tube'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Vas deferens is a male sperm-conducting tube (Ex. Q2).',
    ),
    CurriculumQuestion(
      id: 'c10c7_q3',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'The anther contains:',
      bigDisplay: 'Ex. Q3',
      options: ['Sepals', 'Ovules', 'Pistil', 'Pollen grains'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'The anther of a stamen produces pollen grains (Ex. Q3).',
    ),
    CurriculumQuestion(
      id: 'c10c7_q4',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Which plant propagates vegetatively through buds along the notches of its leaves?',
      bigDisplay: 'Fig. 7.5',
      options: ['Mustard', 'Bryophyllum', 'Papaya', 'Watermelon'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Bryophyllum develops new plantlets from leaf-margin buds.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10c7_q5',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'After fertilisation in a flowering plant, the ovary and ovule develop into which structures respectively?',
      bigDisplay: 'Seed & Fruit',
      options: [
        'Seed and fruit',
        'Fruit and seed',
        'Flower and root',
        'Petal and sepal',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'The ovary ripens into the fruit; the ovule matures into the seed.',
    ),
    CurriculumQuestion(
      id: 'c10c7_q6',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Which organism reproduces by multiple fission?',
      bigDisplay: 'Fig. 7.2',
      options: ['Amoeba', 'Plasmodium', 'Spirogyra', 'Planaria'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Plasmodium (malaria parasite) splits into many daughter cells simultaneously.',
    ),
    CurriculumQuestion(
      id: 'c10c7_q7',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Which part of a germinating Bengal gram seed grows into the future shoot?',
      bigDisplay: 'Fig. 7.9',
      options: ['Radicle', 'Plumule', 'Cotyledon', 'Seed coat'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Plumule becomes the shoot; radicle becomes the root; cotyledons store food.',
    ),
    CurriculumQuestion(
      id: 'c10c7_q8',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Where does fertilisation normally take place in the human female reproductive system?',
      bigDisplay: 'Fig. 7.11',
      options: ['Uterus', 'Vagina', 'Oviduct (fallopian tube)', 'Cervix'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Sperm meets the egg in the oviduct (fallopian tube); the zygote then implants in the uterus.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10c7_q9',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Which cell division ensures that gametes contain half the chromosome number of body cells?',
      bigDisplay: 'DNA Balance',
      options: ['Binary fission', 'Meiosis', 'Fragmentation', 'Budding'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Meiosis halves chromosome count so fusion restores the original number in the zygote.',
    ),
    CurriculumQuestion(
      id: 'c10c7_q10',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Which statement about Copper-T is TRUE?',
      bigDisplay: 'Contraception',
      options: [
        'It protects against HIV-AIDS and syphilis',
        'It is placed in the uterus to prevent pregnancy',
        'It blocks sperm in the vas deferens',
        'It is a surgical sterilisation procedure',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Copper-T is an intrauterine device preventing pregnancy, not an STD barrier.',
    ),
    CurriculumQuestion(
      id: 'c10c7_q11',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'What role does the fluid secreted by the prostate gland and seminal vesicles play?',
      bigDisplay: 'Male System',
      options: [
        'Lowers scrotal temperature',
        'Produces testosterone',
        'Nourishes sperms and eases transport',
        'Reabsorbs unfertilised eggs',
      ],
      answerIndex: 2,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Their secretions create a fluid medium supplying nutrition and smooth transport for sperms.',
    ),
    CurriculumQuestion(
      id: 'c10c7_q12',
      lessonId: 'c10_en_sci_p2_2425_ch7',
      promptKn: '',
      promptEn: 'Which pair lists ONLY unisexual flowers?',
      bigDisplay: 'Sec. 7.3.2',
      options: [
        'Hibiscus and mustard',
        'Papaya and watermelon',
        'Hibiscus and papaya',
        'Mustard and watermelon',
      ],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Papaya and watermelon are unisexual; hibiscus and mustard are bisexual.',
    ),
  ],
);
