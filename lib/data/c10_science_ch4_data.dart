import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 4:
/// `Carbon and its Compounds` (`ktbs_c10_en_science_p2_2024_25`, `order: 2`,
/// DIKSHA `do_3146714911805358081627`, QR `1064CH04`).
/// Note: PDF p. 1 prints `58` (anomaly); PDF pp. 2–21 print `23–42`.
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh4En = ChapterLearningContent(
  id: 'c10_en_sci_p2_2425_ch4',
  textbookId: 'ktbs_c10_en_science_p2_2024_25',
  chapterOrder: 2,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 4: Carbon and its Compounds',
  summaryKn: '',
  summaryEn:
      'Carbon forms the chemical backbone of food, clothes, medicines, fuels, '
      'and all living tissues. In this chapter, you will explore covalent '
      'bonding, allotropes, catenation, hydrocarbons, functional groups, '
      'homologous series, nomenclature, carbon reactions, ethanol, ethanoic '
      'acid, soaps, micelles, and detergents.',
  concepts: [
    ChapterConcept(
      emoji: '⚛️',
      titleKn: '',
      titleEn: '1. Covalent Bonding & Allotropes of Carbon (Sec. 4.1, pp. 23–25)',
      detailKn: '',
      detailEn:
          'Carbon has atomic number 6 (2,4). Losing or gaining 4 electrons is '
          'energetically unfavourable, so carbon SHARES valence electrons to form '
          'COVALENT BONDS.\n'
          '• Single bond: H₂, CH₄ | Double bond: O₂, C₂H₄ | Triple bond: N₂, C₂H₂.\n'
          '• Covalent compounds have low melting/boiling points (weak intermolecular '
          'forces) and are poor conductors of electricity (no charged ions).\n\n'
          'Allotropes of carbon:\n'
          '• Diamond: rigid 3D tetrahedral network — hardest natural substance.\n'
          '• Graphite: layered hexagonal sheets with one free electron per C — '
          'smooth, slippery, good conductor of electricity.\n'
          '• Fullerenes (C-60): football-shaped cage discovered as Buckminsterfullerene.',
    ),
    ChapterConcept(
      emoji: '🔗',
      titleKn: '',
      titleEn: '2. Versatile Nature of Carbon & Hydrocarbons (Sec. 4.2.1–4.2.2, pp. 26–29)',
      detailKn: '',
      detailEn:
          'Two unique properties let carbon form millions of compounds:\n'
          '1. Catenation: ability to bond with other carbon atoms in long straight '
          'chains, branched chains, and rings.\n'
          '2. Tetravalency: valency of 4 lets C bond strongly to C, H, O, N, S, Cl.\n\n'
          'Hydrocarbons (only C & H):\n'
          '• Saturated (single C–C bonds): Alkanes (CₙH₂ₙ₊₂) — methane, ethane.\n'
          '• Unsaturated (double/triple bonds): Alkenes (CₙH₂ₙ) — ethene; '
          'Alkynes (CₙH₂ₙ₋₂) — ethyne.\n'
          '• Structural isomers: same molecular formula, different structures '
          '(e.g., butane C₄H₁₀ has straight & branched isomers).\n'
          '• Rings: cyclohexane (C₆H₁₂, saturated), benzene (C₆H₆, alternating double).',
    ),
    ChapterConcept(
      emoji: '🏷️',
      titleKn: '',
      titleEn: '3. Functional Groups, Homologous Series & Naming (Sec. 4.2.3–4.2.5, pp. 29–33)',
      detailKn: '',
      detailEn:
          'A functional group (heteroatom or group) replaces H and governs the '
          'compound’s chemical properties (Table 4.3–4.4):\n'
          '• Halo (–Cl, –Br): prefix chloro-/bromo- (e.g., chloropropane)\n'
          '• Alcohol (–OH): suffix -ol (e.g., ethanol)\n'
          '• Aldehyde (–CHO): suffix -al (e.g., propanal)\n'
          '• Ketone (>C=O): suffix -one (e.g., propanone)\n'
          '• Carboxylic acid (–COOH): suffix -oic acid (e.g., ethanoic acid)\n'
          '• Double bond (=): -ene | Triple bond (≡): -yne\n\n'
          'Homologous series (Act. 4.2): family sharing a functional group where '
          'consecutive members differ by –CH₂– (molecular mass difference = 14 u). '
          'Chemical properties stay similar; physical properties (MP/BP) rise steadily.',
    ),
    ChapterConcept(
      emoji: '🔥',
      titleKn: '',
      titleEn: '4. Chemical Properties of Carbon Compounds (Sec. 4.3, pp. 33–35)',
      detailKn: '',
      detailEn:
          '1. Combustion (Act. 4.3–4.4): C + O₂ → CO₂ + heat + light; '
          'CH₄ + 2O₂ → CO₂ + 2H₂O + heat + light. Saturated fuels burn with a '
          'clean blue flame; unsaturated fuels (or limited air) give yellow, '
          'sooty flames.\n'
          '2. Oxidation (Act. 4.5): Alcohols convert to carboxylic acids with '
          'oxidising agents:\n'
          '   CH₃CH₂OH —(alk. KMnO₄ + Heat or acid. K₂Cr₂O₇ + Heat)→ CH₃COOH\n'
          '3. Addition (hydrogenation): Unsaturated hydrocarbons add H₂ over Ni/Pd '
          'catalyst to form saturated hydrocarbons (used to turn vegetable oils '
          'into solid fats):\n'
          '   R₂C=CR₂ + H₂ —(Ni)→ R₂CH–CHR₂\n'
          '4. Substitution: Saturated alkanes react with Cl₂ in sunlight:\n'
          '   CH₄ + Cl₂ —(sunlight)→ CH₃Cl + HCl',
    ),
    ChapterConcept(
      emoji: '🧪',
      titleKn: '',
      titleEn: '5. Ethanol: Properties & Reactions (Sec. 4.4.1, pp. 35–36)',
      detailKn: '',
      detailEn:
          'Ethanol (CH₃CH₂OH) is liquid at room temperature, miscible with water, '
          'and used in medicines (tincture of iodine, cough syrups) and tonics. '
          'Denatured alcohol has poisons (like methanol) added to prevent misuse.\n\n'
          'Two key reactions:\n'
          '• With sodium (Act. 4.6): 2Na + 2CH₃CH₂OH → 2CH₃CH₂O⁻Na⁺ + H₂↑ '
          '(sodium ethoxide + hydrogen effervescence).\n'
          '• Dehydration (443 K, hot conc. H₂SO₄ as dehydrating agent):\n'
          '  CH₃–CH₂OH —(Hot Conc. H₂SO₄)→ CH₂=CH₂ + H₂O (ethene).',
    ),
    ChapterConcept(
      emoji: '🍋',
      titleKn: '',
      titleEn: '6. Ethanoic Acid, Esterification & Saponification (Sec. 4.4.2, pp. 37–38)',
      detailKn: '',
      detailEn:
          'Ethanoic acid (CH₃COOH; 5–8% solution = vinegar) is a weak carboxylic '
          'acid (Act. 4.7). Pure ethanoic acid freezes at 290 K (17 °C) — called '
          'glacial acetic acid.\n\n'
          '• Esterification (Act. 4.8): sweet-smelling ester formed with ethanol:\n'
          '  CH₃COOH + CH₃CH₂OH ⇌(Acid) CH₃COOC₂H₅ + H₂O\n'
          '• Saponification (soap-making): ester + NaOH → alcohol + sodium salt:\n'
          '  CH₃COOC₂H₅ —(NaOH)→ C₂H₅OH + CH₃COONa\n'
          '• With base: NaOH + CH₃COOH → CH₃COONa + H₂O\n'
          '• With carbonates/bicarbonates (Act. 4.9, CO₂ turns lime-water milky):\n'
          '  2CH₃COOH + Na₂CO₃ → 2CH₃COONa + H₂O + CO₂\n'
          '  CH₃COOH + NaHCO₃ → CH₃COONa + H₂O + CO₂',
    ),
    ChapterConcept(
      emoji: '🧼',
      titleKn: '',
      titleEn: '7. Soaps, Micelles & Detergents (Sec. 4.5, pp. 38–40)',
      detailKn: '',
      detailEn:
          'Soaps are Na/K salts of long-chain carboxylic acids. Each molecule has '
          'a hydrophilic (water-loving) ionic head and a hydrophobic (oil-loving) '
          'hydrocarbon tail.\n\n'
          'Micelle formation (Fig. 4.12–4.13): in water, tails cluster inward '
          'around oily dirt while ionic heads face outward into water, forming a '
          'stable emulsion that washes dirt away (Act. 4.10).\n\n'
          'Hard water (Act. 4.11–4.12): Ca²⁺ and Mg²⁺ ions react with soap to '
          'form insoluble white curdy precipitate (SCUM), reducing lather. '
          'Detergents (Na salts of sulphonic acids or ammonium salts) do NOT form '
          'scum and stay effective in hard water.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch4_v1',
      symbol: 'Covalent',
      sound: '4 shared e⁻',
      word: 'Diamond · Graphite · C-60',
      wordKn: '',
      wordEn: 'Diamond · Graphite · C-60',
      meaning: 'Allotropes of carbon',
      descriptionKn: '',
      descriptionEn: 'Graphite conducts electricity; diamond is hardest',
      emoji: '💎',
    ),
    LearningItem(
      id: 'c10_ch4_v2',
      symbol: '–CH₂–',
      sound: '14 u step',
      word: 'Homologous Series',
      wordKn: '',
      wordEn: 'Homologous Series',
      meaning: 'Alkanes CₙH₂ₙ₊₂ · Alkenes CₙH₂ₙ',
      descriptionKn: '',
      descriptionEn: 'Same functional group, gradual physical change',
      emoji: '🔗',
    ),
    LearningItem(
      id: 'c10_ch4_v3',
      symbol: 'Groups',
      sound: 'Table 4.3',
      word: '–OH (-ol) · –CHO (-al) · –COOH',
      wordKn: '',
      wordEn: '–OH (-ol) · –CHO (-al) · –COOH',
      meaning: 'Determine chemical properties',
      descriptionKn: '',
      descriptionEn: 'Ketone = –one | Halo = chloro-/bromo-',
      emoji: '🏷️',
    ),
    LearningItem(
      id: 'c10_ch4_v4',
      symbol: 'H₂ + Ni',
      sound: 'Addition',
      word: 'Oil (unsaturated) → Fat',
      wordKn: '',
      wordEn: 'Oil (unsaturated) → Fat',
      meaning: 'Hydrogenation converts = to –',
      descriptionKn: '',
      descriptionEn: 'Saturated hydrocarbons undergo substitution',
      emoji: '🛢️',
    ),
    LearningItem(
      id: 'c10_ch4_v5',
      symbol: 'Esters',
      sound: 'Sweet smell',
      word: 'Acid + Alcohol ⇌ Ester + H₂O',
      wordKn: '',
      wordEn: 'Acid + Alcohol ⇌ Ester + H₂O',
      meaning: 'Used in perfumes & flavourings',
      descriptionKn: '',
      descriptionEn: 'Reverse with NaOH is saponification',
      emoji: '🌸',
    ),
    LearningItem(
      id: 'c10_ch4_v6',
      symbol: 'Micelle',
      sound: 'Soap cluster',
      word: 'Ionic head out · Oil tail in',
      wordKn: '',
      wordEn: 'Ionic head out · Oil tail in',
      meaning: 'Lifts greasy dirt into water',
      descriptionKn: '',
      descriptionEn: 'Soap forms scum in hard water; detergents do not',
      emoji: '🧼',
    ),
    LearningItem(
      id: 'c10_ch4_v7',
      symbol: '443 K',
      sound: 'Dehydration',
      word: 'C₂H₅OH → CH₂=CH₂ + H₂O',
      wordKn: '',
      wordEn: 'C₂H₅OH → CH₂=CH₂ + H₂O',
      meaning: 'Hot conc. H₂SO₄ removes water',
      descriptionKn: '',
      descriptionEn: 'Forms unsaturated ethene from ethanol',
      emoji: '🧪',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🍳',
      titleKn: '',
      titleEn: 'Example 1: Blue vs. Yellow Sooty Gas-Stove Flame',
      bodyKn: '',
      bodyEn:
          'When stove air-holes are open, LPG gets enough oxygen and burns with '
          'a clean blue flame. If holes are blocked, incomplete combustion yields '
          'a yellow sooty flame that blackens cooking vessels (Activity 4.4).',
    ),
    ChapterExample(
      emoji: '🥗',
      titleKn: '',
      titleEn: 'Example 2: Vegetable Oils vs. Animal Fats',
      bodyKn: '',
      bodyEn:
          'Vegetable oils have long unsaturated carbon chains (healthier for '
          'cooking), whereas animal fats generally contain saturated chains. '
          'Industrial hydrogenation adds H₂ over Ni catalyst to harden oils.',
    ),
    ChapterExample(
      emoji: '🧴',
      titleKn: '',
      titleEn: 'Example 3: Vinegar & Glacial Acetic Acid',
      bodyKn: '',
      bodyEn:
          'A 5–8% solution of ethanoic acid in water is kitchen vinegar used as '
          'a pickle preservative. Pure ethanoic acid solidifies in winter '
          '(290 K), earning the name glacial acetic acid.',
    ),
    ChapterExample(
      emoji: '🚿',
      titleKn: '',
      titleEn: 'Example 4: Washing Clothes in Hard Well Water',
      bodyKn: '',
      bodyEn:
          'Hard water contains dissolved Ca²⁺ and Mg²⁺ salts that turn ordinary '
          'soap into insoluble scum, wasting soap. Synthetic detergents stay '
          'soluble and lather well even in hard water (Activity 4.12).',
    ),
    ChapterExample(
      emoji: '✏️',
      titleKn: '',
      titleEn: 'Example 5: Pencil Lead (Graphite) Conducts Electricity',
      bodyKn: '',
      bodyEn:
          'Unlike diamond, graphite arranges carbon atoms in hexagonal layers '
          'where one valence electron moves freely, allowing it to lubricate '
          'and conduct electricity.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What are the two properties of carbon that lead to the huge number of carbon compounds we see around us?',
      hintKn: '',
      hintEn: 'Think about self-linking and valency 4.',
      answerKn: '',
      answerEn:
          '1. Catenation (forming long chains, branches, and rings by bonding '
          'to other carbon atoms). 2. Tetravalency (valency of 4 allowing strong '
          'covalent bonds with C, H, O, N, S, Cl, etc.).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What is a homologous series? State the formula and mass difference between consecutive members.',
      hintKn: '',
      hintEn: 'Recall Activity 4.2 comparing methanol to butanol.',
      answerKn: '',
      answerEn:
          'A homologous series is a family of carbon compounds with the same '
          'functional group and similar chemical properties. Consecutive members '
          'differ by –CH₂– and 14 u in molecular mass.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why is the conversion of ethanol to ethanoic acid considered an oxidation reaction?',
      hintKn: '',
      hintEn: 'Count the oxygen and hydrogen atoms in CH₃CH₂OH vs. CH₃COOH.',
      answerKn: '',
      answerEn:
          'Converting ethanol (CH₃CH₂OH) to ethanoic acid (CH₃COOH) adds one '
          'oxygen atom and removes two hydrogen atoms, which is oxidation '
          '(carried out by alkaline KMnO₄ or acidified K₂Cr₂O₇).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why is a mixture of oxygen and ethyne burnt for welding instead of a mixture of ethyne and air?',
      hintKn: '',
      hintEn: 'Compare complete vs. incomplete combustion temperature.',
      answerKn: '',
      answerEn:
          'Air provides limited oxygen, causing incomplete combustion with a '
          'sooty flame not hot enough to melt metal. Pure oxygen gives complete '
          'combustion producing the very high temperature needed for welding.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How would you distinguish experimentally between an alcohol and a carboxylic acid?',
      hintKn: '',
      hintEn: 'Recall Activity 4.9 with Na₂CO₃ / NaHCO₃ and litmus.',
      answerKn: '',
      answerEn:
          'Add NaHCO₃ (or Na₂CO₃) to both: the carboxylic acid produces brisk '
          'effervescence of CO₂ gas that turns lime-water milky, and turns blue '
          'litmus red. Alcohol shows no reaction with NaHCO₃ or litmus.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Explain the mechanism of the cleaning action of soaps using micelles.',
      hintKn: '',
      hintEn: 'Describe hydrophilic head, hydrophobic tail, and emulsion.',
      answerKn: '',
      answerEn:
          'A soap molecule has an ionic hydrophilic head (dissolves in water) and '
          'a hydrocarbon hydrophobic tail (dissolves in oil). In water, molecules '
          'surround an oil droplet with tails pointing in and heads facing out to '
          'form a micelle emulsion that lifts dirt off cloth when rinsed.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Write balanced equations for (i) esterification of ethanoic acid with ethanol, and (ii) saponification of the resulting ester.',
      hintKn: '',
      hintEn: 'Acid catalyst forward; NaOH backward.',
      answerKn: '',
      answerEn:
          '(i) CH₃COOH + CH₃CH₂OH ⇌(Acid) CH₃COOC₂H₅ + H₂O\n'
          '(ii) CH₃COOC₂H₅ —(NaOH)→ C₂H₅OH + CH₃COONa',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Why does scum form only when soap is treated with hard water, and how do detergents overcome this?',
      hintKn: '',
      hintEn: 'Mention Ca²⁺ and Mg²⁺ ions.',
      answerKn: '',
      answerEn:
          'Calcium (Ca²⁺) and magnesium (Mg²⁺) ions in hard water react with soap '
          'to precipitate insoluble scum. Detergents (sulphonic/ammonium salts) '
          'do not form insoluble precipitates with Ca²⁺ or Mg²⁺, so they lather '
          'and clean effectively in hard water.',
    ),
  ],
  quizQuestions: [
    // --- Easy (5) ---
    CurriculumQuestion(
      id: 'c10c4_q1',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Ethane, with the molecular formula C₂H₆, has how many covalent bonds?',
      bigDisplay: 'C₂H₆ (Ex. Q1)',
      options: [
        '6 covalent bonds',
        '7 covalent bonds',
        '8 covalent bonds',
        '9 covalent bonds',
      ],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Ethane has 1 C–C bond + 6 C–H bonds = 7 covalent bonds (Ex. Q1).',
    ),
    CurriculumQuestion(
      id: 'c10c4_q2',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Butanone is a four-carbon compound with which functional group?',
      bigDisplay: '-one (Ex. Q2)',
      options: ['Carboxylic acid', 'Aldehyde', 'Ketone', 'Alcohol'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'The suffix “-one” denotes the ketone (>C=O) functional group (Ex. Q2).',
    ),
    CurriculumQuestion(
      id: 'c10c4_q3',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'While cooking, if the bottom of a vessel is getting blackened on the outside, it means that:',
      bigDisplay: 'Ex. Q3',
      options: [
        'Food is not cooked completely',
        'Fuel is not burning completely',
        'Fuel is wet',
        'Fuel is burning completely',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Insufficient air causes incomplete combustion and soot deposition (Ex. Q3).',
    ),
    CurriculumQuestion(
      id: 'c10c4_q4',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'By how much do consecutive members of a homologous series differ in molecular mass?',
      bigDisplay: '–CH₂–',
      options: ['12 u', '14 u', '16 u', '18 u'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'One CH₂ unit adds 12 + 2(1) = 14 u.',
    ),
    CurriculumQuestion(
      id: 'c10c4_q5',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Which allotrope of carbon is a good conductor of electricity?',
      bigDisplay: 'Carbon Allotropes',
      options: ['Diamond', 'Graphite', 'Coal', 'Fullerene only'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Each carbon in graphite bonds to 3 others, leaving a mobile electron to conduct current.',
    ),
    // --- Medium (5) ---
    CurriculumQuestion(
      id: 'c10c4_q6',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Heating ethanol at 443 K with excess concentrated H₂SO₄ produces:',
      bigDisplay: 'Dehydration',
      options: ['Ethanoic acid', 'Ethene + H₂O', 'Methane', 'Sodium ethoxide'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Hot conc. H₂SO₄ acts as a dehydrating agent removing H₂O to form ethene (CH₂=CH₂).',
    ),
    CurriculumQuestion(
      id: 'c10c4_q7',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Which gas evolves when a small piece of sodium is dropped into ethanol (Act. 4.6)?',
      bigDisplay: 'Na + C₂H₅OH',
      options: ['Oxygen', 'Carbon dioxide', 'Hydrogen', 'Nitrogen'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: '2Na + 2CH₃CH₂OH → 2CH₃CH₂O⁻Na⁺ + H₂↑.',
    ),
    CurriculumQuestion(
      id: 'c10c4_q8',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'What is the general formula for alkenes?',
      bigDisplay: 'C=C double bond',
      options: ['CₙH₂ₙ₊₂', 'CₙH₂ₙ', 'CₙH₂ₙ₋₂', 'CₙH₂ₙ₊₁OH'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Alkanes = CₙH₂ₙ₊₂, alkenes = CₙH₂ₙ, alkynes = CₙH₂ₙ₋₂.',
    ),
    CurriculumQuestion(
      id: 'c10c4_q9',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Which catalyst is used in the hydrogenation of vegetable oils to saturated fats?',
      bigDisplay: 'Addition Reaction',
      options: ['Iron', 'Nickel (or Palladium)', 'Copper', 'Zinc'],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Unsaturated oils add H₂ in the presence of nickel or palladium catalyst.',
    ),
    CurriculumQuestion(
      id: 'c10c4_q10',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Which ions in hard water react with soap to form insoluble scum?',
      bigDisplay: 'Hard Water',
      options: ['Na⁺ and K⁺', 'Ca²⁺ and Mg²⁺', 'Cl⁻ and SO₄²⁻', 'H⁺ and OH⁻'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Calcium and magnesium salts precipitate soap as white curdy scum.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10c4_q11',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'The reaction CH₄ + Cl₂ → CH₃Cl + HCl in the presence of sunlight is an example of:',
      bigDisplay: 'Saturated Alkane',
      options: ['Addition', 'Substitution', 'Dehydration', 'Saponification'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Chlorine atom replaces hydrogen one by one — a substitution reaction.',
    ),
    CurriculumQuestion(
      id: 'c10c4_q12',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Which chemical reaction turns an ester back into alcohol and the sodium salt of a carboxylic acid (used to make soap)?',
      bigDisplay: 'CH₃COOC₂H₅ + NaOH',
      options: ['Esterification', 'Saponification', 'Oxidation', 'Combustion'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Alkaline hydrolysis of an ester with NaOH is saponification.',
    ),
    CurriculumQuestion(
      id: 'c10c4_q13',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'How many structural isomers can be drawn for pentane (C₅H₁₂)?',
      bigDisplay: 'C₅H₁₂',
      options: ['2', '3', '4', '5'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Pentane has 3 isomers: n-pentane (straight), isopentane (2-methylbutane), and neopentane (2,2-dimethylpropane).',
    ),
    CurriculumQuestion(
      id: 'c10c4_q14',
      lessonId: 'c10_en_sci_p2_2425_ch4',
      promptKn: '',
      promptEn: 'Which reagent turns ethanol directly into ethanoic acid (Act. 4.5)?',
      bigDisplay: 'CH₃CH₂OH → CH₃COOH',
      options: [
        'Hot conc. H₂SO₄',
        'Alkaline KMnO₄ + Heat',
        'Sodium metal',
        'Chlorine in sunlight',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Alkaline KMnO₄ (or acidified K₂Cr₂O₇) with heat oxidises ethanol to ethanoic acid.',
    ),
  ],
);
