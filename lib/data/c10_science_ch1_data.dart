import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Karnataka State Board Class 10 Science
/// (Newer KTBS/DSERT standalone English Part 1, 2026-27 filename):
/// - Textbook ID: `ktbs_c10_en_science_p1_2026_27`
/// - Printed chapter number: `1` (`order: 1`)
/// - DIKSHA source ID: `do_314669094799843328114` (PDF pp. 1–16, QR `1064CH01`)
///
/// NOTE:
/// - All explanations, examples, practice prompts, and MCQs are original
///   content aligned strictly to the verified English textbook structure.
/// - Kannada fields are intentionally left empty (`''`) because the Kannada
///   edition is NOT implemented in this task; never substitute fabricated text.
const ChapterLearningContent c10ScienceCh1En = ChapterLearningContent(
  id: 'c10_en_sci_p1_2627_ch1',
  textbookId: 'ktbs_c10_en_science_p1_2026_27',
  chapterOrder: 1,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 1: Chemical Reactions and Equations',
  summaryKn: '',
  summaryEn:
      'A chemical reaction transforms starting substances (reactants) into new '
      'substances (products) with different properties. In this chapter, you '
      'will learn how to spot reactions, write and balance chemical equations '
      'with physical state symbols, classify the five main reaction types '
      '(combination, decomposition, displacement, double displacement, and '
      'redox), and explain corrosion and rancidity in everyday life.',

  // -------------------------------------------------------------------------
  // 8 Learning Sections (aligned to textbook pp. 1–13)
  // -------------------------------------------------------------------------
  concepts: [
    ChapterConcept(
      emoji: '🧪',
      titleKn: '',
      titleEn: '1. Recognizing Chemical Reactions & Writing Equations (pp. 1–3)',
      detailKn: '',
      detailEn:
          'When a chemical change occurs, the identity and properties of the '
          'initial substance change. Four visible clues indicate a reaction '
          '(Activities 1.1–1.3):\n'
          '• Change in state\n'
          '• Change in colour\n'
          '• Evolution of a gas (bubbles)\n'
          '• Change in temperature (warmer or cooler)\n\n'
          'Key terms:\n'
          '• Reactants: substances undergoing change (left-hand side, LHS).\n'
          '• Products: new substances formed (right-hand side, RHS).\n'
          '• Word-equation: Magnesium + Oxygen → Magnesium oxide  (Eq. 1.1)\n'
          '• Skeletal equation: unbalanced formula form, e.g. Mg + O₂ → MgO  (Eq. 1.2)\n'
          '• Zinc + Sulphuric acid → Zinc sulphate + Hydrogen: Zn + H₂SO₄ → ZnSO₄ + H₂  (Eq. 1.3)\n\n'
          'Activity observations:\n'
          '• Act. 1.1: Cleaned magnesium ribbon burns with a dazzling white '
          'flame, leaving white MgO powder.\n'
          '• Act. 1.2: Mixing lead nitrate and potassium iodide solutions forms '
          'an insoluble precipitate.\n'
          '• Act. 1.3: Zinc granules in dilute HCl or H₂SO₄ release hydrogen '
          'gas bubbles and warm the flask.\n\n'
          'Recap: Chemical equations shorten word descriptions into clear '
          'formulae separated by an arrow pointing from reactants to products.',
    ),
    ChapterConcept(
      emoji: '⚖️',
      titleKn: '',
      titleEn: '2. Balancing Equations & Physical State Symbols (pp. 3–5)',
      detailKn: '',
      detailEn:
          'By the law of conservation of mass, atoms are neither created nor '
          'destroyed in a chemical reaction. Every element must have the same '
          'atom count on both LHS and RHS.\n\n'
          'CRITICAL RULE: Never change subscripts inside chemical formulae '
          'while balancing—only adjust whole-number coefficients in front of '
          'each formula (hit-and-trial method).\n\n'
          'Worked example — Iron + Steam (Eqs. 1.4–1.10):\n'
          '• Skeleton: [Fe] + [H₂O] → [Fe₃O₄] + [H₂]  (boxes protect formulae)\n'
          '• Initial atom counts: Fe (1 vs 3), H (2 vs 2), O (1 vs 4)\n'
          '• Step 1 (Balance O): put 4 before H₂O → [Fe] + 4[H₂O] → [Fe₃O₄] + [H₂]\n'
          '• Step 2 (Balance H): 8 H on LHS → put 4 before H₂ → [Fe] + 4[H₂O] → [Fe₃O₄] + 4[H₂]\n'
          '• Step 3 (Balance Fe): 3 Fe on RHS → put 3 before Fe → 3Fe + 4H₂O → Fe₃O₄ + 4H₂\n'
          '• Final check: 3 Fe, 8 H, 4 O on BOTH sides.\n'
          '• Add physical states: 3Fe(s) + 4H₂O(g) → Fe₃O₄(s) + 4H₂(g)  (Eq. 1.10)\n\n'
          'Physical state symbols: (s) solid, (l) liquid, (g) gas, (aq) aqueous '
          '(dissolved in water). Note H₂O(g) specifically denotes steam.\n\n'
          'Arrow conditions show required pressure, temperature, light, or catalyst:\n'
          '• CO(g) + 2H₂(g) —(340 atm)→ CH₃OH(l)  (Eq. 1.11)\n'
          '• 6CO₂(aq) + 12H₂O(l) —(Sunlight / Chlorophyll)→ C₆H₁₂O₆(aq) + 6O₂(aq) + 6H₂O(l)  (Eq. 1.12)\n\n'
          'Recap: A complete balanced equation shows equal atoms, physical '
          'states, and essential reaction conditions.',
    ),
    ChapterConcept(
      emoji: '🔥',
      titleKn: '',
      titleEn: '3. Combination & Exothermic Reactions (pp. 6–7)',
      detailKn: '',
      detailEn:
          'In a combination reaction, two or more reactants (elements or '
          'compounds) join to form a single product:  A + B → AB.\n'
          'Reactions that release heat energy along with products are called '
          'exothermic reactions.\n\n'
          'Key equations:\n'
          '• Act. 1.4 (quick lime + water): CaO(s) + H₂O(l) → Ca(OH)₂(aq) + Heat  (Eq. 1.13)\n'
          '  Observation: The beaker feels hot as slaked lime forms vigorously.\n'
          '• Whitewashing hardening: Ca(OH)₂(aq) + CO₂(g) → CaCO₃(s) + H₂O(l)  (Eq. 1.14)\n'
          '• Burning of coal: C(s) + O₂(g) → CO₂(g)  (Eq. 1.15)\n'
          '• Formation of water: 2H₂(g) + O₂(g) → 2H₂O(l)  (Eq. 1.16)\n'
          '• Burning of natural gas: CH₄(g) + 2O₂(g) → CO₂(g) + 2H₂O(g)  (Eq. 1.17)\n'
          '• Respiration (exothermic): C₆H₁₂O₆(aq) + 6O₂(aq) → 6CO₂(aq) + 6H₂O(l) + energy  (Eq. 1.18)\n'
          '• Compost formation from vegetable matter is also exothermic.\n\n'
          'Recap: Combination joins reactants into one product; exothermic '
          'processes release heat energy into the surroundings.',
    ),
    ChapterConcept(
      emoji: '⚡',
      titleKn: '',
      titleEn: '4. Decomposition & Endothermic Reactions (pp. 8–10)',
      detailKn: '',
      detailEn:
          'Decomposition is the opposite of combination: a single reactant '
          'breaks down into two or more simpler products (AB → A + B). Because '
          'breaking bonds requires energy (heat, electricity, or light), '
          'decomposition reactions are endothermic (energy-absorbing).\n\n'
          '1. Thermal decomposition (by heat):\n'
          '• Act. 1.5: 2FeSO₄(s) —(Heat)→ Fe₂O₃(s) + SO₂(g) + SO₃(g)  (Eq. 1.19)\n'
          '  Observation: Green crystals lose water and change colour; burning '
          'sulphur odour is detected by gently wafting.\n'
          '• Limestone heating: CaCO₃(s) —(Heat)→ CaO(s) + CO₂(g)  (Eq. 1.20)\n'
          '• Act. 1.6: 2Pb(NO₃)₂(s) —(Heat)→ 2PbO(s) + 4NO₂(g) + O₂(g)  (Eq. 1.21)\n'
          '  Observation: Brown fumes of nitrogen dioxide (NO₂) evolve.\n\n'
          '2. Electrolytic decomposition (by electricity):\n'
          '• Act. 1.7 (electrolysis of acidified water, 6 V battery, graphite rods):\n'
          '  2H₂O(l) —(Electricity)→ 2H₂(g) + O₂(g)\n'
          '  Observation: Gas volume at the cathode (H₂) is double the volume at '
          'the anode (O₂) because water contains H and O in a 2:1 ratio.\n\n'
          '3. Photolytic decomposition (by sunlight):\n'
          '• Act. 1.8: 2AgCl(s) —(Sunlight)→ 2Ag(s) + Cl₂(g)  (Eq. 1.22)\n'
          '  Observation: White silver chloride turns grey.\n'
          '• Black-and-white photography: 2AgBr(s) —(Sunlight)→ 2Ag(s) + Br₂(g)  (Eq. 1.23)\n\n'
          '• Unnumbered Act. (p. 10): Mixing Ba(OH)₂ and NH₄Cl absorbs heat '
          'from the surroundings, making the tube feel cold (endothermic).\n\n'
          'Recap: One compound splits into simpler products using heat, '
          'electricity, or light.',
    ),
    ChapterConcept(
      emoji: '🧲',
      titleKn: '',
      titleEn: '5. Displacement Reactions (pp. 10–11)',
      detailKn: '',
      detailEn:
          'In a displacement reaction, a more reactive element removes (displaces) '
          'a less reactive element from its compound:  A + BC → AC + B.\n\n'
          'Activity 1.9 (iron nails in CuSO₄ solution for ~20 minutes):\n'
          '• Observation: The bright blue CuSO₄ solution fades to pale green '
          '(FeSO₄), and the immersed iron nail gets a brownish copper coating.\n'
          '• Equation (1.24): Fe(s) + CuSO₄(aq) → FeSO₄(aq) + Cu(s)\n\n'
          'Other textbook displacement reactions:\n'
          '• Eq. (1.25): Zn(s) + CuSO₄(aq) → ZnSO₄(aq) + Cu(s)\n'
          '• Eq. (1.26): Pb(s) + CuCl₂(aq) → PbCl₂(aq) + Cu(s)\n'
          '• Exercise Q14 (silver recovery): Cu(s) + 2AgNO₃(aq) → Cu(NO₃)₂(aq) + 2Ag(s)\n\n'
          'Why it happens: Iron, zinc, and lead are more reactive than copper, '
          'so they displace copper from its salt solutions.\n\n'
          'Recap: A more reactive element takes the place of a less reactive '
          'one, often producing clear metal/solution colour changes.',
    ),
    ChapterConcept(
      emoji: '🔄',
      titleKn: '',
      titleEn: '6. Double Displacement & Precipitation Reactions (pp. 11–12)',
      detailKn: '',
      detailEn:
          'In a double displacement reaction, ions are exchanged between two '
          'reacting compounds in aqueous solution:  AB + CD → AD + CB.\n\n'
          'An insoluble solid formed when two clear solutions mix is called a '
          'precipitate, and any reaction that forms one is a precipitation '
          'reaction.\n\n'
          'Activity 1.10 (Na₂SO₄ + BaCl₂):\n'
          '• Observation: A white insoluble precipitate of barium sulphate '
          'settles immediately.\n'
          '• Equation (1.27): Na₂SO₄(aq) + BaCl₂(aq) → BaSO₄(s) + 2NaCl(aq)\n'
          '• Ion exchange: SO₄²⁻ and Cl⁻ swap partners between Na⁺ and Ba²⁺; '
          'NaCl stays dissolved in water.\n\n'
          'Recall Activity 1.2 (p. 12):\n'
          '• Pb(NO₃)₂(aq) + 2KI(aq) → PbI₂(s) + 2KNO₃(aq)\n'
          '  Forms a yellow precipitate of lead(II) iodide (PbI₂) via double '
          'displacement.\n\n'
          'Recap: Double displacement swaps ions between two compounds; if an '
          'insoluble product appears, it is also a precipitation reaction.',
    ),
    ChapterConcept(
      emoji: '🔀',
      titleKn: '',
      titleEn: '7. Oxidation, Reduction & Redox Reactions (pp. 12–13)',
      detailKn: '',
      detailEn:
          'Definitions based on oxygen and hydrogen:\n'
          '• Oxidation: gain of oxygen OR loss of hydrogen.\n'
          '• Reduction: loss of oxygen OR gain of hydrogen.\n'
          '• Redox (oxidation–reduction) reaction: one reactant is oxidised '
          'while the other is reduced at the same time.\n\n'
          'Activity 1.11 (heating copper powder in air):\n'
          '• Observation: Brown copper becomes coated with black copper(II) '
          'oxide (CuO) because oxygen is added to copper.\n'
          '• Equation (1.28): 2Cu + O₂ —(Heat)→ 2CuO  (Cu is oxidised)\n\n'
          'Passing H₂ over heated CuO (Eqs. 1.29–1.30):\n'
          '• CuO + H₂ —(Heat)→ Cu + H₂O\n'
          '• CuO loses oxygen → REDUCED to Cu.\n'
          '• H₂ gains oxygen → OXIDISED to H₂O.\n'
          '• The black coating turns reddish-brown again.\n\n'
          'More textbook redox reactions:\n'
          '• Eq. (1.31): ZnO + C → Zn + CO  (ZnO reduced; C oxidised)\n'
          '• Eq. (1.32): MnO₂ + 4HCl → MnCl₂ + 2H₂O + Cl₂  (MnO₂ reduced; HCl oxidised)\n'
          '• Recall Act. 1.1 (p. 13): 2Mg + O₂ → 2MgO  (Mg oxidised)\n'
          '• In-text p. 13: 4Na(s) + O₂(g) → 2Na₂O(s)  (Na oxidised; O₂ reduced)\n\n'
          'Recap: Oxidation and reduction always occur together in redox '
          'reactions—spot which substance gains/loses O or H.',
    ),
    ChapterConcept(
      emoji: '🛡️',
      titleKn: '',
      titleEn: '8. Everyday Oxidation: Corrosion & Rancidity (p. 13)',
      detailKn: '',
      detailEn:
          'Slow, unwanted oxidation affects both metals and food items.\n\n'
          '1. Corrosion (Sec. 1.3.1):\n'
          'When metals are attacked by moisture, oxygen, acids, or air, they '
          'corrode slowly and weaken.\n'
          '• Iron: reddish-brown flaky coating called rust.\n'
          '• Silver: black coating (tarnish).\n'
          '• Copper: green coating.\n'
          'Damage affects bridges, car bodies, railings, and ships. '
          'Prevention: painting, oiling/greasing, keeping dry, or coating '
          'with less-affected materials.\n\n'
          '2. Rancidity (Sec. 1.3.2):\n'
          'When fats and oils in food are oxidised over time, they turn rancid—'
          'their smell and taste change.\n'
          'Prevention:\n'
          '• Adding antioxidants (substances that slow oxidation).\n'
          '• Storing food in airtight containers.\n'
          '• Flushing sealed chip packets with unreactive nitrogen gas (N₂) '
          'instead of oxygen.\n\n'
          'Recap: Blocking air (oxygen) and moisture slows both corrosion of '
          'metals and rancidity of oily foods.',
    ),
  ],

  // -------------------------------------------------------------------------
  // 10 Visual Reference Cards (structured text/card visuals)
  // -------------------------------------------------------------------------
  learningItems: [
    LearningItem(
      id: 'c10_ch1_v1',
      symbol: '4 Clues',
      sound: 'Reaction signs',
      word: 'State · Colour · Gas · Heat',
      wordKn: '',
      wordEn: 'State · Colour · Gas · Heat',
      meaning: 'Visible indicators that a chemical reaction has taken place',
      descriptionKn: '',
      descriptionEn: 'Four signs of chemical change (Activities 1.1–1.3)',
      emoji: '🔎',
    ),
    LearningItem(
      id: 'c10_ch1_v2',
      symbol: 'LHS → RHS',
      sound: 'Equation anatomy',
      word: 'Reactants → Products',
      wordKn: '',
      wordEn: 'Reactants → Products',
      meaning: 'Arrow points from starting materials to new substances',
      descriptionKn: '',
      descriptionEn: 'States: (s) solid, (l) liquid, (g) gas, (aq) aqueous',
      emoji: '➡️',
    ),
    LearningItem(
      id: 'c10_ch1_v3',
      symbol: '3Fe + 4H₂O',
      sound: 'Balanced atoms',
      word: '→ Fe₃O₄ + 4H₂',
      wordKn: '',
      wordEn: '→ Fe₃O₄ + 4H₂',
      meaning: '3 Fe, 8 H, 4 O on both sides',
      descriptionKn: '',
      descriptionEn: 'LHS: Fe=3, H=8, O=4  |  RHS: Fe=3, H=8, O=4',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_ch1_v4',
      symbol: 'A+B ⇌ AB',
      sound: 'Opposite types',
      word: 'Combination vs Decomposition',
      wordKn: '',
      wordEn: 'Combination vs Decomposition',
      meaning: 'Join into 1 product vs split 1 reactant',
      descriptionKn: '',
      descriptionEn: 'Combination: A + B → AB  |  Decomposition: AB → A + B',
      emoji: '🧩',
    ),
    LearningItem(
      id: 'c10_ch1_v5',
      symbol: 'Heat ±',
      sound: 'Energy flow',
      word: 'Exothermic vs Endothermic',
      wordKn: '',
      wordEn: 'Exothermic vs Endothermic',
      meaning: 'Releases heat vs absorbs energy',
      descriptionKn: '',
      descriptionEn: 'Exo: releases heat (CaO+H₂O) | Endo: absorbs (CaCO₃+heat)',
      emoji: '🌡️',
    ),
    LearningItem(
      id: 'c10_ch1_v6',
      symbol: '2 : 1',
      sound: 'Water electrolysis',
      word: 'H₂ (Cathode) : O₂ (Anode)',
      wordKn: '',
      wordEn: 'H₂ (Cathode) : O₂ (Anode)',
      meaning: 'Hydrogen volume is double oxygen volume',
      descriptionKn: '',
      descriptionEn: '2H₂O(l) —(Electricity)→ 2H₂(g) + O₂(g)  (Act. 1.7)',
      emoji: '⚡',
    ),
    LearningItem(
      id: 'c10_ch1_v7',
      symbol: 'Fe + CuSO₄',
      sound: 'Displacement',
      word: 'Blue → Pale Green + Brown Cu',
      wordKn: '',
      wordEn: 'Blue → Pale Green + Brown Cu',
      meaning: 'Iron displaces copper from solution',
      descriptionKn: '',
      descriptionEn: 'Fe(s) + CuSO₄(aq) → FeSO₄(aq) + Cu(s)  (Act. 1.9)',
      emoji: '🟤',
    ),
    LearningItem(
      id: 'c10_ch1_v8',
      symbol: 'BaSO₄(s)↓',
      sound: 'Precipitation',
      word: 'AB + CD → AD(s)↓ + CB(aq)',
      wordKn: '',
      wordEn: 'AB + CD → AD(s)↓ + CB(aq)',
      meaning: 'White insoluble solid settles out',
      descriptionKn: '',
      descriptionEn: 'Na₂SO₄(aq) + BaCl₂(aq) → BaSO₄(s) + 2NaCl(aq)',
      emoji: '❄️',
    ),
    LearningItem(
      id: 'c10_ch1_v9',
      symbol: '+O / −O',
      sound: 'Redox pair',
      word: 'CuO (Red.) + H₂ (Ox.)',
      wordKn: '',
      wordEn: 'CuO (Red.) + H₂ (Ox.)',
      meaning: 'Oxidation gains O; reduction loses O',
      descriptionKn: '',
      descriptionEn: 'CuO loses O → Cu  |  H₂ gains O → H₂O  (Eq. 1.30)',
      emoji: '🔁',
    ),
    LearningItem(
      id: 'c10_ch1_v10',
      symbol: 'O₂ + H₂O',
      sound: 'Slow oxidation',
      word: 'Corrosion vs Rancidity',
      wordKn: '',
      wordEn: 'Corrosion vs Rancidity',
      meaning: 'Metals weaken vs oily foods spoil',
      descriptionKn: '',
      descriptionEn: 'Iron: paint/oil  |  Chips: antioxidants/N₂ flush',
      emoji: '🛡️',
    ),
  ],

  // -------------------------------------------------------------------------
  // 8 Real-Life Examples (one per section; additional explanatory examples)
  // -------------------------------------------------------------------------
  examples: [
    ChapterExample(
      emoji: '🥛',
      titleKn: '',
      titleEn: 'Example 1 (Sec. 1): Milk Turning to Curd',
      bodyKn: '',
      bodyEn:
          'When warm milk is left with a small spoon of curd overnight, it sets '
          'into a thick sour solid with new properties—a chemical reaction that '
          'cannot be reversed by simple cooling.',
    ),
    ChapterExample(
      emoji: '🍲',
      titleKn: '',
      titleEn: 'Example 2 (Sec. 2): Sealed Pressure Cooker & Conservation of Mass',
      bodyKn: '',
      bodyEn:
          'Just as a sealed cooker keeps the total mass of ingredients the same '
          'before and after cooking, balancing a chemical equation ensures every '
          'atom entering on the left leaves on the right.',
    ),
    ChapterExample(
      emoji: '🧱',
      titleKn: '',
      titleEn: 'Example 3 (Sec. 3): Shiny Finish After Whitewashing',
      bodyKn: '',
      bodyEn:
          'After workers paint a wall with slaked lime Ca(OH)₂(aq), it slowly '
          'reacts with CO₂ from the air over 2–3 days to form a thin, shiny '
          'layer of calcium carbonate (CaCO₃), giving the wall its bright finish.',
    ),
    ChapterExample(
      emoji: '📷',
      titleKn: '',
      titleEn: 'Example 4 (Sec. 4): Black-and-White Photography & Cement Kilns',
      bodyKn: '',
      bodyEn:
          'Sunlight decomposes silver bromide (AgBr) into grey silver metal—the '
          'basis of traditional black-and-white photographic film. In industry, '
          'heating limestone (CaCO₃) produces quick lime (CaO) for cement.',
    ),
    ChapterExample(
      emoji: '🔩',
      titleKn: '',
      titleEn: 'Example 5 (Sec. 5): Iron Tool in Copper Sulphate Spray',
      bodyKn: '',
      bodyEn:
          'If an iron nail or garden tool sits inside a blue copper sulphate '
          'fungicide solution, copper coats the iron with a brownish layer '
          'while the blue colour gradually fades to pale green.',
    ),
    ChapterExample(
      emoji: '🧼',
      titleKn: '',
      titleEn: 'Example 6 (Sec. 6): Insoluble Deposit in Hard Water',
      bodyKn: '',
      bodyEn:
          'Just like Ba²⁺ and SO₄²⁻ swap ions to form insoluble BaSO₄ in '
          'Activity 1.10, mixing soluble salts in hard water can produce '
          'insoluble deposits that do not dissolve back into the liquid.',
    ),
    ChapterExample(
      emoji: '🍳',
      titleKn: '',
      titleEn: 'Example 7 (Sec. 7): Copper Vessel Darkening on a Stove',
      bodyKn: '',
      bodyEn:
          'A shiny brown copper pot gradually develops a dark black outer layer '
          '(CuO) when heated repeatedly in air—the same surface oxidation shown '
          'in Activity 1.11.',
    ),
    ChapterExample(
      emoji: '🥔',
      titleKn: '',
      titleEn: 'Example 8 (Sec. 8): Painted Iron Gates & Nitrogen in Chip Bags',
      bodyKn: '',
      bodyEn:
          'Iron gates and bicycle frames are painted to block oxygen and '
          'moisture from forming rust, while packaged fried chips are flushed '
          'with unreactive nitrogen gas to keep fats from turning rancid.',
    ),
  ],

  // -------------------------------------------------------------------------
  // 12 Chapter-Specific Practice Questions (all 8 sections, tagged E/M/H)
  // -------------------------------------------------------------------------
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy · Sec. 1] Why should a magnesium ribbon be cleaned with sandpaper before burning it in air?',
      hintKn: '',
      hintEn: 'Think about what slowly builds up on exposed magnesium metal.',
      answerKn: '',
      answerEn:
          'Cleaning removes the protective surface layer of magnesium oxide so '
          'that fresh magnesium metal can burn steadily in oxygen.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy · Sec. 1] State the four observable signs that help identify a chemical reaction.',
      hintKn: '',
      hintEn: 'Recall Activities 1.1 (Mg), 1.2 (Pb(NO₃)₂+KI), and 1.3 (Zn+acid).',
      answerKn: '',
      answerEn:
          '1) Change in state, 2) Change in colour, 3) Evolution of a gas, and '
          '4) Change in temperature.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium · Sec. 2] Balance the following skeleton equation without altering subscripts:\n'
          'HNO₃ + Ca(OH)₂ → Ca(NO₃)₂ + H₂O',
      hintKn: '',
      hintEn: 'Match the two nitrate (NO₃) groups on the RHS first.',
      answerKn: '',
      answerEn:
          '2HNO₃ + Ca(OH)₂ → Ca(NO₃)₂ + 2H₂O  (Check: H=4, N=2, O=8, Ca=1 on both sides.)',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard · Sec. 2] Write the balanced chemical equation (with coefficients) for:\n'
          'Barium chloride + Aluminium sulphate → Barium sulphate + Aluminium chloride',
      hintKn: '',
      hintEn: 'There are 3 SO₄ groups in Al₂(SO₄)₃—balance SO₄ and Al first.',
      answerKn: '',
      answerEn:
          '3BaCl₂ + Al₂(SO₄)₃ → 3BaSO₄ + 2AlCl₃  (Check: Ba=3, Cl=6, Al=2, S=3, O=12.)',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy · Sec. 3] A substance "X" is mixed with water for whitewashing. Name "X", write its formula, and write its reaction with water.',
      hintKn: '',
      hintEn: 'Recall Activity 1.4 (quick lime).',
      answerKn: '',
      answerEn:
          'Substance X is quick lime (calcium oxide, CaO). '
          'Reaction: CaO(s) + H₂O(l) → Ca(OH)₂(aq) + Heat (slaked lime).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium · Sec. 3] Why is respiration considered an exothermic reaction?',
      hintKn: '',
      hintEn: 'Look at Eq. (1.18): what besides CO₂ and H₂O is produced?',
      answerKn: '',
      answerEn:
          'During respiration, glucose combines with oxygen inside cells to '
          'produce CO₂, water, and energy (heat) that keeps us warm and powers '
          'body functions: C₆H₁₂O₆(aq) + 6O₂(aq) → 6CO₂(aq) + 6H₂O(l) + energy.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium · Sec. 4] In the electrolysis of water (Activity 1.7), why is the gas volume collected in one test tube double the volume in the other? Name both gases.',
      hintKn: '',
      hintEn: 'Check the ratio of H to O atoms in H₂O.',
      answerKn: '',
      answerEn:
          'Water (H₂O) contains 2 parts hydrogen for every 1 part oxygen '
          '(2H₂O → 2H₂ + O₂). So hydrogen gas (H₂) collected at the cathode has '
          'double the volume of oxygen gas (O₂) collected at the anode.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard · Sec. 4] Write one balanced decomposition equation each using: (a) heat, (b) sunlight, and (c) electricity.',
      hintKn: '',
      hintEn: 'Use Eqs. 1.20 or 1.21, Eq. 1.22 or 1.23, and water electrolysis.',
      answerKn: '',
      answerEn:
          '(a) Heat: CaCO₃(s) —(Heat)→ CaO(s) + CO₂(g)\n'
          '(b) Sunlight: 2AgCl(s) —(Sunlight)→ 2Ag(s) + Cl₂(g)\n'
          '(c) Electricity: 2H₂O(l) —(Electricity)→ 2H₂(g) + O₂(g)',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy · Sec. 5] Explain why the blue colour of copper sulphate solution changes when an iron nail is immersed in it.',
      hintKn: '',
      hintEn: 'Compare the reactivity of iron (Fe) and copper (Cu).',
      answerKn: '',
      answerEn:
          'Iron is more reactive than copper and displaces it from CuSO₄(aq) '
          'to form pale green FeSO₄(aq) while brown copper coats the nail: '
          'Fe(s) + CuSO₄(aq) → FeSO₄(aq) + Cu(s).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium · Sec. 6] When sodium sulphate and barium chloride solutions mix (Activity 1.10), name the white precipitate formed and explain why this is a double displacement reaction.',
      hintKn: '',
      hintEn: 'Swap the negative ions SO₄²⁻ and Cl⁻.',
      answerKn: '',
      answerEn:
          'The white precipitate is insoluble barium sulphate (BaSO₄). It is '
          'double displacement because the two compounds exchange ions: '
          'Na₂SO₄(aq) + BaCl₂(aq) → BaSO₄(s) + 2NaCl(aq).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard · Sec. 7] Identify the substance oxidised and the substance reduced in:\n'
          'MnO₂ + 4HCl → MnCl₂ + 2H₂O + Cl₂',
      hintKn: '',
      hintEn: 'Track oxygen removal from MnO₂ and hydrogen removal from HCl.',
      answerKn: '',
      answerEn:
          'MnO₂ loses oxygen → MnO₂ is REDUCED to MnCl₂.\n'
          'HCl loses hydrogen → HCl is OXIDISED to Cl₂.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy · Sec. 8] Give one practical reason why: (a) iron gates are painted, and (b) packets of fried chips are flushed with nitrogen.',
      hintKn: '',
      hintEn: 'Both prevent unwanted slow oxidation by air.',
      answerKn: '',
      answerEn:
          '(a) Paint blocks oxygen and moisture from reaching iron, preventing '
          'rusting (corrosion).\n'
          '(b) Unreactive nitrogen replaces oxygen inside the bag, preventing '
          'fats/oils from oxidising and becoming rancid.',
    ),
  ],

  // -------------------------------------------------------------------------
  // 16 Chapter-Specific MCQs (2 per section; 5 Easy, 6 Medium, 5 Hard)
  // -------------------------------------------------------------------------
  quizQuestions: [
    // --- Section 1: Recognizing Reactions & Writing Equations ---
    CurriculumQuestion(
      id: 'c10c1_q1',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'In Activity 1.1, when a cleaned magnesium ribbon burns in air, what is the white powder collected in the watch-glass?',
      bigDisplay: 'Mg + O₂ → ?',
      options: [
        'Magnesium carbonate',
        'Magnesium oxide',
        'Magnesium hydroxide',
        'Magnesium sulphate',
      ],
      answerIndex: 1,
      optionFontSize: 16,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Burning magnesium combines with oxygen in air to form white magnesium oxide (MgO) powder.',
    ),
    CurriculumQuestion(
      id: 'c10c1_q2',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'In Activity 1.3, adding dilute sulphuric acid to zinc granules produces gas bubbles. Which gas evolves?',
      bigDisplay: 'Zn + H₂SO₄',
      options: ['Oxygen', 'Carbon dioxide', 'Hydrogen', 'Nitrogen'],
      answerIndex: 2,
      optionFontSize: 16,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Zn + H₂SO₄ → ZnSO₄ + H₂ (Eq. 1.3). Hydrogen gas bubbles evolve and the flask becomes warm.',
    ),

    // --- Section 2: Balancing & Physical State Symbols ---
    CurriculumQuestion(
      id: 'c10c1_q3',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'Which set of coefficients balances the reaction between iron and steam?',
      bigDisplay: '_Fe + _H₂O → Fe₃O₄ + _H₂',
      options: [
        '2, 3, 3',
        '3, 4, 4',
        '3, 2, 4',
        '1, 4, 2',
      ],
      answerIndex: 1,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          '3Fe(s) + 4H₂O(g) → Fe₃O₄(s) + 4H₂(g) gives 3 Fe, 8 H, and 4 O on both sides (Eq. 1.10).',
    ),
    CurriculumQuestion(
      id: 'c10c1_q4',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'While balancing a chemical equation, which rule must NEVER be broken?',
      bigDisplay: '⚖️',
      options: [
        'Count atoms on both sides',
        'Write coefficients in front of formulae',
        'Change subscripts inside a chemical formula',
        'Add physical state symbols at the end',
      ],
      answerIndex: 2,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Changing subscripts alters the substance itself (e.g., H₂O becomes H₂O₂). Only coefficients in front may change.',
    ),

    // --- Section 3: Combination & Exothermic ---
    CurriculumQuestion(
      id: 'c10c1_q5',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'Which substance is produced when quick lime reacts vigorously with water in Activity 1.4?',
      bigDisplay: 'CaO(s) + H₂O(l) → ?',
      options: [
        'CaCO₃ (limestone)',
        'Ca(OH)₂ (slaked lime)',
        'CaCl₂ (calcium chloride)',
        'CaSO₄ (calcium sulphate)',
      ],
      answerIndex: 1,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'CaO(s) + H₂O(l) → Ca(OH)₂(aq) + Heat (Eq. 1.13). It is both a combination and an exothermic reaction.',
    ),
    CurriculumQuestion(
      id: 'c10c1_q6',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'Which reaction correctly explains why a whitewashed wall develops a shiny finish after 2–3 days?',
      bigDisplay: 'Ca(OH)₂ + CO₂ → ?',
      options: [
        'Ca(OH)₂(aq) + CO₂(g) → CaCO₃(s) + H₂O(l)',
        'CaO(s) + CO₂(g) → CaCO₃(s) + H₂(g)',
        'CaCO₃(s) → CaO(s) + CO₂(g)',
        'Ca(OH)₂(aq) → CaO(s) + H₂O(l)',
      ],
      answerIndex: 0,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Slaked lime reacts slowly with CO₂ in air to form a thin, shiny layer of calcium carbonate (CaCO₃) (Eq. 1.14).',
    ),

    // --- Section 4: Decomposition & Endothermic ---
    CurriculumQuestion(
      id: 'c10c1_q7',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'In Activity 1.6, heating lead nitrate powder produces brown fumes. Which gas causes the brown colour?',
      bigDisplay: '2Pb(NO₃)₂ —(Heat)→ ?',
      options: ['O₂', 'NO₂', 'CO₂', 'SO₂'],
      answerIndex: 1,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          '2Pb(NO₃)₂(s) —(Heat)→ 2PbO(s) + 4NO₂(g) + O₂(g) (Eq. 1.21). Nitrogen dioxide (NO₂) forms brown fumes.',
    ),
    CurriculumQuestion(
      id: 'c10c1_q8',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'During electrolysis of water (Activity 1.7), what is the ratio of hydrogen gas volume to oxygen gas volume collected?',
      bigDisplay: '2H₂O(l) —(Elec.)→ ?',
      options: ['1 : 1', '1 : 2', '2 : 1', '3 : 1'],
      answerIndex: 2,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          '2H₂O(l) yields 2 volumes of H₂ at the cathode and 1 volume of O₂ at the anode, giving a 2 : 1 ratio.',
    ),

    // --- Section 5: Displacement Reactions ---
    CurriculumQuestion(
      id: 'c10c1_q9',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'What type of reaction is Fe₂O₃ + 2Al → Al₂O₃ + 2Fe?',
      bigDisplay: 'Fe₂O₃ + 2Al → Al₂O₃ + 2Fe',
      options: [
        'Combination reaction',
        'Double displacement reaction',
        'Decomposition reaction',
        'Displacement reaction',
      ],
      answerIndex: 3,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Aluminium displaces iron from iron(III) oxide, so it is a displacement reaction (Exercise Q2).',
    ),
    CurriculumQuestion(
      id: 'c10c1_q10',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'When an iron nail is dipped in blue CuSO₄ solution for 20 minutes, what colour changes occur?',
      bigDisplay: 'Fe + CuSO₄(aq)',
      options: [
        'Solution turns colourless; nail stays shiny grey',
        'Solution fades to pale green; nail turns brownish',
        'Solution turns dark purple; nail turns white',
        'No change takes place',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Fe displaces Cu to form pale green FeSO₄(aq), depositing brownish copper on the nail (Activity 1.9, Eq. 1.24).',
    ),

    // --- Section 6: Double Displacement & Precipitation ---
    CurriculumQuestion(
      id: 'c10c1_q11',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'Which insoluble white precipitate forms when aqueous Na₂SO₄ and BaCl₂ are mixed in Activity 1.10?',
      bigDisplay: 'Na₂SO₄ + BaCl₂ → ?',
      options: ['NaCl', 'BaSO₄', 'Na₂Cl₂', 'Ba(OH)₂'],
      answerIndex: 1,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Na₂SO₄(aq) + BaCl₂(aq) → BaSO₄(s)↓ + 2NaCl(aq) (Eq. 1.27). BaSO₄ is insoluble and settles as a white precipitate.',
    ),
    CurriculumQuestion(
      id: 'c10c1_q12',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'In the revisited Activity 1.2 reaction between Pb(NO₃)₂(aq) and KI(aq), which pair correctly names the precipitate and reaction type?',
      bigDisplay: 'Pb(NO₃)₂ + 2KI → ?',
      options: [
        'PbI₂ (yellow); double displacement',
        'KNO₃ (white); combination',
        'PbI₂ (black); thermal decomposition',
        'KI (white); single displacement',
      ],
      answerIndex: 0,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Pb(NO₃)₂(aq) + 2KI(aq) → PbI₂(s)↓ + 2KNO₃(aq) exchanges ions to form a yellow precipitate of lead(II) iodide.',
    ),

    // --- Section 7: Oxidation, Reduction & Redox ---
    CurriculumQuestion(
      id: 'c10c1_q13',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'In the reaction CuO + H₂ —(Heat)→ Cu + H₂O, which statement is correct?',
      bigDisplay: 'CuO + H₂ → Cu + H₂O',
      options: [
        'CuO is oxidised; H₂ is reduced',
        'CuO is reduced; H₂ is oxidised',
        'Both CuO and H₂ are oxidised',
        'Both CuO and H₂ are reduced',
      ],
      answerIndex: 1,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'CuO loses oxygen (reduced to Cu) while H₂ gains oxygen (oxidised to H₂O) — Eq. (1.30).',
    ),
    CurriculumQuestion(
      id: 'c10c1_q14',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'Which statements are FALSE about 2PbO(s) + C(s) → 2Pb(s) + CO₂(g)?\n'
          '(a) Lead is getting reduced.  (b) Carbon dioxide is getting oxidised.\n'
          '(c) Carbon is getting oxidised.  (d) Lead oxide is getting reduced.',
      bigDisplay: '2PbO + C → 2Pb + CO₂',
      options: [
        '(a) and (b)',
        '(a) and (c)',
        '(c) and (d)',
        '(b) and (d)',
      ],
      answerIndex: 0,
      optionFontSize: 16,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Lead oxide (not lead) is reduced to Pb, and carbon (not CO₂) is oxidised to CO₂. Therefore (a) and (b) are incorrect (Exercise Q1).',
    ),

    // --- Section 8: Corrosion & Rancidity ---
    CurriculumQuestion(
      id: 'c10c1_q15',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'Why do manufacturers flush sealed bags of potato chips with nitrogen gas?',
      bigDisplay: '🥔 + N₂',
      options: [
        'To add extra salt flavour',
        'To prevent fats/oils from getting oxidised (rancid)',
        'To cause thermal decomposition',
        'To speed up moisture absorption',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Nitrogen is unreactive and displaces oxygen inside the packet, preventing rancidity (Sec. 1.3.2, Exercise Q19).',
    ),
    CurriculumQuestion(
      id: 'c10c1_q16',
      lessonId: 'c10_en_sci_p1_2627_ch1',
      promptKn: '',
      promptEn:
          'Which pair correctly matches a corroded metal with the colour of its surface coating?',
      bigDisplay: 'Ag · Cu · Fe',
      options: [
        'Silver → green; Copper → black',
        'Iron → black; Silver → reddish-brown',
        'Silver → black; Copper → green',
        'Copper → reddish-brown; Iron → green',
      ],
      answerIndex: 2,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'In everyday corrosion (Sec. 1.3.1), iron forms reddish-brown rust, silver develops a black coating, and copper develops a green coating.',
    ),
  ],
);
