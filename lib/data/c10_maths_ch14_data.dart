import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Printed Chapter 14:
/// `Probability` (`ktbs_c10_en_maths_p2_2026_27`, `order: 7`,
/// DIKSHA `do_314673480157396992153`, QR `1062CH15`).
/// Note: PDF p. 1 prints `202` (legacy carryover); pp. 2–16 print `91–105`.
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh14En = ChapterLearningContent(
  id: 'c10_en_maths_p2_2627_ch14',
  textbookId: 'ktbs_c10_en_maths_p2_2026_27',
  chapterOrder: 7,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 14: Probability',
  summaryKn: '',
  summaryEn:
      'Probability quantifies how likely an event is to occur. In this chapter, '
      'you will study the theoretical (classical) probability formula, equally '
      'likely outcomes, elementary and complementary events, impossible and sure '
      'events, and problems involving coins, dice, marbles, and a 52-card deck.',
  concepts: [
    ChapterConcept(
      emoji: '🎲',
      titleKn: '',
      titleEn: '1. Theoretical Probability (Sec. 14.1, pp. 91–93)',
      detailKn: '',
      detailEn:
          'Assuming all outcomes are EQUALLY LIKELY (e.g., fair coin or die):\n'
          '• P(E) = (Number of outcomes favourable to E) / (Total number of possible outcomes)\n\n'
          'Bounds & special events:\n'
          '• 0 ≤ P(E) ≤ 1  (can NEVER be negative or greater than 1!)\n'
          '• Impossible event: P(E) = 0  (e.g., rolling sum 13 on two dice).\n'
          '• Sure / certain event: P(E) = 1  (e.g., rolling sum ≤ 12 on two dice).\n'
          '• Elementary events: single-outcome events; the sum of probabilities of '
          'all elementary events of an experiment is ALWAYS 1.',
    ),
    ChapterConcept(
      emoji: '🔄',
      titleKn: '',
      titleEn: '2. Complementary Events (pp. 94–96)',
      detailKn: '',
      detailEn:
          'The event "not E" (denoted Ē) represents every outcome where E does '
          'NOT happen.\n'
          '• P(E) + P(Ē) = 1\n'
          '• P(Ē) = 1 − P(E)\n\n'
          'Example: If probability of winning is 0.62, probability of losing is '
          '1 − 0.62 = 0.38.',
    ),
    ChapterConcept(
      emoji: '🃏',
      titleKn: '',
      titleEn: '3. Standard 52-Card Deck Guide (Ex. 4 & Ex. 14.1 Q14)',
      detailKn: '',
      detailEn:
          'A well-shuffled deck has 52 cards:\n'
          '• 4 suits × 13 cards each:\n'
          '  – Red (26): Hearts (♥, 13) + Diamonds (♦, 13)\n'
          '  – Black (26): Spades (♠, 13) + Clubs (♣, 13)\n'
          '• Face cards (12 total): Jack, Queen, King in each suit (6 red, 6 black).\n'
          '• Aces (4 total): 1 in each suit (NOT counted as face cards!).\n'
          '• Number cards (2–10): 9 × 4 = 36 cards.',
    ),
    ChapterConcept(
      emoji: '🎯',
      titleKn: '',
      titleEn: '4. Coins & Dice Sample Spaces (Ex. 9, Ex. 13, Q22–Q24)',
      detailKn: '',
      detailEn:
          '• 1 coin: 2 outcomes {H, T}\n'
          '• 2 coins: 4 outcomes {HH, HT, TH, TT}\n'
          '• 3 coins: 8 outcomes {HHH, HHT, HTH, THH, HTT, THT, TTH, TTT}\n'
          '• 1 die: 6 outcomes {1, 2, 3, 4, 5, 6}\n'
          '• 2 dice: 6 × 6 = 36 ordered pairs (1,1) … (6,6)\n\n'
          'Note on geometric probability (Ex. 10*, Ex. 11*, Q20*): marked '
          '"Not from the examination point of view" in the KTBS textbook.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m14_v1',
      symbol: '0 ≤ P(E) ≤ 1',
      sound: 'Valid Range',
      word: 'Never negative or > 1',
      wordKn: '',
      wordEn: 'Never negative or > 1',
      meaning: 'Impossible = 0 | Certain = 1',
      descriptionKn: '',
      descriptionEn: '−1.5 or 1.2 can NEVER be a probability',
      emoji: '📏',
    ),
    LearningItem(
      id: 'c10_m14_v2',
      symbol: 'P(E)+P(Ē)=1',
      sound: 'Complement',
      word: 'P(not E) = 1 − P(E)',
      wordKn: '',
      wordEn: 'P(not E) = 1 − P(E)',
      meaning: 'Total of elementary events = 1',
      descriptionKn: '',
      descriptionEn: 'Saves time on "at least one" questions!',
      emoji: '🔄',
    ),
    LearningItem(
      id: 'c10_m14_v3',
      symbol: '52 Cards',
      sound: 'Deck Map',
      word: '26 Red · 26 Black · 12 Face · 4 Ace',
      wordKn: '',
      wordEn: '26 Red · 26 Black · 12 Face · 4 Ace',
      meaning: '4 suits × 13 cards each',
      descriptionKn: '',
      descriptionEn: 'Face cards = Jack, Queen, King only',
      emoji: '🃏',
    ),
    LearningItem(
      id: 'c10_m14_v4',
      symbol: '2 Dice = 36',
      sound: 'Ordered pairs',
      word: 'Sum 7: 6/36 · Sum 8: 5/36',
      wordKn: '',
      wordEn: 'Sum 7: 6/36 · Sum 8: 5/36',
      meaning: 'Sum 13 = 0 | Sum ≤ 12 = 1',
      descriptionKn: '',
      descriptionEn: 'Treat die 1 and die 2 as distinct',
      emoji: '🎲',
    ),
    LearningItem(
      id: 'c10_m14_v5',
      symbol: '2ⁿ Coins',
      sound: 'Sample Space',
      word: '1→2 · 2→4 · 3→8 outcomes',
      wordKn: '',
      wordEn: '1→2 · 2→4 · 3→8 outcomes',
      meaning: 'Each fair toss has 2 choices',
      descriptionKn: '',
      descriptionEn: '3 coins: all same = 2/8 = 1/4',
      emoji: '🪙',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🃏',
      titleKn: '',
      titleEn: 'Example 1: Drawing an Ace (Ex. 4, p. 95)',
      bodyKn: '',
      bodyEn:
          'From a well-shuffled 52-card deck, there are 4 aces.\n'
          'P(ace) = 4 / 52 = 1 / 13.\n'
          'P(not an ace) = 1 − 1/13 = 12 / 13.',
    ),
    ChapterExample(
      emoji: '🎂',
      titleKn: '',
      titleEn: 'Example 2: Same vs. Different Birthdays (Ex. 6, p. 96)',
      bodyKn: '',
      bodyEn:
          'Ignoring leap years, there are 365 possible birthdays.\n'
          'P(same birthday) = 1 / 365.\n'
          'P(different birthdays) = 1 − 1/365 = 364 / 365.',
    ),
    ChapterExample(
      emoji: '🎲',
      titleKn: '',
      titleEn: 'Example 3: Sum of Two Dice (Ex. 13, pp. 100–101)',
      bodyKn: '',
      bodyEn:
          'Total ordered outcomes = 36.\n'
          '• Sum = 8: (2,6), (3,5), (4,4), (5,3), (6,2) → 5 outcomes ⇒ P = 5/36.\n'
          '• Sum = 13: 0 outcomes ⇒ P = 0 (impossible event).\n'
          '• Sum ≤ 12: all 36 outcomes ⇒ P = 1 (sure event).',
    ),
    ChapterExample(
      emoji: '💡',
      titleKn: '',
      titleEn: 'Example 4: Drawing Without Replacement (Ex. 14.1 Q17)',
      bodyKn: '',
      bodyEn:
          'A lot has 20 bulbs including 4 defective (16 good).\n'
          '(i) P(defective) = 4 / 20 = 1 / 5.\n'
          '(ii) Suppose 1 good bulb is drawn and NOT replaced (19 bulbs left: '
          '15 good, 4 defective). Now P(not defective) = 15 / 19.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] If P(E) = 0.05, what is the probability of "not E" (Ex. 14.1 Q5)?',
      hintKn: '',
      hintEn: 'Use P(not E) = 1 − P(E).',
      answerKn: '',
      answerEn: 'P(not E) = 1 − 0.05 = 0.95.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Why is −1.5 NOT a possible probability of any event (Ex. 14.1 Q4)?',
      hintKn: '',
      hintEn: 'Recall the valid range 0 ≤ P(E) ≤ 1.',
      answerKn: '',
      answerEn:
          'The probability of any event lies strictly between 0 and 1 inclusive '
          '(0 ≤ P(E) ≤ 1), so a negative value like −1.5 is impossible.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] 12 defective pens are accidentally mixed with 132 good ones. One pen is drawn at random. Find the probability that it is good (Ex. 14.1 Q16).',
      hintKn: '',
      hintEn: 'Total pens = 12 + 132 = 144.',
      answerKn: '',
      answerEn: 'P(good pen) = 132 / 144 = 11 / 12.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Two fair coins are tossed simultaneously. Find the probability of getting at least one head (Ex. 9).',
      hintKn: '',
      hintEn: 'List {HH, HT, TH, TT} and count outcomes with ≥ 1 H.',
      answerKn: '',
      answerEn: 'Favourable: {HH, HT, TH} (3 out of 4) ⇒ P = 3/4.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A box holds 90 discs numbered 1 to 90. Find the probability of drawing (i) a two-digit number, (ii) a perfect square, and (iii) a number divisible by 5 (Ex. 14.1 Q18).',
      hintKn: '',
      hintEn: 'Two-digit = 10..90 (81); squares = 1,4,9,...,81 (9).',
      answerKn: '',
      answerEn:
          '(i) Two-digit: 81 / 90 = 9/10.\n'
          '(ii) Perfect square: 9 / 90 = 1/10.\n'
          '(iii) Divisible by 5: 18 / 90 = 1/5.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] A card is drawn from a standard 52-card deck. Find P(a red face card) and P(a spade) (Ex. 14.1 Q14).',
      hintKn: '',
      hintEn: 'Red face cards = J, Q, K of Hearts & Diamonds (6 total).',
      answerKn: '',
      answerEn:
          'P(red face card) = 6 / 52 = 3/26.\n'
          'P(spade) = 13 / 52 = 1/4.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Hanif wins a game if tossing 3 fair coins yields the same result on all 3 (all heads or all tails), and loses otherwise. Find the probability that Hanif LOSES (Ex. 14.1 Q23).',
      hintKn: '',
      hintEn: 'Out of 8 outcomes, only HHH and TTT win.',
      answerKn: '',
      answerEn:
          'P(win) = 2 / 8 = 1/4.\n'
          'P(lose) = 1 − 1/4 = 3/4.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Two dice are thrown once. A student argues there are 11 sums (2 to 12), so each has probability 1/11. Do you agree? Explain (Ex. 14.1 Q25).',
      hintKn: '',
      hintEn: 'Are all 11 sums equally likely? Compare sum 2 vs. sum 7.',
      answerKn: '',
      answerEn:
          'Disagree! The 11 sums are NOT equally likely: sum 2 occurs only once '
          '((1,1) → 1/36), whereas sum 7 occurs six times ((1,6)..(6,1) → 6/36 = 1/6).',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m14_q1',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'Which of the following CANNOT be the probability of an event (Ex. 14.1 Q4)?',
      bigDisplay: '0 ≤ P(E) ≤ 1',
      options: ['2/3', '−1.5', '15%', '0.7'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Probabilities can never be negative, so −1.5 is impossible.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q2',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'If P(E) = 0.05, what is P(not E) (Ex. 14.1 Q5)?',
      bigDisplay: 'Complement Rule',
      options: ['0.05', '0.50', '0.90', '0.95'],
      answerIndex: 3,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '1 − 0.05 = 0.95.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q3',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'The sum of the probabilities of all elementary events of an experiment is:',
      bigDisplay: 'Sec. 14.1',
      options: ['0', '1/2', '1', 'Depends on n'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Elementary events partition the entire sample space, summing to exactly 1.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q4',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'In a standard 52-card deck, how many face cards are there?',
      bigDisplay: 'J, Q, K',
      options: ['4', '8', '12', '16'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: '3 face cards (J, Q, K) × 4 suits = 12 face cards (Aces are not face cards).',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m14_q5',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: '12 defective pens are mixed with 132 good ones. What is the probability a randomly picked pen is good (Ex. 14.1 Q16)?',
      bigDisplay: 'Total = 144',
      options: ['1/12', '11/12', '11/13', '1/11'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '132 / 144 = 11 / 12.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q6',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'Two fair coins are tossed simultaneously. What is the probability of getting at least one head (Ex. 9)?',
      bigDisplay: '{HH, HT, TH, TT}',
      options: ['1/4', '1/2', '3/4', '1'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '3 out of 4 outcomes contain at least one head → 3/4.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q7',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'Two dice are rolled once. What is the probability that the sum of the numbers is 8 (Ex. 13)?',
      bigDisplay: '36 pairs',
      options: ['1/9', '5/36', '1/6', '7/36'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(2,6), (3,5), (4,4), (5,3), (6,2) → 5/36.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q8',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'One card is drawn from a 52-card deck. Find the probability of drawing a red face card (Ex. 14.1 Q14).',
      bigDisplay: 'Hearts & Diamonds',
      options: ['3/26', '3/13', '1/13', '1/4'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '6 red face cards / 52 = 3/26.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m14_q9',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'A box holds 20 bulbs (4 defective). One good bulb is drawn and NOT replaced. What is the probability the next bulb is NOT defective (Ex. 14.1 Q17)?',
      bigDisplay: '19 bulbs left',
      options: ['4/19', '15/19', '16/20', '15/20'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'After removing 1 good bulb, 15 good remain out of 19 total → 15/19.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q10',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'Hanif loses if tossing 3 coins does NOT give all heads or all tails. Find P(Hanif loses) (Ex. 14.1 Q23).',
      bigDisplay: '8 outcomes',
      options: ['1/4', '1/2', '3/4', '7/8'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: 'Only HHH and TTT win (2/8 = 1/4), so P(lose) = 1 − 1/4 = 3/4.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q11',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'From discs numbered 1 to 90, what is the probability of drawing a perfect square (Ex. 14.1 Q18)?',
      bigDisplay: '1² to 9²',
      options: ['1/10', '9/10', '1/9', '1/5'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Squares 1, 4, 9, 16, 25, 36, 49, 64, 81 → 9 / 90 = 1/10.',
    ),
    CurriculumQuestion(
      id: 'c10m14_q12',
      lessonId: 'c10_en_maths_p2_2627_ch14',
      promptKn: '',
      promptEn: 'What is the probability that two friends share the SAME birthday in a non-leap year (Ex. 6)?',
      bigDisplay: '365 days',
      options: ['1/365', '2/365', '364/365', '1/366'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Out of 365 possible birthdays, only 1 matches the first friend → 1/365.',
    ),
  ],
);
