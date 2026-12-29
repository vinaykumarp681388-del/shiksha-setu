import '../curriculum_models.dart';
import '../subject_assessment_models.dart';

const String _p1Id = 'ktbs_c10_en_science_p1_2026_27';
const String _p2Id = 'ktbs_c10_en_science_p2_2024_25';

/// All 13 verified English Class 10 Science chapters mapped strictly to their
/// registered textbook IDs and sequential `chapterOrder` positions.
const List<AssessmentChapterRef> kC10EnScienceChapters = [
  AssessmentChapterRef(
    textbookId: _p1Id,
    chapterOrder: 1,
    printedChapterNumber: 1,
    partLabel: 'Part 1',
    titleEn: 'Chemical Reactions and Equations',
  ),
  AssessmentChapterRef(
    textbookId: _p1Id,
    chapterOrder: 2,
    printedChapterNumber: 2,
    partLabel: 'Part 1',
    titleEn: 'Acids, Bases and Salts',
  ),
  AssessmentChapterRef(
    textbookId: _p2Id,
    chapterOrder: 1,
    printedChapterNumber: 3,
    partLabel: 'Part 2',
    titleEn: 'Metals and Non-metals',
  ),
  AssessmentChapterRef(
    textbookId: _p2Id,
    chapterOrder: 2,
    printedChapterNumber: 4,
    partLabel: 'Part 2',
    titleEn: 'Carbon and its Compounds',
  ),
  AssessmentChapterRef(
    textbookId: _p1Id,
    chapterOrder: 3,
    printedChapterNumber: 5,
    partLabel: 'Part 1',
    titleEn: 'Life Processes',
  ),
  AssessmentChapterRef(
    textbookId: _p1Id,
    chapterOrder: 4,
    printedChapterNumber: 6,
    partLabel: 'Part 1',
    titleEn: 'Control and Coordination',
  ),
  AssessmentChapterRef(
    textbookId: _p2Id,
    chapterOrder: 3,
    printedChapterNumber: 7,
    partLabel: 'Part 2',
    titleEn: 'How do Organisms Reproduce?',
  ),
  AssessmentChapterRef(
    textbookId: _p2Id,
    chapterOrder: 4,
    printedChapterNumber: 8,
    partLabel: 'Part 2',
    titleEn: 'Heredity',
  ),
  AssessmentChapterRef(
    textbookId: _p2Id,
    chapterOrder: 5,
    printedChapterNumber: 9,
    partLabel: 'Part 2',
    titleEn: 'Light – Reflection and Refraction',
  ),
  AssessmentChapterRef(
    textbookId: _p2Id,
    chapterOrder: 6,
    printedChapterNumber: 10,
    partLabel: 'Part 2',
    titleEn: 'The Human Eye and the Colourful World',
  ),
  AssessmentChapterRef(
    textbookId: _p1Id,
    chapterOrder: 5,
    printedChapterNumber: 11,
    partLabel: 'Part 1',
    titleEn: 'Electricity',
  ),
  AssessmentChapterRef(
    textbookId: _p1Id,
    chapterOrder: 6,
    printedChapterNumber: 12,
    partLabel: 'Part 1',
    titleEn: 'Magnetic Effects of Electric Current',
  ),
  AssessmentChapterRef(
    textbookId: _p2Id,
    chapterOrder: 7,
    printedChapterNumber: 13,
    partLabel: 'Part 2',
    titleEn: 'Our Environment',
  ),
];

/// 52 original, syllabus-verified Class 10 English Science assessment items
/// (4 per chapter: 1 Easy, 2 Medium, 1 Hard = 13 Easy / 26 Medium / 13 Hard).
/// Distinct from the 171 chapter quiz questions.
const List<AssessmentQuestion> kC10EnScienceAssessmentQuestions = [
  // ================= Chapter 1: Chemical Reactions and Equations =================
  AssessmentQuestion(
    id: 'sa_c10_ch1_q1',
    textbookId: _p1Id,
    chapterOrder: 1,
    printedChapterNumber: 1,
    promptEn:
        'To balance the equation x Fe + y H₂O → Fe₃O₄ + z H₂, what values of (x, y, z) satisfy the law of conservation of mass?',
    contextDisplay: 'x Fe + y H₂O → Fe₃O₄ + z H₂',
    options: ['(2, 3, 3)', '(3, 4, 4)', '(3, 2, 2)', '(4, 4, 3)'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.numerical,
    explanationEn:
        '3 Fe atoms on both sides, 4 O atoms in Fe₃O₄ requiring 4 H₂O, and 8 H atoms forming 4 H₂ give 3Fe + 4H₂O → Fe₃O₄ + 4H₂.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch1_q2',
    textbookId: _p1Id,
    chapterOrder: 1,
    printedChapterNumber: 1,
    promptEn:
        'A freshly whitewashed wall looks dull at first, then develops a shiny white finish after two to three days. Which chemical change explains this observation?',
    contextDisplay: 'Slaked lime on wall',
    options: [
      'CaO reacts with water vapour to evaporate away',
      'Ca(OH)₂ reacts slowly with atmospheric CO₂ to form a thin layer of CaCO₃',
      'CaCO₃ decomposes into CaO at room temperature',
      'Lime absorbs nitrogen from air to form white crystals',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Ca(OH)₂(aq) + CO₂(g) → CaCO₃(s) + H₂O(l). Calcium carbonate gives walls their shiny white finish.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch1_q3',
    textbookId: _p1Id,
    chapterOrder: 1,
    printedChapterNumber: 1,
    promptEn:
        'In the industrial redox reaction ZnO + C → Zn + CO, identify the oxidising agent and reducing agent respectively.',
    contextDisplay: 'ZnO + C → Zn + CO',
    options: [
      'ZnO is oxidising agent; C is reducing agent',
      'C is oxidising agent; ZnO is reducing agent',
      'Zn is oxidising agent; CO is reducing agent',
      'Both ZnO and C act as oxidising agents',
    ],
    answerIndex: 0,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.problemSolving,
    explanationEn:
        'ZnO loses oxygen (gets reduced), so it is the oxidising agent; carbon gains oxygen (gets oxidised), so it is the reducing agent.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch1_q4',
    textbookId: _p1Id,
    chapterOrder: 1,
    printedChapterNumber: 1,
    promptEn:
        'An iron nail dipped in blue CuSO₄ solution turns brownish while the solution fades to pale green. Combining displacement and redox principles, which statement is accurate?',
    contextDisplay: 'Fe + CuSO₄ → FeSO₄ + Cu',
    options: [
      'Copper is more reactive and oxidises iron to FeO',
      'Iron displaces copper while losing electrons (oxidised), forming FeSO₄',
      'Sulphate ions precipitate out as brown flakes',
      'The reaction is a double displacement forming insoluble FeSO₄',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.problemSolving,
    explanationEn:
        'Iron is higher than copper in the reactivity series, so it displaces Cu from CuSO₄, gets oxidised into green FeSO₄, and deposits reddish-brown copper on the nail.',
    crossChapterRefs: [1, 3],
  ),

  // ================= Chapter 2: Acids, Bases and Salts =================
  AssessmentQuestion(
    id: 'sa_c10_ch2_q1',
    textbookId: _p1Id,
    chapterOrder: 2,
    printedChapterNumber: 2,
    promptEn:
        'An aqueous solution turns blue litmus red and remains colourless with phenolphthalein. Which pH value is most consistent with this solution?',
    contextDisplay: 'Blue litmus → Red',
    options: ['12', '9', '7', '2'],
    answerIndex: 3,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'Turning blue litmus red and staying colourless in phenolphthalein both indicate an acidic solution, which has pH < 7.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch2_q2',
    textbookId: _p1Id,
    chapterOrder: 2,
    printedChapterNumber: 2,
    promptEn:
        'Dry HCl gas released in a test tube does not change the colour of dry blue litmus paper, yet moist blue litmus paper immediately turns red. Why?',
    contextDisplay: 'Dry vs. moist litmus',
    options: [
      'HCl gas is basic until heated',
      'H⁺ (H₃O⁺) ions are produced only in the presence of water',
      'Litmus dye reacts chemically with oxygen in damp air',
      'Dry gas molecules are too heavy to touch the paper',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Acidic behaviour requires hydrogen ions (H₃O⁺), which separate from HCl molecules only when dissolved in water.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch2_q3',
    textbookId: _p1Id,
    chapterOrder: 2,
    printedChapterNumber: 2,
    promptEn:
        'During laboratory dilution of concentrated sulphuric acid, why must acid always be added slowly to water with constant stirring rather than pouring water into acid?',
    contextDisplay: 'Conc. H₂SO₄ + H₂O',
    options: [
      'Adding water to acid freezes the mixture instantly',
      'Dilution is strongly exothermic, so water poured into acid can splash hot corrosive liquid',
      'Water destroys the acidic ions if added second',
      'Glassware only tolerates acid on top of water',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Mixing conc. H₂SO₄ and water releases intense heat; adding acid slowly to a larger volume of water dissipates the heat safely and prevents splashing.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch2_q4',
    textbookId: _p1Id,
    chapterOrder: 2,
    printedChapterNumber: 2,
    promptEn:
        'Plaster of Paris is stored in moisture-proof containers. What solid forms if humid air enters, and which reaction links it to setting a fractured bone cast?',
    contextDisplay: 'CaSO₄·½H₂O + 1½H₂O',
    options: [
      'Quicklime (CaO), which expands when heated',
      'Hard gypsum (CaSO₄·2H₂O) through hydration/combination',
      'Sodium carbonate decahydrate crystals',
      'Bleaching powder releasing chlorine gas',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.problemSolving,
    explanationEn:
        'Plaster of Paris (CaSO₄·½H₂O) combines with 1½ molecules of water to re-form hard gypsum (CaSO₄·2H₂O), making it useless if exposed to moisture prematurely.',
    crossChapterRefs: [2, 1],
  ),

  // ================= Chapter 3: Metals and Non-metals =================
  AssessmentQuestion(
    id: 'sa_c10_ch3_q1',
    textbookId: _p2Id,
    chapterOrder: 1,
    printedChapterNumber: 3,
    promptEn:
        'A crystalline solid has a melting point above 800 °C, dissolves in water, does not dissolve in kerosene, and conducts electricity when melted. What type of compound is it?',
    contextDisplay: 'High MP · Water-soluble',
    options: [
      'Ionic (electrovalent) compound',
      'Saturated hydrocarbon',
      'Pure non-metal like sulphur',
      'Covalent alcohol',
    ],
    answerIndex: 0,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'Strong inter-ionic attractions cause high melting points, water solubility, kerosene insolubility, and conductivity via free ions in molten/aqueous state.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch3_q2',
    textbookId: _p2Id,
    chapterOrder: 1,
    printedChapterNumber: 3,
    promptEn:
        'In a test with equal strips of Mg, Al, Zn, Fe, and Cu placed in dilute HCl, which sequence correctly ranks gas-bubble evolution and temperature rise from fastest to slowest?',
    contextDisplay: 'Activity 3.11',
    options: [
      'Cu > Fe > Zn > Al > Mg',
      'Mg > Al > Zn > Fe (Cu: none)',
      'Al > Mg > Fe > Cu > Zn',
      'Fe > Zn > Al > Mg (Cu: fastest)',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Bubbles and exothermic heat rise follow the reactivity series: Mg > Al > Zn > Fe, while copper sits below hydrogen and does not react with dil. HCl.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch3_q3',
    textbookId: _p2Id,
    chapterOrder: 1,
    printedChapterNumber: 3,
    promptEn:
        'Why can zinc oxide be reduced by heating with carbon, whereas aluminium oxide or sodium oxide cannot be reduced efficiently using carbon?',
    contextDisplay: 'Metallurgy & Carbon',
    options: [
      'Na and Al melt below room temperature',
      'Highly reactive metals have a stronger affinity for oxygen than carbon does',
      'Carbon reacts explosively with all metals',
      'Zinc oxide is a liquid ore at room temperature',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.conceptual,
    explanationEn:
        'Top-series metals (Na, K, Ca, Mg, Al) bind oxygen more tightly than carbon, so they must be extracted by electrolytic reduction of molten compounds.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch3_q4',
    textbookId: _p2Id,
    chapterOrder: 1,
    printedChapterNumber: 3,
    promptEn:
        'Lab observations show: (i) A + BSO₄ → ASO₄ + B, (ii) C + BSO₄ → CSO₄ + B, and (iii) A + CSO₄ → ASO₄ + C. What is the reactivity order from highest to lowest?',
    contextDisplay: 'Metal displacement clues',
    options: ['B > C > A', 'A > C > B', 'C > A > B', 'A > B > C'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.problemSolving,
    explanationEn:
        'C displaces B so C > B; A displaces both B and C so A > C. Therefore the decreasing reactivity order is A > C > B.',
    crossChapterRefs: [3, 1],
  ),

  // ================= Chapter 4: Carbon and its Compounds =================
  AssessmentQuestion(
    id: 'sa_c10_ch4_q1',
    textbookId: _p2Id,
    chapterOrder: 2,
    printedChapterNumber: 4,
    promptEn:
        'How many single covalent bonds are present in one molecule of propane (C₃H₈)?',
    contextDisplay: 'CH₃–CH₂–CH₃',
    options: ['8', '9', '10', '11'],
    answerIndex: 2,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.numerical,
    explanationEn:
        'Propane contains 2 carbon–carbon (C–C) bonds plus 8 carbon–hydrogen (C–H) bonds = 10 single covalent bonds total.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch4_q2',
    textbookId: _p2Id,
    chapterOrder: 2,
    printedChapterNumber: 4,
    promptEn:
        'A kitchen gas stove produces a yellow flame that coats steel pots with black soot. Adjusting the burner air-inlet hole fixes this because:',
    contextDisplay: 'Incomplete → Complete',
    options: [
      'More nitrogen cools the flame',
      'Adequate oxygen switches combustion from incomplete (sooty) to complete (clean blue flame)',
      'Less fuel reaches the pot, stopping boiling',
      'It adds water vapour to dissolve carbon',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Blocked air holes starve the flame of oxygen, producing unburnt carbon soot; opening them supplies enough O₂ for complete combustion with a hot blue flame.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch4_q3',
    textbookId: _p2Id,
    chapterOrder: 2,
    printedChapterNumber: 4,
    promptEn:
        'Organic compound X (C₂H₄O₂) gives brisk effervescence with NaHCO₃ turning lime-water milky, and forms a fruity-smelling liquid when warmed with ethanol and conc. H₂SO₄. Identify X.',
    contextDisplay: 'C₂H₄O₂ test clues',
    options: ['Ethanol', 'Ethanoic acid', 'Propanone', 'Ethene'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.problemSolving,
    explanationEn:
        'Only carboxylic acids react with NaHCO₃ to release CO₂ and undergo esterification with ethanol to form a sweet-smelling ester — so X is ethanoic acid (CH₃COOH).',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch4_q4',
    textbookId: _p2Id,
    chapterOrder: 2,
    printedChapterNumber: 4,
    promptEn:
        'Why does molten sodium chloride carry electric current easily while pure liquid ethanol does not?',
    contextDisplay: 'Bonding vs. conductivity',
    options: [
      'Ethanol has higher boiling point than NaCl',
      'NaCl dissociates into mobile Na⁺ and Cl⁻ ions, whereas covalent ethanol has no free charged ions',
      'Carbon atoms absorb all electrons permanently',
      'Sodium chloride contains carbon layers like graphite',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.conceptual,
    explanationEn:
        'Electric conduction in liquids requires free mobile ions. Ionic NaCl supplies Na⁺ and Cl⁻ ions; covalent ethanol remains neutral molecules.',
    crossChapterRefs: [4, 3],
  ),

  // ================= Chapter 5: Life Processes =================
  AssessmentQuestion(
    id: 'sa_c10_ch5_q1',
    textbookId: _p1Id,
    chapterOrder: 3,
    printedChapterNumber: 5,
    promptEn:
        'What is the structural purpose of the C-shaped rings of cartilage present along the human trachea (throat)?',
    contextDisplay: 'Respiratory airway',
    options: [
      'They digest incoming starch',
      'They ensure the air passage does not collapse during breathing',
      'They pump oxygen directly into blood vessels',
      'They filter carbon dioxide out of air',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'Cartilage rings stiffen the trachea so air moves freely without the tube collapsing when pressure drops.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch5_q2',
    textbookId: _p1Id,
    chapterOrder: 3,
    printedChapterNumber: 5,
    promptEn:
        'A sprinter experiences sudden leg-muscle cramps near the end of a fast race. Which biochemical shift in muscle cells causes this?',
    contextDisplay: 'Glucose → Pyruvate → ?',
    options: [
      'Lack of O₂ converts pyruvate into lactic acid',
      'Excess O₂ turns pyruvate into ethanol',
      'ATP converts straight into starch',
      'Capillaries stop carrying glucose to muscles',
    ],
    answerIndex: 0,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Under oxygen shortage during sudden vigorous exertion, muscle cells convert 3-carbon pyruvate into lactic acid, leading to cramps.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch5_q3',
    textbookId: _p1Id,
    chapterOrder: 3,
    printedChapterNumber: 5,
    promptEn:
        'Why do the lower chambers (ventricles) of the human heart possess noticeably thicker muscular walls than the upper chambers (atria)?',
    contextDisplay: 'Double circulation',
    options: [
      'Atria never contract during a heartbeat',
      'Ventricles must pump blood under high pressure to the lungs and the entire body',
      'Atria store oxygenated blood overnight',
      'Ventricles absorb nutrients directly from blood',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.conceptual,
    explanationEn:
        'Atria only push blood into the adjacent ventricles, whereas ventricles generate strong pressure to drive blood through systemic and pulmonary circuits.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch5_q4',
    textbookId: _p1Id,
    chapterOrder: 3,
    printedChapterNumber: 5,
    promptEn:
        'During bright sunny weather, how do stomatal openings link food production in leaves with upward water movement in xylem?',
    contextDisplay: 'Stomata · Xylem · Sun',
    options: [
      'Closed stomata speed up both CO₂ intake and water pull',
      'Open stomata allow CO₂ entry for photosynthesis while transpiration creates a suction pull drawing water up xylem',
      'Photosynthesis stops transpiration completely',
      'Phloem pumps water downward using sunlight directly',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.problemSolving,
    explanationEn:
        'Open stomata simultaneously allow CO₂ diffusion for photosynthesis and water vapour loss (transpiration), pulling water and dissolved minerals continuously up xylem vessels.',
    crossChapterRefs: [5, 13],
  ),

  // ================= Chapter 6: Control and Coordination =================
  AssessmentQuestion(
    id: 'sa_c10_ch6_q1',
    textbookId: _p1Id,
    chapterOrder: 4,
    printedChapterNumber: 6,
    promptEn:
        'Which region of the human brain ensures precision and steady balance when threading a needle or riding a bicycle?',
    contextDisplay: 'Brain coordination',
    options: ['Medulla', 'Cerebellum', 'Spinal cord', 'Pituitary gland'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'The cerebellum in the hind-brain maintains posture, balance, and precise execution of voluntary movements.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch6_q2',
    textbookId: _p1Id,
    chapterOrder: 4,
    printedChapterNumber: 6,
    promptEn:
        'A potted seedling is placed lying sideways on a table in uniform light. Over several days, its root bends downward and its shoot curves upward. Which tropisms are demonstrated?',
    contextDisplay: 'Horizontal seedling',
    options: [
      'Positive hydrotropism in both',
      'Positive geotropism in roots; negative geotropism in shoots',
      'Negative phototropism in shoots; positive in roots',
      'Chemotropism in both',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Roots grow toward gravity (positive geotropism), while shoots grow against gravity (negative geotropism).',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch6_q3',
    textbookId: _p1Id,
    chapterOrder: 4,
    printedChapterNumber: 6,
    promptEn:
        'Why did multicellular animals evolve chemical signalling (endocrine hormones) in addition to fast electrical impulses through neurons?',
    contextDisplay: 'Nervous + Endocrine',
    options: [
      'Electrical impulses work only while sleeping',
      'Nerve impulses reach only innervated cells and need recovery time, whereas blood-borne hormones signal widely and steadily',
      'Hormones travel faster than electricity along nerves',
      'Neurons cannot transmit signals below the neck',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.conceptual,
    explanationEn:
        'Chemical signals complement nerves by reaching every target cell across the body via blood and sustaining longer-lasting coordination.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch6_q4',
    textbookId: _p1Id,
    chapterOrder: 4,
    printedChapterNumber: 6,
    promptEn:
        'When facing sudden danger, adrenaline redirects blood away from the digestive tract and skin toward skeletal muscles while speeding up heartbeat and breathing. How does this connect to Chapter 5 (Life Processes)?',
    contextDisplay: 'Adrenaline + Respiration',
    options: [
      'It slows down cellular respiration to save oxygen',
      'It boosts O₂ and glucose delivery to muscles for faster aerobic ATP release',
      'It replaces lungs with skin breathing temporarily',
      'It turns muscle glycogen permanently into urea',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.problemSolving,
    explanationEn:
        'Faster heart rate and breathing supply more O₂ and fuel to skeletal muscles, driving rapid cellular respiration (ATP production) for immediate fight-or-flight response.',
    crossChapterRefs: [6, 5],
  ),

  // ================= Chapter 7: How do Organisms Reproduce? =================
  AssessmentQuestion(
    id: 'sa_c10_ch7_q1',
    textbookId: _p2Id,
    chapterOrder: 3,
    printedChapterNumber: 7,
    promptEn:
        'Why is regeneration in Planaria NOT considered the exact same as normal reproduction?',
    contextDisplay: 'Planaria regrowth',
    options: [
      'Planaria cells contain no DNA',
      'Organisms do not normally depend on being cut into pieces to multiply',
      'Regeneration only occurs in flowering plants',
      'Regenerated organisms cannot digest food',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'Regeneration is an accidental-injury repair capacity using specialised cells rather than a routine reproductive strategy.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch7_q2',
    textbookId: _p2Id,
    chapterOrder: 3,
    printedChapterNumber: 7,
    promptEn:
        'A farmer plants banana suckers instead of seeds to establish a new orchard. What two practical benefits does this method provide?',
    contextDisplay: 'Vegetative propagation',
    options: [
      'Maximum genetic variation and later flowering',
      'Propagation of seedless varieties and faster, genetically uniform fruit production',
      'Eliminating water needs completely',
      'Preventing photosynthesis in young shoots',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Vegetative propagation multiplies plants that lack viable seeds (banana, rose, orange) while keeping desirable parent traits and flowering earlier.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch7_q3',
    textbookId: _p2Id,
    chapterOrder: 3,
    printedChapterNumber: 7,
    promptEn:
        'During sexual reproduction in animals, why is the female gamete (egg) typically large and non-motile while the male gamete (sperm) is tiny and motile?',
    contextDisplay: 'Gamete specialisation',
    options: [
      'Eggs carry double the chromosome number of sperms',
      'The egg stores nutrient reserves for the early embryo; the sperm is streamlined to reach the egg',
      'Sperms divide inside the soil before fertilisation',
      'Larger gametes swim faster than smaller ones',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.conceptual,
    explanationEn:
        'Division of labour equips the non-motile egg with stored food for early development and gives the small motile sperm mobility to achieve fertilisation.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch7_q4',
    textbookId: _p2Id,
    chapterOrder: 3,
    printedChapterNumber: 7,
    promptEn:
        'Compare binary fission in Amoeba with human sexual reproduction in terms of genetic variation passed to offspring (linking Reproduction and Heredity).',
    contextDisplay: 'Fission vs. Sexual',
    options: [
      'Amoeba creates more variation because it lacks a nucleus',
      'Sexual reproduction creates far more variation by halving DNA via meiosis and combining chromosomes from two distinct parents',
      'Both produce 100% identical clones every generation',
      'Meiosis doubles chromosome counts each generation',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.problemSolving,
    explanationEn:
        'Binary fission copies a single parent’s DNA with only minor errors, whereas meiosis and biparental fertilisation reshuffle two gene sets every generation.',
    crossChapterRefs: [7, 8],
  ),

  // ================= Chapter 8: Heredity =================
  AssessmentQuestion(
    id: 'sa_c10_ch8_q1',
    textbookId: _p2Id,
    chapterOrder: 4,
    printedChapterNumber: 8,
    promptEn:
        'An athlete builds strong muscles through years of training, yet their newborn child does not inherit those trained muscles. Why?',
    contextDisplay: 'Acquired vs. inherited',
    options: [
      'Muscles contain no proteins',
      'Changes in non-reproductive somatic tissues do not alter DNA in germ-cells',
      'Only the mother passes muscles to children',
      'Exercise destroys all Y chromosomes',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'Only traits encoded inside germ-cell (sperm/egg) DNA are passed across generations; acquired body changes are not inherited.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch8_q2',
    textbookId: _p2Id,
    chapterOrder: 4,
    printedChapterNumber: 8,
    promptEn:
        'When heterozygous tall pea plants (Tt) self-pollinate to produce 80 F₂ seedlings, approximately how many seedlings are expected to be short (tt)?',
    contextDisplay: 'Tt × Tt → 80 plants',
    options: ['10', '20', '40', '60'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.numerical,
    explanationEn:
        'The monohybrid F₂ ratio is 3 tall : 1 short. One-fourth of 80 is 20 short (tt) seedlings.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch8_q3',
    textbookId: _p2Id,
    chapterOrder: 4,
    printedChapterNumber: 8,
    promptEn:
        'A couple already has three daughters. What is the probability that their fourth child will be a boy?',
    contextDisplay: 'XX × XY chance',
    options: ['25%', '50%', '75%', '100%'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Each fertilisation is an independent event: half of the father’s sperms carry X and half carry Y, giving a 50% chance for a boy or girl every time.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch8_q4',
    textbookId: _p2Id,
    chapterOrder: 4,
    printedChapterNumber: 8,
    promptEn:
        'In a Mendel dihybrid cross (RrYy × RrYy) producing 160 F₂ seeds, how many seeds are expected to show the round-yellow phenotype (9:3:3:1 ratio)?',
    contextDisplay: '9:3:3:1 of 160 seeds',
    options: ['10', '30', '60', '90'],
    answerIndex: 3,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.numerical,
    explanationEn:
        'Round-yellow accounts for 9 out of 16 parts in F₂. (9 / 16) × 160 = 90 seeds.',
    crossChapterRefs: [8, 7],
  ),

  // ================= Chapter 9: Light – Reflection and Refraction =================
  AssessmentQuestion(
    id: 'sa_c10_ch9_q1',
    textbookId: _p2Id,
    chapterOrder: 5,
    printedChapterNumber: 9,
    promptEn:
        'A ray of light directed straight through the optical centre (O) of a thin convex or concave lens will:',
    contextDisplay: 'Ray diagram rule',
    options: [
      'Pass straight through without any deviation',
      'Reflect back along the same path',
      'Bend at 90° toward the principal focus',
      'Split immediately into seven colours',
    ],
    answerIndex: 0,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'By the thin-lens ray rule, a ray passing through optical centre O emerges undeviated.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch9_q2',
    textbookId: _p2Id,
    chapterOrder: 5,
    printedChapterNumber: 9,
    promptEn:
        'An object sits 30 cm in front of a convex lens whose focal length is +15 cm. Where does the image form, and what is its magnification?',
    contextDisplay: 'u = −30 cm, f = +15 cm',
    options: [
      'v = +15 cm, m = −0.5',
      'v = +30 cm, m = −1',
      'v = −30 cm, m = +1',
      'v = +60 cm, m = −2',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.numerical,
    explanationEn:
        'Since u = −2f (−30 cm), the image forms symmetrically at v = +2f (+30 cm), real, inverted, and same size (m = v/u = −1).',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch9_q3',
    textbookId: _p2Id,
    chapterOrder: 5,
    printedChapterNumber: 9,
    promptEn:
        'Refractive indices are: air = 1.0003, water = 1.33, kerosene = 1.44. In which medium does light travel FASTEST, and in which does it travel SLOWEST?',
    contextDisplay: 'n = c / v',
    options: [
      'Fastest in kerosene; slowest in air',
      'Fastest in air; slowest in kerosene',
      'Fastest in water; slowest in air',
      'Equal speed in all three media',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Since v = c / n, smaller refractive index means faster speed (air fastest, kerosene slowest).',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch9_q4',
    textbookId: _p2Id,
    chapterOrder: 5,
    printedChapterNumber: 9,
    promptEn:
        'A dentist holds a concave mirror of focal length −10 cm at a distance of 5 cm from a tooth. What image does the dentist see?',
    contextDisplay: '1/v + 1/u = 1/f',
    options: [
      'Real, inverted, same size at −10 cm',
      'Virtual, erect, twice as large behind mirror (+10 cm)',
      'Virtual, erect, diminished at +3.3 cm',
      'Real, enlarged at −20 cm',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.numerical,
    explanationEn:
        '1/v = −1/10 − 1/(−5) = +1/10 ⇒ v = +10 cm. Magnification m = −v/u = −10/(−5) = +2 (virtual, erect, enlarged).',
    crossChapterRefs: [9, 10],
  ),

  // ================= Chapter 10: The Human Eye and the Colourful World =================
  AssessmentQuestion(
    id: 'sa_c10_ch10_q1',
    textbookId: _p2Id,
    chapterOrder: 6,
    printedChapterNumber: 10,
    promptEn:
        'When stepping from bright sunlight into a dim cinema hall, which muscular structure expands the pupil so more light enters the eye?',
    contextDisplay: 'Light control',
    options: ['Retina', 'Iris', 'Cornea', 'Optic nerve'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'The iris controls the size of the pupil, widening in dim light and narrowing in bright light.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch10_q2',
    textbookId: _p2Id,
    chapterOrder: 6,
    printedChapterNumber: 10,
    promptEn:
        'After a glass prism splits sunlight into a VIBGYOR spectrum, an identical inverted glass prism is placed in its path. What emerges from the second prism?',
    contextDisplay: 'Two-prism setup',
    options: [
      'A wider 14-colour spectrum',
      'A beam of white light',
      'Only pure red light',
      'Only pure violet light',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'Newton’s inverted-prism experiment recombines the dispersed spectrum back into white light.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch10_q3',
    textbookId: _p2Id,
    chapterOrder: 6,
    printedChapterNumber: 10,
    promptEn:
        'An older person can read highway signboards clearly but must hold a newspaper far away from their eyes to see letters sharply. Which defect and corrective lens apply?',
    contextDisplay: 'Near image behind retina',
    options: [
      'Myopia — concave lens',
      'Hypermetropia — convex lens',
      'Cataract — plain glass',
      'Myopia — cylindrical lens',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.conceptual,
    explanationEn:
        'In hypermetropia (far-sightedness), near-object rays focus behind the retina; a converging (convex) lens supplies extra bending power.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch10_q4',
    textbookId: _p2Id,
    chapterOrder: 6,
    printedChapterNumber: 10,
    promptEn:
        'A myopic student can see objects clearly only up to 2.0 m away. Linking lens power (Ch. 9) to eye defects (Ch. 10), which spectacle prescription restores distant vision?',
    contextDisplay: 'Far point = 2.0 m',
    options: [
      'Convex lens, +0.5 D',
      'Concave lens, −0.5 D',
      'Concave lens, −2.0 D',
      'Convex lens, +2.0 D',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.numerical,
    explanationEn:
        'A concave lens must image distant objects (∞) at v = −2.0 m, so f = −2.0 m and P = 1/(−2.0) = −0.5 D.',
    crossChapterRefs: [10, 9],
  ),

  // ================= Chapter 11: Electricity =================
  AssessmentQuestion(
    id: 'sa_c10_ch11_q1',
    textbookId: _p1Id,
    chapterOrder: 5,
    printedChapterNumber: 11,
    promptEn:
        'If the cross-sectional area of a uniform metallic wire is doubled while its length and material stay unchanged, what happens to its resistance?',
    contextDisplay: 'R = ρ l / A',
    options: [
      'Becomes one-half',
      'Becomes double',
      'Becomes four times',
      'Remains unchanged',
    ],
    answerIndex: 0,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'Resistance is inversely proportional to cross-sectional area (R ∝ 1/A), so doubling A cuts R in half.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch11_q2',
    textbookId: _p1Id,
    chapterOrder: 5,
    printedChapterNumber: 11,
    promptEn:
        'Two 6 Ω resistors are connected in parallel, and that pair is connected in series with a 3 Ω resistor across a 12 V battery. What is the total current drawn from the battery?',
    contextDisplay: '(6 Ω || 6 Ω) + 3 Ω',
    options: ['1 A', '2 A', '3 A', '4 A'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.numerical,
    explanationEn:
        '6 Ω || 6 Ω = 3 Ω. Total series resistance = 3 + 3 = 6 Ω. Current I = V/R = 12/6 = 2 A.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch11_q3',
    textbookId: _p1Id,
    chapterOrder: 5,
    printedChapterNumber: 11,
    promptEn:
        'How much work is done in moving 3 C of charge between two points maintained at a potential difference of 15 V?',
    contextDisplay: 'W = V × Q',
    options: ['5 J', '18 J', '45 J', '90 J'],
    answerIndex: 2,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.numerical,
    explanationEn:
        'From V = W/Q, work done W = 15 V × 3 C = 45 J.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch11_q4',
    textbookId: _p1Id,
    chapterOrder: 5,
    printedChapterNumber: 11,
    promptEn:
        'Two appliances rated 1100 W and 660 W at 220 V are switched on together in parallel. What total current flows, and is a 5 A fuse sufficient (linking Ch. 11 & Ch. 12)?',
    contextDisplay: 'I = (P₁ + P₂) / V',
    options: [
      '4 A — safe on a 5 A fuse',
      '8 A — blows a 5 A fuse; needs a 15 A line',
      '12 A — safe on a 5 A fuse',
      '2 A — works with any fuse',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.problemSolving,
    explanationEn:
        'I₁ = 1100/220 = 5 A and I₂ = 660/220 = 3 A ⇒ total I = 8 A. An 8 A load melts a 5 A fuse and requires a higher-rated (15 A) domestic circuit.',
    crossChapterRefs: [11, 12],
  ),

  // ================= Chapter 12: Magnetic Effects of Electric Current =================
  AssessmentQuestion(
    id: 'sa_c10_ch12_q1',
    textbookId: _p1Id,
    chapterOrder: 6,
    printedChapterNumber: 12,
    promptEn:
        'Compare the magnetic field produced by a straight current-carrying wire at a point 2 cm away versus a point 10 cm away.',
    contextDisplay: 'Concentric field lines',
    options: [
      'Stronger at 10 cm because circles are larger',
      'Stronger at 2 cm because field lines are closer together',
      'Equal strength at both points',
      'Zero at 2 cm',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'Magnetic field strength around a straight wire decreases as distance increases; closer concentric circles at 2 cm indicate a stronger field.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch12_q2',
    textbookId: _p1Id,
    chapterOrder: 6,
    printedChapterNumber: 12,
    promptEn:
        'In Activity 12.7, a current-carrying aluminium rod suspended inside a horse-shoe magnet swings to the left. If the battery terminals are reversed without moving the magnet, what happens?',
    contextDisplay: 'Force in B-field',
    options: [
      'The rod swings to the right (force reverses)',
      'The rod stays completely stationary',
      'The rod swings twice as far to the left',
      'The magnet loses its poles',
    ],
    answerIndex: 0,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.application,
    explanationEn:
        'By Fleming’s left-hand rule, reversing the current direction while keeping B constant reverses the direction of the mechanical force.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch12_q3',
    textbookId: _p1Id,
    chapterOrder: 6,
    printedChapterNumber: 12,
    promptEn:
        'Why do household electric irons and refrigerators have a three-pin plug connected to a green earth wire alongside parallel 220 V wiring?',
    contextDisplay: 'Domestic safety',
    options: [
      'To double the supply voltage to 440 V',
      'To send any leakage current on metallic bodies safely to ground, preventing severe shocks',
      'To replace the neutral wire permanently',
      'To reduce energy bills by half',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.conceptual,
    explanationEn:
        'The green earth wire provides a low-resistance path straight to ground so accidental live-wire contact with metal casings cannot electrocute the user.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch12_q4',
    textbookId: _p1Id,
    chapterOrder: 6,
    printedChapterNumber: 12,
    promptEn:
        'A 1.5 kW toaster and a 2.2 kW geyser are plugged simultaneously into one 220 V power socket protected by a 15 A fuse. What occurs and why?',
    contextDisplay: '3.7 kW on 220 V, 15 A',
    options: [
      'Both run safely because I ≈ 10 A',
      'Total current is ≈ 16.8 A (> 15 A), overloading the circuit and melting the fuse',
      'The voltage drops safely to 110 V',
      'The earth wire supplies the missing 1.8 A',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.problemSolving,
    explanationEn:
        'Total power = 1500 + 2200 = 3700 W. Current I = 3700 / 220 ≈ 16.8 A, which exceeds the 15 A rating and triggers the fuse to prevent fire.',
    crossChapterRefs: [12, 11],
  ),

  // ================= Chapter 13: Our Environment =================
  AssessmentQuestion(
    id: 'sa_c10_ch13_q1',
    textbookId: _p2Id,
    chapterOrder: 7,
    printedChapterNumber: 13,
    promptEn:
        'If all decomposers (bacteria and fungi) vanished from a natural forest ecosystem, what would happen to the soil and plants?',
    contextDisplay: 'Nutrient cycling',
    options: [
      'Soil fertility would double rapidly',
      'Dead wastes would pile up and inorganic nutrients would stop returning to the soil',
      'Plants would begin hunting herbivores',
      'Rainfall would stop permanently',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.easy,
    type: QuestionType.conceptual,
    explanationEn:
        'Decomposers break down dead organic matter into simple inorganic nutrients that plants absorb from soil.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch13_q2',
    textbookId: _p2Id,
    chapterOrder: 7,
    printedChapterNumber: 13,
    promptEn:
        'In the food chain Grass → Grasshopper → Frog → Snake, if frogs contain 250 J of available energy, estimate the energy stored in the grass using the 10% rule.',
    contextDisplay: 'Reverse 10% rule',
    options: ['2,500 J', '25,000 J', '250,000 J', '25 J'],
    answerIndex: 1,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.numerical,
    explanationEn:
        'Moving back two trophic steps: Frogs (250 J) ← Grasshoppers (2,500 J) ← Grass (25,000 J).',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch13_q3',
    textbookId: _p2Id,
    chapterOrder: 7,
    printedChapterNumber: 13,
    promptEn:
        'Why is ozone described as both dangerous near ground level and essential in the upper atmosphere?',
    contextDisplay: 'Ozone (O₃)',
    options: [
      'It is poisonous when inhaled on Earth, yet shields living organisms from harmful UV radiation aloft',
      'It turns into oxygen only in winter',
      'It warms the oceans and freezes clouds',
      'It is biodegradable only in cities',
    ],
    answerIndex: 0,
    difficulty: QuestionDifficulty.medium,
    type: QuestionType.conceptual,
    explanationEn:
        'Ground-level O₃ is a toxic pollutant, whereas stratospheric O₃ absorbs skin-cancer-causing ultraviolet radiation.',
  ),
  AssessmentQuestion(
    id: 'sa_c10_ch13_q4',
    textbookId: _p2Id,
    chapterOrder: 7,
    printedChapterNumber: 13,
    promptEn:
        'Trace pesticides run off fields into a pond, entering aquatic plants (producers) during water/mineral uptake. Why are humans who eat big fish from that pond at greatest risk?',
    contextDisplay: 'Uptake → Food chain',
    options: [
      'Pesticides vanish before reaching small fish',
      'Non-degradable chemicals cannot be broken down or excreted, so they biomagnify highest at the top trophic level',
      'Big fish convert pesticides into vitamins',
      'Cooking removes 100% of pesticides automatically',
    ],
    answerIndex: 1,
    difficulty: QuestionDifficulty.hard,
    type: QuestionType.application,
    explanationEn:
        'Because pesticides are non-biodegradable and persist inside tissues, each step up the food chain multiplies their concentration, reaching peak levels in top consumers like humans.',
    crossChapterRefs: [13, 5],
  ),
];

/// Verified Subject Assessment specification for Class 10 English Science.
/// Covers all 13 chapters across both newer registered English textbook parts.
const SubjectAssessmentSpec kC10EnScienceSubjectAssessment =
    SubjectAssessmentSpec(
      id: 'c10_en_science_assessment_v1',
      subjectId: 'science',
      studentClass: 10,
      medium: TextbookMedium.en,
      titleEn: 'Class 10 Science — Subject Assessment',
      descriptionEn:
          'An optional, balanced assessment covering all 13 verified English-medium chapters across Part 1 and Part 2. Every attempt selects 2 questions per chapter (26 total) across Easy, Medium, and Hard levels, with instant chapter-wise analysis and answer explanations.',
      chapters: kC10EnScienceChapters,
      questions: kC10EnScienceAssessmentQuestions,
      defaultQuestionCount: 26,
      suggestedDurationMinutes: 26,
    );
