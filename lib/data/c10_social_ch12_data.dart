import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Social Science (Geography) —
/// Printed Chapter 12: `India - Soils`
/// (`do_31401235683769548814842`, `order: 12`, embedded 2025 DSERT PDF
/// `do_31434777836216320017262`, pp. 102–105, QR `H4L8D1`).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10SocialCh12En = ChapterLearningContent(
  id: 'c10_en_ss_p1_ch12',
  textbookId: 'do_31401235683769548814842',
  chapterOrder: 12,
  subjectId: 'social_science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 12: India - Soils',
  summaryKn: '',
  summaryEn:
      'Soil is a vital national wealth that supports crops, forests, and human '
      'life. In this chapter, you will study the six major soil types of India, '
      'their regions and crops, causes and harmful effects of soil erosion, '
      'practical soil conservation methods, and key Pedology terms.',
  concepts: [
    ChapterConcept(
      emoji: '🌱',
      titleKn: '',
      titleEn: '1. Alluvial, Black & Red Soils (pp. 102–103)',
      detailKn: '',
      detailEn:
          'Soil forms through weathering of rocks combined with decayed organic '
          'matter.\n\n'
          '1. Alluvial Soil (MOST extensively spread): river-deposited fertile '
          'soil across UP, Bihar, WB, Odisha, Punjab, Haryana, Assam, Narmada/'
          'Tapi valleys, and coastal plains. Crops: wheat, paddy, sugarcane, '
          'cotton, jute.\n'
          '2. Black Soil (Regur / Black Cotton soil; Deccan Trap): weathered '
          'igneous rock; high clay, moisture-retentive, rich in lime & magnesium '
          'carbonates, ideal for dry farming (Maharashtra, Gujarat, MP, western AP, '
          'North Karnataka). Crops: cotton, jowar, wheat, onion, chilli, tobacco, '
          'oil seeds, lemon, grapes.\n'
          '3. Red Soil (largest area of Peninsular Plateau — Kanyakumari to '
          'Jhansi, Kutch to Rajmahal hills). Crops: ragi, tobacco, oil seeds '
          '(plus paddy, sugarcane, cotton with irrigation).',
    ),
    ChapterConcept(
      emoji: '🏔️',
      titleKn: '',
      titleEn: '2. Laterite, Desert & Mountain Soils (p. 103)',
      detailKn: '',
      detailEn:
          '4. Laterite Soil (> 200 cm heavy rainfall): leaching washes silicates '
          'away, leaving iron & aluminium oxides on top; soft when wet, hardens '
          'like rock when dry; low nitrogen/fertility (Western Ghats, Vindhyas, '
          'Satpuras, Rajmahal hills, Purvanchal). Crops: coffee, tea, plantations.\n'
          '5. Desert Soil (low rain, high heat): red/brown colour, rapid water '
          'percolation, poor moisture retention (NW Rajasthan, Punjab, Haryana, '
          'Kutch, western Aravallis). Crops: sajje (pearl millet) and dates.\n'
          '6. Mountain Soil: lower slopes rich in decayed organic matter & '
          'nitrogen (Himalayan foothills, J&K, HP, Uttarakhand, Bihar, WB). '
          'Crops: coffee, tea, spices, fruits.',
    ),
    ChapterConcept(
      emoji: '🌊',
      titleKn: '',
      titleEn: '3. Soil Erosion — Causes & Effects (p. 104)',
      detailKn: '',
      detailEn:
          'Soil erosion is the removal/transportation of surface topsoil by '
          'running water, winds, and sea waves.\n\n'
          'Six main causes:\n'
          '1. Deforestation  2. Overgrazing  3. Unscientific cultivation\n'
          '4. Over-irrigation  5. Briskly flowing water & floods\n'
          '6. Using topsoil to make bricks, tiles, and pots\n\n'
          'Six harmful effects:\n'
          '• River-bed silting leading to floods & changing river courses\n'
          '• Reduced reservoir/lake water storage capacity\n'
          '• Lower groundwater percolation & drying of natural springs\n'
          '• Reduced agricultural productivity.',
    ),
    ChapterConcept(
      emoji: '🛡️',
      titleKn: '',
      titleEn: '4. Soil Conservation & Pedology (pp. 104–105)',
      detailKn: '',
      detailEn:
          'Soil conservation prevents erosion and preserves fertility (prioritised '
          'in Five-Year Plans). Eight proven methods:\n'
          '1. Contour ploughing   2. Farm bunds   3. Terraced fields\n'
          '4. Prevent deforestation   5. Afforestation   6. Control grazing\n'
          '7. Planned use of water   8. Check dams\n\n'
          'Key terms (p. 105):\n'
          '• Pedology: scientific study of soil formation, structure, chemical '
          'composition, and changes.\n'
          '• Clay soil: very fine particles | Sandy soil: large coarse particles.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ss12_v1',
      symbol: 'Alluvial',
      sound: 'Most Spread',
      word: 'River-deposited fertile plains',
      wordKn: '',
      wordEn: 'River-deposited fertile plains',
      meaning: 'Wheat · Paddy · Sugarcane · Jute',
      descriptionKn: '',
      descriptionEn: 'Covers North Plains & coastal belts',
      emoji: '🌾',
    ),
    LearningItem(
      id: 'c10_ss12_v2',
      symbol: 'Regur',
      sound: 'Black Soil',
      word: 'Deccan Trap · Moisture-rich',
      wordKn: '',
      wordEn: 'Deccan Trap · Moisture-rich',
      meaning: 'Ideal for cotton & dry farming',
      descriptionKn: '',
      descriptionEn: 'Rich in lime & magnesium carbonates',
      emoji: '⚫',
    ),
    LearningItem(
      id: 'c10_ss12_v3',
      symbol: 'Laterite',
      sound: '> 200 cm Rain',
      word: 'Leached · Fe & Al Oxides',
      wordKn: '',
      wordEn: 'Leached · Fe & Al Oxides',
      meaning: 'Coffee, tea & plantation crops',
      descriptionKn: '',
      descriptionEn: 'Soft wet; hardens when dry',
      emoji: '☕',
    ),
    LearningItem(
      id: 'c10_ss12_v4',
      symbol: 'Red / Desert',
      sound: 'Plateau / Arid',
      word: 'Red: Ragi | Desert: Sajje & Dates',
      wordKn: '',
      wordEn: 'Red: Ragi | Desert: Sajje & Dates',
      meaning: 'Mountain soil rich in humus & N',
      descriptionKn: '',
      descriptionEn: 'All 6 soils support distinct crops',
      emoji: '🏜️',
    ),
    LearningItem(
      id: 'c10_ss12_v5',
      symbol: 'Pedology',
      sound: 'Soil Science',
      word: '8 Conservation Methods',
      wordKn: '',
      wordEn: '8 Conservation Methods',
      meaning: 'Contour · Bunds · Terraces · Check dams',
      descriptionKn: '',
      descriptionEn: 'Prevents silting, floods & crop loss',
      emoji: '🛡️',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🌾',
      titleKn: '',
      titleEn: 'Example 1: Cotton Belt of North Karnataka',
      bodyKn: '',
      bodyEn:
          'Deep black (Regur) soil across North Karnataka and Maharashtra holds '
          'moisture longer than sandy soils, making it ideal for cotton, jowar, '
          'onion, chilli, and dryland farming.',
    ),
    ChapterExample(
      emoji: '☕',
      titleKn: '',
      titleEn: 'Example 2: Coffee & Tea Estates on Laterite & Mountain Soils',
      bodyKn: '',
      bodyEn:
          'Heavy rain (> 200 cm) in the Western Ghats creates leached laterite '
          'soils ideal for plantation crops like coffee and tea, while organic-'
          'rich Himalayan slopes grow spices and fruits.',
    ),
    ChapterExample(
      emoji: '🧱',
      titleKn: '',
      titleEn: 'Example 3: Brick Kilns & Topsoil Loss',
      bodyKn: '',
      bodyEn:
          'Digging fertile surface soil to make bricks, tiles, and pots is a '
          'major human cause of soil erosion that permanently lowers farmland yields.',
    ),
    ChapterExample(
      emoji: '⛰️',
      titleKn: '',
      titleEn: 'Example 4: Terraced Farming & Check Dams',
      bodyKn: '',
      bodyEn:
          'Cutting flat terraces along hill slopes and building small check dams '
          'slows brisk runoff water, prevents gullying, and lets rainwater soak '
          'back into underground springs.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Which soil type is MOST extensively spread in India, and what is black soil also called?',
      hintKn: '',
      hintEn: 'Alluvial soil; Regur / Black Cotton soil.',
      answerKn: '',
      answerEn:
          'Alluvial soil is the most extensively spread. Black soil is also '
          'called Regur soil (or Black Cotton soil) and occupies the Deccan Trap.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Define Pedology and list the difference between clay soil and sandy soil.',
      hintKn: '',
      hintEn: 'Study of soil; fine vs. large particles.',
      answerKn: '',
      answerEn:
          'Pedology is the scientific study of soil formation, structure, '
          'chemical composition, and changes. Clay soil has very fine particles; '
          'sandy soil has large particles.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] How is Laterite soil formed, and why is it less fertile for regular grain crops?',
      hintKn: '',
      hintEn: 'Heavy rain (> 200 cm), leaching, Fe/Al oxides.',
      answerKn: '',
      answerEn:
          'In heavy-rainfall regions (> 200 cm), water leaches away soluble '
          'silicates and minerals, leaving insoluble iron and aluminium oxides. '
          'It lacks nitrogen and minerals, making it suited mainly for coffee, '
          'tea, and plantations.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] List four main causes of soil erosion in India.',
      hintKn: '',
      hintEn: 'Deforestation, overgrazing, unscientific farming, brick-making.',
      answerKn: '',
      answerEn:
          '1. Deforestation. 2. Overgrazing. 3. Unscientific cultivation & '
          'over-irrigation. 4. Floods/running water and using topsoil for bricks, '
          'tiles, and pots.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] State four harmful effects of soil erosion on rivers, water, and agriculture.',
      hintKn: '',
      hintEn: 'Silting, floods, reservoirs, springs, yield.',
      answerKn: '',
      answerEn:
          '1. River-bed silting causes floods and shifts river courses.\n'
          '2. Storage capacity of lakes and reservoirs shrinks.\n'
          '3. Water percolation drops, drying natural springs.\n'
          '4. Agricultural productivity falls sharply.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Name two crops suited to (i) Red soil, (ii) Desert soil, and (iii) Mountain soil.',
      hintKn: '',
      hintEn: 'Ragi/oil seeds; sajje/dates; coffee/spices/fruits.',
      answerKn: '',
      answerEn:
          '(i) Red soil: ragi, tobacco, oil seeds.\n'
          '(ii) Desert soil: sajje (pearl millet), dates.\n'
          '(iii) Mountain soil: coffee, tea, spices, fruits.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Why is Black (Regur) soil uniquely suited for dry farming?',
      hintKn: '',
      hintEn: 'Igneous origin, clay content, moisture retention, minerals.',
      answerKn: '',
      answerEn:
          'Formed by weathering of igneous rock, black soil has high clay content '
          'that retains moisture for long dry spells, and is rich in lime and '
          'magnesium carbonates supporting crops like cotton and jowar without heavy irrigation.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] List six soil conservation methods highlighted in Chapter 12.',
      hintKn: '',
      hintEn: 'Ploughing, bunds, terraces, forests, grazing, check dams.',
      answerKn: '',
      answerEn:
          '1. Contour ploughing. 2. Farm bunds. 3. Terraced fields. '
          '4. Preventing deforestation & promoting afforestation. '
          '5. Controlling livestock grazing. 6. Planned water use & check dams.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10ss12_q1',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which soil type is MOST extensively spread across India?',
      bigDisplay: 'River Plains',
      options: ['Black soil', 'Red soil', 'Alluvial soil', 'Laterite soil'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Alluvial soil deposited by rivers is India’s most widespread soil.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q2',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Black soil (Deccan Trap) is also widely known as:',
      bigDisplay: 'Cotton Belt',
      options: ['Khadar', 'Regur soil', 'Babar', 'Sandy soil'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Black soil is called Regur soil or Black Cotton soil.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q3',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'What is the scientific study of soil formation, structure, and chemical composition called?',
      bigDisplay: 'p. 105',
      options: ['Petrology', 'Pedology', 'Hydrology', 'Geology'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Pedology is the scientific study of soil.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q4',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which soil is predominantly found in NW Rajasthan and suited for sajje (pearl millet) and dates?',
      bigDisplay: 'Arid Region',
      options: ['Mountain soil', 'Desert soil', 'Alluvial soil', 'Laterite soil'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Desert soil occurs in hot, arid regions like NW Rajasthan and Kutch.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10ss12_q5',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which soil forms through heavy leaching in regions receiving MORE than 200 cm annual rainfall?',
      bigDisplay: 'Fe & Al Oxides',
      options: ['Red soil', 'Black soil', 'Laterite soil', 'Desert soil'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Heavy rain washes silicates away, forming leached Laterite soil.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q6',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which soil covers the largest area of the Peninsular Plateau and supports ragi, tobacco, and oil seeds?',
      bigDisplay: 'Peninsular India',
      options: ['Alluvial soil', 'Red soil', 'Mountain soil', 'Desert soil'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Red soil spans from Kanyakumari to Jhansi across the Peninsular Plateau.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q7',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Why is black soil especially suited for dry farming?',
      bigDisplay: 'High Clay',
      options: [
        'Water percolates straight through instantly',
        'High clay content retains moisture and is rich in lime & magnesium carbonates',
        'It contains only coarse gravel',
        'It forms solely above 6,000 m altitude',
      ],
      answerIndex: 1,
      optionFontSize: 13,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Moisture-retentive clay and minerals let crops survive longer between rains.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q8',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which soil type is richest in decayed organic matter and nitrogen on lower Himalayan slopes?',
      bigDisplay: 'Tea / Spices',
      options: ['Mountain soil', 'Desert soil', 'Laterite soil', 'Red soil'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Mountain soil accumulates rich decayed organic residues and nitrogen.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10ss12_q9',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which of the following is a direct river-related consequence of severe soil erosion?',
      bigDisplay: 'p. 104 Effects',
      options: [
        'Increased groundwater springs',
        'River-bed silting leading to floods and course changes',
        'Expanded reservoir capacity',
        'Higher crop productivity',
      ],
      answerIndex: 1,
      optionFontSize: 13,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Eroded silt settles in river beds, raising flood risk and shrinking reservoirs.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q10',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which farming technique cuts step-like flat strips into hill slopes to slow water runoff and prevent erosion?',
      bigDisplay: 'Conservation',
      options: ['Overgrazing', 'Terraced farming', 'Brick quarrying', 'Over-irrigation'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Terraced fields break steep slopes into flat ledges, slowing water erosion.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q11',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which unique physical property characterises Laterite soil when wet versus dry?',
      bigDisplay: 'p. 103',
      options: [
        'Hard when wet, liquid when dry',
        'Soft when wet, hardens like rock when dry',
        'Identical texture in all seasons',
        'Always dissolves completely in rain',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Laterite softens in wet weather and bakes rock-hard on drying.',
    ),
    CurriculumQuestion(
      id: 'c10ss12_q12',
      lessonId: 'c10_en_ss_p1_ch12',
      promptKn: '',
      promptEn: 'Which mineral pair remains concentrated on top in Laterite soil after leaching?',
      bigDisplay: 'Leaching',
      options: [
        'Nitrogen and humus',
        'Iron (ferric) and aluminium oxides',
        'Calcium carbonate and silica',
        'Sodium chloride and sulphur',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Silicates leach away, leaving insoluble iron and aluminium oxides on top.',
    ),
  ],
);
