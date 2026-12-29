import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Mathematics — Chapter 1:
/// `Real Numbers` (`ktbs_c10_en_maths_p1_2026_27`, `order: 1`, pp. 1–9).
/// KTBS/NCERT Rationalized Edition (2024-25 to 2026-27).
/// Note: Excludes Euclid's Division Lemma (removed in rationalized edition).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10MathsCh1En = ChapterLearningContent(
  id: 'c10_en_maths_p1_2627_ch1',
  textbookId: 'ktbs_c10_en_maths_p1_2026_27',
  chapterOrder: 1,
  subjectId: 'maths',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 1: Real Numbers',
  summaryKn: '',
  summaryEn:
      'Every composite number breaks down uniquely into prime factors — the '
      'Fundamental Theorem of Arithmetic. In this chapter, you will master '
      'prime factorization, HCF and LCM (and their product relation for two '
      'numbers), checking whether aⁿ can end with 0, proving composite nature, '
      'and proving irrationality using proof by contradiction.',
  concepts: [
    ChapterConcept(
      emoji: '🌳',
      titleKn: '',
      titleEn: '1. Fundamental Theorem of Arithmetic (Sec. 1.2, pp. 2–5)',
      detailKn: '',
      detailEn:
          'Every whole number > 1 is either:\n'
          '• Prime: exactly two factors — 1 and itself (e.g., 2, 3, 5, 7, 11).\n'
          '• Composite: more than two factors (e.g., 4, 6, 8, 9, 10).\n\n'
          'Theorem 1.1 (Fundamental Theorem of Arithmetic): Every composite '
          'number can be expressed as a product of primes, and this '
          'factorisation is UNIQUE, apart from the order in which the prime '
          'factors occur.\n'
          'Example: 140 = 2² × 5 × 7 | Factor tree: 32760 = 2³ × 3² × 5 × 7 × 13.\n\n'
          'Composite-number proofs: factor out a common number instead of '
          'multiplying out!\n'
          'Example: 7 × 11 × 13 + 13 = 13 × (7 × 11 + 1) = 13 × 78 → has factors '
          'other than 1 and itself, so it is composite.',
    ),
    ChapterConcept(
      emoji: '🔢',
      titleKn: '',
      titleEn: '2. HCF, LCM & Product Relationship (pp. 3–5)',
      detailKn: '',
      detailEn:
          'After writing numbers as products of powers of primes:\n'
          '• HCF = product of the SMALLEST power of each COMMON prime factor.\n'
          '• LCM = product of the GREATEST power of EACH prime factor (common '
          'or uncommon).\n\n'
          'Two-Number Formula (ONLY for two positive integers a and b):\n'
          '  HCF(a, b) × LCM(a, b) = a × b\n'
          '⚠️ Warning: This formula does NOT hold in general for three numbers '
          'a, b, and c!\n\n'
          'Worked Example — 96 and 404:\n'
          '• 96 = 2⁵ × 3   |   404 = 2² × 101\n'
          '• HCF = 2² = 4\n'
          '• LCM = (96 × 404) / 4 = 96 × 101 = 9696.',
    ),
    ChapterConcept(
      emoji: '0️⃣',
      titleKn: '',
      titleEn: '3. Checking Whether aⁿ Can End with Digit 0 (p. 4)',
      detailKn: '',
      detailEn:
          'A number ending in digit 0 must be divisible by 10 = 2 × 5. So its '
          'prime factorization must contain BOTH 2 and 5.\n\n'
          'Example — Can 6ⁿ end with digit 0 for any natural number n?\n'
          '• 6ⁿ = (2 × 3)ⁿ = 2ⁿ × 3ⁿ.\n'
          '• The only primes in 6ⁿ are 2 and 3 (no factor of 5).\n'
          '• By uniqueness in the Fundamental Theorem of Arithmetic, 5 cannot '
          'appear in the factorization of 6ⁿ.\n'
          '• Therefore, 6ⁿ can NEVER end with the digit 0.',
    ),
    ChapterConcept(
      emoji: '🚫',
      titleKn: '',
      titleEn: '4. Theorem 1.2 & Proving Irrationality (Sec. 1.3, pp. 6–8)',
      detailKn: '',
      detailEn:
          '• Rational number: expressible as p/q (p, q integers, q ≠ 0; in '
          'lowest terms HCF(p, q) = 1, i.e., coprime).\n'
          '• Irrational number: cannot be written as p/q (e.g., √2, √3, √5, π).\n'
          '• Theorem 1.2: Let p be a prime. If p divides a², then p divides a '
          '(for positive integer a).\n'
          '• Theorem 1.3: √2 is irrational.\n\n'
          'Proof by Contradiction (for √3):\n'
          '1. Assume √3 = a/b with coprime integers a, b (b ≠ 0).\n'
          '2. Square both sides: 3b² = a² ⇒ 3 divides a² ⇒ 3 divides a (Thm 1.2).\n'
          '3. Put a = 3c ⇒ 3b² = 9c² ⇒ b² = 3c² ⇒ 3 divides b.\n'
          '4. Thus 3 divides both a and b, contradicting coprime assumption!\n'
          '5. Hence √3 is irrational.\n\n'
          'Key fact: Rational ± Irrational = Irrational; Non-zero Rational × '
          '(or ÷) Irrational = Irrational (used for 3 + 2√5, 5 − √3, 3√2).',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_m1_v1',
      symbol: 'Thm 1.1',
      sound: 'Unique Primes',
      word: 'Fundamental Theorem of Arithmetic',
      wordKn: '',
      wordEn: 'Fundamental Theorem of Arithmetic',
      meaning: 'Unique prime factorization up to order',
      descriptionKn: '',
      descriptionEn: 'e.g., 140 = 2² × 5 × 7',
      emoji: '🌳',
    ),
    LearningItem(
      id: 'c10_m1_v2',
      symbol: 'HCF × LCM',
      sound: '= a × b',
      word: 'Only for TWO Positive Integers',
      wordKn: '',
      wordEn: 'Only for TWO Positive Integers',
      meaning: 'Does NOT hold for 3 numbers',
      descriptionKn: '',
      descriptionEn: 'HCF: smallest common · LCM: greatest all',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_m1_v3',
      symbol: 'Ends in 0',
      sound: 'Needs 2 & 5',
      word: '6ⁿ = 2ⁿ × 3ⁿ (Never Ends in 0)',
      wordKn: '',
      wordEn: '6ⁿ = 2ⁿ × 3ⁿ (Never Ends in 0)',
      meaning: '10 = 2 × 5 both required',
      descriptionKn: '',
      descriptionEn: '4ⁿ = 2²ⁿ also lacks factor 5',
      emoji: '0️⃣',
    ),
    LearningItem(
      id: 'c10_m1_v4',
      symbol: 'p | a² ⇒ p | a',
      sound: 'Theorem 1.2',
      word: 'Prime Divisibility Property',
      wordKn: '',
      wordEn: 'Prime Divisibility Property',
      meaning: 'p prime, a positive integer',
      descriptionKn: '',
      descriptionEn: 'Engine of irrationality proofs',
      emoji: '🔑',
    ),
    LearningItem(
      id: 'c10_m1_v5',
      symbol: '√2, √3, √5',
      sound: 'Contradiction',
      word: 'Assume a/b (Coprime, b ≠ 0)',
      wordKn: '',
      wordEn: 'Assume a/b (Coprime, b ≠ 0)',
      meaning: 'Common factor contradicts HCF = 1',
      descriptionKn: '',
      descriptionEn: '3 + 2√5 is also irrational',
      emoji: '🚫',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🏃',
      titleKn: '',
      titleEn: 'Example 1: When Do Two Runners Meet Again? (LCM)',
      bodyKn: '',
      bodyEn:
          'Sonia takes 18 minutes to drive one round of a circular field while '
          'Ravi takes 12 minutes. Starting together, they meet again after '
          'LCM(18, 12) = LCM(2 × 3², 2² × 3) = 2² × 3² = 36 minutes.',
    ),
    ChapterExample(
      emoji: '🧱',
      titleKn: '',
      titleEn: 'Example 2: Maximum Equal Groups / Largest Tile (HCF)',
      bodyKn: '',
      bodyEn:
          'To divide 96 blue marbles and 404 red marbles into identical bags '
          'with none left over, compute HCF(96, 404) = HCF(2⁵ × 3, 2² × 101) = '
          '2² = 4 bags maximum.',
    ),
    ChapterExample(
      emoji: '🔍',
      titleKn: '',
      titleEn: 'Example 3: Proving 3 + 2√5 Is Irrational',
      bodyKn: '',
      bodyEn:
          'Assume 3 + 2√5 = a/b (a, b integers, b ≠ 0). Isolating √5 gives '
          '√5 = (a − 3b) / (2b). Since the RHS is rational, this forces √5 to '
          'be rational — contradicting the known irrationality of √5. Hence '
          '3 + 2√5 is irrational.',
    ),
    ChapterExample(
      emoji: '🧩',
      titleKn: '',
      titleEn: 'Example 4: Proving 7 × 11 × 13 + 13 Is Composite',
      bodyKn: '',
      bodyEn:
          'Instead of multiplying everything out, factor out 13:\n'
          '7 × 11 × 13 + 13 = 13 × (7 × 11 + 1) = 13 × 78 = 13 × 2 × 3 × 13.\n'
          'Having factors other than 1 and itself proves it is composite.',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Express 140 as a product of its prime factors using the factor-tree method.',
      hintKn: '',
      hintEn: '140 = 2 × 70 = 2 × 2 × 35.',
      answerKn: '',
      answerEn: '140 = 2² × 5 × 7.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] State the Fundamental Theorem of Arithmetic (Theorem 1.1).',
      hintKn: '',
      hintEn: 'Composite number = unique product of primes (up to order).',
      answerKn: '',
      answerEn:
          'Every composite number can be expressed (factorised) as a product '
          'of primes, and this factorisation is unique, apart from the order '
          'in which the prime factors occur.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Given that HCF(306, 657) = 9, find LCM(306, 657).',
      hintKn: '',
      hintEn: 'Use HCF × LCM = a × b.',
      answerKn: '',
      answerEn:
          'LCM(306, 657) = (306 × 657) / 9 = 34 × 657 = 22,338.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Find the HCF and LCM of 12, 15, and 21 using prime factorization.',
      hintKn: '',
      hintEn: '12 = 2²×3, 15 = 3×5, 21 = 3×7.',
      answerKn: '',
      answerEn:
          'HCF = 3¹ = 3.\n'
          'LCM = 2² × 3 × 5 × 7 = 420.\n'
          '(Note: HCF × LCM = 1,260 ≠ 12 × 15 × 21 = 3,780!)',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Explain why 6ⁿ cannot end with the digit 0 for any natural number n.',
      hintKn: '',
      hintEn: 'Check whether 5 appears in the prime factorization of 6ⁿ.',
      answerKn: '',
      answerEn:
          '6ⁿ = (2 × 3)ⁿ = 2ⁿ × 3ⁿ. To end in 0, a number must be divisible '
          'by 10 = 2 × 5. Since 5 is absent and prime factorization is unique '
          '(Thm 1.1), 6ⁿ can never end with digit 0.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Prove that 7 × 11 × 13 + 13 is a composite number without computing its final product first.',
      hintKn: '',
      hintEn: 'Factor out 13.',
      answerKn: '',
      answerEn:
          '7 × 11 × 13 + 13 = 13(7 × 11 + 1) = 13 × 78 = 2 × 3 × 13².\n'
          'Since it has prime factors other than 1 and itself, it is composite.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Prove that √5 is irrational using proof by contradiction and Theorem 1.2.',
      hintKn: '',
      hintEn: 'Assume √5 = a/b (coprime, b ≠ 0), square, show 5 divides both a and b.',
      answerKn: '',
      answerEn:
          'Assume √5 = a/b where a, b are coprime integers (b ≠ 0). Then '
          '5b² = a² ⇒ 5 | a² ⇒ 5 | a (Thm 1.2). Set a = 5c ⇒ 5b² = 25c² ⇒ '
          'b² = 5c² ⇒ 5 | b. Thus 5 divides both a and b, contradicting '
          'HCF(a, b) = 1. Therefore √5 is irrational.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Prove that 6 + √2 is irrational, given that √2 is irrational.',
      hintKn: '',
      hintEn: 'Assume 6 + √2 = a/b and isolate √2.',
      answerKn: '',
      answerEn:
          'Assume 6 + √2 = a/b (integers a, b; b ≠ 0). Then '
          '√2 = (a/b) − 6 = (a − 6b)/b. Since a, b are integers, (a − 6b)/b is '
          'rational, implying √2 is rational — a contradiction! Hence 6 + √2 '
          'is irrational.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10m1_q1',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'What is the prime factorization of 140?',
      bigDisplay: '140 = ?',
      options: [
        '2² × 5 × 7',
        '2 × 5² × 7',
        '2² × 3 × 7',
        '4 × 5 × 7',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '140 = 4 × 35 = 2² × 5 × 7 (note: 4 is not prime).',
    ),
    CurriculumQuestion(
      id: 'c10m1_q2',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'Two integers whose HCF is 1 are called:',
      bigDisplay: 'HCF(a, b) = 1',
      options: ['Composite', 'Coprime', 'Even', 'Multiples'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Two integers with HCF = 1 share no common factor other than 1 and are called coprime.',
    ),
    CurriculumQuestion(
      id: 'c10m1_q3',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'If HCF(96, 404) = 4, what is LCM(96, 404)?',
      bigDisplay: 'HCF × LCM = a × b',
      options: ['4,040', '9,696', '38,784', '960'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'LCM = (96 × 404) / 4 = 96 × 101 = 9,696.',
    ),
    CurriculumQuestion(
      id: 'c10m1_q4',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'Which pair of prime factors must appear in a number’s prime factorization for it to end with the digit 0?',
      bigDisplay: 'Ends in 0',
      options: ['2 and 3', '3 and 5', '2 and 5', '5 and 7'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Ending in 0 requires divisibility by 10 = 2 × 5.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10m1_q5',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'If p = a²b³ and q = a³b (a, b primes), what is LCM(p, q)?',
      bigDisplay: 'Greatest Powers',
      options: ['a²b', 'a³b³', 'a⁵b⁴', 'ab'],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'LCM takes the greatest power of each prime: a³ × b³ = a³b³.',
    ),
    CurriculumQuestion(
      id: 'c10m1_q6',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'Given HCF(306, 657) = 9, find LCM(306, 657).',
      bigDisplay: 'Ex. 1.1',
      options: ['2,238', '18,657', '22,338', '30,600'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: '(306 × 657) / 9 = 34 × 657 = 22,338.',
    ),
    CurriculumQuestion(
      id: 'c10m1_q7',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'Two runners start together on a circular track taking 18 min and 12 min per lap. After how many minutes do they meet again at the start?',
      bigDisplay: 'LCM Application',
      options: ['6 min', '24 min', '36 min', '72 min'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'LCM(18, 12) = LCM(2 × 3², 2² × 3) = 4 × 9 = 36 minutes.',
    ),
    CurriculumQuestion(
      id: 'c10m1_q8',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'What does Theorem 1.2 state for a prime p and positive integer a?',
      bigDisplay: 'Theorem 1.2',
      options: [
        'If p divides a², then p divides a',
        'If p divides a, then p is even',
        'HCF(p, a) is always p',
        '√p is always rational',
      ],
      answerIndex: 0,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'If a prime p divides a², then p must divide a.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10m1_q9',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'For the three numbers 12, 15, and 21, which statement is TRUE about HCF, LCM, and their product?',
      bigDisplay: 'Key Warning!',
      options: [
        'HCF = 3, LCM = 420, and HCF × LCM = 12 × 15 × 21',
        'HCF = 3, LCM = 420, and HCF × LCM ≠ 12 × 15 × 21',
        'HCF = 6, LCM = 210, and HCF × LCM = 1,260',
        'HCF = 1, LCM = 3,780',
      ],
      answerIndex: 1,
      optionFontSize: 12.0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn: '',
      explanationEn: 'HCF = 3, LCM = 420 ⇒ HCF × LCM = 1,260 ≠ 12 × 15 × 21 = 3,780.',
    ),
    CurriculumQuestion(
      id: 'c10m1_q10',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'In proving 3 + 2√5 is irrational by assuming 3 + 2√5 = a/b, what expression isolates √5?',
      bigDisplay: 'Proof Step 2',
      options: [
        '√5 = (a + 3b) / (2b)',
        '√5 = (a − 3b) / (2b)',
        '√5 = (2a − 3b) / b',
        '√5 = (a − 2b) / (3b)',
      ],
      answerIndex: 1,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn: '',
      explanationEn: '2√5 = a/b − 3 = (a − 3b)/b ⇒ √5 = (a − 3b)/(2b), contradicting irrationality of √5.',
    ),
    CurriculumQuestion(
      id: 'c10m1_q11',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'Why is 7 × 11 × 13 + 13 guaranteed to be a composite number?',
      bigDisplay: 'Factor Out 13',
      options: [
        'It equals 13 × 78, so it has factors besides 1 and itself',
        'All sums of prime numbers are composite',
        'It ends with the digit 0',
        'It is divisible by 5',
      ],
      answerIndex: 0,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: '7 × 11 × 13 + 13 = 13(77 + 1) = 13 × 78 = 2 × 3 × 13², showing >2 factors.',
    ),
    CurriculumQuestion(
      id: 'c10m1_q12',
      lessonId: 'c10_en_maths_p1_2627_ch1',
      promptKn: '',
      promptEn: 'In the prime factorization 32,760 = 2³ × 3² × 5 × 7 × 13, what is the sum of the exponents of all prime factors?',
      bigDisplay: 'Factor Tree',
      options: ['5', '6', '8', '9'],
      answerIndex: 2,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Exponents are 3, 2, 1, 1, 1 ⇒ sum = 3 + 2 + 1 + 1 + 1 = 8.',
    ),
  ],
);
