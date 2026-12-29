import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 11:
/// `Electricity` (`ktbs_c10_en_science_p1_2026_27`, `order: 5`,
/// DIKSHA `do_314669105772789760114`, PDF/printed pp. 71–94, QR `1064CH12`).
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh11En = ChapterLearningContent(
  id: 'c10_en_sci_p1_2627_ch11',
  textbookId: 'ktbs_c10_en_science_p1_2026_27',
  chapterOrder: 5,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 11: Electricity',
  summaryKn: '',
  summaryEn:
      'Electricity is a controllable and convenient form of energy used in homes, '
      'schools, and industries. In this chapter, you will study electric current, '
      'potential difference, circuit symbols, Ohm’s law, resistivity, series and '
      'parallel resistor combinations, Joule’s heating effect, and electric power.',
  concepts: [
    ChapterConcept(
      emoji: '⚡',
      titleKn: '',
      titleEn: '1. Electric Current & Circuit (Sec. 11.1, pp. 71–73)',
      detailKn: '',
      detailEn:
          'A continuous and closed path of an electric current is called an electric '
          'circuit. Current is the rate of flow of electric charge:\n'
          '• I = Q / t\n'
          '• SI unit of charge: coulomb (C). One electron carries e = 1.6 × 10⁻¹⁹ C, '
          'so 1 C ≈ 6 × 10¹⁸ electrons.\n'
          '• SI unit of current: ampere (A), where 1 A = 1 C/s (1 mA = 10⁻³ A, '
          '1 µA = 10⁻⁶ A).\n\n'
          'Convention: Electric current flows from the positive terminal to the '
          'negative terminal (opposite to electron flow). An ammeter measures '
          'current and is always connected in SERIES.',
    ),
    ChapterConcept(
      emoji: '🔋',
      titleKn: '',
      titleEn: '2. Electric Potential Difference (Sec. 11.2, pp. 73–74)',
      detailKn: '',
      detailEn:
          'Charges move along a metallic wire only when a cell or battery creates '
          'a potential difference (voltage) between two points.\n'
          '• V = W / Q  (Work done per unit charge)\n'
          '• SI unit: volt (V), where 1 V = 1 J/C.\n\n'
          'A voltmeter measures potential difference and is always connected in '
          'PARALLEL across the points being measured.',
    ),
    ChapterConcept(
      emoji: '📐',
      titleKn: '',
      titleEn: '3. Circuit Diagrams & Symbols (Sec. 11.3, Table 11.1, pp. 74–75)',
      detailKn: '',
      detailEn:
          'Standard symbols let us draw clear circuit diagrams showing how '
          'components connect:\n'
          '• Electric cell & battery (combination of cells)\n'
          '• Plug key or switch (open vs. closed)\n'
          '• Wire joint vs. wires crossing without joining\n'
          '• Electric bulb\n'
          '• Resistor of fixed resistance (R) & variable resistance / rheostat\n'
          '• Ammeter (A, in series) & voltmeter (V, in parallel)\n\n'
          'Recap: Always place the ammeter in series along the main path and '
          'the voltmeter in parallel across the component.',
    ),
    ChapterConcept(
      emoji: '📊',
      titleKn: '',
      titleEn: '4. Ohm’s Law & Resistance (Sec. 11.4, pp. 75–77)',
      detailKn: '',
      detailEn:
          'Activity 11.1 tests a nichrome wire with 1, 2, 3, and 4 cells and finds '
          'that V / I stays constant (a straight-line V–I graph through the origin).\n'
          '• Ohm’s Law: At constant temperature, potential difference V across a '
          'metallic wire is directly proportional to the current I: V ∝ I ⇒ V = I R.\n'
          '• Resistance R = V / I opposes the flow of charge.\n'
          '• SI unit: ohm (Ω), where 1 Ω = 1 V/A.\n\n'
          'Activity 11.2 shows that different components (torch bulb, nichrome wire, '
          '10 W bulb) pass different currents at the same voltage because their '
          'resistances differ. A rheostat regulates current without changing voltage.',
    ),
    ChapterConcept(
      emoji: '🧵',
      titleKn: '',
      titleEn: '5. Factors Affecting Resistance & Resistivity (Sec. 11.5, pp. 77–81)',
      detailKn: '',
      detailEn:
          'Activity 11.3 shows that resistance R of a uniform conductor depends on:\n'
          '1. Length (l): R ∝ l (doubling length doubles R).\n'
          '2. Area of cross-section (A): R ∝ 1/A (a thicker wire has lower R).\n'
          '3. Nature of the material (resistivity ρ).\n'
          '4. Temperature.\n\n'
          'Combined formula: R = ρ l / A\n'
          '• SI unit of resistivity (ρ): ohm-metre (Ω m).\n'
          '• Table 11.2 (20 °C): Good conductors (Ag, Cu, Al) have very low ρ '
          '(~10⁻⁸ Ω m); insulators (glass, rubber) have huge ρ (10¹⁰–10¹⁷ Ω m).\n'
          '• Alloys (e.g., nichrome, manganin, constantan) have higher ρ than pure '
          'metals and do not oxidise easily at high temperatures — ideal for heating '
          'elements in irons and toasters.',
    ),
    ChapterConcept(
      emoji: '🔗',
      titleKn: '',
      titleEn: '6. Resistors in Series & Parallel (Sec. 11.6, pp. 81–88)',
      detailKn: '',
      detailEn:
          'Series combination (Act. 11.4–11.5):\n'
          '• Same current I flows through every resistor.\n'
          '• Total voltage splits: V = V₁ + V₂ + V₃.\n'
          '• Equivalent resistance: Rₛ = R₁ + R₂ + R₃ (greater than any single resistor).\n'
          '• Drawback: If one device fails, the whole circuit breaks.\n\n'
          'Parallel combination (Act. 11.6):\n'
          '• Same potential difference V across every branch.\n'
          '• Total current splits: I = I₁ + I₂ + I₃.\n'
          '• Equivalent resistance: 1/Rₚ = 1/R₁ + 1/R₂ + 1/R₃ (less than the smallest resistor).\n'
          '• Advantage: Devices work independently and draw the current they need.',
    ),
    ChapterConcept(
      emoji: '🔥',
      titleKn: '',
      titleEn: '7. Heating Effect of Electric Current (Sec. 11.7, pp. 88–90)',
      detailKn: '',
      detailEn:
          'When current passes through a high-resistance conductor, electrical '
          'energy converts into heat (work done W = VQ = VIt).\n'
          '• Joule’s Law of Heating: H = I² R t\n'
          'Heat produced is proportional to:\n'
          '  1. Square of current (I²)\n'
          '  2. Resistance (R)\n'
          '  3. Time (t)\n\n'
          'Practical applications (Sec. 11.7.1):\n'
          '• Heating appliances: electric iron, toaster, oven, kettle, geyser.\n'
          '• Filament bulb: tungsten (melting point 3380 °C) inside bulbs filled '
          'with inert N₂ or Ar gas to prolong filament life.\n'
          '• Electric fuse: placed in SERIES; thin wire of metal/alloy with suitable '
          'melting point melts and breaks the circuit if current exceeds its rating '
          '(common domestic ratings: 1 A, 2 A, 3 A, 5 A, 10 A).',
    ),
    ChapterConcept(
      emoji: '💡',
      titleKn: '',
      titleEn: '8. Electric Power & Energy (Sec. 11.8, pp. 91–92)',
      detailKn: '',
      detailEn:
          'Electric power is the rate at which electrical energy is dissipated or '
          'consumed in a circuit:\n'
          '• P = V I = I² R = V² / R\n'
          '• SI unit: watt (W), where 1 W = 1 V × 1 A (1 kW = 1,000 W).\n\n'
          'Commercial unit of electrical energy:\n'
          '• 1 kilowatt-hour (kWh) = 1 "unit"\n'
          '• 1 kWh = 1,000 W × 3,600 s = 3.6 × 10⁶ J\n'
          'Electricity bills charge based on total energy consumed in kWh (units).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch11_v1',
      symbol: 'I = Q / t',
      sound: 'Current',
      word: 'Ampere (A) = C / s',
      wordKn: '',
      wordEn: 'Ampere (A) = C / s',
      meaning: 'Rate of flow of charge',
      descriptionKn: '',
      descriptionEn: 'Measured by an ammeter connected in series',
      emoji: '⚡',
    ),
    LearningItem(
      id: 'c10_ch11_v2',
      symbol: 'V = W / Q',
      sound: 'Voltage',
      word: 'Volt (V) = J / C',
      wordKn: '',
      wordEn: 'Volt (V) = J / C',
      meaning: 'Work done per unit charge',
      descriptionKn: '',
      descriptionEn: 'Measured by a voltmeter connected in parallel',
      emoji: '🔋',
    ),
    LearningItem(
      id: 'c10_ch11_v3',
      symbol: 'V = I R',
      sound: 'Ohm’s Law',
      word: 'R = V / I  (Ω)',
      wordKn: '',
      wordEn: 'R = V / I  (Ω)',
      meaning: 'Valid at constant temperature',
      descriptionKn: '',
      descriptionEn: 'V–I graph is a straight line through the origin',
      emoji: '📈',
    ),
    LearningItem(
      id: 'c10_ch11_v4',
      symbol: 'R = ρl/A',
      sound: 'Resistivity',
      word: 'ρ unit: Ω m',
      wordKn: '',
      wordEn: 'ρ unit: Ω m',
      meaning: 'Longer/thinner wire → higher R',
      descriptionKn: '',
      descriptionEn: 'Alloys like nichrome resist oxidation when hot',
      emoji: '🧵',
    ),
    LearningItem(
      id: 'c10_ch11_v5',
      symbol: 'Rₛ & Rₚ',
      sound: 'Combinations',
      word: 'Rₛ = ΣR · 1/Rₚ = Σ(1/R)',
      wordKn: '',
      wordEn: 'Rₛ = ΣR · 1/Rₚ = Σ(1/R)',
      meaning: 'Series: same I | Parallel: same V',
      descriptionKn: '',
      descriptionEn: 'Homes wire appliances in parallel',
      emoji: '🔗',
    ),
    LearningItem(
      id: 'c10_ch11_v6',
      symbol: 'H = I²Rt',
      sound: 'Joule Law',
      word: 'Heat in joules (J)',
      wordKn: '',
      wordEn: 'Heat in joules (J)',
      meaning: 'Basis of irons, heaters & fuses',
      descriptionKn: '',
      descriptionEn: 'Tungsten melts at 3380 °C; fuses protect circuits',
      emoji: '🔥',
    ),
    LearningItem(
      id: 'c10_ch11_v7',
      symbol: 'P = VI',
      sound: 'Power',
      word: 'P = I²R = V²/R (W)',
      wordKn: '',
      wordEn: 'P = I²R = V²/R (W)',
      meaning: 'Rate of electrical energy use',
      descriptionKn: '',
      descriptionEn: '1 kWh = 3.6 × 10⁶ J = 1 electricity unit',
      emoji: '💡',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🔌',
      titleKn: '',
      titleEn: 'Example 1: Charge Through a Bulb (Ex. 11.1) & Work Done (Ex. 11.2)',
      bodyKn: '',
      bodyEn:
          'A bulb draws 0.5 A for 10 min (600 s): Q = I × t = 0.5 × 600 = 300 C. '
          'Moving 2 C across a 12 V potential difference requires work '
          'W = V × Q = 12 × 2 = 24 J.',
    ),
    ChapterExample(
      emoji: '🪔',
      titleKn: '',
      titleEn: 'Example 2: Same Voltage, Different Currents (Ex. 11.3 & 11.4)',
      bodyKn: '',
      bodyEn:
          'At 220 V, a 1200 Ω bulb draws 220/1200 = 0.18 A, while a 100 Ω heater '
          'coil draws 220/100 = 2.2 A. If a heater draws 4 A at 60 V, its R = 15 Ω; '
          'raising the voltage to 120 V doubles the current to 8 A.',
    ),
    ChapterExample(
      emoji: '📏',
      titleKn: '',
      titleEn: 'Example 3: Reshaping a Wire (Ex. 11.6)',
      bodyKn: '',
      bodyEn:
          'A wire of length l and area A has R₁ = 4 Ω. Another wire of the same '
          'material has length l/2 and area 2A. Its resistance is '
          'R₂ = ρ(l/2)/(2A) = (1/4)(ρl/A) = 4/4 = 1 Ω.',
    ),
    ChapterExample(
      emoji: '🏠',
      titleKn: '',
      titleEn: 'Example 4: Series vs. Parallel Circuits (Ex. 11.7 & 11.8)',
      bodyKn: '',
      bodyEn:
          'In series, 20 Ω and 4 Ω give Rₛ = 24 Ω. Across 6 V, I = 0.25 A, '
          'splitting voltage into 5 V and 1 V. In parallel, 5 Ω, 10 Ω, and 30 Ω '
          'across 12 V carry 2.4 A, 1.2 A, and 0.4 A (total 4 A, Rₚ = 3 Ω).',
    ),
    ChapterExample(
      emoji: '🧾',
      titleKn: '',
      titleEn: 'Example 5: Monthly Electricity Bill (Ex. 11.13)',
      bodyKn: '',
      bodyEn:
          'A 400 W refrigerator runs 8 hours/day for 30 days. Total energy = '
          '400 W × 8 h × 30 d = 96,000 Wh = 96 kWh. At ₹3.00 per kWh, the bill '
          'is 96 × ₹3 = ₹288.00.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] How are an ammeter and a voltmeter connected in an electric circuit?',
      hintKn: '',
      hintEn: 'One measures current flowing through a path; the other compares two points.',
      answerKn: '',
      answerEn:
          'An ammeter is always connected in series so the full current flows '
          'through it. A voltmeter is connected in parallel across the two points '
          'whose potential difference is being measured.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Define 1 volt of potential difference and write its formula.',
      hintKn: '',
      hintEn: 'Use V = W / Q with SI units.',
      answerKn: '',
      answerEn:
          '1 volt is the potential difference between two points when 1 joule of '
          'work is done to move 1 coulomb of charge between them (1 V = 1 J/C).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why are heating coils of electric toasters and irons made of an alloy rather than a pure metal?',
      hintKn: '',
      hintEn: 'Consider both resistivity and oxidation at high temperatures.',
      answerKn: '',
      answerEn:
          'Alloys such as nichrome have higher resistivity than pure metals '
          '(producing more heat) and do not oxidise (burn) easily even at high '
          'operating temperatures.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] What are the advantages of connecting electrical devices in parallel rather than in series in homes?',
      hintKn: '',
      hintEn: 'Think about voltage, current needs, and what happens if one bulb fuses.',
      answerKn: '',
      answerEn:
          'Each appliance receives the full supply voltage and draws its required '
          'current independently; appliances can have separate switches; if one '
          'fails, the others keep working; and total resistance decreases.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] 100 J of heat is produced each second in a 4 Ω resistance. Find the potential difference across the resistor (Ex. 11.11).',
      hintKn: '',
      hintEn: 'First use H = I²Rt to find I, then V = IR.',
      answerKn: '',
      answerEn:
          'I² = H / (R t) = 100 / (4 × 1) = 25 ⇒ I = 5 A. '
          'Then V = I R = 5 × 4 = 20 V.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Compute the combined resistance and total current when 10 Ω || 40 Ω is in series with 30 Ω || 20 Ω || 60 Ω across a 12 V battery (Ex. 11.9).',
      hintKn: '',
      hintEn: 'Solve each parallel group separately, then add them.',
      answerKn: '',
      answerEn:
          'Group 1: 1/R₁ = 1/10 + 1/40 = 5/40 ⇒ R₁ = 8 Ω. '
          'Group 2: 1/R₂ = 1/30 + 1/20 + 1/60 = 6/60 ⇒ R₂ = 10 Ω. '
          'Total R = 8 + 10 = 18 Ω. Current I = 12 / 18 ≈ 0.67 A.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] An electric iron consumes 840 W at maximum heating and 360 W at minimum heating on a 220 V line. Find the current in each case (Ex. 11.10).',
      hintKn: '',
      hintEn: 'Use P = V I ⇒ I = P / V.',
      answerKn: '',
      answerEn:
          'Maximum: I = 840 / 220 ≈ 3.82 A (R ≈ 57.6 Ω). '
          'Minimum: I = 360 / 220 ≈ 1.64 A (R ≈ 134.15 Ω).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Why does the cord of an electric heater not glow while the heating element does?',
      hintKn: '',
      hintEn: 'Compare the resistance of the thick copper cord and the nichrome element.',
      answerKn: '',
      answerEn:
          'Both carry the same current I, and H = I²Rt. The heating element has '
          'very high resistance so it produces intense heat and glows, whereas '
          'the copper connecting cord has very low resistance and stays cool.',
    ),
  ],
  quizQuestions: [
    // --- Easy (5) ---
    CurriculumQuestion(
      id: 'c10c11_q1',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'What is the SI unit of electric current?',
      bigDisplay: 'I = Q / t',
      options: ['Volt (V)', 'Ampere (A)', 'Ohm (Ω)', 'Coulomb (C)'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Electric current is measured in amperes (1 A = 1 C/s).',
    ),
    CurriculumQuestion(
      id: 'c10c11_q2',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'How much electric charge flows when 0.5 A passes for 10 minutes?',
      bigDisplay: 'Q = I × t',
      options: ['5 C', '50 C', '300 C', '600 C'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          'Convert 10 minutes to 600 s. Q = 0.5 A × 600 s = 300 C (Ex. 11.1).',
    ),
    CurriculumQuestion(
      id: 'c10c11_q3',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'Which metal is used for the filament of an incandescent electric bulb?',
      bigDisplay: 'm.p. = 3380 °C',
      options: ['Copper', 'Aluminium', 'Tungsten', 'Iron'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Tungsten has a very high melting point (3380 °C) and stays intact while glowing white-hot.',
    ),
    CurriculumQuestion(
      id: 'c10c11_q4',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: '1 kilowatt-hour (kWh) is equal to how many joules?',
      bigDisplay: '1 kWh = ?',
      options: ['3.6 × 10³ J', '3.6 × 10⁵ J', '3.6 × 10⁶ J', '1.0 × 10⁶ J'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '1 kWh = 1,000 W × 3,600 s = 3.6 × 10⁶ J.',
    ),
    CurriculumQuestion(
      id: 'c10c11_q5',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'Which device is always connected in series with the main circuit to prevent excess current damage?',
      bigDisplay: 'Safety Device',
      options: ['Voltmeter', 'Electric fuse', 'Switch', 'Earth wire'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'An electric fuse sits in series and melts to break the circuit if current exceeds its rated value.',
    ),
    // --- Medium (5) ---
    CurriculumQuestion(
      id: 'c10c11_q6',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'A bulb connected to a 220 V generator draws 0.5 A current. What is the power of the bulb?',
      bigDisplay: 'P = V × I',
      options: ['44 W', '110 W', '220 W', '440 W'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'P = V × I = 220 V × 0.5 A = 110 W (Ex. 11.12).',
    ),
    CurriculumQuestion(
      id: 'c10c11_q7',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'Three resistors of 5 Ω, 10 Ω, and 30 Ω are connected in parallel. What is their equivalent resistance?',
      bigDisplay: '5 Ω || 10 Ω || 30 Ω',
      options: ['3 Ω', '10 Ω', '15 Ω', '45 Ω'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          '1/Rₚ = 1/5 + 1/10 + 1/30 = (6 + 3 + 1)/30 = 10/30 = 1/3 ⇒ Rₚ = 3 Ω (Ex. 11.8).',
    ),
    CurriculumQuestion(
      id: 'c10c11_q8',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'What is the SI unit of electrical resistivity (ρ)?',
      bigDisplay: 'R = ρ l / A',
      options: ['Ω', 'Ω / m', 'Ω m', 'Ω m²'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'From ρ = R A / l, the unit is Ω × m² / m = Ω m.',
    ),
    CurriculumQuestion(
      id: 'c10c11_q9',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'Which of the following does NOT represent electrical power in a circuit?',
      bigDisplay: 'Power Formulas',
      options: ['I²R', 'IR²', 'VI', 'V²/R'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Valid power expressions are VI, I²R, and V²/R — never IR².',
    ),
    CurriculumQuestion(
      id: 'c10c11_q10',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'A 400 W refrigerator runs 8 hours per day for 30 days. How many units (kWh) of energy does it consume?',
      bigDisplay: 'Energy = P × t',
      options: ['32 kWh', '96 kWh', '120 kWh', '288 kWh'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          '400 W × 8 h × 30 d = 96,000 Wh = 96 kWh (costing ₹288 at ₹3/kWh, Ex. 11.13).',
    ),
    // --- Hard (5) ---
    CurriculumQuestion(
      id: 'c10c11_q11',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'A wire of length l and area A has resistance 4 Ω. What is the resistance of another wire of the same material with length l/2 and area 2A?',
      bigDisplay: 'R = ρ l / A',
      options: ['1 Ω', '2 Ω', '8 Ω', '16 Ω'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'R₂ = ρ(l/2)/(2A) = (1/4)(ρl/A) = 4/4 = 1 Ω (Ex. 11.6).',
    ),
    CurriculumQuestion(
      id: 'c10c11_q12',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: '100 J of heat is generated every second in a 4 Ω resistor. What is the potential difference across it?',
      bigDisplay: 'H = I² R t',
      options: ['5 V', '10 V', '20 V', '25 V'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          'I = √(H / Rt) = √(100 / 4) = 5 A. Therefore V = IR = 5 × 4 = 20 V (Ex. 11.11).',
    ),
    CurriculumQuestion(
      id: 'c10c11_q13',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'An electric bulb is rated 220 V and 100 W. When operated on 110 V, what power does it consume?',
      bigDisplay: 'P = V² / R',
      options: ['100 W', '75 W', '50 W', '25 W'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Resistance R = V²/P = 220²/100 = 484 Ω. At half the voltage (110 V), '
          'P = 110²/484 = 12,100/484 = 25 W (one-fourth of rated power).',
    ),
    CurriculumQuestion(
      id: 'c10c11_q14',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'A wire of resistance R is cut into 5 equal pieces and connected in parallel. If the equivalent resistance is R′, what is R / R′?',
      bigDisplay: '5 equal pieces in ||',
      options: ['1/25', '1/5', '5', '25'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Each piece has resistance R/5. Connecting 5 pieces in parallel gives '
          '1/R′ = 5 × (5/R) = 25/R ⇒ R/R′ = 25.',
    ),
    CurriculumQuestion(
      id: 'c10c11_q15',
      lessonId: 'c10_en_sci_p1_2627_ch11',
      promptKn: '',
      promptEn: 'Two resistors of 20 Ω and 4 Ω are connected in series to a 6 V battery. What is the potential difference across the 20 Ω resistor?',
      bigDisplay: '20 Ω + 4 Ω = 24 Ω',
      options: ['1 V', '4 V', '5 V', '6 V'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          'Total R = 24 Ω, so I = 6/24 = 0.25 A. Voltage across 20 Ω is '
          'V₁ = 0.25 × 20 = 5 V (Ex. 11.7).',
    ),
  ],
);
