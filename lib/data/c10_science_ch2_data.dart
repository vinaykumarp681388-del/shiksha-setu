import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 2:
/// `Acids, Bases and Salts` (`ktbs_c10_en_science_p1_2026_27`, `order: 2`,
/// DIKSHA `do_314669098879598592113`, PDF/printed pp. 17–36, QR `1064CH02`).
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh2En = ChapterLearningContent(
  id: 'c10_en_sci_p1_2627_ch2',
  textbookId: 'ktbs_c10_en_science_p1_2026_27',
  chapterOrder: 2,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 2: Acids, Bases and Salts',
  summaryKn: '',
  summaryEn:
      'Acids taste sour and turn blue litmus red; bases taste bitter, feel '
      'soapy, and turn red litmus blue. In this chapter, you will explore '
      'laboratory and olfactory indicators, chemical reactions of acids and '
      'bases, ion behaviour in water, dilution safety, the pH scale in everyday '
      'life, salt families, chemicals made from common salt, and water of '
      'crystallisation.',
  concepts: [
    ChapterConcept(
      emoji: '🧪',
      titleKn: '',
      titleEn: '1. Indicators: Identifying Acids & Bases (Sec. 2.1.1, pp. 18–19)',
      detailKn: '',
      detailEn:
          'Indicators reveal whether a substance is acidic or basic by changing '
          'colour or odour (Activities 2.1–2.2, Table 2.1):\n'
          '• Natural indicators: Litmus (extracted from lichen, Thallophyta — '
          'purple when neutral; red in acid, blue in base), turmeric (yellow '
          '→ reddish-brown with soap/base).\n'
          '• Synthetic indicators: Methyl orange (red in acid, yellow in base), '
          'phenolphthalein (colourless in acid, pink in base).\n'
          '• Olfactory indicators (Act. 2.2): Onion-treated cloth strips, '
          'vanilla essence, and clove oil change odour in bases vs. acids.\n'
          '• Common lab acids: HCl, H₂SO₄, HNO₃, CH₃COOH.\n'
          '• Common lab bases: NaOH, Ca(OH)₂, KOH, Mg(OH)₂, NH₄OH.\n\n'
          'Recap: Use indicators—never taste unknown laboratory chemicals!',
    ),
    ChapterConcept(
      emoji: '🫧',
      titleKn: '',
      titleEn: '2. Reactions with Metals & Carbonates (Sec. 2.1.2–2.1.3, pp. 19–21)',
      detailKn: '',
      detailEn:
          '• Acid + Metal → Salt + Hydrogen gas (Act. 2.3): e.g. Zn + dil. '
          'H₂SO₄ → ZnSO₄ + H₂↑. Soap bubbles of H₂ burn with a pop sound.\n'
          '• Base + Certain Metals (Act. 2.4): 2NaOH(aq) + Zn(s) —(warm)→ '
          'Na₂ZnO₂(s) (sodium zincate) + H₂(g). (Not all metals react with bases.)\n'
          '• Metal Carbonate / Hydrogencarbonate + Acid → Salt + CO₂ + H₂O (Act. 2.5):\n'
          '  Na₂CO₃(s) + 2HCl(aq) → 2NaCl(aq) + H₂O(l) + CO₂(g)\n'
          '  NaHCO₃(s) + HCl(aq) → NaCl(aq) + H₂O(l) + CO₂(g)\n'
          '• Lime water test for CO₂: Ca(OH)₂(aq) + CO₂(g) → CaCO₃(s)↓ + H₂O(l) '
          '(turns milky). Excess CO₂ clears it: CaCO₃ + H₂O + CO₂ → Ca(HCO₃)₂(aq).\n\n'
          'Recap: Acids release H₂ with reactive metals and CO₂ with carbonates/'
          'hydrogencarbonates (which turns lime water milky).',
    ),
    ChapterConcept(
      emoji: '⚖️',
      titleKn: '',
      titleEn: '3. Neutralisation & Oxide Reactions (Sec. 2.1.4–2.1.6, pp. 21–22)',
      detailKn: '',
      detailEn:
          '• Neutralisation (Act. 2.6): Acid + Base → Salt + Water.\n'
          '  NaOH(aq) + HCl(aq) → NaCl(aq) + H₂O(l)   (Net: H⁺ + OH⁻ → H₂O)\n'
          '  Phenolphthalein turns pink in NaOH, turns colourless once acid '
          'neutralises it, and returns pink with excess base.\n'
          '• Metal Oxide + Acid → Salt + Water (Act. 2.7): CuO(s) + 2HCl(aq) → '
          'CuCl₂(aq) (blue-green) + H₂O(l). Metallic oxides behave as basic oxides.\n'
          '• Non-metallic Oxide + Base → Salt + Water: e.g. CO₂ + Ca(OH)₂ → '
          'CaCO₃ + H₂O. Non-metallic oxides are acidic in nature.\n\n'
          'Recap: Metallic oxides are basic; non-metallic oxides are acidic; '
          'acid + base always yield salt and water.',
    ),
    ChapterConcept(
      emoji: '💧',
      titleKn: '',
      titleEn: '4. Ions in Water & Safe Dilution (Sec. 2.2, pp. 22–25)',
      detailKn: '',
      detailEn:
          '• Conduction test (Act. 2.8): Dilute HCl and H₂SO₄ light a bulb '
          'because they produce free ions; glucose and alcohol do not conduct.\n'
          '• Role of water (Act. 2.9): Dry HCl gas does NOT turn dry blue '
          'litmus red, but turns WET litmus red because acids release H⁺(aq) / '
          'hydronium ions (H₃O⁺) only in water: HCl + H₂O → H₃O⁺ + Cl⁻.\n'
          '• Bases in water produce hydroxide ions (OH⁻), e.g. NaOH → Na⁺ + OH⁻. '
          'Water-soluble bases are called alkalis.\n'
          '• Dilution safety (Act. 2.10): Dissolving acid/base in water is '
          'HIGHLY EXOTHERMIC. Always add ACID SLOWLY TO WATER while stirring—'
          'never water to concentrated acid (splashing/burns risk!). Dilution '
          'decreases H₃O⁺ or OH⁻ concentration per unit volume.\n\n'
          'Recap: Water unlocks acid/base ions; always pour acid into water.',
    ),
    ChapterConcept(
      emoji: '🌈',
      titleKn: '',
      titleEn: '5. The pH Scale & Everyday Importance (Sec. 2.3, pp. 25–28)',
      detailKn: '',
      detailEn:
          'Universal indicator measures pH from 0 (very acidic) to 14 (very '
          'alkaline); neutral = 7. Lower pH means higher H⁺ concentration.\n'
          'Approximate pH values (Fig. 2.7): gastric juice ~1.2, lemon ~2.2, '
          'pure water/blood ~7.4, milk of magnesia ~10, NaOH ~14.\n\n'
          'Importance in everyday life:\n'
          '• Plants/animals: Human body works in narrow range 7.0–7.8. Rain '
          'with pH < 5.6 is acid rain (harms aquatic life).\n'
          '• Soil (Act. 2.12): Healthy crops need specific soil pH; acidic soil '
          'is treated with quick lime/slaked lime/chalk.\n'
          '• Digestion: Excess stomach HCl causes acidity; mild bases '
          '(antacids like Mg(OH)₂) neutralise it.\n'
          '• Tooth decay: Tooth enamel (calcium hydroxyapatite) corrodes when '
          'mouth pH drops below 5.5; basic toothpaste neutralises acid.\n'
          '• Stings: Bee sting/nettle hair injects methanoic acid; mild base '
          '(baking soda) gives relief.\n\n'
          'Recap: Small shifts in pH strongly impact living organisms.',
    ),
    ChapterConcept(
      emoji: '🧂',
      titleKn: '',
      titleEn: '6. Salt Families, Salt pH & Chlor-Alkali (Sec. 2.4.1–2.4.3, pp. 28–31)',
      detailKn: '',
      detailEn:
          'Salts sharing the same positive or negative radical form a family '
          '(e.g., NaCl and Na₂SO₄ belong to sodium salts; Table 2.4):\n'
          '• Strong acid + Strong base → Neutral salt (pH = 7), e.g. NaCl.\n'
          '• Strong acid + Weak base → Acidic salt (pH < 7), e.g. NH₄Cl.\n'
          '• Strong base + Weak acid → Basic salt (pH > 7), e.g. Na₂CO₃.\n\n'
          'Important chemicals from common salt (NaCl):\n'
          '• Chlor-alkali process: 2NaCl(aq) + 2H₂O(l) —(Elec.)→ 2NaOH(aq) + Cl₂(g) + H₂(g)\n'
          '• Bleaching powder (CaOCl₂): Ca(OH)₂ + Cl₂ → CaOCl₂ + H₂O '
          '(disinfecting water, bleaching cotton/paper).\n'
          '• Baking soda (NaHCO₃): NaCl + H₂O + CO₂ + NH₃ → NH₄Cl + NaHCO₃. '
          'Heated: 2NaHCO₃ → Na₂CO₃ + H₂O + CO₂ (makes cakes soft/spongy; '
          'used in antacids & soda-acid fire extinguishers).\n'
          '• Washing soda (Na₂CO₃·10H₂O): Na₂CO₃ + 10H₂O → Na₂CO₃·10H₂O '
          '(glass/soap/paper, removes permanent hardness of water).',
    ),
    ChapterConcept(
      emoji: '💎',
      titleKn: '',
      titleEn: '7. Water of Crystallisation & Plaster of Paris (Sec. 2.4.4, pp. 32–33)',
      detailKn: '',
      detailEn:
          'Water of crystallisation is the fixed number of water molecules '
          'present inside one formula unit of a crystalline salt.\n\n'
          '• Copper sulphate crystals (Act. 2.15): Blue CuSO₄·5H₂O turns white '
          'when heated (water driven off) and turns blue again when moistened.\n'
          '• Gypsum → Plaster of Paris (PoP): Heating gypsum (CaSO₄·2H₂O) at '
          '373 K gives Plaster of Paris (CaSO₄·½H₂O).\n'
          '• Setting of PoP: CaSO₄·½H₂O + 1½H₂O → CaSO₄·2H₂O (hard solid gypsum).\n'
          '• Storage: Keep PoP in a moisture-proof container so it does not '
          'absorb water and harden into useless gypsum.\n'
          '• Uses: Supporting fractured bones, making toys, moulds, and smooth '
          'ceiling/wall surfaces.\n\n'
          'Recap: "Dry-looking" hydrated crystals hold chemically bound water '
          'molecules that control their colour and structure.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch2_v1',
      symbol: 'Litmus',
      sound: 'Indicator',
      word: 'Acid: Red | Base: Blue',
      wordKn: '',
      wordEn: 'Acid: Red | Base: Blue',
      meaning: 'Natural dye from lichen (Thallophyta)',
      descriptionKn: '',
      descriptionEn: 'Phenolphthalein: colourless (acid) / pink (base)',
      emoji: '🧫',
    ),
    LearningItem(
      id: 'c10_ch2_v2',
      symbol: 'H⁺ / OH⁻',
      sound: 'Aqueous ions',
      word: 'H₃O⁺ (Acid) | OH⁻ (Alkali)',
      wordKn: '',
      wordEn: 'H₃O⁺ (Acid) | OH⁻ (Alkali)',
      meaning: 'Conducts electricity only in water',
      descriptionKn: '',
      descriptionEn: 'Dry HCl gas does not affect dry blue litmus',
      emoji: '💧',
    ),
    LearningItem(
      id: 'c10_ch2_v3',
      symbol: 'pH 0–14',
      sound: 'Universal scale',
      word: '<7 Acid · 7 Neutral · >7 Base',
      wordKn: '',
      wordEn: '<7 Acid · 7 Neutral · >7 Base',
      meaning: 'Lower pH = higher H⁺ concentration',
      descriptionKn: '',
      descriptionEn: 'Blood ~7.4 | Acid rain <5.6 | Tooth decay <5.5',
      emoji: '🌈',
    ),
    LearningItem(
      id: 'c10_ch2_v4',
      symbol: 'A → W',
      sound: 'Lab safety',
      word: 'Always Add Acid to Water',
      wordKn: '',
      wordEn: 'Always Add Acid to Water',
      meaning: 'Dilution is highly exothermic',
      descriptionKn: '',
      descriptionEn: 'Prevents acid splashing and glass cracking',
      emoji: '⚠️',
    ),
    LearningItem(
      id: 'c10_ch2_v5',
      symbol: 'CaOCl₂',
      sound: 'Bleaching powder',
      word: 'Ca(OH)₂ + Cl₂ → CaOCl₂ + H₂O',
      wordKn: '',
      wordEn: 'Ca(OH)₂ + Cl₂ → CaOCl₂ + H₂O',
      meaning: 'Water disinfectant & bleaching agent',
      descriptionKn: '',
      descriptionEn: 'Made using Cl₂ from the chlor-alkali process',
      emoji: '🧼',
    ),
    LearningItem(
      id: 'c10_ch2_v6',
      symbol: 'NaHCO₃',
      sound: 'Baking soda',
      word: 'Heats to Na₂CO₃ + H₂O + CO₂',
      wordKn: '',
      wordEn: 'Heats to Na₂CO₃ + H₂O + CO₂',
      meaning: 'Softens cakes, antacid & fire extinguisher',
      descriptionKn: '',
      descriptionEn: 'Washing soda: Na₂CO₃·10H₂O (softens hard water)',
      emoji: '🧁',
    ),
    LearningItem(
      id: 'c10_ch2_v7',
      symbol: 'CaSO₄·½H₂O',
      sound: 'Plaster of Paris',
      word: '+ 1½H₂O → CaSO₄·2H₂O (Gypsum)',
      wordKn: '',
      wordEn: '+ 1½H₂O → CaSO₄·2H₂O (Gypsum)',
      meaning: 'Store in moisture-proof containers',
      descriptionKn: '',
      descriptionEn: 'Sets into a hard mass for bone casts & moulds',
      emoji: '🦴',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🍋',
      titleKn: '',
      titleEn: 'Example 1: Curd & Sour Food in Brass/Copper Vessels',
      bodyKn: '',
      bodyEn:
          'Curd contains lactic acid and citrus contains citric acid. Stored '
          'in brass or copper vessels, acids react with the metal to form toxic '
          'salts that spoil the food and harm health.',
    ),
    ChapterExample(
      emoji: '🦷',
      titleKn: '',
      titleEn: 'Example 2: Tooth Decay & Basic Toothpaste',
      bodyKn: '',
      bodyEn:
          'Mouth bacteria break down leftover sugars into acids, dropping mouth '
          'pH below 5.5 and corroding calcium hydroxyapatite enamel. Brushing '
          'with basic toothpaste neutralises the excess acid.',
    ),
    ChapterExample(
      emoji: '🌾',
      titleKn: '',
      titleEn: 'Example 3: Treating Acidic Farm Soil',
      bodyKn: '',
      bodyEn:
          'When soil becomes too acidic for healthy crops, farmers mix quick '
          'lime (CaO), slaked lime (Ca(OH)₂), or chalk (CaCO₃) to neutralise '
          'the acidity and restore optimal pH.',
    ),
    ChapterExample(
      emoji: '🐝',
      titleKn: '',
      titleEn: 'Example 4: Bee Sting Relief',
      bodyKn: '',
      bodyEn:
          'A bee sting injects methanoic acid into the skin, causing pain and '
          'irritation. Rubbing a mild base such as baking soda neutralises the '
          'acid and eases the sting.',
    ),
    ChapterExample(
      emoji: '🧯',
      titleKn: '',
      titleEn: 'Example 5: Soda-Acid Fire Extinguisher (Group Activity)',
      bodyKn: '',
      bodyEn:
          'Mixing NaHCO₃ with dilute H₂SO₄ rapidly releases non-supporting CO₂ '
          'gas that blankets flames and cuts off oxygen supply.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] You have 3 unlabelled tubes (water, acid, base) and only red litmus paper. How do you identify all three?',
      hintKn: '',
      hintEn: 'Test all 3 with red litmus first; the base turns it blue.',
      answerKn: '',
      answerEn:
          'Dip red litmus in each: the tube turning it blue is the BASE. Then '
          'test the remaining two with that blue litmus: the tube turning it '
          'back to red is the ACID; the tube causing no change is WATER.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Which gas evolves when dilute acid reacts with zinc granules, and how do you test it?',
      hintKn: '',
      hintEn: 'Recall Activity 2.3 and Fig. 2.1.',
      answerKn: '',
      answerEn:
          'Hydrogen gas (H₂) evolves. Bringing a burning candle near H₂ soap '
          'bubbles makes the gas burn with a characteristic "pop" sound.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why does dry HCl gas NOT change the colour of dry blue litmus paper?',
      hintKn: '',
      hintEn: 'Compare with Activity 2.9 using wet litmus.',
      answerKn: '',
      answerEn:
          'Acids display acidic behaviour only by forming H⁺(aq) / H₃O⁺ ions '
          'in water. Dry HCl gas produces no free H⁺ ions without moisture.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why must concentrated sulphuric acid always be added slowly to water (never water to acid)?',
      hintKn: '',
      hintEn: 'Think about the heat released in Activity 2.10.',
      answerKn: '',
      answerEn:
          'Dilution is highly exothermic. Adding water to acid releases sudden '
          'localised heat that can splash corrosive acid out or crack the glass.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Milk has pH 6. How does its pH change as it turns into curd, and why does a milkman add a pinch of baking soda to fresh milk?',
      hintKn: '',
      hintEn: 'Curd is more acidic (lactic acid); baking soda is slightly basic.',
      answerKn: '',
      answerEn:
          'As milk turns into curd, lactic acid lowers the pH below 6. Adding '
          'mildly alkaline baking soda raises the pH slightly, delaying souring '
          'and curd formation.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Write balanced equations for: (a) heating sodium hydrogencarbonate, and (b) Plaster of Paris setting with water.',
      hintKn: '',
      hintEn: 'Recall baking soda heating (p. 31) and gypsum formation (p. 33).',
      answerKn: '',
      answerEn:
          '(a) 2NaHCO₃ —(Heat)→ Na₂CO₃ + H₂O + CO₂\n'
          '(b) CaSO₄·½H₂O + 1½H₂O → CaSO₄·2H₂O (Gypsum)',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Rainwater conducts electricity, while distilled water does not. Explain why.',
      hintKn: '',
      hintEn: 'Think about dissolved gases in rainwater forming ions.',
      answerKn: '',
      answerEn:
          'Distilled water is pure covalent H₂O with virtually no free ions. '
          'Rainwater dissolves atmospheric CO₂ and acidic gases to form weak '
          'acids that supply mobile ions capable of conducting current.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What happens when blue copper sulphate crystals (CuSO₄·5H₂O) are heated strongly, then moistened again?',
      hintKn: '',
      hintEn: 'Recall Activity 2.15 (water of crystallisation).',
      answerKn: '',
      answerEn:
          'Heating removes the 5 molecules of water of crystallisation, turning '
          'the crystals white. Adding a few drops of water restores the blue '
          'colour.',
    ),
  ],
  quizQuestions: [
    CurriculumQuestion(
      id: 'c10c2_q1',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'A solution turns red litmus paper blue. What is its most likely pH?',
      bigDisplay: 'Red Litmus → Blue',
      options: ['1', '4', '5', '10'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Bases turn red litmus blue and have pH greater than 7; only 10 is basic.',
    ),
    CurriculumQuestion(
      id: 'c10c2_q2',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Which indicator changes its ODOUR (olfactory indicator) when mixed with acids vs. bases?',
      bigDisplay: '👃',
      options: ['Methyl orange', 'Phenolphthalein', 'Onion extract', 'Turmeric'],
      answerIndex: 2,
      optionFontSize: 16,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Onion, vanilla essence, and clove oil are olfactory indicators (Activity 2.2).',
    ),
    CurriculumQuestion(
      id: 'c10c2_q3',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Passing CO₂ through lime water turns it milky due to formation of:',
      bigDisplay: 'Ca(OH)₂ + CO₂ → ?',
      options: ['CaCl₂', 'CaCO₃', 'CaO', 'CaSO₄'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Ca(OH)₂(aq) + CO₂(g) → CaCO₃(s)↓ + H₂O(l). Insoluble CaCO₃ gives the milky appearance.',
    ),
    CurriculumQuestion(
      id: 'c10c2_q4',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Which compound is formed when zinc reacts with warm NaOH solution (Activity 2.4)?',
      bigDisplay: '2NaOH + Zn → ? + H₂',
      options: ['ZnO', 'Na₂ZnO₂', 'Zn(OH)₂', 'Na₂CO₃'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          '2NaOH(aq) + Zn(s) → Na₂ZnO₂(s) (sodium zincate) + H₂(g).',
    ),
    CurriculumQuestion(
      id: 'c10c2_q5',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Which chemical is the main medicine class used to treat stomach indigestion caused by excess acid?',
      bigDisplay: 'HCl excess',
      options: ['Antibiotic', 'Analgesic', 'Antacid', 'Antiseptic'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Antacids (mild bases like milk of magnesia, Mg(OH)₂) neutralise excess stomach acid.',
    ),
    CurriculumQuestion(
      id: 'c10c2_q6',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Tooth decay starts when the pH inside the mouth falls below:',
      bigDisplay: '🦷 pH < ?',
      options: ['8.5', '7.0', '5.5', '3.0'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Calcium hydroxyapatite enamel begins to corrode when mouth pH drops below 5.5 (Sec. 2.3.1).',
    ),
    CurriculumQuestion(
      id: 'c10c2_q7',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Why do aqueous glucose and alcohol solutions NOT light the bulb in Activity 2.8?',
      bigDisplay: '💡 Off',
      options: [
        'They contain no hydrogen atoms',
        'They do not dissociate to produce free ions',
        'They are strong alkalis',
        'They react with the copper wires',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Although glucose and alcohol contain hydrogen, they do not form H⁺/free ions in water, so they do not conduct electricity.',
    ),
    CurriculumQuestion(
      id: 'c10c2_q8',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'What is the common name of CaOCl₂, and which gas produces it from slaked lime?',
      bigDisplay: 'Ca(OH)₂ + ? → CaOCl₂',
      options: [
        'Baking soda; CO₂',
        'Bleaching powder; Cl₂',
        'Washing soda; H₂',
        'Plaster of Paris; O₂',
      ],
      answerIndex: 1,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Chlorine gas from the chlor-alkali process reacts with dry slaked lime Ca(OH)₂ to make bleaching powder (CaOCl₂).',
    ),
    CurriculumQuestion(
      id: 'c10c2_q9',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Which salt is used to remove permanent hardness of water?',
      bigDisplay: 'Hard Water',
      options: [
        'Sodium chloride (NaCl)',
        'Washing soda (Na₂CO₃·10H₂O)',
        'Plaster of Paris (CaSO₄·½H₂O)',
        'Ammonium chloride (NH₄Cl)',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Washing soda (sodium carbonate decahydrate) is used for softening permanently hard water (Sec. 2.4.3).',
    ),
    CurriculumQuestion(
      id: 'c10c2_q10',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'A salt formed from a STRONG acid and a WEAK base (like NH₄Cl) has aqueous pH:',
      bigDisplay: 'NH₄Cl(aq)',
      options: ['Equal to 7', 'Less than 7 (acidic)', 'Greater than 7 (basic)', 'Always 14'],
      answerIndex: 1,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'HCl (strong acid) + NH₄OH (weak base) yields NH₄Cl, an acidic salt with pH < 7 (Sec. 2.4.2).',
    ),
    CurriculumQuestion(
      id: 'c10c2_q11',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'What happens to H₃O⁺ ion concentration per unit volume when an acid solution is diluted with water?',
      bigDisplay: 'Dilution',
      options: [
        'Increases sharply',
        'Decreases',
        'Remains unchanged',
        'Drops instantly to zero',
      ],
      answerIndex: 1,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Adding water lowers the concentration of H₃O⁺ ions per unit volume, raising pH toward 7.',
    ),
    CurriculumQuestion(
      id: 'c10c2_q12',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Heating gypsum (CaSO₄·2H₂O) at 373 K gives Plaster of Paris. Why must PoP be stored in a moisture-proof container?',
      bigDisplay: 'CaSO₄·½H₂O',
      options: [
        'It releases hydrogen gas in air',
        'It reacts with water to form hard solid gypsum',
        'It dissolves completely in dry oxygen',
        'It turns blue like CuSO₄',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'PoP absorbs moisture and converts into hard, unusable gypsum: CaSO₄·½H₂O + 1½H₂O → CaSO₄·2H₂O.',
    ),
    CurriculumQuestion(
      id: 'c10c2_q13',
      lessonId: 'c10_en_sci_p1_2627_ch2',
      promptKn: '',
      promptEn:
          'Which three products are formed together in the chlor-alkali process using brine (aqueous NaCl)?',
      bigDisplay: '2NaCl + 2H₂O —(Elec.)→ ?',
      options: [
        'NaOH, Cl₂, and H₂',
        'Na₂CO₃, CO₂, and H₂O',
        'NaHCO₃, NH₄Cl, and O₂',
        'HCl, O₂, and Na',
      ],
      answerIndex: 0,
      optionFontSize: 15,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          '2NaCl(aq) + 2H₂O(l) → 2NaOH(aq) + Cl₂(g) + H₂(g). "Chlor" = chlorine; "alkali" = sodium hydroxide.',
    ),
  ],
);
