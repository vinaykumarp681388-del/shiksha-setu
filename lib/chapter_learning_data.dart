import 'curriculum_models.dart';
import 'data/c10_maths_ch1_data.dart';
import 'data/c10_maths_ch2_data.dart';
import 'data/c10_maths_ch3_data.dart';
import 'data/c10_maths_ch4_data.dart';
import 'data/c10_maths_ch5_data.dart';
import 'data/c10_maths_ch6_data.dart';
import 'data/c10_maths_ch7_data.dart';
import 'data/c10_maths_ch8_data.dart';
import 'data/c10_maths_ch9_data.dart';
import 'data/c10_maths_ch10_data.dart';
import 'data/c10_maths_ch11_data.dart';
import 'data/c10_maths_ch12_data.dart';
import 'data/c10_maths_ch13_data.dart';
import 'data/c10_maths_a2_data.dart';
import 'data/c10_maths_ch14_data.dart';
import 'data/c10_science_ch1_data.dart';
import 'data/c10_science_ch2_data.dart';
import 'data/c10_science_ch3_data.dart';
import 'data/c10_science_ch4_data.dart';
import 'data/c10_science_ch5_data.dart';
import 'data/c10_science_ch6_data.dart';
import 'data/c10_science_ch7_data.dart';
import 'data/c10_science_ch8_data.dart';
import 'data/c10_science_ch9_data.dart';
import 'data/c10_science_ch10_data.dart';
import 'data/c10_science_ch11_data.dart';
import 'data/c10_science_ch12_data.dart';
import 'data/c10_science_ch13_data.dart';
import 'data/c10_social_ch1_data.dart';
import 'data/c10_social_ch2_data.dart';
import 'data/c10_social_ch3_data.dart';
import 'data/c10_social_ch4_data.dart';
import 'data/c10_social_ch5_data.dart';
import 'data/c10_social_ch6_data.dart';
import 'data/c10_social_ch7_data.dart';
import 'data/c10_social_ch8_data.dart';
import 'data/c10_social_ch9_data.dart';
import 'data/c10_social_ch10_data.dart';
import 'data/c10_social_ch11_data.dart';
import 'data/c10_social_ch12_data.dart';
import 'data/c10_social_ch13_data.dart';
import 'data/c10_social_ch14_data.dart';
import 'data/c10_social_ch15_data.dart';
import 'data/c10_social_ch16_data.dart';
import 'data/c10_social_ch17_data.dart';
import 'data/c10_social_ch18_data.dart';
import 'data/c10_social_ch19_data.dart';
import 'data/c10_social_ch20_data.dart';
import 'data/c10_social_ch21_data.dart';
import 'data/c10_social_ch22_data.dart';
import 'data/c10_social_ch23_data.dart';
import 'data/c10_social_ch24_data.dart';
import 'data/c10_social_ch25_data.dart';
import 'data/c10_social_ch26_data.dart';
import 'data/c10_social_ch27_data.dart';
import 'data/c10_social_ch28_data.dart';
import 'data/c10_social_ch29_data.dart';
import 'data/c10_social_ch30_data.dart';
import 'data/c10_social_ch31_data.dart';
import 'data/c10_social_ch32_data.dart';
import 'data/c10_social_ch33_data.dart';
import 'data/c10_pe_ch1_data.dart';
import 'data/c10_pe_ch2_data.dart';
import 'data/c10_pe_ch3_data.dart';
import 'data/c10_pe_ch4_data.dart';
import 'data/c10_pe_ch5_data.dart';
import 'data/c10_pe_ch6_data.dart';
import 'data/c10_pe_ch7_data.dart';
import 'data/c10_pe_ch8_data.dart';
import 'data/c10_pe_ch9_data.dart';
import 'data/c10_pe_ch10_data.dart';

/// A single key concept card inside a [ChapterLearningContent] module.
class ChapterConcept {
  final String titleKn;
  final String titleEn;
  final String detailKn;
  final String detailEn;
  final String emoji;

  const ChapterConcept({
    required this.titleKn,
    required this.titleEn,
    required this.detailKn,
    required this.detailEn,
    this.emoji = '💡',
  });
}

/// A real-life example card illustrating how a concept works in everyday life.
class ChapterExample {
  final String titleKn;
  final String titleEn;
  final String bodyKn;
  final String bodyEn;
  final String emoji;

  const ChapterExample({
    required this.titleKn,
    required this.titleEn,
    required this.bodyKn,
    required this.bodyEn,
    this.emoji = '🌟',
  });
}

/// A self-check practice question with an optional hint and revealable answer.
class ChapterPracticeQuestion {
  final String promptKn;
  final String promptEn;
  final String hintKn;
  final String hintEn;
  final String answerKn;
  final String answerEn;

  const ChapterPracticeQuestion({
    required this.promptKn,
    required this.promptEn,
    this.hintKn = '',
    this.hintEn = '',
    required this.answerKn,
    required this.answerEn,
  });
}

/// Reusable chapter-wise learning module attached strictly to a specific
/// [textbookId] (`TextbookRecord.id`) and [chapterOrder]
/// (`TextbookChapterRef.order`).
class ChapterLearningContent {
  final String id;
  final String textbookId;
  final int chapterOrder;
  final String subjectId;
  final int studentClass;
  final String titleKn;
  final String titleEn;
  final String summaryKn;
  final String summaryEn;
  final List<ChapterConcept> concepts;
  final List<ChapterExample> examples;
  final List<LearningItem> learningItems;
  final List<ChapterPracticeQuestion> practiceQuestions;
  final List<CurriculumQuestion> quizQuestions;

  const ChapterLearningContent({
    required this.id,
    required this.textbookId,
    required this.chapterOrder,
    required this.subjectId,
    required this.studentClass,
    required this.titleKn,
    required this.titleEn,
    required this.summaryKn,
    required this.summaryEn,
    this.concepts = const [],
    this.examples = const [],
    this.learningItems = const [],
    this.practiceQuestions = const [],
    this.quizQuestions = const [],
  });
}

/// Registry of original chapter-wise learning modules.
/// Includes:
/// - Class 5 Mathematics Bilingual Part 1 (2026-27), Chapter 1.
/// - All 6 English Class 10 Science Part 1 chapters (`ktbs_c10_en_science_p1_2026_27`).
/// - All 7 English Class 10 Science Part 2 chapters (`ktbs_c10_en_science_p2_2024_25`).
const List<ChapterLearningContent> kChapterLearningContents = [
  _ch5MathsTravellers1,
  // Part 1 (ktbs_c10_en_science_p1_2026_27) — order 1..6 (printed 1, 2, 5, 6, 11, 12)
  c10ScienceCh1En,
  c10ScienceCh2En,
  c10ScienceCh5En,
  c10ScienceCh6En,
  c10ScienceCh11En,
  c10ScienceCh12En,
  // Part 2 (ktbs_c10_en_science_p2_2024_25) — order 1..7 (printed 3, 4, 7, 8, 9, 10, 13)
  c10ScienceCh3En,
  c10ScienceCh4En,
  c10ScienceCh7En,
  c10ScienceCh8En,
  c10ScienceCh9En,
  c10ScienceCh10En,
  c10ScienceCh13En,
  // Class 10 Mathematics English Part 1 (ktbs_c10_en_maths_p1_2026_27)
  c10MathsCh1En,
  c10MathsCh2En,
  c10MathsCh3En,
  c10MathsCh4En,
  c10MathsCh5En,
  c10MathsCh6En,
  c10MathsCh7En,
  // Class 10 Mathematics English Part 2 (ktbs_c10_en_maths_p2_2026_27)
  c10MathsCh8En,
  c10MathsCh9En,
  c10MathsCh10En,
  c10MathsCh11En,
  c10MathsCh12En,
  c10MathsCh13En,
  c10MathsCh14En,
  c10MathsA2En,
  // Class 10 Social Science English Part 1 (do_31401235683769548814842)
  c10SocialCh1En,
  c10SocialCh2En,
  c10SocialCh3En,
  c10SocialCh4En,
  c10SocialCh5En,
  c10SocialCh6En,
  c10SocialCh7En,
  c10SocialCh8En,
  c10SocialCh9En,
  c10SocialCh10En,
  c10SocialCh11En,
  c10SocialCh12En,
  c10SocialCh13En,
  c10SocialCh14En,
  c10SocialCh15En,
  c10SocialCh16En,
  // Class 10 Social Science English Part 2 (do_31401236047785984017471)
  c10SocialCh17En,
  c10SocialCh18En,
  c10SocialCh19En,
  c10SocialCh20En,
  c10SocialCh21En,
  c10SocialCh22En,
  c10SocialCh23En,
  c10SocialCh24En,
  c10SocialCh25En,
  c10SocialCh26En,
  c10SocialCh27En,
  c10SocialCh28En,
  c10SocialCh29En,
  c10SocialCh30En,
  c10SocialCh31En,
  c10SocialCh32En,
  c10SocialCh33En,
  // Class 10 Physical Education English (do_3132345252106158081669)
  c10PeCh1En,
  c10PeCh2En,
  c10PeCh3En,
  c10PeCh4En,
  c10PeCh5En,
  c10PeCh6En,
  c10PeCh7En,
  c10PeCh8En,
  c10PeCh9En,
  c10PeCh10En,
];

/// Returns the learning content strictly matching [textbookId] and
/// [chapterOrder], or `null` when content has not been authored yet.
ChapterLearningContent? findChapterLearningContent({
  required String textbookId,
  required int chapterOrder,
}) {
  for (final item in kChapterLearningContents) {
    if (item.textbookId == textbookId && item.chapterOrder == chapterOrder) {
      return item;
    }
  }
  return null;
}

// ---------------------------------------------------------------------------
// Sample Vertical Slice:
// Class 5 Mathematics Bilingual Part 1 (2026-27)
// Textbook ID: do_314536134570975232142450
// Chapter 1: 1. We the Travellers — I (ನಾವು ಪ್ರಯಾಣಿಕರು - I)
// All explanations, examples, practice prompts, and MCQs below are original.
// ---------------------------------------------------------------------------
const ChapterLearningContent _ch5MathsTravellers1 = ChapterLearningContent(
  id: 'c5_maths_bi_2627_p1_ch1',
  textbookId: 'do_314536134570975232142450',
  chapterOrder: 1,
  subjectId: 'maths',
  studentClass: 5,
  titleKn: '೧. ನಾವು ಪ್ರಯಾಣಿಕರು - I',
  titleEn: '1. We the Travellers — I',
  summaryKn:
      'ದೂರದ ಊರಿಗೆ ಪ್ರಯಾಣ ಮಾಡುವಾಗ ನಾವು ಬಸ್ ಬೋರ್ಡ್, ಮೈಲುಗಲ್ಲು, ಟಿಕೆಟ್ ಸಂಖ್ಯೆ ಮತ್ತು '
      'ಅಂಗಡಿಯ ಲೆಕ್ಕಗಳಲ್ಲಿ ದೊಡ್ಡ ಸಂಖ್ಯೆಗಳನ್ನು ನೋಡುತ್ತೇವೆ. ಈ ಅಧ್ಯಾಯದಲ್ಲಿ 4-ಅಂಕಿಯ ಮತ್ತು '
      '5-ಅಂಕಿಯ ಸಂಖ್ಯೆಗಳನ್ನು ಓದುವುದು, ಸ್ಥಾನಬೆಲೆ ಅರಿಯುವುದು, ಸಂಖ್ಯೆಗಳನ್ನು ಹೋಲಿಸುವುದು '
      'ಮತ್ತು ಹತ್ತಿರದ ಅಂದಾಜು ಮಾಡುವುದು ಹೇಗೆ ಎಂಬುದನ್ನು ಸರಳವಾಗಿ ಕಲಿಯೋಣ.',
  summaryEn:
      'When we travel to another town, we see big numbers on road milestones, '
      'bus boards, tickets, and market receipts. In this chapter, we learn how '
      'to read 4-digit and 5-digit numbers, understand place value, compare '
      'numbers, and make quick estimates for distances and counts.',
  concepts: [
    ChapterConcept(
      emoji: '🧱',
      titleKn: 'ಸ್ಥಾನಬೆಲೆ (Place Value)',
      titleEn: 'Place Value',
      detailKn:
          'ಒಂದು ಸಂಖ್ಯೆಯಲ್ಲಿನ ಪ್ರತಿ ಅಂಕಿಯು ತನ್ನ ಸ್ಥಾನದ ಪ್ರಕಾರ ಬೆಲೆ ಪಡೆಯುತ್ತದೆ: '
          'ಬಿಡಿ (1), ಹತ್ತು (10), ನೂರು (100), ಸಾವಿರ (1,000), ಹತ್ತು ಸಾವಿರ (10,000). '
          'ಉದಾಹರಣೆಗೆ 4,325 ರಲ್ಲಿ 4 ರ ಬೆಲೆ 4,000.',
      detailEn:
          'Each digit in a number gets its value from its position: Ones (1), '
          'Tens (10), Hundreds (100), Thousands (1,000), and Ten Thousands '
          '(10,000). In 4,325, the digit 4 stands for 4,000.',
    ),
    ChapterConcept(
      emoji: '🧩',
      titleKn: 'ವಿಸ್ತೃತ ರೂಪ (Expanded Form)',
      titleEn: 'Expanded Form',
      detailKn:
          'ಸಂಖ್ಯೆಯನ್ನು ಅದರ ಸ್ಥಾನಬೆಲೆಗಳ ಮೊತ್ತವಾಗಿ ಬಿಡಿಸಿ ಬರೆಯುವುದು ವಿಸ್ತೃತ ರೂಪ. '
          'ಉದಾ: 6,284 = 6,000 + 200 + 80 + 4.',
      detailEn:
          'Writing a number as the sum of its digit values makes large numbers '
          'easy to read. Example: 6,284 = 6,000 + 200 + 80 + 4.',
    ),
    ChapterConcept(
      emoji: '⚖️',
      titleKn: 'ಸಂಖ್ಯೆಗಳ ಹೋಲಿಕೆ (Comparing Numbers)',
      titleEn: 'Comparing Numbers',
      detailKn:
          'ಮೊದಲು ಒಟ್ಟು ಅಂಕಿಗಳ ಸಂಖ್ಯೆಯನ್ನು ಎಣಿಸಿ. ಎರಡೂ ಸಮನಾಗಿದ್ದರೆ ಎಡಭಾಗದಿಂದ '
          '(ದೊಡ್ಡ ಸ್ಥಾನದಿಂದ) ಅಂಕಿಗಳನ್ನು ಹೋಲಿಸಿ. ಚಿಹ್ನೆಗಳು: < (ಕಡಿಮೆ), > (ಹೆಚ್ಚು), = (ಸಮ).',
      detailEn:
          'First count the digits — more digits means a larger number. If both '
          'have the same number of digits, compare from the leftmost digit. '
          'Use < (less than), > (greater than), or = (equal).',
    ),
    ChapterConcept(
      emoji: '🎯',
      titleKn: 'ಅಂದಾಜು ಮಾಡುವುದು (Estimating / Rounding)',
      titleEn: 'Estimating Distances',
      detailKn:
          'ವೇಗವಾಗಿ ಲೆಕ್ಕ ಹಾಕಲು ಸಂಖ್ಯೆಗಳನ್ನು ಹತ್ತಿರದ ನೂರು ಅಥವಾ ಸಾವಿರಕ್ಕೆ ಅಂದಾಜು ಮಾಡುತ್ತೇವೆ. '
          'ಉದಾ: 392 ಕಿ.ಮೀ. ಸುಮಾರು 400 ಕಿ.ಮೀ. ಎಂದು ಹೇಳಬಹುದು.',
      detailEn:
          'Rounding helps travellers estimate quickly. For example, a trip of '
          '392 km is about 400 km, and 1,180 steps is close to 1,200 steps.',
    ),
  ],
  examples: [
    ChapterExample(
      emoji: '🚌',
      titleKn: 'ಉದಾಹರಣೆ 1: ಗ್ರಾಮದಿಂದ ಜಿಲ್ಲಾ ಕೇಂದ್ರದ ಪ್ರಯಾಣ',
      titleEn: 'Example 1: Highway Milestone Reading',
      bodyKn:
          'ಒಂದು ಕುಟುಂಬ ಬಸ್‌ನಲ್ಲಿ ಹೋಗುವಾಗ ಮೈಲುಗಲ್ಲಿನ ಮೇಲೆ 1,245 ಕಿ.ಮೀ. ಎಂದು ಬರೆದಿರುವುದನ್ನು ನೋಡಿದರು. '
          'ಇದನ್ನು "ಒಂದು ಸಾವಿರದ ಇನ್ನೂರ ನಲವತ್ತೈದು" ಎಂದು ಓದುತ್ತೇವೆ. ಇದರಲ್ಲಿ 1 ಸಾವಿರ, 2 ನೂರು, 4 ಹತ್ತು, 5 ಬಿಡಿ ಇವೆ.',
      bodyEn:
          'A family riding a bus spots 1,245 on a distance board. We read it '
          'as "one thousand two hundred forty-five": 1 Thousand, 2 Hundreds, '
          '4 Tens, and 5 Ones.',
    ),
    ChapterExample(
      emoji: '🥭',
      titleKn: 'ಉದಾಹರಣೆ 2: ಮಾವಿನ ಹಣ್ಣಿನ ಬುಟ್ಟಿಗಳು',
      titleEn: 'Example 2: Comparing Two Market Loads',
      bodyKn:
          'ಬೆಳಗ್ಗೆ 12,480 ಮಾವಿನ ಹಣ್ಣುಗಳು ಮತ್ತು ಸಂಜೆ 12,610 ಹಣ್ಣುಗಳು ಮಾರುಕಟ್ಟೆಗೆ ಬಂದವು. '
          'ಹತ್ತು ಸಾವಿರ ಮತ್ತು ಸಾವಿರ ಸ್ಥಾನಗಳು ಸಮ (12). ನೂರರ ಸ್ಥಾನದಲ್ಲಿ 6 > 4 ಆಗಿರುವುದರಿಂದ ಸಂಜೆಯ ಸಂಖ್ಯೆ ದೊಡ್ಡದು.',
      bodyEn:
          'A fruit market received 12,480 mangoes in the morning and 12,610 in '
          'the evening. The thousands part (12) matches, so compare the '
          'hundreds place: 6 is greater than 4, so 12,610 > 12,480.',
    ),
    ChapterExample(
      emoji: '🚆',
      titleKn: 'ಉದಾಹರಣೆ 3: ರೈಲು ಟಿಕೆಟ್ ಒಟ್ಟು ಸಂಖ್ಯೆ',
      titleEn: 'Example 3: Quick Trip Estimate',
      bodyKn:
          'ಶಾಲಾ ಪ್ರವಾಸಕ್ಕೆ 395 ರೂ. ಬಸ್ ಟಿಕೆಟ್ ಮತ್ತು 108 ರೂ. ಊಟಕ್ಕೆ ಖರ್ಚಾಯಿತು. '
          '395 ≈ 400 ಮತ್ತು 108 ≈ 100. ಆದ್ದರಿಂದ ಒಟ್ಟು ಖರ್ಚು ಸುಮಾರು 500 ರೂ. ಎಂದು ತಕ್ಷಣ ಅಂದಾಜಿಸಬಹುದು.',
      bodyEn:
          'A school outing costs ₹395 for travel and ₹108 for lunch. Rounding '
          'gives about ₹400 + ₹100 = ₹500, making it easy to estimate the '
          'total before adding exact amounts.',
    ),
  ],
  learningItems: [
    LearningItem(
      id: 'c5m1_li1',
      symbol: '1,000',
      sound: 'One thousand',
      word: '10 Hundreds',
      wordKn: '10 ನೂರುಗಳು',
      wordEn: '10 Hundreds',
      meaning: 'Ten groups of 100 make one thousand',
      descriptionKn: '10 ನೂರು = 1 ಸಾವಿರ',
      descriptionEn: '10 hundreds = 1 thousand',
      emoji: '🔟',
    ),
    LearningItem(
      id: 'c5m1_li2',
      symbol: '10,000',
      sound: 'Ten thousand',
      word: '10 Thousands',
      wordKn: '10 ಸಾವಿರಗಳು',
      wordEn: '10 Thousands',
      meaning: 'Smallest 5-digit number',
      descriptionKn: '5-ಅಂಕಿಯ ಅತ್ಯಂತ ಚಿಕ್ಕ ಸಂಖ್ಯೆ',
      descriptionEn: 'Smallest 5-digit number',
      emoji: '🗺️',
    ),
    LearningItem(
      id: 'c5m1_li3',
      symbol: '>',
      sound: 'Greater than',
      word: '5,420 > 5,240',
      wordKn: '5,420 > 5,240',
      wordEn: '5,420 > 5,240',
      meaning: 'Open side faces the greater number',
      descriptionKn: 'ದೊಡ್ಡ ಸಂಖ್ಯೆಯ ಕಡೆಗೆ ತೆರೆದ ಬಾಯಿ',
      descriptionEn: 'Open side faces the greater number',
      emoji: '🐊',
    ),
    LearningItem(
      id: 'c5m1_li4',
      symbol: '≈',
      sound: 'About',
      word: '496 ≈ 500',
      wordKn: '496 ≈ 500',
      wordEn: '496 ≈ 500',
      meaning: 'Nearest estimated value',
      descriptionKn: 'ಹತ್ತಿರದ ಅಂದಾಜು ಬೆಲೆ',
      descriptionEn: 'Nearest estimated value',
      emoji: '🎯',
    ),
  ],
  practiceQuestions: [
    ChapterPracticeQuestion(
      promptKn: '7,309 ರಲ್ಲಿ 3 ರ ಸ್ಥಾನಬೆಲೆ ಎಷ್ಟು?',
      promptEn: 'What is the place value of 3 in 7,309?',
      hintKn: 'ಬಲಭಾಗದಿಂದ ಸ್ಥಾನಗಳನ್ನು ಎಣಿಸಿ: ಬಿಡಿ, ಹತ್ತು, ನೂರು.',
      hintEn: 'Count from the right: Ones (9), Tens (0), Hundreds (3).',
      answerKn: '300 (ಮೂರು ನೂರು)',
      answerEn: '300 (three hundreds)',
    ),
    ChapterPracticeQuestion(
      promptKn: '4,562 ಸಂಖ್ಯೆಯನ್ನು ವಿಸ್ತೃತ ರೂಪದಲ್ಲಿ ಬರೆಯಿರಿ.',
      promptEn: 'Write 4,562 in expanded form.',
      hintKn: 'ಪ್ರತಿ ಅಂಕಿಯನ್ನು ಅದರ ಸ್ಥಾನಬೆಲೆಯೊಂದಿಗೆ ಕೂಡಿಸಿ ಬರೆಯಿರಿ.',
      hintEn: 'Add the value of 4 thousands, 5 hundreds, 6 tens, and 2 ones.',
      answerKn: '4,000 + 500 + 60 + 2',
      answerEn: '4,000 + 500 + 60 + 2',
    ),
    ChapterPracticeQuestion(
      promptKn: 'ಯಾವುದು ದೊಡ್ಡ ಸಂಖ್ಯೆ: 14,209 ಅಥವಾ 14,092?',
      promptEn: 'Which number is greater: 14,209 or 14,092?',
      hintKn: 'ಮೊದಲು 14 ಸಮ. ಈಗ ನೂರರ ಸ್ಥಾನವನ್ನು (2 ಮತ್ತು 0) ಹೋಲಿಸಿ.',
      hintEn: 'Both start with 14. Compare the hundreds digit: 2 vs 0.',
      answerKn: '14,209 ದೊಡ್ಡದು (200 > 0).',
      answerEn: '14,209 is greater (2 hundreds > 0 hundreds).',
    ),
    ChapterPracticeQuestion(
      promptKn: '688 ಕಿ.ಮೀ. ದೂರವನ್ನು ಹತ್ತಿರದ ನೂರಕ್ಕೆ ಅಂದಾಜು ಮಾಡಿ.',
      promptEn: 'Round a distance of 688 km to the nearest hundred.',
      hintKn: '688 ಸಂಖ್ಯೆಯು 600 ಮತ್ತು 700 ರ ನಡುವೆ ಯಾವುದಕ್ಕೆ ಹೆಚ್ಚು ಹತ್ತಿರವಿದೆ?',
      hintEn: 'Check whether 688 is closer to 600 or 700.',
      answerKn: '700 ಕಿ.ಮೀ. (688 → 700)',
      answerEn: '700 km (since 88 is more than 50, round up to 700).',
    ),
  ],
  quizQuestions: [
    // --- Easy ---
    CurriculumQuestion(
      id: 'c5m1_q1',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn: '25,481 ರಲ್ಲಿ 5 ರ ಸ್ಥಾನಬೆಲೆ ಎಷ್ಟು?',
      promptEn: 'What is the place value of 5 in 25,481?',
      bigDisplay: '25,481',
      options: ['50', '500', '5,000', '50,000'],
      answerIndex: 2,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '5 ಸಾವಿರದ ಸ್ಥಾನದಲ್ಲಿದೆ, ಆದ್ದರಿಂದ ಅದರ ಸ್ಥಾನಬೆಲೆ 5,000.',
      explanationEn: '5 is in the thousands place, so its value is 5,000.',
    ),
    CurriculumQuestion(
      id: 'c5m1_q2',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn: '9,000 + 400 + 70 + 6 ಯಾವ ಸಂಖ್ಯೆಗೆ ಸಮ?',
      promptEn: 'Which number equals 9,000 + 400 + 70 + 6?',
      bigDisplay: '9,000 + 400 + 70 + 6',
      options: ['9,467', '9,476', '9,746', '9,046'],
      answerIndex: 1,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '9 ಸಾವಿರ, 4 ನೂರು, 7 ಹತ್ತು ಮತ್ತು 6 ಬಿಡಿ ಸೇರಿದರೆ 9,476.',
      explanationEn:
          'Combining 9 thousands, 4 hundreds, 7 tens, and 6 ones gives 9,476.',
    ),
    CurriculumQuestion(
      id: 'c5m1_q4',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn: '5-ಅಂಕಿಯ ಅತ್ಯಂತ ಚಿಕ್ಕ ಸಂಖ್ಯೆ ಯಾವುದು?',
      promptEn: 'What is the smallest 5-digit number?',
      bigDisplay: '🔢',
      options: ['1,000', '9,999', '10,000', '11,111'],
      answerIndex: 2,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.easy,
      type: QuestionType.conceptual,
      explanationKn: '9,999 + 1 = 10,000. ಇದು 5 ಅಂಕಿಗಳ ಮೊದಲ ಸಂಖ್ಯೆ.',
      explanationEn:
          '9,999 + 1 = 10,000, which is the first (smallest) 5-digit number.',
    ),
    // --- Medium ---
    CurriculumQuestion(
      id: 'c5m1_q3',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn: 'ಈ ಕೆಳಗಿನವುಗಳಲ್ಲಿ ಅತ್ಯಂತ ದೊಡ್ಡ ಸಂಖ್ಯೆ ಯಾವುದು?',
      promptEn: 'Which of these numbers is the greatest?',
      bigDisplay: '⚖️',
      options: ['8,999', '10,120', '10,210', '9,990'],
      answerIndex: 2,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.conceptual,
      explanationKn:
          '5-ಅಂಕಿಯ ಸಂಖ್ಯೆಗಳಲ್ಲಿ 10,210 ರ ನೂರರ ಸ್ಥಾನ 2 ಆಗಿರುವುದರಿಂದ ಅದೇ ದೊಡ್ಡದು.',
      explanationEn:
          'Among the 5-digit numbers, 10,210 has 2 hundreds compared to 1 hundred in 10,120.',
    ),
    CurriculumQuestion(
      id: 'c5m1_q5',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn:
          'ಒಂದು ಬಸ್ 405 ಕಿ.ಮೀ. ಮತ್ತು ಇನ್ನೊಂದು 298 ಕಿ.ಮೀ. ಚಲಿಸಿದರೆ, ಒಟ್ಟು ದೂರ ಸುಮಾರು ಎಷ್ಟು?',
      promptEn:
          'A bus travels 405 km and another travels 298 km. About how far is that in total?',
      bigDisplay: '405 + 298 ≈ ?',
      options: ['500 km', '600 km', '700 km', '800 km'],
      optionsKn: ['500 ಕಿ.ಮೀ.', '600 ಕಿ.ಮೀ.', '700 ಕಿ.ಮೀ.', '800 ಕಿ.ಮೀ.'],
      optionsEn: ['500 km', '600 km', '700 km', '800 km'],
      answerIndex: 2,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.application,
      explanationKn: '405 ≈ 400 ಮತ್ತು 298 ≈ 300. 400 + 300 = 700 ಕಿ.ಮೀ.',
      explanationEn: 'Rounding gives 400 + 300 = 700 km.',
    ),
    CurriculumQuestion(
      id: 'c5m1_q6',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn: '64,615 ರಲ್ಲಿನ ಎರಡು 6 ಅಂಕಿಗಳ ಸ್ಥಾನಬೆಲೆಗಳ ವ್ಯತ್ಯಾಸ ಎಷ್ಟು?',
      promptEn:
          'What is the difference between the place values of the two 6s in 64,615?',
      bigDisplay: '64,615',
      options: ['54,000', '59,400', '59,600', '60,600'],
      answerIndex: 1,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.medium,
      type: QuestionType.numerical,
      explanationKn:
          'ಮೊದಲ 6 = 60,000 ಮತ್ತು ಎರಡನೇ 6 = 600. ವ್ಯತ್ಯಾಸ = 60,000 − 600 = 59,400.',
      explanationEn: '60,000 − 600 = 59,400.',
    ),
    // --- Hard ---
    CurriculumQuestion(
      id: 'c5m1_q7',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn:
          '0, 4, 7, 1, 9 ಅಂಕಿಗಳನ್ನು ಒಮ್ಮೆ ಮಾತ್ರ ಬಳಸಿ ರಚಿಸಬಹುದಾದ 5-ಅಂಕಿಯ ಅತ್ಯಂತ ಚಿಕ್ಕ ಸಂಖ್ಯೆ ಯಾವುದು?',
      promptEn:
          'Using 0, 4, 7, 1, 9 once each, what is the smallest 5-digit number you can make?',
      bigDisplay: '0 · 4 · 7 · 1 · 9',
      options: ['01,479', '10,479', '10,749', '14,079'],
      answerIndex: 1,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn:
          '5-ಅಂಕಿಯ ಸಂಖ್ಯೆಯು 0 ದಿಂದ ಶುರುವಾಗುವಂತಿಲ್ಲ. 1 ಮೊದಲಿಗೆ, ನಂತರ 0, 4, 7, 9 -> 10,479.',
      explanationEn:
          'A 5-digit number cannot start with 0. Put 1 first, then 0, 4, 7, 9 to form 10,479.',
    ),
    CurriculumQuestion(
      id: 'c5m1_q8',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn:
          'ಒಂದು ಮಾರುಕಟ್ಟೆಗೆ ಬೆಳಗ್ಗೆ 1,240 ಮತ್ತು ಸಂಜೆ 860 ಹಣ್ಣುಗಳು ಬಂದವು. 1,500 ಹಣ್ಣುಗಳು ಮಾರಾಟವಾದರೆ ಎಷ್ಟು ಉಳಿದಿವೆ?',
      promptEn:
          'A market received 1,240 fruits in the morning and 860 in the evening. After selling 1,500, how many remain?',
      bigDisplay: '(1,240 + 860) − 1,500',
      options: ['500', '600', '700', '800'],
      answerIndex: 1,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.application,
      explanationKn:
          'ಒಟ್ಟು = 1,240 + 860 = 2,100. ಉಳಿಕೆ = 2,100 − 1,500 = 600.',
      explanationEn: 'Total = 2,100; subtracting 1,500 sold leaves 600 fruits.',
    ),
    CurriculumQuestion(
      id: 'c5m1_q9',
      lessonId: 'c5_maths_bi_2627_p1_ch1',
      promptKn:
          'ಬಸ್‌ ನಿಲ್ದಾಣದ ಮೈಲುಗಲ್ಲು 12,480 ಕಿ.ಮೀ. ತೋರಿಸುತ್ತಿದೆ. ಈ ಸಂಖ್ಯೆಯನ್ನು ಹತ್ತಿರದ ಸಾವಿರಕ್ಕೆ ಅಂದಾಜು ಮಾಡಿದರೆ ಎಷ್ಟು?',
      promptEn:
          'A highway distance board shows 12,480 km. Round this to the nearest thousand.',
      bigDisplay: '12,480 ≈ ?',
      options: ['12,000 km', '12,500 km', '13,000 km', '10,000 km'],
      optionsKn: ['12,000 ಕಿ.ಮೀ.', '12,500 ಕಿ.ಮೀ.', '13,000 ಕಿ.ಮೀ.', '10,000 ಕಿ.ಮೀ.'],
      optionsEn: ['12,000 km', '12,500 km', '13,000 km', '10,000 km'],
      answerIndex: 0,
      optionFontSize: 18,
      difficulty: QuestionDifficulty.hard,
      type: QuestionType.problemSolving,
      explanationKn:
          '480 ಸಂಖ್ಯೆಯು 500 ಕ್ಕಿಂತ ಚಿಕ್ಕದು, ಆದ್ದರಿಂದ 12,480 ಹತ್ತಿರದ ಸಾವಿರಕ್ಕೆ 12,000 ಆಗುತ್ತದೆ.',
      explanationEn:
          'Since 480 is less than 500, 12,480 rounds down to 12,000 km.',
    ),
  ],
);
