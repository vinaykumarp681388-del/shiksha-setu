import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 5:
/// `Life Processes` (`ktbs_c10_en_science_p1_2026_27`, `order: 3`,
/// DIKSHA `do_31466910125537689611214`, PDF/printed pp. 37–57, QR `1064CH06`).
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh5En = ChapterLearningContent(
  id: 'c10_en_sci_p1_2627_ch5',
  textbookId: 'ktbs_c10_en_science_p1_2026_27',
  chapterOrder: 3,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 5: Life Processes',
  summaryKn: '',
  summaryEn:
      'Life processes are the basic maintenance functions that keep living '
      'organisms alive—nutrition, respiration, transportation, and excretion. '
      'In this chapter, you will trace how plants and humans obtain food, '
      'break down glucose to release ATP energy, circulate materials (double '
      'circulation, xylem, and phloem), and remove metabolic wastes.',
  concepts: [
    ChapterConcept(
      emoji: '🌱',
      titleKn: '',
      titleEn: '1. Life Processes & Autotrophic Nutrition (Sec. 5.1–5.2.1, pp. 37–42)',
      detailKn: '',
      detailEn:
          'Simple diffusion cannot supply food and oxygen fast enough to every '
          'cell of a large multicellular organism, so specialised systems perform '
          'maintenance (life) processes.\n\n'
          'Autotrophic nutrition (photosynthesis in green plants) occurs in '
          'chloroplasts using CO₂, water, sunlight, and chlorophyll in 3 steps:\n'
          '1. Absorption of light energy by chlorophyll.\n'
          '2. Conversion of light energy to chemical energy and splitting of '
          'water molecules into hydrogen and oxygen.\n'
          '3. Reduction of CO₂ to carbohydrates (stored as starch in plants; '
          'glycogen in animals).\n\n'
          'Activities:\n'
          '• Act. 5.1 (variegated leaf iodine test): starch forms ONLY in green '
          'chlorophyll regions.\n'
          '• Act. 5.2 (bell jar with KOH): KOH absorbs CO₂ → plant without CO₂ '
          'forms no starch.\n'
          '• Stomata (Fig. 5.3): tiny leaf pores controlled by guard cells for '
          'gas exchange and transpiration.',
    ),
    ChapterConcept(
      emoji: '🍽️',
      titleKn: '',
      titleEn: '2. Heterotrophic Nutrition & Human Digestion (Sec. 5.2.2–5.2.4, pp. 42–45)',
      detailKn: '',
      detailEn:
          '• Amoeba captures food using temporary pseudopodia, forming a '
          'food-vacuole where enzymes digest it.\n'
          '• Human alimentary canal key steps:\n'
          '  - Mouth: saliva contains salivary amylase (breaks starch → sugar; '
          'proven in Act. 5.3 iodine test).\n'
          '  - Oesophagus: peristaltic wave motion pushes food downward.\n'
          '  - Stomach: HCl creates acidic medium (activates pepsin & kills '
          'germs); pepsin digests proteins; mucus protects stomach lining.\n'
          '  - Small intestine: receives bile from liver (emulsifies large fat '
          'globules & makes food alkaline) and pancreatic enzymes (trypsin for '
          'proteins, lipase for emulsified fats). Inner finger-like villi '
          'maximize surface area for absorption into blood.\n'
          '  - Large intestine: absorbs excess water; waste exits via anus.\n\n'
          'Recap: Mechanical chewing + chemical enzymes + villi turn complex '
          'food into absorbable nutrients.',
    ),
    ChapterConcept(
      emoji: '🔥',
      titleKn: '',
      titleEn: '3. Respiration & Glucose Breakdown Pathways (Sec. 5.3, pp. 45–49)',
      detailKn: '',
      detailEn:
          'First, in ALL organisms (cytoplasm): Glucose (6-C) → Pyruvate (3-C) + Energy.\n'
          'Next, pyruvate follows one of three pathways (Fig. 5.8, p. 46):\n'
          '• Absence of O₂ (yeast, Act. 5.5): Ethanol + CO₂ + Energy (2-C).\n'
          '• Lack of O₂ (human muscle cells during heavy exercise): Lactic acid '
          '+ Energy (3-C) → causes muscle cramps.\n'
          '• Presence of O₂ (mitochondria, aerobic): CO₂ + Water + large Energy.\n\n'
          'ATP (energy currency): ADP + (P) —(Energy)→ ATP. Breaking ATP\'s '
          'terminal phosphate bond releases 30.5 kJ/mol.\n\n'
          'Gas exchange:\n'
          '• Act. 5.4: Exhaled air turns lime water milky much faster than '
          'ambient air (higher CO₂).\n'
          '• Act. 5.6: Aquatic animals (fish) breathe faster than terrestrial '
          'animals because dissolved O₂ in water is much lower.\n'
          '• Human lungs: balloon-like alveoli (~80 m² surface area) enable '
          'diffusion into haemoglobin-rich capillaries; residual volume keeps '
          'time for gas exchange.',
    ),
    ChapterConcept(
      emoji: '❤️',
      titleKn: '',
      titleEn: '4. Transportation in Human Beings (Sec. 5.4.1, pp. 49–52)',
      detailKn: '',
      detailEn:
          '• Blood components: Plasma (transports food, CO₂, wastes), RBCs with '
          'haemoglobin (carries O₂), platelets (clot blood at injuries).\n'
          '• 4-chambered heart & Double Circulation (Figs. 5.10–5.11): Blood '
          'passes through the heart TWICE per complete cycle (right side pumps '
          'deoxygenated blood to lungs; left side pumps oxygenated blood to '
          'body). Separation prevents mixing and supports high energy needs of '
          'warm-blooded mammals/birds.\n'
          '• Blood vessels: Arteries (thick, elastic walls; away from heart), '
          'Veins (valves to prevent backflow; toward heart), Capillaries '
          '(one-cell-thick exchange walls).\n'
          '• Blood pressure (sphygmomanometer): normal ~120 / 80 mm Hg '
          '(systolic / diastolic).\n'
          '• Lymph (tissue fluid): carries digested fat from intestine and '
          'drains excess fluid back to blood.',
    ),
    ChapterConcept(
      emoji: '🌳',
      titleKn: '',
      titleEn: '5. Transportation in Plants (Sec. 5.4.2, pp. 52–54)',
      detailKn: '',
      detailEn:
          '• Xylem (water & minerals, upward only): driven by two forces:\n'
          '  1. Root pressure (ions actively pulled into roots draw water in; '
          'important at night).\n'
          '  2. Transpiration pull (evaporation of water vapour through stomata '
          'creates suction pulling water up tall trees; proven by droplets in '
          'Act. 5.8 plastic-bag experiment).\n'
          '• Phloem (translocation of food/sucrose & amino acids): moves both '
          'upward and downward in sieve tubes with companion cells, USING ATP '
          'energy to build osmotic pressure.',
    ),
    ChapterConcept(
      emoji: '🫘',
      titleKn: '',
      titleEn: '6. Excretion in Humans & Plants (Sec. 5.5, pp. 54–56)',
      detailKn: '',
      detailEn:
          '• Human excretory system: pair of kidneys, ureters, urinary bladder, '
          'urethra. Removes nitrogenous wastes (urea, uric acid).\n'
          '• Nephron (basic filtration unit, Fig. 5.14): Bowman\'s capsule '
          'filters blood through capillaries (~180 L/day initial filtrate); '
          'tubule selectively reabsorbs glucose, amino acids, salts, and major '
          'water → only 1–2 L/day excreted as urine.\n'
          '• Kidney failure: artificial kidney (hemodialysis) filters waste '
          'without reabsorption.\n'
          '• Plant excretion: O₂ (photosynthesis) & CO₂ (respiration) via '
          'stomata; excess water via transpiration; wastes stored in vacuoles, '
          'falling dead leaves, resins/gums in old xylem, or secreted into soil.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch5_v1',
      symbol: '3 Steps',
      sound: 'Photosynthesis',
      word: 'Light → Split H₂O → Reduce CO₂',
      wordKn: '',
      wordEn: 'Light → Split H₂O → Reduce CO₂',
      meaning: 'Occurs inside chloroplasts; needs chlorophyll',
      descriptionKn: '',
      descriptionEn: 'Act. 5.1 (chlorophyll) & Act. 5.2 (KOH absorbs CO₂)',
      emoji: '🌿',
    ),
    LearningItem(
      id: 'c10_ch5_v2',
      symbol: 'ATP',
      sound: 'Energy currency',
      word: '30.5 kJ/mol released',
      wordKn: '',
      wordEn: '30.5 kJ/mol released',
      meaning: 'ADP + P + Energy → ATP',
      descriptionKn: '',
      descriptionEn: 'Powers muscle contraction, nerve impulses & synthesis',
      emoji: '🔋',
    ),
    LearningItem(
      id: 'c10_ch5_v3',
      symbol: '3 Paths',
      sound: 'Pyruvate (3-C)',
      word: 'Yeast · Muscle · Mitochondria',
      wordKn: '',
      wordEn: 'Yeast · Muscle · Mitochondria',
      meaning: 'Ethanol+CO₂ | Lactic acid | CO₂+H₂O',
      descriptionKn: '',
      descriptionEn: 'Aerobic in mitochondria yields the highest energy',
      emoji: '🫁',
    ),
    LearningItem(
      id: 'c10_ch5_v4',
      symbol: '120/80',
      sound: 'Blood pressure',
      word: 'Systolic / Diastolic (mm Hg)',
      wordKn: '',
      wordEn: 'Systolic / Diastolic (mm Hg)',
      meaning: 'Measured with a sphygmomanometer',
      descriptionKn: '',
      descriptionEn: 'Double circulation keeps O₂-rich & poor blood separate',
      emoji: '❤️',
    ),
    LearningItem(
      id: 'c10_ch5_v5',
      symbol: 'Xylem vs Phloem',
      sound: 'Plant transport',
      word: 'Water ↑  |  Food ↑↓ (ATP)',
      wordKn: '',
      wordEn: 'Water ↑  |  Food ↑↓ (ATP)',
      meaning: 'Transpiration pull vs translocation',
      descriptionKn: '',
      descriptionEn: 'Xylem moves water/minerals; phloem moves sucrose',
      emoji: '🌲',
    ),
    LearningItem(
      id: 'c10_ch5_v6',
      symbol: '180 → 1–2 L',
      sound: 'Nephron',
      word: 'Filtrate → Daily Urine',
      wordKn: '',
      wordEn: 'Filtrate → Daily Urine',
      meaning: 'Selective reabsorption saves water & glucose',
      descriptionKn: '',
      descriptionEn: 'Occurs along kidney tubule after Bowman\'s capsule',
      emoji: '🫘',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🏃',
      titleKn: '',
      titleEn: 'Example 1: Muscle Cramps After Sprinting',
      bodyKn: '',
      bodyEn:
          'When leg muscles sprint without enough oxygen, pyruvate converts to '
          'lactic acid (3-C) instead of CO₂ and water, causing sudden soreness '
          'or cramps until oxygen supply recovers.',
    ),
    ChapterExample(
      emoji: '🐟',
      titleKn: '',
      titleEn: 'Example 2: Why Fish Breathe Faster Than Humans',
      bodyKn: '',
      bodyEn:
          'Water holds far less dissolved oxygen than air, so fish pump water '
          'rapidly over gills to gather the same amount of O₂ (Activity 5.6).',
    ),
    ChapterExample(
      emoji: '💧',
      titleKn: '',
      titleEn: 'Example 3: Tall Coconut Trees Lifting Water',
      bodyKn: '',
      bodyEn:
          'Evaporation of water through stomata (transpiration) creates a '
          'continuous suction pull through xylem tubes, helping tall trees '
          'raise water from soil to crown without a mechanical pump.',
    ),
    ChapterExample(
      emoji: '🩹',
      titleKn: '',
      titleEn: 'Example 4: Platelets Stopping Bleeding',
      bodyKn: '',
      bodyEn:
          'After a minor skin scrape, platelets gather at the cut and form a '
          'clot to plug the leak and prevent dangerous loss of blood pressure.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Why is diffusion alone insufficient to meet the oxygen needs of multicellular organisms like humans?',
      hintKn: '',
      hintEn: 'Not all body cells touch the outside air.',
      answerKn: '',
      answerEn:
          'In large multicellular bodies, inner cells are far from the outer '
          'surface; simple diffusion would be far too slow to deliver O₂ and '
          'remove wastes.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] State the two roles of hydrochloric acid (HCl) in the human stomach.',
      hintKn: '',
      hintEn: 'Think of protein digestion and hygiene.',
      answerKn: '',
      answerEn:
          '1) Creates an acidic medium required to activate pepsin for protein '
          'digestion. 2) Kills harmful bacteria entering with food.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How does the small intestine maximize absorption of digested food?',
      hintKn: '',
      hintEn: 'Mention the finger-like projections and their blood supply.',
      answerKn: '',
      answerEn:
          'Its inner wall has numerous finger-like villi richly supplied with '
          'blood capillaries, enormously increasing surface area to absorb '
          'digested nutrients rapidly.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Compare aerobic and anaerobic respiration (site, oxygen requirement, products, and energy yield).',
      hintKn: '',
      hintEn: 'Check Fig. 5.8 (cytoplasm vs. mitochondria).',
      answerKn: '',
      answerEn:
          'Aerobic needs O₂, finishes in mitochondria, produces CO₂ + H₂O, and '
          'releases much more ATP. Anaerobic occurs without O₂ (yeast: ethanol '
          '+ CO₂; muscle: lactic acid) and releases far less energy.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why is it necessary to separate oxygenated and deoxygenated blood in mammals and birds?',
      hintKn: '',
      hintEn: 'Think about maintaining a constant body temperature.',
      answerKn: '',
      answerEn:
          'Warm-blooded mammals and birds need high energy to maintain body '
          'temperature, so separating oxygen-rich and oxygen-poor blood ensures '
          'efficient, uninterrupted O₂ supply to tissues.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Explain the key differences between transport in xylem and transport in phloem.',
      hintKn: '',
      hintEn: 'Cover substance, direction, and energy (ATP) requirement.',
      answerKn: '',
      answerEn:
          'Xylem carries water & minerals upward only using physical root '
          'pressure and transpiration pull. Phloem translocates food (sucrose) '
          'both upward and downward using ATP energy.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] How is the amount of urine produced by human kidneys regulated?',
      hintKn: '',
      hintEn: 'Consider excess water and dissolved wastes inside the body.',
      answerKn: '',
      answerEn:
          'Selective reabsorption in nephron tubules adjusts how much water is '
          'returned to blood, depending on how much excess water is present in '
          'the body and how much dissolved waste needs removal.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] In Activity 5.2, why is potassium hydroxide (KOH) placed inside one bell jar?',
      hintKn: '',
      hintEn: 'Which gas needed for photosynthesis does KOH trap?',
      answerKn: '',
      answerEn:
          'KOH absorbs CO₂ inside the jar, proving with the iodine test that '
          'carbon dioxide is essential for starch formation during photosynthesis.',
    ),
  ],
  quizQuestions: [
    CurriculumQuestion(
      id: 'c10c5_q1',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn: 'The kidneys in human beings are part of the system for:',
      bigDisplay: '🫘',
      options: ['Nutrition', 'Respiration', 'Excretion', 'Transportation'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Kidneys filter nitrogenous wastes like urea from blood as part of excretion.',
    ),
    CurriculumQuestion(
      id: 'c10c5_q2',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn: 'The xylem in plants is responsible for:',
      bigDisplay: '🌲',
      options: [
        'Transport of water',
        'Transport of food',
        'Transport of amino acids',
        'Transport of oxygen',
      ],
      answerIndex: 0,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Xylem transports water and minerals upward; phloem translocates food and amino acids.',
    ),
    CurriculumQuestion(
      id: 'c10c5_q3',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn: 'Autotrophic mode of nutrition requires:',
      bigDisplay: '☀️🌿',
      options: [
        'CO₂ and water only',
        'Chlorophyll only',
        'Sunlight only',
        'All of the above',
      ],
      answerIndex: 3,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Photosynthesis requires CO₂, water, chlorophyll, and sunlight together.',
    ),
    CurriculumQuestion(
      id: 'c10c5_q4',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'The breakdown of pyruvate to give CO₂, water, and energy takes place in:',
      bigDisplay: 'Pyruvate → CO₂ + H₂O',
      options: ['Cytoplasm', 'Mitochondria', 'Chloroplast', 'Nucleus'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Aerobic breakdown of pyruvate into CO₂, water, and large energy happens in mitochondria (Fig. 5.8).',
    ),
    CurriculumQuestion(
      id: 'c10c5_q5',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'Which enzyme in saliva begins the breakdown of starch into simpler sugars (Activity 5.3)?',
      bigDisplay: 'Starch → Sugar',
      options: ['Pepsin', 'Trypsin', 'Salivary amylase', 'Lipase'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Salivary amylase breaks down starch, which is why the saliva-treated tube shows no blue-black colour with iodine.',
    ),
    CurriculumQuestion(
      id: 'c10c5_q6',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'Which substance produced in liver emulsifies large fat globules in the small intestine?',
      bigDisplay: 'Fats → Small globules',
      options: ['Bile juice', 'Mucus', 'HCl', 'Saliva'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Bile salts break large fat globules into smaller ones, increasing enzyme efficiency for lipase.',
    ),
    CurriculumQuestion(
      id: 'c10c5_q7',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'What product builds up in human muscle cells during lack of oxygen and causes cramps?',
      bigDisplay: 'Lack of O₂',
      options: ['Ethanol', 'Lactic acid', 'Starch', 'Glucose'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Pyruvate (3-C) converts to lactic acid (3-C) + energy in oxygen-deficient muscles (Fig. 5.8).',
    ),
    CurriculumQuestion(
      id: 'c10c5_q8',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'Approximately how much energy is released when the terminal phosphate linkage in ATP is broken?',
      bigDisplay: 'ATP → ADP + P',
      options: ['3.05 kJ/mol', '12.5 kJ/mol', '30.5 kJ/mol', '120 kJ/mol'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          'Breaking ATP\'s terminal phosphate bond using water releases energy equivalent to 30.5 kJ/mol (p. 46).',
    ),
    CurriculumQuestion(
      id: 'c10c5_q9',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'Which blood vessels possess valves to ensure blood flows in only one direction?',
      bigDisplay: '🫀',
      options: ['Arteries', 'Veins', 'Capillaries', 'All of the above'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Veins collect lower-pressure blood returning to the heart and contain valves to prevent backflow.',
    ),
    CurriculumQuestion(
      id: 'c10c5_q10',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'Out of ~180 L of initial filtrate formed daily in human kidneys, roughly how much is excreted as urine?',
      bigDisplay: '180 L → ? L',
      options: ['1–2 L', '15–20 L', '45–50 L', '90–100 L'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          'Most water and useful solutes are selectively reabsorbed along the nephron tubule, leaving only 1–2 L/day of urine.',
    ),
    CurriculumQuestion(
      id: 'c10c5_q11',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'Which statement accurately distinguishes phloem translocation from xylem transport?',
      bigDisplay: 'Xylem vs Phloem',
      options: [
        'Phloem requires ATP and moves food both up and down',
        'Xylem requires ATP and moves sucrose downward',
        'Phloem relies solely on transpiration pull',
        'Both move water downward only',
      ],
      answerIndex: 0,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Phloem uses ATP energy to load sucrose, creating osmotic pressure for bidirectional translocation (Sec. 5.4.2).',
    ),
    CurriculumQuestion(
      id: 'c10c5_q12',
      lessonId: 'c10_en_sci_p1_2627_ch5',
      promptKn: '',
      promptEn:
          'What is the structural and functional similarity between lung alveoli and kidney nephrons?',
      bigDisplay: 'Alveoli & Nephrons',
      options: [
        'Both pump blood directly',
        'Both provide extensive capillary networks and large surface area for exchange/filtration',
        'Both store starch',
        'Both produce digestive enzymes',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Both are richly supplied with thin-walled capillaries and large surface areas to efficiently exchange gases (alveoli) or filter waste (nephrons).',
    ),
  ],
);
