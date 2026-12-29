import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Science — Printed Chapter 12:
/// `Magnetic Effects of Electric Current` (`ktbs_c10_en_science_p1_2026_27`,
/// `order: 6`, DIKSHA `do_3146691075171450881185`, PDF/printed pp. 95–107,
/// QR `1064CH13`).
/// Kannada fields are intentionally empty (`''`) for this English-only task.
const ChapterLearningContent c10ScienceCh12En = ChapterLearningContent(
  id: 'c10_en_sci_p1_2627_ch12',
  textbookId: 'ktbs_c10_en_science_p1_2026_27',
  chapterOrder: 6,
  subjectId: 'science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 12: Magnetic Effects of Electric Current',
  summaryKn: '',
  summaryEn:
      'An electric current produces a magnetic field around it, connecting electricity '
      'and magnetism. In this chapter, you will learn about magnetic field lines, '
      'the fields of straight wires, circular loops, and solenoids, Fleming’s '
      'left-hand rule for the force on a conductor, and domestic electric circuit safety.',
  concepts: [
    ChapterConcept(
      emoji: '🧲',
      titleKn: '',
      titleEn: '1. Magnetic Field & Field Lines (Sec. 12.1, pp. 95–97)',
      detailKn: '',
      detailEn:
          'Activity 12.1 (Oersted’s observation): Placing a compass needle beneath '
          'a current-carrying copper wire deflects the needle, proving electricity '
          'creates a magnetic field.\n\n'
          'Field lines (Act. 12.2 iron filings, Act. 12.3 compass trace):\n'
          '• A magnetic field has both direction and magnitude (vector quantity).\n'
          '• Outside a magnet, field lines emerge from the North (N) pole and merge '
          'at the South (S) pole; inside, they run from S to N — forming CLOSED CURVES.\n'
          '• Closeness (crowding) of lines indicates stronger magnetic field.\n'
          '• Field lines NEVER intersect each other (otherwise a compass at that '
          'point would have to point in two directions at once, which is impossible).',
    ),
    ChapterConcept(
      emoji: '➡️',
      titleKn: '',
      titleEn: '2. Straight Conductor & Right-Hand Thumb Rule (Sec. 12.2.1–12.2.2, pp. 97–100)',
      detailKn: '',
      detailEn:
          'Activities 12.4 & 12.5:\n'
          '• Field lines around a straight current-carrying wire are concentric circles '
          'centred on the wire.\n'
          '• Reversing the current direction reverses the direction of the magnetic field.\n'
          '• Field strength increases with larger current (I) and decreases as distance '
          '(r) from the wire increases (circles grow wider).\n\n'
          'Maxwell’s Right-Hand Thumb Rule: Imagine holding a current-carrying wire '
          'in your right hand with the thumb pointing along the current. Your curled '
          'fingers show the direction of the magnetic field lines.',
    ),
    ChapterConcept(
      emoji: '⭕',
      titleKn: '',
      titleEn: '3. Circular Loop & Solenoid (Sec. 12.2.3–12.2.4, pp. 100–102)',
      detailKn: '',
      detailEn:
          'Circular loop (Act. 12.6):\n'
          '• Near each segment of the loop, field lines are circular; at the centre, '
          'they appear straight and add up in the same direction.\n'
          '• A coil with n turns produces a field n times stronger than a single turn.\n\n'
          'Solenoid:\n'
          '• A coil of many circular turns of insulated copper wire wrapped closely '
          'in the shape of a cylinder.\n'
          '• Its magnetic field pattern is identical to a BAR MAGNET (one end acts '
          'as N pole, the other as S pole).\n'
          '• Inside the solenoid, field lines are parallel straight lines — the field '
          'is UNIFORM everywhere inside.\n'
          '• Placing a soft iron core inside creates a strong ELECTROMAGNET.',
    ),
    ChapterConcept(
      emoji: '🖐️',
      titleKn: '',
      titleEn: '4. Force on a Conductor & Fleming’s Left-Hand Rule (Sec. 12.3, pp. 102–104)',
      detailKn: '',
      detailEn:
          'Activity 12.7: A current-carrying aluminium rod AB suspended inside a '
          'horse-shoe magnet experiences a mechanical force and swings sideways. '
          'Reversing either the current or the magnet’s poles reverses the force.\n'
          '• Force is maximum when current and magnetic field are perpendicular (90°).\n\n'
          'Fleming’s Left-Hand Rule: Stretch thumb, forefinger, and middle finger '
          'of your LEFT hand mutually perpendicular:\n'
          '• Forefinger → Magnetic Field (B)\n'
          '• Middle finger → Current (I)\n'
          '• Thumb → Force / Motion (F)\n\n'
          'Medicine link (p. 104): Even faint nerve currents produce tiny magnetic '
          'fields; MRI (Magnetic Resonance Imaging) uses strong magnetic fields to '
          'image internal organs like the heart and brain safely.',
    ),
    ChapterConcept(
      emoji: '🏠',
      titleKn: '',
      titleEn: '5. Domestic Electric Circuits & Safety (Sec. 12.4, pp. 104–106)',
      detailKn: '',
      detailEn:
          'In India, domestic mains supply alternating current (AC) at 220 V, 50 Hz.\n'
          'Three insulated wires enter a home:\n'
          '• Live wire (positive) — RED insulation\n'
          '• Neutral wire (negative) — BLACK insulation\n'
          '• Earth wire (safety) — GREEN insulation, connected to a metal plate deep '
          'in the earth so any leakage current from metallic bodies (iron, toaster, '
          'fridge) flows safely to ground, preventing severe shocks.\n\n'
          'Two separate parallel circuits are used in homes:\n'
          '• 15 A circuit: high-power appliances (geysers, air coolers, ovens).\n'
          '• 5 A circuit: low-power devices (bulbs, fans, TV).',
    ),
    ChapterConcept(
      emoji: '⚠️',
      titleKn: '',
      titleEn: '6. Overloading, Short-Circuiting & Fuse (Sec. 12.4, pp. 105–106)',
      detailKn: '',
      detailEn:
          '• Short-circuiting: occurs when damaged insulation allows live and neutral '
          'wires to touch directly, causing current to jump sharply.\n'
          '• Overloading: caused by accidental supply voltage hikes or plugging too '
          'many high-power appliances into a single socket.\n'
          '• Electric fuse: placed in series on the live wire; Joule heating melts the '
          'fuse wire during an overload or short circuit, stopping current and '
          'protecting appliances and homes from electrical fires.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ch12_v1',
      symbol: 'N → S',
      sound: 'Field lines',
      word: 'Closed curves · Never intersect',
      wordKn: '',
      wordEn: 'Closed curves · Never intersect',
      meaning: 'Outside: N → S | Inside: S → N',
      descriptionKn: '',
      descriptionEn: 'Closer lines mean a stronger magnetic field',
      emoji: '🧲',
    ),
    LearningItem(
      id: 'c10_ch12_v2',
      symbol: 'Right Hand',
      sound: 'Thumb Rule',
      word: 'Thumb = Current · Fingers = Field',
      wordKn: '',
      wordEn: 'Thumb = Current · Fingers = Field',
      meaning: 'Direction of B around a straight wire',
      descriptionKn: '',
      descriptionEn: 'Concentric circles around the conductor',
      emoji: '👍',
    ),
    LearningItem(
      id: 'c10_ch12_v3',
      symbol: 'Solenoid',
      sound: 'Uniform field',
      word: 'Acts like a Bar Magnet',
      wordKn: '',
      wordEn: 'Acts like a Bar Magnet',
      meaning: 'Parallel straight lines inside coil',
      descriptionKn: '',
      descriptionEn: 'Add a soft iron core to form an electromagnet',
      emoji: '🌀',
    ),
    LearningItem(
      id: 'c10_ch12_v4',
      symbol: 'Left Hand',
      sound: 'Fleming Rule',
      word: 'F (Thumb) · B (Fore) · I (Mid)',
      wordKn: '',
      wordEn: 'F (Thumb) · B (Fore) · I (Mid)',
      meaning: 'Force on current-carrying wire in B',
      descriptionKn: '',
      descriptionEn: 'Maximum force when I and B are at 90°',
      emoji: '🖐️',
    ),
    LearningItem(
      id: 'c10_ch12_v5',
      symbol: '220 V / 50 Hz',
      sound: 'Domestic AC',
      word: 'Red Live · Black Neutral · Green Earth',
      wordKn: '',
      wordEn: 'Red Live · Black Neutral · Green Earth',
      meaning: '15 A (heavy) & 5 A (light) parallel lines',
      descriptionKn: '',
      descriptionEn: 'Earth wire protects against metallic-body shocks',
      emoji: '🏠',
    ),
    LearningItem(
      id: 'c10_ch12_v6',
      symbol: 'Fuse',
      sound: 'Protection',
      word: 'Breaks Overload & Short Circuit',
      wordKn: '',
      wordEn: 'Breaks Overload & Short Circuit',
      meaning: 'Connected in series with live wire',
      descriptionKn: '',
      descriptionEn: 'Prevents overheating and electrical fires',
      emoji: '🛡️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '⚡',
      titleKn: '',
      titleEn: 'Example 1: Overhead Power Line Direction (Ex. 12.1)',
      bodyKn: '',
      bodyEn:
          'A horizontal power line carries current from east to west. Applying the '
          'right-hand thumb rule: viewed from the east end, the magnetic field circles '
          'CLOCKWISE; viewed from the west end, it circles ANTI-CLOCKWISE.',
    ),
    ChapterExample(
      emoji: '🔬',
      titleKn: '',
      titleEn: 'Example 2: Electron Entering a Magnetic Field (Ex. 12.2)',
      bodyKn: '',
      bodyEn:
          'An electron enters a magnetic field directed to the right while moving '
          'downward. Since electrons are negatively charged, conventional current '
          'points UPWARD. By Fleming’s left-hand rule, the force pushes the electron '
          'INTO the page.',
    ),
    ChapterExample(
      emoji: '🏥',
      titleKn: '',
      titleEn: 'Example 3: MRI Scans in Hospitals',
      bodyKn: '',
      bodyEn:
          'Weak ion currents along nerve cells create tiny magnetic fields in our '
          'body. MRI machines use strong magnetic fields to obtain detailed images '
          'of internal organs such as the brain and heart without harmful X-rays.',
    ),
    ChapterExample(
      emoji: '🍳',
      titleKn: '',
      titleEn: 'Example 4: Why Metallic Appliances Need Earthing',
      bodyKn: '',
      bodyEn:
          'If live insulation wears off inside an electric iron or toaster, the '
          'green earth wire provides a very low-resistance path straight to the '
          'ground, keeping the casing near earth potential and protecting the user.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Why don’t two magnetic field lines intersect each other?',
      hintKn: '',
      hintEn: 'What would a compass needle do at the crossing point?',
      answerKn: '',
      answerEn:
          'If two field lines intersected, a compass needle placed at that point '
          'would have to point in two different directions simultaneously, which '
          'is impossible.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] State the colour codes for live, neutral, and earth wires in domestic circuits.',
      hintKn: '',
      hintEn: 'Recall Sec. 12.4 wire insulation colours.',
      answerKn: '',
      answerEn:
          'Live wire: Red insulation. Neutral wire: Black insulation. '
          'Earth wire: Green insulation.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] State Maxwell’s right-hand thumb rule and name the shape of field lines around a straight current-carrying wire.',
      hintKn: '',
      hintEn: 'Thumb points along current; fingers wrap around the wire.',
      answerKn: '',
      answerEn:
          'Holding the wire in the right hand with the thumb pointing along the '
          'current, the curled fingers indicate the magnetic field direction. '
          'The field lines are concentric circles centred on the wire.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How does a solenoid behave like a magnet? How can you make a strong electromagnet using one?',
      hintKn: '',
      hintEn: 'Think about the field pattern inside and what core material helps.',
      answerKn: '',
      answerEn:
          'A current-carrying solenoid acts like a bar magnet with north and south '
          'poles and a uniform parallel magnetic field inside. Placing a piece of '
          'soft iron inside the coil magnetises it into a strong electromagnet.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Distinguish between short-circuiting and overloading in a household electric circuit.',
      hintKn: '',
      hintEn: 'Compare direct wire contact vs. too many appliances / voltage surge.',
      answerKn: '',
      answerEn:
          'Short-circuiting happens when damaged insulation allows live and neutral '
          'wires to touch directly, causing an abrupt current spike. Overloading '
          'occurs when too many appliances are connected to one socket or supply '
          'voltage rises suddenly.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] State Fleming’s left-hand rule and explain when the force on a current-carrying conductor in a magnetic field is maximum.',
      hintKn: '',
      hintEn: 'Recall which finger represents Field, Current, and Force.',
      answerKn: '',
      answerEn:
          'Stretch thumb, forefinger, and middle finger of the left hand mutually '
          'perpendicular: forefinger points along magnetic field (B), middle finger '
          'along current (I), and thumb along force/motion (F). The force is largest '
          'when current is perpendicular (90°) to the magnetic field.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] An electric oven rated 2 kW is operated in a 220 V domestic circuit with a 5 A fuse. What result do you expect? Explain.',
      hintKn: '',
      hintEn: 'Calculate the current using I = P / V and compare with 5 A.',
      answerKn: '',
      answerEn:
          'Current drawn I = 2,000 W / 220 V ≈ 9.09 A. Since 9.09 A exceeds the '
          '5 A fuse rating, the fuse will melt and break the circuit to prevent '
          'overloading and fire.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] List two ways to increase the strength of the magnetic field at the centre of a current-carrying circular coil.',
      hintKn: '',
      hintEn: 'Recall Activity 12.6.',
      answerKn: '',
      answerEn:
          '1. Increase the electric current flowing through the coil. '
          '2. Increase the number of turns (n) in the coil (or reduce its radius).',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10c12_q1',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'The magnetic field lines inside a long straight solenoid carrying current are:',
      bigDisplay: 'Solenoid',
      options: [
        'Zero everywhere',
        'Decreasing toward its ends',
        'Increasing toward its ends',
        'The same at all points (uniform)',
      ],
      answerIndex: 3,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Inside a solenoid, magnetic field lines are parallel straight lines, so the field is uniform everywhere inside.',
    ),
    CurriculumQuestion(
      id: 'c10c12_q2',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'What is the colour of the insulation on the earth wire in Indian domestic circuits?',
      bigDisplay: 'Safety Wire',
      options: ['Red', 'Black', 'Green', 'Blue'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Red = live, Black = neutral, Green = earth.',
    ),
    CurriculumQuestion(
      id: 'c10c12_q3',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'Which scientist first demonstrated that an electric current deflects a nearby compass needle?',
      bigDisplay: 'Act. 12.1',
      options: ['Ohm', 'Joule', 'Hans Christian Oersted', 'Isaac Newton'],
      answerIndex: 2,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Oersted discovered the link between electricity and magnetism in 1820.',
    ),
    CurriculumQuestion(
      id: 'c10c12_q4',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'In India, domestic alternating current (AC) is supplied at:',
      bigDisplay: '🏠 Mains',
      options: ['110 V, 60 Hz', '220 V, 50 Hz', '240 V, 100 Hz', '12 V, 50 Hz'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Indian domestic supply is 220 V potential difference at 50 Hz frequency.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10c12_q5',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'At the time of a short circuit, the current in the circuit:',
      bigDisplay: 'Live ↔ Neutral',
      options: [
        'Reduces substantially',
        'Does not change',
        'Increases heavily',
        'Varies continuously',
      ],
      answerIndex: 2,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Direct contact between live and neutral wires drops resistance drastically, causing current to jump heavily.',
    ),
    CurriculumQuestion(
      id: 'c10c12_q6',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'In Fleming’s left-hand rule, what does the forefinger indicate?',
      bigDisplay: '🖐️ Left Hand',
      options: [
        'Force / motion',
        'Magnetic field direction',
        'Electric current direction',
        'Resistance',
      ],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Forefinger = Field (B), Middle finger = Current (I), Thumb = Force (F).',
    ),
    CurriculumQuestion(
      id: 'c10c12_q7',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'Which high-current rating circuit in homes is used for geysers and air coolers?',
      bigDisplay: 'Domestic Lines',
      options: ['1 A circuit', '2 A circuit', '5 A circuit', '15 A circuit'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn:
          'Homes use 15 A circuits for high-power appliances and 5 A circuits for bulbs and fans.',
    ),
    CurriculumQuestion(
      id: 'c10c12_q8',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'Inside a bar magnet, magnetic field lines run from:',
      bigDisplay: 'Magnet Interior',
      options: [
        'North pole to South pole',
        'South pole to North pole',
        'Centre to both poles',
        'No lines exist inside',
      ],
      answerIndex: 1,
      optionFontSize: 14.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'Field lines form closed curves: N → S outside the magnet and S → N inside it.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10c12_q9',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'An electron moves downward into a magnetic field pointing to the right. Using Fleming’s left-hand rule, the force on the electron is directed (Ex. 12.2):',
      bigDisplay: 'e⁻ ↓   B →',
      options: [
        'To the right',
        'To the left',
        'Out of the page',
        'Into the page',
      ],
      answerIndex: 3,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Conventional current is opposite to electron velocity (upward). With B right and I up, left-hand thumb points into the page.',
    ),
    CurriculumQuestion(
      id: 'c10c12_q10',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'A horizontal power line carries current from east to west. Looking from the east end, the magnetic field circles:',
      bigDisplay: 'Current: E → W',
      options: [
        'Clockwise',
        'Anti-clockwise',
        'Straight upward',
        'Straight downward',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn:
          'Pointing your right thumb west (E → W), fingers curl clockwise when viewed from the east end (Ex. 12.1).',
    ),
    CurriculumQuestion(
      id: 'c10c12_q11',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'A 2 kW electric oven is plugged into a 220 V line with a 5 A fuse. What happens?',
      bigDisplay: 'I = 2000 / 220',
      options: [
        'It works normally at 4 A',
        'Fuse melts because current is ~9.1 A',
        'Voltage drops to 110 V safely',
        'Earth wire supplies the extra current',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn:
          'I = P/V = 2000/220 ≈ 9.09 A > 5 A rating, so the fuse melts to stop overload.',
    ),
    CurriculumQuestion(
      id: 'c10c12_q12',
      lessonId: 'c10_en_sci_p1_2627_ch12',
      promptKn: '',
      promptEn: 'A soft iron core placed inside a current-carrying solenoid converts it into a strong:',
      bigDisplay: 'Solenoid + Soft Iron',
      options: ['Generator', 'Voltmeter', 'Electromagnet', 'Fuse'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn:
          'The strong uniform field inside the solenoid magnetises the soft iron piece into an electromagnet.',
    ),
  ],
);
