import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 3:
/// `Metals and Non-metals` (`ktbs_c10_en_science_p2_2024_25`, `order: 1`,
/// DIKSHA `do_31467148654573977611596`, PDF/printed pp. 1–21, QR `1064CH03`).
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh3En = ChapterLearningContent(
  id: 'c10_en_sci_p2_2425_ch3',
  textbookId: 'ktbs_c10_en_science_p2_2024_25',
  chapterOrder: 1,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 3: Metals and Non-metals',
  summaryKn: '',
  summaryEn:
      'Elements are broadly classified as metals and non-metals based on their '
      'physical and chemical properties. In this chapter, you will study '
      'properties and exceptions, reactions of metals with air, water, acids, '
      'and salt solutions, the reactivity series, ionic bonding, extracting '
      'metals from ores, refining, corrosion, and alloys.',
  concepts: [
    ChapterConcept(
      emoji: '🔩',
      titleKn: '',
      titleEn: '1. Physical Properties & Exceptions (Sec. 3.1, pp. 1–4)',
      detailKn: '',
      detailEn:
          'Metals (Act. 3.1–3.6): usually lustrous, hard, malleable (beaten into '
          'sheets), ductile (drawn into wires; 1 g Au → ~2 km), sonorous, high '
          'melting/boiling points, and good conductors of heat (best: Ag, Cu) and '
          'electricity (wires coated with PVC/rubber).\n'
          'Non-metals (Act. 3.7): dull, brittle solids or gases (Br is liquid), '
          'poor conductors.\n\n'
          'Important exceptions (Table 3.1):\n'
          '• Mercury (Hg) is a liquid metal at room temperature.\n'
          '• Gallium (Ga) and caesium (Cs) melt on the palm (very low MP).\n'
          '• Iodine (I) is a lustrous non-metal.\n'
          '• Carbon allotropes: diamond (hardest natural substance, high MP) and '
          'graphite (good conductor of electricity).\n'
          '• Alkali metals (Li, Na, K) are soft (cut with a knife) with low density '
          'and low melting points.',
    ),
    ChapterConcept(
      emoji: '🔥',
      titleKn: '',
      titleEn: '2. Reactions with Air & Amphoteric Oxides (Sec. 3.2.1, pp. 4–6)',
      detailKn: '',
      detailEn:
          'Metals combine with oxygen to form metal oxides (mostly basic):\n'
          '• 2Cu + O₂ → 2CuO (black coating)\n'
          '• 4Al + 3O₂ → 2Al₂O₃\n'
          '• Soluble oxides (alkalis): Na₂O(s) + H₂O(l) → 2NaOH(aq); K₂O(s) + H₂O(l) → 2KOH(aq)\n\n'
          'Amphoteric oxides react with BOTH acids and bases to give salt + water:\n'
          '• Al₂O₃ + 6HCl → 2AlCl₃ + 3H₂O\n'
          '• Al₂O₃ + 2NaOH → 2NaAlO₂ + H₂O (sodium aluminate)\n'
          '• Zinc oxide (ZnO) is also amphoteric.\n\n'
          'Protection: Na and K catch fire in open air, so they are stored under '
          'kerosene. Al forms a self-protecting Al₂O₃ layer; anodising thickens '
          'this oxide coat electrolytically.',
    ),
    ChapterConcept(
      emoji: '💧',
      titleKn: '',
      titleEn: '3. Reactions with Water, Acids & Salts (Sec. 3.2.2–3.2.4, pp. 6–9)',
      detailKn: '',
      detailEn:
          'With water/steam (Act. 3.10):\n'
          '• Cold water (vigorous, H₂ ignites): 2K + 2H₂O → 2KOH + H₂ + heat; '
          '2Na + 2H₂O → 2NaOH + H₂ + heat\n'
          '• Cold water (less violent, Ca floats): Ca + 2H₂O → Ca(OH)₂ + H₂\n'
          '• Hot water: Mg floats with H₂ bubbles.\n'
          '• Steam only: 2Al + 3H₂O(g) → Al₂O₃ + 3H₂; 3Fe + 4H₂O(g) → Fe₃O₄ + 4H₂\n'
          '• Pb, Cu, Ag, Au do not react with water.\n\n'
          'With dilute acids (Act. 3.11): Metal + Dil. acid → Salt + H₂ (rate: '
          'Mg > Al > Zn > Fe; Cu does not react). HNO₃ oxidises H₂ to water '
          '(except very dilute HNO₃ with Mg, Mn). Aqua regia (3:1 conc. HCl : '
          'conc. HNO₃) can dissolve gold and platinum.\n\n'
          'Displacement (Act. 3.12): More reactive metal displaces a less '
          'reactive metal from its salt solution (e.g., Fe nail turns blue CuSO₄ '
          'green as Cu deposits).',
    ),
    ChapterConcept(
      emoji: '📊',
      titleKn: '',
      titleEn: '4. Reactivity Series & Ionic Compounds (Sec. 3.2.5–3.3, pp. 9–13)',
      detailKn: '',
      detailEn:
          'Activity/Reactivity Series (Table 3.2, high → low):\n'
          'K > Na > Ca > Mg > Al > Zn > Fe > Pb > [H] > Cu > Hg > Ag > Au\n\n'
          'Ionic (electrovalent) bond: Metals lose electrons to form cations '
          '(Na: 2,8,1 → Na⁺ 2,8 + e⁻; Mg: 2,8,2 → Mg²⁺ + 2e⁻); non-metals gain '
          'electrons to form anions (Cl: 2,8,7 + e⁻ → Cl⁻ 2,8,8). Opposite charges '
          'attract strongly (e.g., NaCl, MgCl₂).\n\n'
          'Properties of ionic compounds (Act. 3.13, Table 3.4):\n'
          '• Hard, brittle crystalline solids.\n'
          '• High melting & boiling points (strong inter-ionic forces).\n'
          '• Soluble in water; insoluble in kerosene/petrol.\n'
          '• Conduct electricity when molten or in aqueous solution (free ions), '
          'NOT in the solid state.',
    ),
    ChapterConcept(
      emoji: '⛏️',
      titleKn: '',
      titleEn: '5. Occurrence & Enrichment of Ores (Sec. 3.4.1–3.4.2, pp. 14–15)',
      detailKn: '',
      detailEn:
          '• Minerals: naturally occurring elements/compounds in the Earth’s crust.\n'
          '• Ores: minerals with high enough metal percentage to extract profitably.\n'
          '• Gangue: impurities (soil, sand) mixed with ores, removed during '
          'enrichment/concentration before extraction.\n\n'
          'Extraction depends on the activity series:\n'
          '• Bottom (Au, Ag, Pt, Cu): found free or as simple sulphides/oxides.\n'
          '• Middle (Zn, Fe, Pb, Cu): found as oxides, sulphides, or carbonates.\n'
          '• Top (K, Na, Ca, Mg, Al): never free; extracted by electrolysis.',
    ),
    ChapterConcept(
      emoji: '🏭',
      titleKn: '',
      titleEn: '6. Extracting & Refining Metals (Sec. 3.4.3–3.4.6, pp. 15–17)',
      detailKn: '',
      detailEn:
          '• Low reactivity (heat alone): Cinnabar HgS:\n'
          '  2HgS + 3O₂ —(heat)→ 2HgO + 2SO₂; 2HgO —(heat)→ 2Hg(l) + O₂\n'
          '  Copper: 2Cu₂S + 3O₂ —(heat)→ 2Cu₂O + 2SO₂; 2Cu₂O + Cu₂S —(heat)→ 6Cu + SO₂\n'
          '• Middle reactivity:\n'
          '  Roasting (sulphide + excess air): 2ZnS + 3O₂ —(heat)→ 2ZnO + 2SO₂\n'
          '  Calcination (carbonate + limited air): ZnCO₃ —(heat)→ ZnO + CO₂\n'
          '  Reduction with C: ZnO + C → Zn + CO\n'
          '  Thermit reaction (highly exothermic, joins railway tracks):\n'
          '  Fe₂O₃(s) + 2Al(s) → 2Fe(l) + Al₂O₃(s) + Heat\n'
          '• Top reactivity (electrolytic reduction of molten NaCl):\n'
          '  Cathode: Na⁺ + e⁻ → Na | Anode: 2Cl⁻ → Cl₂ + 2e⁻\n'
          '• Electrolytic refining (Cu): impure Cu anode, pure thin Cu cathode, '
          'acidified CuSO₄ electrolyte; insoluble impurities settle as ANODE MUD.',
    ),
    ChapterConcept(
      emoji: '🛡️',
      titleKn: '',
      titleEn: '7. Corrosion, Prevention & Alloys (Sec. 3.5, pp. 17–19)',
      detailKn: '',
      detailEn:
          'Corrosion: Ag turns black (Ag₂S), Cu turns green (basic copper carbonate), '
          'Fe rusts (brown flaky oxide).\n'
          'Activity 3.14 (3 tubes): iron nails rust ONLY when BOTH air and water '
          'are present (not in boiled water + oil or dry air + CaCl₂).\n\n'
          'Prevention: painting, oiling, greasing, galvanisation (coating with Zn), '
          'chrome plating, anodising, or making ALLOYS.\n'
          'Important alloys (homogeneous mixture of metals/non-metal):\n'
          '• Stainless steel: Fe + Ni + Cr (hard, does not rust)\n'
          '• Brass: Cu + Zn | Bronze: Cu + Sn (poor electrical conductors vs Cu)\n'
          '• Solder: Pb + Sn (low melting point, welds electrical wires)\n'
          '• Amalgam: alloy containing mercury (Hg)\n'
          '• 22-carat gold: 22 parts Au + 2 parts Cu or Ag for jewellery strength.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch3_v1',
      symbol: 'Exceptions',
      sound: 'Table 3.1',
      word: 'Hg liquid · I lustrous · Graphite conducts',
      wordKn: '',
      wordEn: 'Hg liquid · I lustrous · Graphite conducts',
      meaning: 'Key physical-property exceptions',
      descriptionKn: '',
      descriptionEn: 'Li, Na, K are soft metals with low density',
      emoji: '⚠️',
    ),
    LearningItem(
      id: 'c10_ch3_v2',
      symbol: 'Amphoteric',
      sound: 'Al₂O₃ & ZnO',
      word: 'Reacts with Acid AND Base',
      wordKn: '',
      wordEn: 'Reacts with Acid AND Base',
      meaning: 'Produces salt and water in both cases',
      descriptionKn: '',
      descriptionEn: 'Al₂O₃ + 2NaOH → 2NaAlO₂ + H₂O',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_ch3_v3',
      symbol: 'K → Au',
      sound: 'Activity Series',
      word: 'K>Na>Ca>Mg>Al>Zn>Fe>Pb>Cu>Hg>Ag>Au',
      wordKn: '',
      wordEn: 'K>Na>Ca>Mg>Al>Zn>Fe>Pb>Cu>Hg>Ag>Au',
      meaning: 'Order of decreasing reactivity',
      descriptionKn: '',
      descriptionEn: 'Higher metal displaces lower metal from its salt',
      emoji: '📊',
    ),
    LearningItem(
      id: 'c10_ch3_v4',
      symbol: 'NaCl',
      sound: 'Ionic Bond',
      word: 'Na⁺ (2,8) + Cl⁻ (2,8,8)',
      wordKn: '',
      wordEn: 'Na⁺ (2,8) + Cl⁻ (2,8,8)',
      meaning: 'High MP · Conducts molten/aqueous',
      descriptionKn: '',
      descriptionEn: 'Insoluble in kerosene or petrol',
      emoji: '💎',
    ),
    LearningItem(
      id: 'c10_ch3_v5',
      symbol: 'Roast/Calc',
      sound: 'Ores → Oxide',
      word: 'Sulphide: O₂ | Carbonate: no air',
      wordKn: '',
      wordEn: 'Sulphide: O₂ | Carbonate: no air',
      meaning: 'Convert middle-series ores to oxides',
      descriptionKn: '',
      descriptionEn: 'Then reduce using C or Al (thermit)',
      emoji: '🏭',
    ),
    LearningItem(
      id: 'c10_ch3_v6',
      symbol: 'Thermit',
      sound: 'Railway join',
      word: 'Fe₂O₃ + 2Al → 2Fe(l) + Al₂O₃ + Heat',
      wordKn: '',
      wordEn: 'Fe₂O₃ + 2Al → 2Fe(l) + Al₂O₃ + Heat',
      meaning: 'Exothermic displacement gives molten iron',
      descriptionKn: '',
      descriptionEn: 'Used to weld cracked machine parts & tracks',
      emoji: '🚄',
    ),
    LearningItem(
      id: 'c10_ch3_v7',
      symbol: 'Alloys',
      sound: 'Prevent rust',
      word: 'Brass(Cu+Zn) · Bronze(Cu+Sn) · Solder(Pb+Sn)',
      wordKn: '',
      wordEn: 'Brass(Cu+Zn) · Bronze(Cu+Sn) · Solder(Pb+Sn)',
      meaning: 'Tailored strength, MP, and corrosion resistance',
      descriptionKn: '',
      descriptionEn: 'Stainless steel = Fe + Ni + Cr',
      emoji: '🛡️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🚄',
      titleKn: '',
      titleEn: 'Example 1: Thermit Welding of Railway Tracks',
      bodyKn: '',
      bodyEn:
          'When iron(III) oxide (Fe₂O₃) reacts with aluminium powder, enormous '
          'heat melts the iron produced (Fe(l)), which flows into cracks and '
          'welds heavy railway tracks cleanly on site.',
    ),
    ChapterExample(
      emoji: '💍',
      titleKn: '',
      titleEn: 'Example 2: Why Jewellery Uses 22-Carat Gold',
      bodyKn: '',
      bodyEn:
          'Pure 24-carat gold is very soft and bends easily. Alloying 22 parts '
          'gold with 2 parts copper or silver gives hard, durable 22-carat gold '
          'suitable for ornaments.',
    ),
    ChapterExample(
      emoji: '🧪',
      titleKn: '',
      titleEn: 'Example 3: Cleaning Tarnished Copper With Lemon',
      bodyKn: '',
      bodyEn:
          'Green basic copper carbonate tarnish on copper vessels dissolves when '
          'rubbed with acidic lemon or tamarind juice, restoring shiny copper.',
    ),
    ChapterExample(
      emoji: '🔥',
      titleKn: '',
      titleEn: 'Example 4: Storing Sodium & Potassium Under Kerosene',
      bodyKn: '',
      bodyEn:
          'Sodium and potassium react so vigorously with oxygen and moisture in '
          'open air that they catch fire instantly. Submerging them in kerosene '
          'blocks air and moisture contact.',
    ),
    ChapterExample(
      emoji: '🏠',
      titleKn: '',
      titleEn: 'Example 5: Galvanised Iron Buckets & Sheets',
      bodyKn: '',
      bodyEn:
          'Coating steel/iron sheets with a thin layer of zinc protects against '
          'rusting even if scratched, because zinc blocks air and moisture contact.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Give an example of a metal that (i) is liquid at room temperature, (ii) can be easily cut with a knife, and (iii) is the best conductor of heat.',
      hintKn: '',
      hintEn: 'Recall Table 3.1 physical-property exceptions.',
      answerKn: '',
      answerEn:
          '(i) Mercury (Hg), (ii) Sodium (Na) or Potassium (K), '
          '(iii) Silver (Ag) (followed by Copper).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Define mineral, ore, and gangue.',
      hintKn: '',
      hintEn: 'Distinguish any Earth compound vs. profitable extraction vs. impurity.',
      answerKn: '',
      answerEn:
          'Mineral: naturally occurring element/compound in Earth’s crust. '
          'Ore: mineral from which metal can be profitably extracted. '
          'Gangue: unwanted soil, sand, and earthy impurities mixed with an ore.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why do ionic compounds have high melting points and conduct electricity only in molten or aqueous form?',
      hintKn: '',
      hintEn: 'Think about electrostatic attraction and mobility of ions.',
      answerKn: '',
      answerEn:
          'Strong electrostatic attraction between oppositely charged ions takes '
          'large heat energy to break, giving high melting points. In solids, ions '
          'are locked in fixed positions; melting or dissolving frees the ions to '
          'carry electric current.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] What are amphoteric oxides? Write two balanced equations proving Al₂O₃ is amphoteric.',
      hintKn: '',
      hintEn: 'React Al₂O₃ with HCl and with NaOH.',
      answerKn: '',
      answerEn:
          'Amphoteric oxides react with both acids and bases to yield salt and water.\n'
          'Al₂O₃ + 6HCl → 2AlCl₃ + 3H₂O\n'
          'Al₂O₃ + 2NaOH → 2NaAlO₂ + H₂O',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Distinguish between roasting and calcination with balanced chemical equations for zinc ores.',
      hintKn: '',
      hintEn: 'Sulphide ore + excess air vs. carbonate ore + limited air.',
      answerKn: '',
      answerEn:
          'Roasting heats sulphide ores strongly in excess air: '
          '2ZnS + 3O₂ → 2ZnO + 2SO₂.\n'
          'Calcination heats carbonate ores strongly in limited air: '
          'ZnCO₃ → ZnO + CO₂.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Explain electrolytic refining of copper, naming the anode, cathode, electrolyte, and anode mud.',
      hintKn: '',
      hintEn: 'Impure metal always dissolves from the anode.',
      answerKn: '',
      answerEn:
          'Anode: thick block of impure copper. Cathode: thin strip of pure copper. '
          'Electrolyte: acidified CuSO₄ solution. Passing current dissolves pure Cu '
          'from the anode and deposits it on the cathode; insoluble impurities drop '
          'beneath the anode as anode mud.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Why is copper used to make hot-water tanks instead of steel (an alloy of iron)?',
      hintKn: '',
      hintEn: 'Compare reactivity of copper vs. iron with hot water and steam.',
      answerKn: '',
      answerEn:
          'Iron in steel reacts with hot water/steam and corrodes over time '
          '(3Fe + 4H₂O(g) → Fe₃O₄ + 4H₂). Copper does not react with water or '
          'steam at all and conducts heat well.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] A man poses as a goldsmith and restores dull gold bangles by dipping them in a solution, making them shine but noticeably lighter. Name the solution and explain.',
      hintKn: '',
      hintEn: 'Which mixture dissolves gold?',
      answerKn: '',
      answerEn:
          'He used aqua regia (fresh 3:1 mixture of conc. HCl and conc. HNO₃). '
          'It dissolved the outer tarnished layer along with real gold from the '
          'bangles, leaving them shiny but lighter.',
    ),
  ],
  quizQuestions: [
    // --- Easy (5) ---
    CurriculumQuestion(
      id: 'c10c3_q1',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Which of the following pairs will give displacement reactions?',
      bigDisplay: 'Activity Series',
      options: [
        'NaCl solution and copper metal',
        'MgCl₂ solution and aluminium metal',
        'FeSO₄ solution and silver metal',
        'AgNO₃ solution and copper metal',
      ],
      answerIndex: 3,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Copper is more reactive than silver in Table 3.2, so Cu displaces Ag from AgNO₃ (Ex. Q1).',
    ),
    CurriculumQuestion(
      id: 'c10c3_q2',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Which method is suitable for preventing an iron frying pan from rusting?',
      bigDisplay: 'Rust Prevention',
      options: [
        'Applying grease',
        'Applying paint',
        'Applying a coating of zinc',
        'All of the above',
      ],
      answerIndex: 2,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Zinc coating (galvanisation) is durable and heat-safe for cooking pans, unlike grease or paint (Ex. Q2).',
    ),
    CurriculumQuestion(
      id: 'c10c3_q3',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Food cans are coated with tin and not with zinc because:',
      bigDisplay: 'Tin vs. Zinc',
      options: [
        'Zinc is costlier than tin',
        'Zinc has a higher melting point than tin',
        'Zinc is more reactive than tin',
        'Zinc is less reactive than tin',
      ],
      answerIndex: 2,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Zinc is more reactive than tin and can react with food acids, spoiling stored food (Ex. Q4).',
    ),
    CurriculumQuestion(
      id: 'c10c3_q4',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Which non-metal is lustrous?',
      bigDisplay: 'Table 3.1',
      options: ['Sulphur', 'Carbon (coal)', 'Iodine', 'Oxygen'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Iodine is a shiny (lustrous) non-metal exception.',
    ),
    CurriculumQuestion(
      id: 'c10c3_q5',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'What are the constituents of the alloy solder?',
      bigDisplay: 'Welding Alloy',
      options: ['Cu + Zn', 'Cu + Sn', 'Pb + Sn', 'Fe + Ni + Cr'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Solder (lead + tin) has a low melting point ideal for joining electrical wires.',
    ),
    // --- Medium (5) ---
    CurriculumQuestion(
      id: 'c10c3_q6',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'An element reacts with oxygen to give a compound with a high melting point that is also soluble in water. The element is likely to be:',
      bigDisplay: 'Ex. Q3',
      options: ['Calcium', 'Carbon', 'Silicon', 'Iron'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Calcium forms CaO (high MP ionic solid), which dissolves in water to form Ca(OH)₂ (Ex. Q3).',
    ),
    CurriculumQuestion(
      id: 'c10c3_q7',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Which of the following is an amphoteric oxide?',
      bigDisplay: 'Acid + Base',
      options: ['Na₂O', 'K₂O', 'Al₂O₃', 'SO₂'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Al₂O₃ (and ZnO) react with both acids and bases to produce salt and water.',
    ),
    CurriculumQuestion(
      id: 'c10c3_q8',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Which process converts a carbonate ore into a metal oxide by heating strongly in limited air?',
      bigDisplay: 'ZnCO₃ → ZnO + CO₂',
      options: ['Roasting', 'Calcination', 'Anodising', 'Galvanisation'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Calcination decomposes carbonate ores in limited air to produce metal oxides.',
    ),
    CurriculumQuestion(
      id: 'c10c3_q9',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'In Activity 3.14, iron nails rust only in tube A containing:',
      bigDisplay: '3 Test Tubes',
      options: [
        'Air + water together',
        'Boiled water + oil layer',
        'Dry air + anhydrous CaCl₂',
        'Oil only',
      ],
      answerIndex: 0,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Rusting requires both oxygen (air) and moisture (water) simultaneously.',
    ),
    CurriculumQuestion(
      id: 'c10c3_q10',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Which ratio of concentrated acids makes aqua regia?',
      bigDisplay: 'Dissolves Gold',
      options: [
        '1 HCl : 3 HNO₃',
        '3 HCl : 1 HNO₃',
        '3 H₂SO₄ : 1 HCl',
        '1 H₂SO₄ : 3 HNO₃',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Aqua regia is freshly prepared 3 parts conc. HCl to 1 part conc. HNO₃.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10c3_q11',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'During electrolytic refining of copper, where do pure copper deposits form and where does anode mud settle?',
      bigDisplay: 'CuSO₄ Bath',
      options: [
        'Pure Cu at anode; mud at cathode',
        'Pure Cu at cathode; mud below anode',
        'Pure Cu in solution; mud floats on top',
        'Both deposit at the cathode',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Impure Cu dissolves from the anode, pure Cu deposits on the cathode, and insoluble impurities settle beneath the anode as anode mud.',
    ),
    CurriculumQuestion(
      id: 'c10c3_q12',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Which reaction is called the thermit reaction, used to join railway tracks?',
      bigDisplay: 'Molten Iron',
      options: [
        'ZnO + C → Zn + CO',
        'Fe₂O₃ + 2Al → 2Fe(l) + Al₂O₃ + Heat',
        '2HgS + 3O₂ → 2HgO + 2SO₂',
        '2Na + 2H₂O → 2NaOH + H₂',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Aluminium reduces iron(III) oxide exothermically, yielding molten iron for welding tracks.',
    ),
    CurriculumQuestion(
      id: 'c10c3_q13',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'What is the ore of mercury (cinnabar) and how is mercury extracted from it?',
      bigDisplay: 'Low Reactivity',
      options: [
        'HgCO₃; calcination + carbon',
        'HgS; heating in air to HgO then heating HgO',
        'HgCl₂; electrolysis of molten salt',
        'HgO; reduction using aluminium',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: '2HgS + 3O₂ → 2HgO + 2SO₂, followed by 2HgO —(heat)→ 2Hg(l) + O₂.',
    ),
    CurriculumQuestion(
      id: 'c10c3_q14',
      lessonId: 'c10_en_sci_p2_2425_ch3',
      promptKn: '',
      promptEn: 'Why does magnesium start floating when placed in hot water (Sec. 3.2.2)?',
      bigDisplay: 'Mg + H₂O',
      options: [
        'Mg is less dense than water',
        'H₂ gas bubbles stick to its surface',
        'Mg melts into an oily liquid',
        'Oxygen dissolves around it',
      ],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Bubbles of hydrogen gas formed during the reaction stick to the surface of magnesium (and calcium), lifting it up.',
    ),
  ],
);
