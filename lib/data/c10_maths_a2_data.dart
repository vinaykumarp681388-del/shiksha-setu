import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Appendix A2:
/// `Mathematical Modelling` (`ktbs_c10_en_maths_p2_2026_27`, `order: 8`,
/// DIKSHA `do_3146734812083650561643`).
/// Note: PDF p. 1 prints `239` (legacy carryover); pp. 2–11 print `107–116`.
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsA2En = ChapterLearningContent(
  id: 'c10_en_maths_p2_2627_a2',
  textbookId: 'ktbs_c10_en_maths_p2_2026_27',
  chapterOrder: 8,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Appendix A2: Mathematical Modelling',
  summaryKn: '',
  summaryEn:
      'Mathematical modelling translates real-world problems—like estimating '
      'wildlife populations, predicting dice outcomes, or comparing loan and '
      'instalment schemes—into mathematical equations. In this appendix, you '
      'will learn the five stages of modelling and practise real-life examples.',
  concepts: [
    ChapterConcept(
      emoji: '🔄',
      titleKn: '',
      titleEn: '1. The Five Stages of Mathematical Modelling (Sec. A2.2, Fig. A2.1, pp. 107–110)',
      detailKn: '',
      detailEn:
          'A mathematical model represents a real situation using mathematical '
          'symbols, assumptions, and equations. Every modelling task follows '
          '5 connected stages:\n'
          '1. Understanding the problem (identify what is known and what is asked).\n'
          '2. Mathematical description & formulation (make simplifying assumptions '
          'and translate into variables/equations).\n'
          '3. Solving the mathematical problem (compute algebraically/numerically).\n'
          '4. Interpreting the solution (translate numbers back into real-world meaning).\n'
          '5. Validating the model (check against real observations; refine '
          'assumptions if predictions disagree with reality!).',
    ),
    ChapterConcept(
      emoji: '🐟',
      titleKn: '',
      titleEn: '2. Capture–Recapture Estimation Model (pp. 107–108)',
      detailKn: '',
      detailEn:
          'How do scientists estimate fish in a lake or birds in a forest without '
          'counting every single one?\n'
          '• Mark M individuals and release them back.\n'
          '• Later, catch a sample of size S and count how many (R) are marked.\n'
          '• Assumption: marked fraction in the sample equals marked fraction in '
          'the whole population N:\n'
          '  R / S ≈ M / N   ⇒   N ≈ (M × S) / R',
    ),
    ChapterConcept(
      emoji: '💳',
      titleKn: '',
      titleEn: '3. Instalment Schemes vs. Loans (Sec. A2.3, Ex. 2, pp. 113–114)',
      detailKn: '',
      detailEn:
          'Key financial terms:\n'
          '• Cash price: full upfront price of an item.\n'
          '• Cash down payment: amount paid immediately at purchase.\n'
          '• Balance (principal owed) = Cash price − Down payment.\n'
          '• Deferred payment / instalment: fixed periodic payments spread over time.\n\n'
          'Modelling compares the effective annual interest rate (r%) of an '
          'instalment scheme against a standard bank loan so buyers can pick the '
          'cheaper option!',
    ),
    ChapterConcept(
      emoji: '🌟',
      titleKn: '',
      titleEn: '4. Why Is Mathematical Modelling Important? (Sec. A2.4, pp. 115–116)',
      detailKn: '',
      detailEn:
          'Three major reasons (p. 115):\n'
          '1. Understanding complex situations clearly (e.g., Fibonacci rabbit '
          'growth, weather, traffic).\n'
          '2. Forecasting and simulation before spending money or taking risks '
          '(e.g., predicting board-exam averages or rocket orbits).\n'
          '3. Estimating quantities that cannot be measured directly (e.g., '
          'wildlife populations, distant star sizes, forest tree counts).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ma2_v1',
      symbol: '5 Stages',
      sound: 'Fig. A2.1',
      word: 'Understand → Formulate → Solve → Interpret → Validate',
      wordKn: '',
      wordEn: 'Understand → Formulate → Solve → Interpret → Validate',
      meaning: 'Complete modelling cycle',
      descriptionKn: '',
      descriptionEn: 'Refine assumptions if validation fails',
      emoji: '🔄',
    ),
    LearningItem(
      id: 'c10_ma2_v2',
      symbol: 'N=(M×S)/R',
      sound: 'Capture-Recapture',
      word: 'Estimate hidden population N',
      wordKn: '',
      wordEn: 'Estimate hidden population N',
      meaning: 'M = marked | S = sample | R = recaptured',
      descriptionKn: '',
      descriptionEn: 'Assumes thorough mixing & no births/deaths',
      emoji: '🐟',
    ),
    LearningItem(
      id: 'c10_ma2_v3',
      symbol: 'Sum 7',
      sound: '2-Dice Model',
      word: '6 / 36 = 1 / 6 (max chance)',
      wordKn: '',
      wordEn: '6 / 36 = 1 / 6 (max chance)',
      meaning: 'Symmetric triangular distribution',
      descriptionKn: '',
      descriptionEn: 'Example 1 validates model vs. experiment',
      emoji: '🎲',
    ),
    LearningItem(
      id: 'c10_ma2_v4',
      symbol: 'Cash vs EMI',
      sound: 'Instalment',
      word: 'Balance = Cash Price − Down Payment',
      wordKn: '',
      wordEn: 'Balance = Cash Price − Down Payment',
      meaning: 'Compare effective rate r% vs. bank loan',
      descriptionKn: '',
      descriptionEn: 'Juhi bicycle: ≈13.14% > 10% loan',
      emoji: '💳',
    ),
    LearningItem(
      id: 'c10_ma2_v5',
      symbol: '3 Uses',
      sound: 'Sec. A2.4',
      word: 'Understand · Forecast · Estimate',
      wordKn: '',
      wordEn: 'Understand · Forecast · Estimate',
      meaning: 'Turns theory into real decisions',
      descriptionKn: '',
      descriptionEn: 'Used in science, finance & engineering',
      emoji: '🚀',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🐟',
      titleKn: '',
      titleEn: 'Example 1: Fish in a Lake (pp. 107–108)',
      bodyKn: '',
      bodyEn:
          '20 fish are caught, marked, and released (M = 20). Later, a sample of '
          '50 fish (S = 50) contains 5 marked fish (R = 5).\n'
          'Estimated lake population: N ≈ (20 × 50) / 5 = 200 fish.',
    ),
    ChapterExample(
      emoji: '🎲',
      titleKn: '',
      titleEn: 'Example 2: Pair of Dice Sum Model (Ex. 1, pp. 111–112)',
      bodyKn: '',
      bodyEn:
          'A theoretical model of two fair dice lists 36 equally likely ordered '
          'pairs. Sum 7 occurs 6 times (6/36 = 1/6), the highest probability, '
          'while sums 2 and 12 each occur once (1/36). Comparing with real rolls '
          'validates the model.',
    ),
    ChapterExample(
      emoji: '🚲',
      titleKn: '',
      titleEn: 'Example 3: Juhi’s Bicycle Instalment Plan (Ex. 2, pp. 113–114)',
      bodyKn: '',
      bodyEn:
          'Cash price = ₹1,800. Plan: ₹600 down + two monthly instalments of ₹610.\n'
          'Total paid = ₹600 + ₹1,220 = ₹1,820 (₹20 interest on declining balance).\n'
          'Solving the simple-interest equation gives effective annual rate '
          'r ≈ 13.14%, which is costlier than a 10% p.a. bank loan!',
    ),
    ChapterExample(
      emoji: '🦜',
      titleKn: '',
      titleEn: 'Example 4: Parrot Population Estimate (Ex. A2.2 Q1)',
      bodyKn: '',
      bodyEn:
          '32 parrots are ringed and released (M = 32). A second sample of 40 '
          'parrots (S = 40) includes 8 ringed parrots (R = 8).\n'
          'Estimated total population N ≈ (32 × 40) / 8 = 160 parrots.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] List the five stages of mathematical modelling in order (Fig. A2.1).',
      hintKn: '',
      hintEn: 'Start with understanding; end with validating.',
      answerKn: '',
      answerEn:
          '1. Understanding the problem → 2. Mathematical description & formulation '
          '→ 3. Solving → 4. Interpreting → 5. Validating the model.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] What is the difference between cash price and cash down payment?',
      hintKn: '',
      hintEn: 'Full upfront cost vs. initial partial payment.',
      answerKn: '',
      answerEn:
          'Cash price is the full price paid upfront. Cash down payment is the '
          'initial amount paid when buying under an instalment scheme, leaving '
          'the balance (cash price − down payment) to be paid later with interest.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] In a wildlife reserve, 25 deer are tagged and released. Later, 60 deer are observed and 5 carry tags. Estimate the total deer population.',
      hintKn: '',
      hintEn: 'Use N ≈ (M × S) / R.',
      answerKn: '',
      answerEn: 'N ≈ (25 × 60) / 5 = 300 deer.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] State two key assumptions needed for the capture–recapture model to give a reliable estimate.',
      hintKn: '',
      hintEn: 'Think about mixing, tags staying on, and population changes.',
      answerKn: '',
      answerEn:
          '1. Marked individuals mix uniformly with unmarked ones.\n'
          '2. No significant births, deaths, migration, or lost tags occur between '
          'the two samples.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Why is the validation stage essential before trusting any mathematical model in real life?',
      hintKn: '',
      hintEn: 'Models rely on simplifying assumptions.',
      answerKn: '',
      answerEn:
          'Simplifying assumptions may ignore important real-world factors. '
          'Validation compares predictions against actual observations so errors '
          'can be spotted and the model refined.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] In a two-dice model, explain why sum 7 appears most frequently (6/36).',
      hintKn: '',
      hintEn: 'List all ordered pairs adding to 7.',
      answerKn: '',
      answerEn:
          'Six pairs sum to 7: (1,6), (2,5), (3,4), (4,3), (5,2), (6,1) — more than '
          'any other sum between 2 and 12.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Ali can buy a TV for ₹24,000 cash, OR pay ₹8,000 down + six monthly instalments of ₹2,800 (Ex. A2.2 Q3). Find the total interest paid in the instalment plan.',
      hintKn: '',
      hintEn: 'Total paid = down payment + 6 × 2,800.',
      answerKn: '',
      answerEn:
          'Total paid = ₹8,000 + 6(₹2,800) = ₹8,000 + ₹16,800 = ₹24,800.\n'
          'Interest charged = ₹24,800 − ₹24,000 = ₹800.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Explain the Fibonacci rabbit pattern from Exercise A2.1 (months 0, 1, 2, 3, 4, 5): 1, 1, 2, 3, 5, 8. What rule creates the next term?',
      hintKn: '',
      hintEn: 'Add the two previous terms.',
      answerKn: '',
      answerEn:
          'Starting from 1, 1, each new term equals the sum of the two preceding '
          'terms: Fₙ = Fₙ₋₁ + Fₙ₋₂ (so month 6 = 5 + 8 = 13 pairs).',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10ma2_q1',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'What is the FINAL stage of the five-stage mathematical modelling process (Fig. A2.1)?',
      bigDisplay: 'Modelling Cycle',
      options: [
        'Understanding the problem',
        'Formulating equations',
        'Solving the equation',
        'Validating the model',
      ],
      answerIndex: 3,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Stage 5 validates predictions against real-world observations.',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q2',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'In a lake, 20 fish are marked and released. A later sample of 50 fish contains 5 marked fish. Estimate the total fish population.',
      bigDisplay: 'N = (M × S) / R',
      options: ['100', '150', '200', '500'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'N = (20 × 50) / 5 = 200 fish.',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q3',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'Which sum has the highest probability in the two-dice model (Ex. 1)?',
      bigDisplay: '36 pairs',
      options: ['Sum 2', 'Sum 6', 'Sum 7', 'Sum 12'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Sum 7 occurs 6 times (6/36 = 1/6), more than any other sum.',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q4',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'In an instalment plan, Balance owed equals:',
      bigDisplay: 'Sec. A2.3',
      options: [
        'Cash price + Down payment',
        'Cash price − Down payment',
        'Instalment × 2',
        'Interest rate × Cash price',
      ],
      answerIndex: 1,
      optionFontSize: 14,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Subtracting the immediate down payment gives the remaining principal owed.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10ma2_q5',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: '32 parrots are ringed and released. A sample of 40 parrots later contains 8 ringed birds. Estimate the parrot population (Ex. A2.2 Q1).',
      bigDisplay: 'Capture–Recapture',
      options: ['120', '160', '200', '320'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'N = (32 × 40) / 8 = 160 parrots.',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q6',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'In Ex. 2 (Juhi’s bicycle: ₹1,800 cash vs. ₹600 down + two ₹610 instalments), why is a 10% bank loan better?',
      bigDisplay: 'Effective rate',
      options: [
        'The instalment plan charges ≈13.14% p.a., higher than 10%',
        'The instalment plan has 0% interest',
        'The bank loan doubles the cash price',
        'Bicycle cash price rises every day',
      ],
      answerIndex: 0,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'Modelling shows the effective annual interest rate (~13.14%) exceeds 10%.',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q7',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'In the Fibonacci rabbit model (1, 1, 2, 3, 5, 8, ...), how many pairs appear in the next term?',
      bigDisplay: 'Fₙ = Fₙ₋₁ + Fₙ₋₂',
      options: ['10', '11', '13', '16'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '5 + 8 = 13 pairs.',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q8',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'If a model’s prediction disagrees strongly with real experimental data during Stage 5, what should you do?',
      bigDisplay: 'Validation',
      options: [
        'Ignore the real data',
        'Revisit and refine the simplifying assumptions',
        'Change the units randomly',
        'Stop measuring forever',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Modelling is iterative — poor validation means revising assumptions and formulating an improved model.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10ma2_q9',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'A TV costs ₹24,000 cash. Ali pays ₹8,000 down and six ₹2,800 instalments (Ex. A2.2 Q3). How much extra interest does he pay?',
      bigDisplay: 'Instalment − Cash',
      options: ['₹400', '₹600', '₹800', '₹1,200'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(8,000 + 6 × 2,800) − 24,000 = 24,800 − 24,000 = ₹800.',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q10',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'What happens to a capture–recapture estimate N = (M × S) / R if half the marked animals lose their tags before the second sample?',
      bigDisplay: 'Assumption failure',
      options: [
        'N is underestimated by half',
        'N is overestimated (about double the true count)',
        'N stays completely unaffected',
        'N becomes zero',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Fewer tagged recaptures (smaller R) divides by a smaller denominator, inflating N!',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q11',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'Which statement best summarises the three key roles of mathematical modelling (Sec. A2.4)?',
      bigDisplay: 'Why model?',
      options: [
        'Memorising, copying, and grading',
        'Understanding, forecasting/simulation, and estimation',
        'Drawing, colouring, and measuring rulers',
        'Only computing square roots',
      ],
      answerIndex: 1,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Models help us understand systems, forecast outcomes safely, and estimate hard-to-measure quantities.',
    ),
    CurriculumQuestion(
      id: 'c10ma2_q12',
      lessonId: 'c10_en_maths_p2_2627_a2',
      promptKn: '',
      promptEn: 'In the two-dice model, what is the probability of rolling a sum of 2 OR 12?',
      bigDisplay: '(1,1) and (6,6)',
      options: ['1/36', '1/18', '1/12', '1/6'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '2 favourable pairs / 36 total = 1/18.',
    ),
  ],
);
