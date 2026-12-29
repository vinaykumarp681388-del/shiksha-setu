import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 13:
/// `Our Environment` (`ktbs_c10_en_science_p2_2024_25`, `order: 7`,
/// DIKSHA `do_3146715970116976641346`, QR `1064CH15`).
/// Note: PDF p. 1 prints `208` (anomaly); PDF pp. 2–10 print `102–110`.
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh13En = ChapterLearningContent(
  id: 'c10_en_sci_p2_2425_ch13',
  textbookId: 'ktbs_c10_en_science_p2_2024_25',
  chapterOrder: 7,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 13: Our Environment',
  summaryKn: '',
  summaryEn:
      'Every organism interacts closely with living and non-living surroundings. '
      'In this chapter, you will study ecosystem components, food chains and webs, '
      'the 10% energy-transfer rule, biological magnification, ozone layer '
      'depletion, and managing biodegradable and non-biodegradable wastes.',
  concepts: [
    ChapterConcept(
      emoji: '🌍',
      titleKn: '',
      titleEn: '1. Ecosystems & Their Components (Sec. 13.1, pp. 101–102)',
      detailKn: '',
      detailEn:
          'An ecosystem consists of interacting:\n'
          '• Biotic components: all living organisms.\n'
          '• Abiotic components: temperature, rainfall, wind, soil, and minerals.\n'
          '• Natural ecosystems: forests, ponds, lakes.\n'
          '• Artificial (human-made) ecosystems: gardens, crop-fields, aquariums '
          '(Act. 13.1 — aquariums need periodic cleaning because natural decomposer '
          'cycles are limited).\n\n'
          'Functional roles:\n'
          '• Producers (autotrophs): green plants & certain bacteria make food.\n'
          '• Consumers (heterotrophs): herbivores, carnivores, omnivores, parasites.\n'
          '• Decomposers (bacteria, fungi): break down dead remains & wastes into '
          'simple inorganic substances, replenishing soil naturally.',
    ),
    ChapterConcept(
      emoji: '🌿',
      titleKn: '',
      titleEn: '2. Food Chains, Trophic Levels & 10% Rule (Sec. 13.1.1, pp. 102–104)',
      detailKn: '',
      detailEn:
          'A food chain links organisms feeding on one another (Fig. 13.1–13.2):\n'
          '• 1st trophic level: Producers (autotrophs)\n'
          '• 2nd trophic level: Primary consumers (herbivores)\n'
          '• 3rd trophic level: Secondary consumers (small carnivores)\n'
          '• 4th trophic level: Tertiary consumers (larger carnivores)\n\n'
          'Energy flow (Fig. 13.4 — UNIDIRECTIONAL, never flows back!):\n'
          '• Green plants capture only ~1% of sunlight falling on leaves.\n'
          '• Only ~10% of organic energy transfers to the next trophic level '
          '(the rest is lost as heat, digestion, movement, and growth).\n'
          '• Therefore food chains usually have only 3 or 4 steps.\n'
          '• Interconnected food chains form a FOOD WEB (Fig. 13.3).',
    ),
    ChapterConcept(
      emoji: '⚠️',
      titleKn: '',
      titleEn: '3. Biological Magnification (Sec. 13.1.1, p. 105)',
      detailKn: '',
      detailEn:
          'Non-degradable chemicals (such as pesticides washed into soil and water) '
          'enter plants and aquatic organisms and CANNOT be broken down or excreted '
          'by living bodies.\n\n'
          'At each successive trophic level in a food chain, their concentration '
          'accumulates progressively higher — called BIOLOGICAL MAGNIFICATION. '
          'Because human beings occupy the top level in many food chains, maximum '
          'chemical concentration accumulates in human bodies (Act. 13.3).',
    ),
    ChapterConcept(
      emoji: '🛡️',
      titleKn: '',
      titleEn: '4. Ozone Layer & Its Depletion (Sec. 13.2.1, pp. 105–106)',
      detailKn: '',
      detailEn:
          'At ground level ozone (O₃) is a deadly poison, but high in the upper '
          'atmosphere it shields Earth from harmful ultraviolet (UV) radiation that '
          'causes skin cancer.\n\n'
          'Formation of ozone:\n'
          '• O₂ —(UV)→ O + O\n'
          '• O + O₂ → O₃ (Ozone)\n\n'
          'Depletion (Act. 13.4): Sharp decline since the 1980s was linked to '
          'chlorofluorocarbons (CFCs) used in refrigerants and fire extinguishers. '
          'In 1987, UNEP forged a global agreement to freeze CFC production at 1986 '
          'levels; CFC-free refrigerators are now mandatory.',
    ),
    ChapterConcept(
      emoji: '♻️',
      titleKn: '',
      titleEn: '5. Managing Garbage & Waste Types (Sec. 13.2.2, pp. 106–109)',
      detailKn: '',
      detailEn:
          'Activity 13.5 (buried waste test):\n'
          '• Biodegradable wastes: broken down naturally by enzymes of bacteria/'
          'saprophytes (kitchen scraps, paper, cotton, leaves).\n'
          '• Non-biodegradable wastes: NOT broken down by enzymes; persist for a '
          'very long time and harm soil/water (plastics, glass, metal cans, e-waste).\n\n'
          'Enzymes are specific — one enzyme cannot digest every man-made material.\n'
          'Note on cups (p. 108): disposable plastic cups pollute long-term; clay '
          'kulhads stripped fertile topsoil; disposable paper cups biodegrade faster '
          'when properly segregated. Segregating wet/dry waste at source and '
          'recycling help reduce landfill burden (Act. 13.7–13.9).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch13_v1',
      symbol: 'Biotic + Abiotic',
      sound: 'Ecosystem',
      word: 'Producers · Consumers · Decomposers',
      wordKn: '',
      wordEn: 'Producers · Consumers · Decomposers',
      meaning: 'Natural (forest) vs. human-made (aquarium)',
      descriptionKn: '',
      descriptionEn: 'Decomposers recycle nutrients back to soil',
      emoji: '🌍',
    ),
    LearningItem(
      id: 'c10_ch13_v2',
      symbol: '10% Rule',
      sound: 'Energy Flow',
      word: 'Plants ~1% Sun · 10% per step',
      wordKn: '',
      wordEn: 'Plants ~1% Sun · 10% per step',
      meaning: 'Unidirectional (never reverses)',
      descriptionKn: '',
      descriptionEn: 'Limits food chains to 3–4 trophic levels',
      emoji: '🔺',
    ),
    LearningItem(
      id: 'c10_ch13_v3',
      symbol: 'Biomag',
      sound: 'Pesticides',
      word: 'Highest at Top Trophic Level',
      wordKn: '',
      wordEn: 'Highest at Top Trophic Level',
      meaning: 'Non-degradable toxins concentrate upward',
      descriptionKn: '',
      descriptionEn: 'Humans receive maximum accumulated dose',
      emoji: '⚠️',
    ),
    LearningItem(
      id: 'c10_ch13_v4',
      symbol: 'O₃ Shield',
      sound: 'Ozone Layer',
      word: 'O₂ → O + O ; O + O₂ → O₃',
      wordKn: '',
      wordEn: 'O₂ → O + O ; O + O₂ → O₃',
      meaning: 'Blocks skin-cancer-causing UV rays',
      descriptionKn: '',
      descriptionEn: 'UNEP 1987 froze CFC production',
      emoji: '🛡️',
    ),
    LearningItem(
      id: 'c10_ch13_v5',
      symbol: 'Waste',
      sound: 'Segregation',
      word: 'Biodegradable vs. Non-biodegradable',
      wordKn: '',
      wordEn: 'Biodegradable vs. Non-biodegradable',
      meaning: 'Enzymes are material-specific',
      descriptionKn: '',
      descriptionEn: 'Plastics persist; paper/kitchen scraps decay',
      emoji: '♻️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🐟',
      titleKn: '',
      titleEn: 'Example 1: Aquarium as an Artificial Ecosystem (Act. 13.1)',
      bodyKn: '',
      bodyEn:
          'Unlike a natural pond, an aquarium lacks a full community of soil '
          'decomposers and vast water volume, so people must supply oxygen pumps '
          'and clean accumulated waste periodically.',
    ),
    ChapterExample(
      emoji: '🦅',
      titleKn: '',
      titleEn: 'Example 2: Pesticide Build-up in Humans',
      bodyKn: '',
      bodyEn:
          'Trace pesticides washed into wheat, rice, and ponds concentrate step by '
          'step from plankton → small fish → large fish → humans, illustrating '
          'biological magnification at the top of the food chain.',
    ),
    ChapterExample(
      emoji: '❄️',
      titleKn: '',
      titleEn: 'Example 3: Switch to CFC-Free Refrigerators',
      bodyKn: '',
      bodyEn:
          'After the 1987 UNEP agreement froze CFC production at 1986 levels, '
          'manufacturers worldwide switched to ozone-safe refrigerants to help '
          'protect Earth’s upper-atmosphere UV shield.',
    ),
    ChapterExample(
      emoji: '☕',
      titleKn: '',
      titleEn: 'Example 4: Train Tea Cups — Plastic vs. Kulhad vs. Paper',
      bodyKn: '',
      bodyEn:
          'Plastic cups clog drains indefinitely; mass-making clay kulhads harms '
          'fertile agricultural topsoil. Segregated paper cups offer a lower-'
          'impact disposable alternative (reusable steel cups are best!).',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What are trophic levels? Give an example of a 4-step food chain and name its levels.',
      hintKn: '',
      hintEn: 'Start with a green plant (producer).',
      answerKn: '',
      answerEn:
          'Each step in a food chain where energy transfers is a trophic level. '
          'Example: Grass (1st, producer) → Grasshopper (2nd, primary consumer) '
          '→ Frog (3rd, secondary consumer) → Snake (4th, tertiary consumer).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What is the role of decomposers in an ecosystem?',
      hintKn: '',
      hintEn: 'Think about waste removal and soil fertility.',
      answerKn: '',
      answerEn:
          'Decomposers (bacteria and fungi) break down dead plants, animals, and '
          'wastes into simple inorganic nutrients that return to the soil and '
          'keep Earth clean and fertile.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why is some waste biodegradable while other waste is non-biodegradable?',
      hintKn: '',
      hintEn: 'Think about specificity of biological enzymes.',
      answerKn: '',
      answerEn:
          'Enzymes are specific in their action — bacteria and fungi possess '
          'enzymes to break down natural organic substances (paper, food scraps), '
          'but lack enzymes to break down many synthetic plastics and chemicals.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] What is ozone and how does it affect any ecosystem? Write the equations for its formation.',
      hintKn: '',
      hintEn: 'Include UV splitting of O₂.',
      answerKn: '',
      answerEn:
          'Ozone (O₃) is a molecule of three oxygen atoms. High in the atmosphere '
          'it shields ecosystems by absorbing harmful UV radiation (preventing skin '
          'cancer). Formation:\nO₂ —(UV)→ O + O\nO + O₂ → O₃',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] If we kill all organisms in one trophic level, what will happen to the ecosystem (Ex. Q4)?',
      hintKn: '',
      hintEn: 'Check effects on the level above AND the level below.',
      answerKn: '',
      answerEn:
          'Food supply vanishes for the trophic level above (causing starvation/decline), '
          'while the level below multiplies unchecked without predators — upsetting '
          'ecological balance severely.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] What is biological magnification? Will its levels differ at different levels of an ecosystem (Ex. Q6)?',
      hintKn: '',
      hintEn: 'Highest concentration always occurs at the top.',
      answerKn: '',
      answerEn:
          'Biological magnification is the progressive increase in concentration of '
          'non-degradable toxic chemicals (like pesticides) at each successive '
          'trophic level. Yes — lower levels have small traces, while top '
          'carnivores and humans accumulate the maximum level.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] In a food chain Grass → Deer → Lion, if grass captures 10,000 J of chemical energy, how much reaches the lion according to the 10% rule?',
      hintKn: '',
      hintEn: 'Take 10% at each transfer step.',
      answerKn: '',
      answerEn:
          'Grass (10,000 J) → Deer (10% = 1,000 J) → Lion (10% = 100 J).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Give two practical steps to reduce the problem of waste disposal at home and school.',
      hintKn: '',
      hintEn: 'Include segregation and reusable alternatives.',
      answerKn: '',
      answerEn:
          '1. Segregate biodegradable (wet/kitchen) waste for composting and '
          'non-biodegradable (dry/plastic/paper) waste for recycling.\n'
          '2. Avoid single-use plastics by carrying reusable cloth bags and steel '
          'bottles/cups.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10c13_q1',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Which of the following groups contain ONLY biodegradable items (Ex. Q1)?',
      bigDisplay: 'Waste Types',
      options: [
        'Grass, flowers, and leather',
        'Grass, wood, and plastic',
        'Fruit-peels, cake, and lime-juice',
        'Both A and C',
      ],
      answerIndex: 3,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Plastic is non-biodegradable; grass, flowers, leather, fruit-peels, cake, and lime-juice are biodegradable.',
    ),
    CurriculumQuestion(
      id: 'c10c13_q2',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Which of the following constitute a valid food chain (Ex. Q2)?',
      bigDisplay: 'Ex. Q2',
      options: [
        'Grass, wheat, and mango',
        'Grass, goat, and human',
        'Goat, cow, and elephant',
        'Grass, fish, and goat',
      ],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Grass (producer) → Goat (herbivore) → Human (carnivore/omnivore).',
    ),
    CurriculumQuestion(
      id: 'c10c13_q3',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Which of the following are environment-friendly practices (Ex. Q3)?',
      bigDisplay: 'Ex. Q3',
      options: [
        'Carrying cloth bags while shopping',
        'Switching off unnecessary lights and fans',
        'Walking to school instead of a vehicle',
        'All of the above',
      ],
      answerIndex: 3,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'All three practices cut plastic waste and conserve energy (Ex. Q3).',
    ),
    CurriculumQuestion(
      id: 'c10c13_q4',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Which gas layer in the upper atmosphere shields Earth from harmful UV radiation?',
      bigDisplay: 'Sec. 13.2.1',
      options: ['Carbon dioxide', 'Ozone (O₃)', 'Nitrogen', 'Methane'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Stratospheric ozone (O₃) absorbs damaging UV rays.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10c13_q5',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'About what percentage of sunlight falling on green plant leaves is captured as food energy?',
      bigDisplay: 'Sec. 13.1.1',
      options: ['~1%', '~10%', '~50%', '~90%'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Terrestrial green plants capture ~1% of incoming sunlight energy; ~10% passes between trophic levels.',
    ),
    CurriculumQuestion(
      id: 'c10c13_q6',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Which group of chemicals was primarily linked to the sharp depletion of the ozone layer since the 1980s?',
      bigDisplay: 'UNEP 1987',
      options: [
        'Chlorofluorocarbons (CFCs)',
        'Sodium salts',
        'Oxygen molecules',
        'Organic compost',
      ],
      answerIndex: 0,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'CFCs from refrigerants and fire extinguishers drove ozone depletion.',
    ),
    CurriculumQuestion(
      id: 'c10c13_q7',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'How does energy flow through the trophic levels of a food chain?',
      bigDisplay: 'Fig. 13.4',
      options: [
        'Cyclically back to the Sun',
        'Unidirectionally (one way only)',
        'Bidirectionally between carnivores and plants',
        'Randomly with zero loss',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Energy moves strictly one way from Sun → producers → consumers and cannot revert.',
    ),
    CurriculumQuestion(
      id: 'c10c13_q8',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Which of the following is an artificial (human-made) ecosystem?',
      bigDisplay: 'Sec. 13.1',
      options: ['Forest', 'Lake', 'Pond', 'Aquarium'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Aquariums, gardens, and crop-fields are human-made ecosystems.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10c13_q9',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'If producers hold 10,000 J of energy, how much energy reaches the tertiary consumer (4th trophic level) by the 10% rule?',
      bigDisplay: '10% Law',
      options: ['1,000 J', '100 J', '10 J', '1 J'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '1st (10,000 J) → 2nd (1,000 J) → 3rd (100 J) → 4th (10 J).',
    ),
    CurriculumQuestion(
      id: 'c10c13_q10',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Why do most food chains rarely extend beyond 3 or 4 trophic levels?',
      bigDisplay: 'Energy Loss',
      options: [
        'Producers stop absorbing CO₂',
        'So little usable energy (~10% per step) remains after 4 steps',
        'Decomposers destroy the 5th level immediately',
        'Water evaporates too fast',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'With ~90% lost at each step, very little energy remains to support a 5th trophic level.',
    ),
    CurriculumQuestion(
      id: 'c10c13_q11',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Why do non-degradable pesticides accumulate to the highest concentration in human beings?',
      bigDisplay: 'Biomagnification',
      options: [
        'Humans breathe more oxygen',
        'Humans occupy the top level in many food chains',
        'Humans produce pesticides naturally',
        'Plants destroy pesticides during cooking',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Pesticides are not broken down or excreted and progressively concentrate up the food chain.',
    ),
    CurriculumQuestion(
      id: 'c10c13_q12',
      lessonId: 'c10_en_sci_p2_2425_ch13',
      promptKn: '',
      promptEn: 'Which statement correctly describes ozone formation in the higher atmosphere?',
      bigDisplay: 'UV + O₂',
      options: [
        'CO₂ + O₂ → O₃ + CO',
        'UV splits O₂ into free O atoms; O + O₂ → O₃',
        'CFCs combine with nitrogen to form O₃',
        'Water vapour freezes directly into O₃',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'O₂ —(UV)→ O + O, followed by O + O₂ → O₃.',
    ),
  ],
);
