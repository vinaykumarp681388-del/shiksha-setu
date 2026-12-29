import '../chapter_learning_data.dart';
import '../curriculum_models.dart';

/// Complete English learning module for Class 10 Social Science (Economics) —
/// Printed Chapter 31: `Public Finance and Budget`
/// (`do_31401236047785984017471`, `order: 15`, embedded 2025 DSERT PDF
/// `do_31434791383303782417344`, pp. 128–137, QR `N6K1E1`).
/// Kannada fields are intentionally empty (`''`) for this English-medium module.
const ChapterLearningContent c10SocialCh31En = ChapterLearningContent(
  id: 'c10_en_ss_p2_ch31',
  textbookId: 'do_31401236047785984017471',
  chapterOrder: 15,
  subjectId: 'social_science',
  studentClass: 10,
  titleKn: '',
  titleEn: 'Chapter 31: Public Finance and Budget',
  summaryKn: '',
  summaryEn:
      'Public finance examines how governments raise revenue, spend funds, and '
      'balance the national budget for social welfare and stability. In this '
      'chapter, you will contrast personal and public finance, study India’s '
      'financial year and three budget types, trace revenue and capital '
      'expenditure/receipts, explore direct and indirect taxes, and master the '
      'four deficit formulas.',
  concepts: [
    ChapterConcept(
      emoji: '⚖️',
      titleKn: '',
      titleEn: '1. Personal vs Public Finance & Budget Basics (pp. 128–130)',
      detailKn: '',
      detailEn:
          'Personal finance manages an individual/family’s money (income-first, '
          'confidential, saving increases prosperity). Public finance manages '
          'government money (expenditure-first, debated publicly in '
          'legislatures, excess saving can slow growth). Per Dalton: it deals '
          'with government income, expenditure, and adjusting one to the other.\n\n'
          '• Financial year in India: 1 April to 31 March.\n'
          '• Prepared by Union Finance Minister & Finance Department; presented '
          'in Lok Sabha (Feb/Mar); debated in both Houses; assent needed by '
          '31 March.\n'
          '• Three budget types: Surplus (income > expenditure), Deficit '
          '(expenditure > income — typical for developing nations like India), '
          'and Balanced (income = expenditure).',
    ),
    ChapterConcept(
      emoji: '💸',
      titleKn: '',
      titleEn: '2. Public Expenditure (pp. 130–132)',
      detailKn: '',
      detailEn:
          '1. Revenue Expenditure (day-to-day running):\n'
          '  • Planned: financial, social, and general services.\n'
          '  • Non-planned: civil administration, defence, interest payments, '
          'state allocations, and subsidies.\n'
          '2. Capital Expenditure (asset creation):\n'
          '  • Planned: agriculture, industry, transport, irrigation.\n'
          '  • Non-planned: compensation to project-affected people.\n\n'
          '2013–14 Central Govt expenditure pie chart (p. 132): Central planned '
          'exp. 21% · Interest 18% · Tax share to States 17% · Subsidies 12% · '
          'Non-planned 11% · Defence 10% · State planned 7% · Grants 4%.',
    ),
    ChapterConcept(
      emoji: '💰',
      titleKn: '',
      titleEn: '3. Public Revenue & Tax vs Non-Tax Income (pp. 132–135)',
      detailKn: '',
      detailEn:
          'Principle of Progressive Taxation: higher tax rates on high incomes '
          'and luxury goods; poor exempted from income tax.\n'
          '• Direct Taxes (non-transferable burden): Personal Income Tax, '
          'Corporate Tax, Wealth Tax, Stamp Duty.\n'
          '• Indirect Taxes (transferable burden): Import–Export Taxes, GST '
          '(Goods & Services Tax), Foreign Travel Tax.\n'
          '• Non-Tax Revenue (6 sources): (1) RBI net profit, (2) Indian '
          'Railways net profit, (3) Post & Telecom, (4) Public sector '
          'industries, (5) Coins & Mints, (6) Fees & penalties.\n'
          '• Capital Receipts: internal debt, foreign debt, and non-debt '
          'capital receipts (disinvestment + loan repayments from states).\n\n'
          '2013–14 revenue pie chart (p. 135): Debt/liabilities 27% · Corporate '
          'tax 21% · Income tax 12% · Excise 10% · Customs 9% · Non-tax 9% · '
          'Service/other 9% · Non-debt capital 3%.',
    ),
    ChapterConcept(
      emoji: '📉',
      titleKn: '',
      titleEn: '4. Deficit Financing & Four Formulas (pp. 135–136)',
      detailKn: '',
      detailEn:
          'Indian Planning Commission: deficit financing improves the net '
          'purchasing power of the economy through budgetary operations. A '
          'negative sign (−) denotes a deficit.\n\n'
          'Four kinds of deficits & printed textbook formulas (p. 136):\n'
          '1. Budget Deficit = Total Revenue − Total Expenditure\n'
          '2. Revenue Deficit = Revenue Receipts − Revenue Expenditure\n'
          '3. Fiscal Deficit = (Revenue Receipts + Non-debt Capital Receipts) − '
          'Total Expenditure (excess met by loans or RBI printing notes)\n'
          '4. Primary Deficit = Fiscal Deficit − Interest Payment.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c10_ss31_v1',
      symbol: '1 Apr–31 Mar',
      sound: 'Fiscal Year',
      word: 'Annual Union Budget Cycle',
      wordKn: '',
      wordEn: 'Annual Union Budget Cycle',
      meaning: 'Presented in Lok Sabha (Feb/Mar)',
      descriptionKn: '',
      descriptionEn: 'Assent required by 31 March',
      emoji: '📅',
    ),
    LearningItem(
      id: 'c10_ss31_v2',
      symbol: '3 Budgets',
      sound: 'Classification',
      word: 'Surplus · Deficit · Balanced',
      wordKn: '',
      wordEn: 'Surplus · Deficit · Balanced',
      meaning: 'Developing India uses Deficit Budget',
      descriptionKn: '',
      descriptionEn: 'Income vs Expenditure comparison',
      emoji: '⚖️',
    ),
    LearningItem(
      id: 'c10_ss31_v3',
      symbol: 'GST',
      sound: 'Indirect Tax',
      word: 'Direct vs Indirect Taxation',
      wordKn: '',
      wordEn: 'Direct vs Indirect Taxation',
      meaning: 'Direct: Income, Corp, Wealth, Stamp',
      descriptionKn: '',
      descriptionEn: 'Progressive tax = higher rate on rich',
      emoji: '🧾',
    ),
    LearningItem(
      id: 'c10_ss31_v4',
      symbol: '6 Sources',
      sound: 'Non-Tax',
      word: 'RBI · Railways · Post · PSU',
      wordKn: '',
      wordEn: 'RBI · Railways · Post · PSU',
      meaning: 'Coins & Mints · Fees & Penalties',
      descriptionKn: '',
      descriptionEn: 'Plus Capital: Debt & Disinvestment',
      emoji: '🏛️',
    ),
    LearningItem(
      id: 'c10_ss31_v5',
      symbol: 'FD − IP',
      sound: 'Primary Deficit',
      word: 'Four Deficit Measures (p. 136)',
      wordKn: '',
      wordEn: 'Four Deficit Measures (p. 136)',
      meaning: 'Budget · Revenue · Fiscal · Primary',
      descriptionKn: '',
      descriptionEn: 'Deficit marked with negative (−) sign',
      emoji: '📉',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '👨‍👩‍👧',
      titleKn: '',
      titleEn: 'Example 1: Household Budget vs. National Budget',
      bodyKn: '',
      bodyEn:
          'A family first checks its monthly salary and plans spending privately '
          '(saving boosts wealth). A government first estimates essential public '
          'needs — defence, schools, roads, health — debates the budget openly '
          'in Parliament, and then decides taxes and borrowing.',
    ),
    ChapterExample(
      emoji: '📈',
      titleKn: '',
      titleEn: 'Example 2: Progressive Taxation in Everyday Life',
      bodyKn: '',
      bodyEn:
          'Under progressive taxation, low-income earners are exempted from '
          'income tax, while higher incomes and luxury goods carry steeper tax '
          'rates — promoting fairer income distribution.',
    ),
    ChapterExample(
      emoji: '🚆',
      titleKn: '',
      titleEn: 'Example 3: Direct Tax vs. Indirect Tax Burden',
      bodyKn: '',
      bodyEn:
          'A salaried employee pays Personal Income Tax directly and cannot '
          'shift it to someone else (direct tax). When a manufacturer pays GST '
          'on biscuits, that cost passes to the shopkeeper and finally the '
          'buyer (indirect tax).',
    ),
    ChapterExample(
      emoji: '🧮',
      titleKn: '',
      titleEn: 'Example 4: Quick Deficit Check (Textbook Formula)',
      bodyKn: '',
      bodyEn:
          'If Revenue Receipts are ₹100 cr, Non-debt Capital Receipts are ₹20 '
          'cr, and Total Expenditure is ₹150 cr, then Fiscal Deficit = (100 + '
          '20) − 150 = −₹30 cr (the negative sign marks a ₹30 cr deficit).',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] State India’s financial year dates and define Surplus, Deficit, and Balanced budgets.',
      hintKn: '',
      hintEn: '1 April to 31 March; > , < , =.',
      answerKn: '',
      answerEn:
          'Financial year: 1 April to 31 March.\n'
          'Surplus: income > expenditure | Deficit: expenditure > income | '
          'Balanced: income = expenditure.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Easy] Name the four kinds of deficits listed in Chapter 31.',
      hintKn: '',
      hintEn: 'Budget, Revenue, Fiscal, Primary.',
      answerKn: '',
      answerEn: 'Budget Deficit, Revenue Deficit, Fiscal Deficit, and Primary Deficit.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Contrast Personal Finance and Public Finance across four key dimensions.',
      hintKn: '',
      hintEn: 'Unit, income/exp order, secrecy/public debate, savings effect.',
      answerKn: '',
      answerEn:
          '1. Unit: individual/family vs government.\n'
          '2. Sequence: income-first vs expenditure-first.\n'
          '3. Transparency: confidential vs publicly debated in legislatures.\n'
          '4. Savings: increases personal wealth vs excessive saving slows national growth.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Distinguish between Direct Taxes and Indirect Taxes with three textbook examples of each.',
      hintKn: '',
      hintEn: 'Non-transferable vs transferable burden.',
      answerKn: '',
      answerEn:
          'Direct (non-transferable): Personal Income Tax, Corporate Tax, '
          'Wealth Tax (also Stamp Duty).\n'
          'Indirect (transferable): GST (Goods & Services Tax), Import–Export '
          'Taxes, Foreign Travel Tax.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] List all six sources of Non-Tax Revenue mentioned on p. 134.',
      hintKn: '',
      hintEn: 'RBI, Railways, Post/Telecom, PSUs, Coins/Mints, Fees/penalties.',
      answerKn: '',
      answerEn:
          '1. RBI net profit, 2. Indian Railways net profit, 3. Post & '
          'Telecommunications, 4. Public sector industries, 5. Coins & Mints, '
          '6. Fees & penalties.',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Medium] Explain the difference between Revenue Expenditure and Capital Expenditure with examples.',
      hintKn: '',
      hintEn: 'Routine services/defence/interest vs asset creation (agri/irrigation/transport).',
      answerKn: '',
      answerEn:
          'Revenue Expenditure covers routine administration, social/financial/'
          'general services, defence, interest payments, and subsidies.\n'
          'Capital Expenditure creates long-term assets in agriculture, '
          'industry, transport, and irrigation (non-planned: compensation to '
          'project-affected people).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Write all four printed deficit formulas from p. 136 and explain what the negative (−) sign indicates.',
      hintKn: '',
      hintEn: 'Receipts minus expenditure yields (−) when spending exceeds receipts.',
      answerKn: '',
      answerEn:
          '• Fiscal Deficit = (Revenue Receipts + Non-debt Capital Receipts) − Total Expenditure\n'
          '• Budget Deficit = Total Revenue − Total Expenditure\n'
          '• Revenue Deficit = Revenue Receipts − Revenue Expenditure\n'
          '• Primary Deficit = Fiscal Deficit − Interest Payment\n'
          'A negative (−) result indicates a deficit (expenditure exceeds receipts).',
    ),
    ChapterPracticeQuestion(
      promptKn: '',
      promptEn:
          '[Hard] Recall the top three items in both 2013–14 Central Government pie charts: (a) Expenditure (p. 132) and (b) Revenue (p. 135).',
      hintKn: '',
      hintEn: 'Exp: 21%, 18%, 17%; Rev: 27%, 21%, 12%.',
      answerKn: '',
      answerEn:
          '(a) Expenditure (2013–14): Central planned exp. 21%, Interest '
          'payment 18%, Proportioned tax share to States 17%.\n'
          '(b) Revenue (2013–14): Debt & other liabilities 27%, Corporate tax '
          '21%, Income tax 12%.',
    ),
  ],
  quizQuestions: [
    // --- Easy (4) ---
    CurriculumQuestion(
      id: 'c10ss31_q1',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'What is India’s official financial year?',
      bigDisplay: 'Union Budget',
      options: [
        '1 January to 31 December',
        '1 April to 31 March',
        '1 July to 30 June',
        '1 October to 30 September',
      ],
      answerIndex: 1,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'India’s financial year runs from 1 April to 31 March.',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q2',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'Which type of budget is normally presented by developing countries like India (where expenditure exceeds income)?',
      bigDisplay: '3 Budget Types',
      options: [
        'Surplus Budget',
        'Balanced Budget',
        'Deficit Budget',
        'Private Budget',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Developing countries typically present a Deficit Budget (expenditure > income) to fuel growth.',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q3',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'Which of the following is an INDIRECT tax whose burden can be shifted to the consumer?',
      bigDisplay: 'Tax Revenue',
      options: [
        'Personal Income Tax',
        'Wealth Tax',
        'Corporate Tax',
        'Goods and Services Tax (GST)',
      ],
      answerIndex: 3,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'GST (along with Import–Export and Foreign Travel Tax) is an indirect tax.',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q4',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'By which date must the Union Budget receive legislative assent each year?',
      bigDisplay: 'Budget Cycle',
      options: ['31 March', '15 August', '26 January', '31 December'],
      answerIndex: 0,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'The budget is debated in both Houses and requires assent by 31 March.',
    ),
    // --- Medium (4) ---
    CurriculumQuestion(
      id: 'c10ss31_q5',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'Which taxation principle imposes higher rates on high incomes and luxury goods while exempting the poor from income tax?',
      bigDisplay: 'Equity Principle',
      options: [
        'Regressive taxation',
        'Progressive taxation',
        'Proportional fees',
        'Deficit financing',
      ],
      answerIndex: 1,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Progressive taxation charges higher rates on higher incomes and luxury goods.',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q6',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'Which of the following is a NON-TAX revenue source of the Central Government?',
      bigDisplay: 'p. 134',
      options: [
        'Stamp Duty',
        'Corporate Tax',
        'RBI net profit',
        'Foreign Travel Tax',
      ],
      answerIndex: 2,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'RBI net profit, Indian Railways, Post & Telecom, PSUs, Coins & Mints, and fees/penalties are non-tax revenue.',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q7',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'What does "Primary Deficit" equal according to the textbook formula on p. 136?',
      bigDisplay: 'Deficit Formulas',
      options: [
        'Fiscal Deficit − Interest Payment',
        'Total Revenue − Total Expenditure',
        'Revenue Receipts − Revenue Expenditure',
        'Corporate Tax + Income Tax',
      ],
      answerIndex: 0,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Primary Deficit = Fiscal Deficit − Interest Payment.',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q8',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'Disinvestment and loan repayments from state governments are classified under which receipt category?',
      bigDisplay: 'Capital Receipts',
      options: [
        'Indirect taxes',
        'Non-debt capital receipts',
        'Direct taxes',
        'Non-planned revenue expenditure',
      ],
      answerIndex: 1,
      optionFontSize: 13.0,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Disinvestment and state loan repayments form non-debt capital receipts.',
    ),
    // --- Hard (4) ---
    CurriculumQuestion(
      id: 'c10ss31_q9',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'In the 2013–14 Central Government revenue pie chart (p. 135), which item formed the SINGLE largest share (27%)?',
      bigDisplay: 'Revenue Chart',
      options: [
        'Income tax',
        'Corporate tax',
        'Debt and other liabilities',
        'Customs duty',
      ],
      answerIndex: 2,
      optionFontSize: 13.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Debt & other liabilities = 27%, followed by Corporate tax (21%) and Income tax (12%).',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q10',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'In the 2013–14 expenditure pie chart (p. 132), what shares went to Central planned expenditure, Interest payments, and Defence?',
      bigDisplay: 'Expenditure Chart',
      options: [
        '21%, 18%, and 10%',
        '27%, 12%, and 4%',
        '17%, 11%, and 7%',
        '12%, 21%, and 18%',
      ],
      answerIndex: 0,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.numerical,
      explanationKn: '',
      explanationEn: 'Central planned exp. = 21%, Interest payment = 18%, Defence = 10%.',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q11',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'Which printed formula on p. 136 defines Fiscal Deficit?',
      bigDisplay: 'Sign: (−) = Deficit',
      options: [
        'Total Revenue − Subsidies',
        '(Revenue Receipts + Non-debt Capital Receipts) − Total Expenditure',
        'Revenue Receipts − Interest Payment',
        'Internal Debt + Foreign Debt',
      ],
      answerIndex: 1,
      optionFontSize: 11.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Fiscal Deficit = (Revenue Receipts + Non-debt Capital Receipts) − Total Expenditure.',
    ),
    CurriculumQuestion(
      id: 'c10ss31_q12',
      lessonId: 'c10_en_ss_p2_ch31',
      promptKn: '',
      promptEn: 'Under which expenditure category does compensation paid to project-affected people fall (p. 131–132)?',
      bigDisplay: 'Public Expenditure',
      options: [
        'Non-planned Capital Expenditure',
        'Planned Social Revenue Expenditure',
        'Non-debt Capital Receipt',
        'Indirect Tax Refund',
      ],
      answerIndex: 0,
      optionFontSize: 12.5,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.conceptual,
      explanationKn: '',
      explanationEn: 'Compensation to project-affected people is listed under Non-planned Capital Expenditure.',
    ),
  ],
);
