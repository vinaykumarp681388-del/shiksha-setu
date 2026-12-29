import 'dart:math';

import 'package:flutter/material.dart';

import 'curriculum_catalogue.dart';
import 'curriculum_models.dart';
import 'maths_question_bank.dart';

export 'chapter_learning_data.dart';
export 'curriculum_catalogue.dart';
export 'curriculum_models.dart';
export 'maths_question_bank.dart';

/// A learning subject containing one or more lessons.
class Subject {
  final String id;
  final String nameKey;
  final String emoji;
  final Color color;
  final List<Lesson> lessons;

  const Subject({
    required this.id,
    required this.nameKey,
    required this.emoji,
    required this.color,
    required this.lessons,
  });
}

/// A lesson inside a [Subject] containing flash-card [Item]s.
class Lesson {
  final String id;
  final String subjectId;
  final String titleKn;
  final String titleEn;
  final List<Item> items;

  /// Explicitly marks lessons whose primary symbols/words teach a specific
  /// target script or language (e.g. Kannada alphabet, English alphabet, or
  /// Kannada numerals) independent of [TextbookMedium].
  final bool isTargetLanguage;

  const Lesson({
    required this.id,
    required this.subjectId,
    required this.titleKn,
    required this.titleEn,
    required this.items,
    this.isTargetLanguage = false,
  });
}

/// Medium-resolved text view of a legacy [Item] without duplicating source rows.
class LegacyItemText {
  final String? symbol;
  final String? sound;
  final String? word;
  final String? meaning;
  final bool symbolIsTarget;
  final bool wordIsTarget;

  const LegacyItemText({
    required this.symbol,
    required this.sound,
    required this.word,
    required this.meaning,
    this.symbolIsTarget = false,
    this.wordIsTarget = false,
  });
}

/// Adapts a legacy [Item] to [medium] while preserving explicit target-language
/// content and accounting for the inverted `word`/`meaning` semantics in the
/// `english` subject (`word` = English, `meaning` = Kannada).
LegacyItemText resolveLegacyItemText({
  required String subjectId,
  String? lessonId,
  required Item item,
  required TextbookMedium medium,
  String separator = '\n',
}) {
  if (subjectId == 'kannada') {
    // Target language: Kannada letter (symbol) and Kannada example word (word).
    // Supporting meaning is English helper text.
    final showEnglishAid =
        medium == TextbookMedium.en || medium == TextbookMedium.bilingual;
    return LegacyItemText(
      symbol: item.symbol,
      sound: item.sound,
      word: item.word,
      meaning: showEnglishAid ? item.meaning : null,
      symbolIsTarget: true,
      wordIsTarget: true,
    );
  }

  if (subjectId == 'english') {
    // Target language: English letter (symbol) and English word (word).
    // Note: in `english`, `meaning` stores the Kannada gloss and `sound` stores
    // the Kannada-script pronunciation aid.
    final showKannadaAid =
        medium == TextbookMedium.kn || medium == TextbookMedium.bilingual;
    return LegacyItemText(
      symbol: item.symbol,
      sound: showKannadaAid ? item.sound : null,
      word: item.word,
      meaning: showKannadaAid ? item.meaning : null,
      symbolIsTarget: true,
      wordIsTarget: true,
    );
  }

  if (subjectId == 'maths') {
    if (lessonId == 'math_numerals') {
      // Explicit target lesson: Kannada numerals (೧-೧೦).
      return LegacyItemText(
        symbol: item.symbol,
        sound: medium == TextbookMedium.en ? null : item.sound,
        word: formatStrictForMedium(
          medium,
          kn: item.word,
          en: item.meaning,
          separator: separator,
        ),
        meaning: null,
        symbolIsTarget: true,
      );
    }

    // Addition / subtraction: `symbol` is Kannada equation, `sound` is Arabic
    // equation, `word` is Kannada sentence, `meaning` is English sentence.
    return LegacyItemText(
      symbol: formatStrictForMedium(
        medium,
        kn: item.symbol,
        en: item.sound,
        separator: separator,
      ),
      sound: null,
      word: formatStrictForMedium(
        medium,
        kn: item.word,
        en: item.meaning,
        separator: separator,
      ),
      meaning: null,
    );
  }

  // EVS (and any other ordinary bilingual subject): `word` = Kannada,
  // `meaning` = English, `sound` = Latin transliteration of Kannada word.
  final resolved = formatStrictForMedium(
    medium,
    kn: item.word,
    en: item.meaning,
    separator: separator,
  );
  return LegacyItemText(
    symbol: resolved,
    sound: medium == TextbookMedium.en ? null : item.sound,
    word: resolved,
    meaning: null,
  );
}

/// A single flash-card or game item.
class Item {
  final String symbol;
  final String sound;
  final String word;
  final String meaning;
  final String emoji;

  const Item({
    required this.symbol,
    required this.sound,
    required this.word,
    required this.meaning,
    required this.emoji,
  });
}

/// A multiple-choice quiz question supporting independent textbook medium
/// rendering ([displayKn]/[displayEn], [optionsKn]/[optionsEn]).
class Question {
  final String promptKn;
  final String promptEn;
  final String bigDisplay;
  final String? bigDisplayKn;
  final String? bigDisplayEn;
  final List<String> options;
  final List<String>? optionsKn;
  final List<String>? optionsEn;
  final int answerIndex;
  final double optionFontSize;
  final String? explanationKn;
  final String? explanationEn;
  final QuestionDifficulty? difficulty;
  final QuestionType? type;

  /// When `true`, [options] intentionally remain in a fixed target language
  /// (e.g., Kannada words in a Kannada lesson, English letters in an English
  /// lesson, or Kannada-script pronunciations) regardless of textbook medium.
  final bool preserveTargetOptions;

  const Question({
    required this.promptKn,
    required this.promptEn,
    required this.bigDisplay,
    this.bigDisplayKn,
    this.bigDisplayEn,
    required this.options,
    this.optionsKn,
    this.optionsEn,
    required this.answerIndex,
    this.optionFontSize = 20,
    this.explanationKn,
    this.explanationEn,
    this.difficulty,
    this.type,
    this.preserveTargetOptions = false,
  });

  String promptForMedium(TextbookMedium medium) =>
      formatForMedium(medium, kn: promptKn, en: promptEn);

  String displayForMedium(TextbookMedium medium) => formatForMedium(
    medium,
    kn: bigDisplayKn ?? bigDisplay,
    en: bigDisplayEn ?? bigDisplay,
  );

  List<String> optionsForMedium(TextbookMedium medium) {
    if (optionsKn == null && optionsEn == null) {
      return options;
    }
    final knList = optionsKn ?? options;
    final enList = optionsEn ?? options;
    if (medium == TextbookMedium.kn) {
      return knList;
    }
    if (medium == TextbookMedium.en) {
      return enList;
    }
    return [
      for (var i = 0; i < options.length; i++)
        formatForMedium(
          TextbookMedium.bilingual,
          kn: i < knList.length ? knList[i] : options[i],
          en: i < enList.length ? enList[i] : options[i],
          separator: ' / ',
        ),
    ];
  }

  String? explanationForMedium(TextbookMedium medium) {
    final kn = explanationKn ?? '';
    final en = explanationEn ?? '';
    if (kn.isEmpty && en.isEmpty) {
      return null;
    }
    return formatForMedium(medium, kn: kn, en: en);
  }
}

/// Converts a non-negative integer into Kannada digits (೦-೯).
String toKannadaDigits(int number) {
  const digits = ['೦', '೧', '೨', '೩', '೪', '೫', '೬', '೭', '೮', '೯'];
  return number
      .toString()
      .split('')
      .map((ch) {
        final code = ch.codeUnitAt(0) - 48;
        return (code >= 0 && code <= 9) ? digits[code] : ch;
      })
      .join();
}

/// Returns the [Subject] matching [subjectId], or `null` if not found.
Subject? findSubject(String subjectId) {
  for (final subject in kSubjects) {
    if (subject.id == subjectId) {
      return subject;
    }
  }
  return null;
}

/// Flattens all [Item]s belonging to [subjectId].
List<Item> subjectItems(String subjectId) {
  final subject = findSubject(subjectId);
  if (subject == null) {
    return const [];
  }
  return [for (final lesson in subject.lessons) ...lesson.items];
}

/// All 4 offline learning subjects for Shiksha Setu.
const List<Subject> kSubjects = [
  // 1. Kannada
  Subject(
    id: 'kannada',
    nameKey: 'subj_kannada',
    emoji: '📖',
    color: Color(0xFFE65100),
    lessons: [
      Lesson(
        id: 'kn_vowels',
        subjectId: 'kannada',
        titleKn: 'ಸ್ವರಗಳು (೧೩)',
        titleEn: 'Vowels (13)',
        isTargetLanguage: true,
        items: [
          Item(
            symbol: 'ಅ',
            sound: 'a',
            word: 'ಅಮ್ಮ',
            meaning: 'Mother',
            emoji: '👩',
          ),
          Item(
            symbol: 'ಆ',
            sound: 'aa',
            word: 'ಆನೆ',
            meaning: 'Elephant',
            emoji: '🐘',
          ),
          Item(
            symbol: 'ಇ',
            sound: 'i',
            word: 'ಇಲಿ',
            meaning: 'Mouse',
            emoji: '🐭',
          ),
          Item(
            symbol: 'ಈ',
            sound: 'ee',
            word: 'ಈರುಳ್ಳಿ',
            meaning: 'Onion',
            emoji: '🧅',
          ),
          Item(
            symbol: 'ಉ',
            sound: 'u',
            word: 'ಉಂಗುರ',
            meaning: 'Ring',
            emoji: '💍',
          ),
          Item(
            symbol: 'ಊ',
            sound: 'oo',
            word: 'ಊಟ',
            meaning: 'Meal',
            emoji: '🍛',
          ),
          Item(
            symbol: 'ಋ',
            sound: 'ru',
            word: 'ಋಷಿ',
            meaning: 'Sage',
            emoji: '🧘',
          ),
          Item(
            symbol: 'ಎ',
            sound: 'e',
            word: 'ಎಲೆ',
            meaning: 'Leaf',
            emoji: '🍃',
          ),
          Item(
            symbol: 'ಏ',
            sound: 'ē (ae)',
            word: 'ಏಣಿ',
            meaning: 'Ladder',
            emoji: '🪜',
          ),
          Item(
            symbol: 'ಐ',
            sound: 'ai',
            word: 'ಐದು',
            meaning: 'Five',
            emoji: '🖐️',
          ),
          Item(
            symbol: 'ಒ',
            sound: 'o',
            word: 'ಒಂಟೆ',
            meaning: 'Camel',
            emoji: '🐪',
          ),
          Item(
            symbol: 'ಓ',
            sound: 'ō (oh)',
            word: 'ಓದು',
            meaning: 'Read',
            emoji: '📚',
          ),
          Item(
            symbol: 'ಔ',
            sound: 'au',
            word: 'ಔಷಧ',
            meaning: 'Medicine',
            emoji: '💊',
          ),
        ],
      ),
      Lesson(
        id: 'kn_consonants',
        subjectId: 'kannada',
        titleKn: 'ವ್ಯಂಜನಗಳು (೨೦)',
        titleEn: 'Consonants (20)',
        isTargetLanguage: true,
        items: [
          Item(
            symbol: 'ಕ',
            sound: 'ka',
            word: 'ಕಮಲ',
            meaning: 'Lotus',
            emoji: '🌺',
          ),
          Item(
            symbol: 'ಖ',
            sound: 'kha',
            word: 'ಖಡ್ಗ',
            meaning: 'Sword',
            emoji: '⚔️',
          ),
          Item(
            symbol: 'ಗ',
            sound: 'ga',
            word: 'ಗಡಿಯಾರ',
            meaning: 'Clock',
            emoji: '⏰',
          ),
          Item(
            symbol: 'ಘ',
            sound: 'gha',
            word: 'ಘಂಟೆ',
            meaning: 'Bell',
            emoji: '🔔',
          ),
          Item(
            symbol: 'ಚ',
            sound: 'cha',
            word: 'ಚಂದ್ರ',
            meaning: 'Moon',
            emoji: '🌙',
          ),
          Item(
            symbol: 'ಛ',
            sound: 'chha',
            word: 'ಛತ್ರಿ',
            meaning: 'Umbrella',
            emoji: '☂️',
          ),
          Item(
            symbol: 'ಜ',
            sound: 'ja',
            word: 'ಜೇನು',
            meaning: 'Honey',
            emoji: '🍯',
          ),
          Item(
            symbol: 'ಟ',
            sound: 'ta',
            word: 'ಟೊಮೇಟೊ',
            meaning: 'Tomato',
            emoji: '🍅',
          ),
          Item(
            symbol: 'ಡ',
            sound: 'da',
            word: 'ಡಮರು',
            meaning: 'Drum',
            emoji: '🥁',
          ),
          Item(
            symbol: 'ತ',
            sound: 'tha',
            word: 'ತಟ್ಟೆ',
            meaning: 'Plate',
            emoji: '🍽️',
          ),
          Item(
            symbol: 'ದ',
            sound: 'dha',
            word: 'ದೀಪ',
            meaning: 'Lamp',
            emoji: '🪔',
          ),
          Item(
            symbol: 'ನ',
            sound: 'na',
            word: 'ನವಿಲು',
            meaning: 'Peacock',
            emoji: '🦚',
          ),
          Item(
            symbol: 'ಪ',
            sound: 'pa',
            word: 'ಪತಂಗ',
            meaning: 'Kite',
            emoji: '🪁',
          ),
          Item(
            symbol: 'ಫ',
            sound: 'pha',
            word: 'ಫಲ',
            meaning: 'Fruit',
            emoji: '🍎',
          ),
          Item(
            symbol: 'ಬ',
            sound: 'ba',
            word: 'ಬಸ್ಸು',
            meaning: 'Bus',
            emoji: '🚌',
          ),
          Item(
            symbol: 'ಭ',
            sound: 'bha',
            word: 'ಭೂಮಿ',
            meaning: 'Earth',
            emoji: '🌍',
          ),
          Item(
            symbol: 'ಮ',
            sound: 'ma',
            word: 'ಮನೆ',
            meaning: 'House',
            emoji: '🏠',
          ),
          Item(
            symbol: 'ರ',
            sound: 'ra',
            word: 'ರೈಲು',
            meaning: 'Train',
            emoji: '🚂',
          ),
          Item(
            symbol: 'ಲ',
            sound: 'la',
            word: 'ಲೋಟ',
            meaning: 'Cup',
            emoji: '🥤',
          ),
          Item(
            symbol: 'ಹ',
            sound: 'ha',
            word: 'ಹೂವು',
            meaning: 'Flower',
            emoji: '🌸',
          ),
        ],
      ),
    ],
  ),

  // 2. Maths
  Subject(
    id: 'maths',
    nameKey: 'subj_maths',
    emoji: '🔢',
    color: Color(0xFF1565C0),
    lessons: [
      Lesson(
        id: 'math_numerals',
        subjectId: 'maths',
        titleKn: 'ಕನ್ನಡ ಸಂಖ್ಯೆಗಳು (೧-೧೦)',
        titleEn: 'Kannada Numerals (1-10)',
        isTargetLanguage: true,
        items: [
          Item(
            symbol: '೧',
            sound: 'ಒಂದು',
            word: 'ಒಂದು (1)',
            meaning: 'One (1)',
            emoji: '🍎',
          ),
          Item(
            symbol: '೨',
            sound: 'ಎರಡು',
            word: 'ಎರಡು (2)',
            meaning: 'Two (2)',
            emoji: '🍎🍎',
          ),
          Item(
            symbol: '೩',
            sound: 'ಮೂರು',
            word: 'ಮೂರು (3)',
            meaning: 'Three (3)',
            emoji: '🍎🍎🍎',
          ),
          Item(
            symbol: '೪',
            sound: 'ನಾಲ್ಕು',
            word: 'ನಾಲ್ಕು (4)',
            meaning: 'Four (4)',
            emoji: '⭐⭐⭐⭐',
          ),
          Item(
            symbol: '೫',
            sound: 'ಐದು',
            word: 'ಐದು (5)',
            meaning: 'Five (5)',
            emoji: '⭐⭐⭐⭐⭐',
          ),
          Item(
            symbol: '೬',
            sound: 'ಆರು',
            word: 'ಆರು (6)',
            meaning: 'Six (6)',
            emoji: '🍊🍊🍊🍊🍊🍊',
          ),
          Item(
            symbol: '೭',
            sound: 'ಏಳು',
            word: 'ಏಳು (7)',
            meaning: 'Seven (7)',
            emoji: '🍊🍊🍊🍊🍊🍊🍊',
          ),
          Item(
            symbol: '೮',
            sound: 'ಎಂಟು',
            word: 'ಎಂಟು (8)',
            meaning: 'Eight (8)',
            emoji: '⚽⚽⚽⚽⚽⚽⚽⚽',
          ),
          Item(
            symbol: '೯',
            sound: 'ಒಂಬತ್ತು',
            word: 'ಒಂಬತ್ತು (9)',
            meaning: 'Nine (9)',
            emoji: '🎈🎈🎈🎈🎈🎈🎈🎈🎈',
          ),
          Item(
            symbol: '೧೦',
            sound: 'ಹತ್ತು',
            word: 'ಹತ್ತು (10)',
            meaning: 'Ten (10)',
            emoji: '🌸🌸🌸🌸🌸🌸🌸🌸🌸🌸',
          ),
        ],
      ),
      Lesson(
        id: 'math_addition',
        subjectId: 'maths',
        titleKn: 'ಸರಳ ಸಂಕಲನ',
        titleEn: 'Simple Addition',
        items: [
          Item(
            symbol: '೧ + ೧ = ೨',
            sound: '1 + 1 = 2',
            word: 'ಒಂದು + ಒಂದು = ಎರಡು',
            meaning: 'One plus one is two',
            emoji: '🍎 + 🍎 = 🍎🍎',
          ),
          Item(
            symbol: '೨ + ೧ = ೩',
            sound: '2 + 1 = 3',
            word: 'ಎರಡು + ಒಂದು = ಮೂರು',
            meaning: 'Two plus one is three',
            emoji: '🍌🍌 + 🍌 = 🍌🍌🍌',
          ),
          Item(
            symbol: '೨ + ೨ = ೪',
            sound: '2 + 2 = 4',
            word: 'ಎರಡು + ಎರಡು = ನಾಲ್ಕು',
            meaning: 'Two plus two is four',
            emoji: '⭐⭐ + ⭐⭐ = ⭐⭐⭐⭐',
          ),
          Item(
            symbol: '೩ + ೨ = ೫',
            sound: '3 + 2 = 5',
            word: 'ಮೂರು + ಎರಡು = ಐದು',
            meaning: 'Three plus two is five',
            emoji: '🍊🍊🍊 + 🍊🍊 = 🍊🍊🍊🍊🍊',
          ),
          Item(
            symbol: '೩ + ೩ = ೬',
            sound: '3 + 3 = 6',
            word: 'ಮೂರು + ಮೂರು = ಆರು',
            meaning: 'Three plus three is six',
            emoji: '🎈🎈🎈 + 🎈🎈🎈 = 🎈🎈🎈🎈🎈🎈',
          ),
          Item(
            symbol: '೪ + ೩ = ೭',
            sound: '4 + 3 = 7',
            word: 'ನಾಲ್ಕು + ಮೂರು = ಏಳು',
            meaning: 'Four plus three is seven',
            emoji: '🌸🌸🌸🌸 + 🌸🌸🌸 = 🌸🌸🌸🌸🌸🌸🌸',
          ),
          Item(
            symbol: '೫ + ೩ = ೮',
            sound: '5 + 3 = 8',
            word: 'ಐದು + ಮೂರು = ಎಂಟು',
            meaning: 'Five plus three is eight',
            emoji: '⚽⚽⚽⚽⚽ + ⚽⚽⚽ = ⚽⚽⚽⚽⚽⚽⚽⚽',
          ),
          Item(
            symbol: '೬ + ೪ = ೧೦',
            sound: '6 + 4 = 10',
            word: 'ಆರು + ನಾಲ್ಕು = ಹತ್ತು',
            meaning: 'Six plus four is ten',
            emoji: '🍇🍇🍇🍇🍇🍇 + 🍇🍇🍇🍇 = 🍇🍇🍇🍇🍇🍇🍇🍇🍇🍇',
          ),
        ],
      ),
      Lesson(
        id: 'math_subtraction',
        subjectId: 'maths',
        titleKn: 'ಸರಳ ವ್ಯವಕಲನ',
        titleEn: 'Simple Subtraction',
        items: [
          Item(
            symbol: '೨ - ೧ = ೧',
            sound: '2 - 1 = 1',
            word: 'ಎರಡು - ಒಂದು = ಒಂದು',
            meaning: 'Two minus one is one',
            emoji: '🍎🍎 - 🍎 = 🍎',
          ),
          Item(
            symbol: '೩ - ೧ = ೨',
            sound: '3 - 1 = 2',
            word: 'ಮೂರು - ಒಂದು = ಎರಡು',
            meaning: 'Three minus one is two',
            emoji: '🍌🍌🍌 - 🍌 = 🍌🍌',
          ),
          Item(
            symbol: '೪ - ೨ = ೨',
            sound: '4 - 2 = 2',
            word: 'ನಾಲ್ಕು - ಎರಡು = ಎರಡು',
            meaning: 'Four minus two is two',
            emoji: '⭐⭐⭐⭐ - ⭐⭐ = ⭐⭐',
          ),
          Item(
            symbol: '೫ - ೨ = ೩',
            sound: '5 - 2 = 3',
            word: 'ಐದು - ಎರಡು = ಮೂರು',
            meaning: 'Five minus two is three',
            emoji: '🍊🍊🍊🍊🍊 - 🍊🍊 = 🍊🍊🍊',
          ),
          Item(
            symbol: '೬ - ೩ = ೩',
            sound: '6 - 3 = 3',
            word: 'ಆರು - ಮೂರು = ಮೂರು',
            meaning: 'Six minus three is three',
            emoji: '🎈🎈🎈🎈🎈🎈 - 🎈🎈🎈 = 🎈🎈🎈',
          ),
          Item(
            symbol: '೭ - ೨ = ೫',
            sound: '7 - 2 = 5',
            word: 'ಏಳು - ಎರಡು = ಐದು',
            meaning: 'Seven minus two is five',
            emoji: '🌸🌸🌸🌸🌸🌸🌸 - 🌸🌸 = 🌸🌸🌸🌸🌸',
          ),
          Item(
            symbol: '೮ - ೪ = ೪',
            sound: '8 - 4 = 4',
            word: 'ಎಂಟು - ನಾಲ್ಕು = ನಾಲ್ಕು',
            meaning: 'Eight minus four is four',
            emoji: '⚽⚽⚽⚽⚽⚽⚽⚽ - ⚽⚽⚽⚽ = ⚽⚽⚽⚽',
          ),
          Item(
            symbol: '೧೦ - ೩ = ೭',
            sound: '10 - 3 = 7',
            word: 'ಹತ್ತು - ಮೂರು = ಏಳು',
            meaning: 'Ten minus three is seven',
            emoji: '🍎🍎🍎🍎🍎🍎🍎🍎🍎🍎 - 🍎🍎🍎 = 🍎🍎🍎🍎🍎🍎🍎',
          ),
        ],
      ),
    ],
  ),

  // 3. English
  Subject(
    id: 'english',
    nameKey: 'subj_english',
    emoji: '🔤',
    color: Color(0xFF6A1B9A),
    lessons: [
      Lesson(
        id: 'en_alphabet',
        subjectId: 'english',
        titleKn: 'ಇಂಗ್ಲಿಷ್ ಅಕ್ಷರಗಳು (A-Z)',
        titleEn: 'Alphabet (A-Z)',
        isTargetLanguage: true,
        items: [
          Item(
            symbol: 'A',
            sound: 'ಎ',
            word: 'Apple',
            meaning: 'ಸೇಬು',
            emoji: '🍎',
          ),
          Item(
            symbol: 'B',
            sound: 'ಬಿ',
            word: 'Ball',
            meaning: 'ಚೆಂಡು',
            emoji: '⚽',
          ),
          Item(
            symbol: 'C',
            sound: 'ಸಿ',
            word: 'Cat',
            meaning: 'ಬೆಕ್ಕು',
            emoji: '🐱',
          ),
          Item(
            symbol: 'D',
            sound: 'ಡಿ',
            word: 'Dog',
            meaning: 'ನಾಯಿ',
            emoji: '🐶',
          ),
          Item(
            symbol: 'E',
            sound: 'ಇ',
            word: 'Elephant',
            meaning: 'ಆನೆ',
            emoji: '🐘',
          ),
          Item(
            symbol: 'F',
            sound: 'ಎಫ್',
            word: 'Fish',
            meaning: 'ಮೀನು',
            emoji: '🐟',
          ),
          Item(
            symbol: 'G',
            sound: 'ಜಿ',
            word: 'Grapes',
            meaning: 'ದ್ರಾಕ್ಷಿ',
            emoji: '🍇',
          ),
          Item(
            symbol: 'H',
            sound: 'ಎಚ್',
            word: 'House',
            meaning: 'ಮನೆ',
            emoji: '🏠',
          ),
          Item(
            symbol: 'I',
            sound: 'ಐ',
            word: 'Ice Cream',
            meaning: 'ಐಸ್ ಕ್ರೀಮ್',
            emoji: '🍦',
          ),
          Item(
            symbol: 'J',
            sound: 'ಜೆ',
            word: 'Juice',
            meaning: 'ರಸ',
            emoji: '🧃',
          ),
          Item(
            symbol: 'K',
            sound: 'ಕೆ',
            word: 'Kite',
            meaning: 'ಗಾಳಿಪಟ',
            emoji: '🪁',
          ),
          Item(
            symbol: 'L',
            sound: 'ಎಲ್',
            word: 'Lion',
            meaning: 'ಸಿಂಹ',
            emoji: '🦁',
          ),
          Item(
            symbol: 'M',
            sound: 'ಎಮ್',
            word: 'Mango',
            meaning: 'ಮಾವು',
            emoji: '🥭',
          ),
          Item(
            symbol: 'N',
            sound: 'ಎನ್',
            word: 'Nose',
            meaning: 'ಮೂಗು',
            emoji: '👃',
          ),
          Item(
            symbol: 'O',
            sound: 'ಒ',
            word: 'Orange',
            meaning: 'ಕಿತ್ತಳೆ',
            emoji: '🍊',
          ),
          Item(
            symbol: 'P',
            sound: 'ಪಿ',
            word: 'Parrot',
            meaning: 'ಗಿಳಿ',
            emoji: '🦜',
          ),
          Item(
            symbol: 'Q',
            sound: 'ಕ್ಯೂ',
            word: 'Queen',
            meaning: 'ರಾಣಿ',
            emoji: '👑',
          ),
          Item(
            symbol: 'R',
            sound: 'ಆರ್',
            word: 'Rabbit',
            meaning: 'ಮೊಲ',
            emoji: '🐰',
          ),
          Item(
            symbol: 'S',
            sound: 'ಎಸ್',
            word: 'Sun',
            meaning: 'ಸೂರ್ಯ',
            emoji: '☀️',
          ),
          Item(
            symbol: 'T',
            sound: 'ಟಿ',
            word: 'Tree',
            meaning: 'ಮರ',
            emoji: '🌳',
          ),
          Item(
            symbol: 'U',
            sound: 'ಯು',
            word: 'Umbrella',
            meaning: 'ಛತ್ರಿ',
            emoji: '☂️',
          ),
          Item(
            symbol: 'V',
            sound: 'ವಿ',
            word: 'Van',
            meaning: 'ವ್ಯಾನ್',
            emoji: '🚐',
          ),
          Item(
            symbol: 'W',
            sound: 'ಡಬ್ಲ್ಯೂ',
            word: 'Watch',
            meaning: 'ಗಡಿಯಾರ',
            emoji: '⌚',
          ),
          Item(
            symbol: 'X',
            sound: 'ಎಕ್ಸ್',
            word: 'Xylophone',
            meaning: 'ಸಂಗೀತ ವಾದ್ಯ',
            emoji: '🎵',
          ),
          Item(
            symbol: 'Y',
            sound: 'ವೈ',
            word: 'Yellow',
            meaning: 'ಹಳದಿ',
            emoji: '💛',
          ),
          Item(
            symbol: 'Z',
            sound: 'ಝೆಡ್',
            word: 'Zebra',
            meaning: 'ಜೀಬ್ರಾ',
            emoji: '🦓',
          ),
        ],
      ),
    ],
  ),

  // 4. EVS (Environment)
  Subject(
    id: 'evs',
    nameKey: 'subj_evs',
    emoji: '🌿',
    color: Color(0xFF2E7D32),
    lessons: [
      Lesson(
        id: 'evs_animals',
        subjectId: 'evs',
        titleKn: 'ಪ್ರಾಣಿಗಳು',
        titleEn: 'Animals',
        items: [
          Item(
            symbol: 'ಹಸು',
            sound: 'hasu',
            word: 'ಹಸು',
            meaning: 'Cow',
            emoji: '🐄',
          ),
          Item(
            symbol: 'ನಾಯಿ',
            sound: 'naayi',
            word: 'ನಾಯಿ',
            meaning: 'Dog',
            emoji: '🐶',
          ),
          Item(
            symbol: 'ಬೆಕ್ಕು',
            sound: 'bekku',
            word: 'ಬೆಕ್ಕು',
            meaning: 'Cat',
            emoji: '🐱',
          ),
          Item(
            symbol: 'ಆನೆ',
            sound: 'aane',
            word: 'ಆನೆ',
            meaning: 'Elephant',
            emoji: '🐘',
          ),
          Item(
            symbol: 'ಸಿಂಹ',
            sound: 'simha',
            word: 'ಸಿಂಹ',
            meaning: 'Lion',
            emoji: '🦁',
          ),
          Item(
            symbol: 'ಮಂಗ',
            sound: 'manga',
            word: 'ಮಂಗ',
            meaning: 'Monkey',
            emoji: '🐒',
          ),
          Item(
            symbol: 'ಮೊಲ',
            sound: 'mola',
            word: 'ಮೊಲ',
            meaning: 'Rabbit',
            emoji: '🐰',
          ),
          Item(
            symbol: 'ಕೋಳಿ',
            sound: 'koli',
            word: 'ಕೋಳಿ',
            meaning: 'Hen',
            emoji: '🐔',
          ),
          Item(
            symbol: 'ಮೀನು',
            sound: 'meenu',
            word: 'ಮೀನು',
            meaning: 'Fish',
            emoji: '🐟',
          ),
        ],
      ),
      Lesson(
        id: 'evs_nature',
        subjectId: 'evs',
        titleKn: 'ಪ್ರಕೃತಿ',
        titleEn: 'Nature',
        items: [
          Item(
            symbol: 'ಸೂರ್ಯ',
            sound: 'soorya',
            word: 'ಸೂರ್ಯ',
            meaning: 'Sun',
            emoji: '☀️',
          ),
          Item(
            symbol: 'ಚಂದ್ರ',
            sound: 'chandra',
            word: 'ಚಂದ್ರ',
            meaning: 'Moon',
            emoji: '🌙',
          ),
          Item(
            symbol: 'ನಕ್ಷತ್ರ',
            sound: 'nakshatra',
            word: 'ನಕ್ಷತ್ರ',
            meaning: 'Star',
            emoji: '⭐',
          ),
          Item(
            symbol: 'ಮಳೆ',
            sound: 'male',
            word: 'ಮಳೆ',
            meaning: 'Rain',
            emoji: '🌧️',
          ),
          Item(
            symbol: 'ಮರ',
            sound: 'mara',
            word: 'ಮರ',
            meaning: 'Tree',
            emoji: '🌳',
          ),
          Item(
            symbol: 'ಬೆಟ್ಟ',
            sound: 'betta',
            word: 'ಬೆಟ್ಟ',
            meaning: 'Mountain',
            emoji: '⛰️',
          ),
          Item(
            symbol: 'ನದಿ',
            sound: 'nadi',
            word: 'ನದಿ',
            meaning: 'River',
            emoji: '🏞️',
          ),
          Item(
            symbol: 'ಮೋಡ',
            sound: 'moda',
            word: 'ಮೋಡ',
            meaning: 'Cloud',
            emoji: '☁️',
          ),
          Item(
            symbol: 'ಕಾಮನಬಿಲ್ಲು',
            sound: 'kaamanabillu',
            word: 'ಕಾಮನಬಿಲ್ಲು',
            meaning: 'Rainbow',
            emoji: '🌈',
          ),
        ],
      ),
      Lesson(
        id: 'evs_food',
        subjectId: 'evs',
        titleKn: 'ಆಹಾರ',
        titleEn: 'Food',
        items: [
          Item(
            symbol: 'ಅನ್ನ',
            sound: 'anna',
            word: 'ಅನ್ನ',
            meaning: 'Rice',
            emoji: '🍚',
          ),
          Item(
            symbol: 'ಹಾಲು',
            sound: 'haalu',
            word: 'ಹಾಲು',
            meaning: 'Milk',
            emoji: '🥛',
          ),
          Item(
            symbol: 'ಬಾಳೆಹಣ್ಣು',
            sound: 'baalehannu',
            word: 'ಬಾಳೆಹಣ್ಣು',
            meaning: 'Banana',
            emoji: '🍌',
          ),
          Item(
            symbol: 'ಮಾವಿನಹಣ್ಣು',
            sound: 'maavinahannu',
            word: 'ಮಾವಿನಹಣ್ಣು',
            meaning: 'Mango',
            emoji: '🥭',
          ),
          Item(
            symbol: 'ಸೇಬು',
            sound: 'sebu',
            word: 'ಸೇಬು',
            meaning: 'Apple',
            emoji: '🍎',
          ),
          Item(
            symbol: 'ರೊಟ್ಟಿ',
            sound: 'rotti',
            word: 'ರೊಟ್ಟಿ',
            meaning: 'Roti',
            emoji: '🫓',
          ),
          Item(
            symbol: 'ಕ್ಯಾರೆಟ್',
            sound: 'carrot',
            word: 'ಕ್ಯಾರೆಟ್',
            meaning: 'Carrot',
            emoji: '🥕',
          ),
          Item(
            symbol: 'ಟೊಮೇಟೊ',
            sound: 'tomato',
            word: 'ಟೊಮೇಟೊ',
            meaning: 'Tomato',
            emoji: '🍅',
          ),
          Item(
            symbol: 'ಮೊಟ್ಟೆ',
            sound: 'motte',
            word: 'ಮೊಟ್ಟೆ',
            meaning: 'Egg',
            emoji: '🥚',
          ),
        ],
      ),
    ],
  ),
];

/// Freshly generates [count] randomized 4-option questions for [subjectId].
///
/// For `maths`, delegates to the class-, topic-, and difficulty-aware
/// [pickMathsQuestions] question bank instead of basic 1–10 emoji arithmetic.
List<Question> generateQuiz(
  String subjectId, {
  int count = 8,
  int? studentClass,
  TextbookMedium? medium,
  QuestionDifficulty? difficulty,
  String? chapterId,
}) {
  final random = Random();
  if (subjectId == 'maths') {
    final effectiveClass = studentClass ?? 4;
    final effectiveMedium = medium ?? TextbookMedium.en;
    final picked = pickMathsQuestions(
      studentClass: effectiveClass,
      difficulty: difficulty,
      count: count,
      chapterId: chapterId,
      random: random,
    );
    return [
      for (final q in picked)
        Question(
          promptKn: q.promptKn,
          promptEn: q.promptEn,
          bigDisplay: q.displayForMedium(effectiveMedium),
          bigDisplayKn: q.displayKn,
          bigDisplayEn: q.displayEn,
          options: q.optionsForMedium(effectiveMedium),
          optionsKn: q.optionsKn,
          optionsEn: q.optionsEn,
          answerIndex: q.answerIndex,
          optionFontSize: q.optionFontSize,
          explanationKn: q.explanationKn,
          explanationEn: q.explanationEn,
          difficulty: q.difficulty,
          type: q.type,
        ),
    ];
  }

  final allItems = subjectItems(subjectId);
  if (allItems.isEmpty) {
    return const [];
  }

  final pool = List<Item>.from(allItems)..shuffle(random);
  final selected = pool.take(min(count, pool.length)).toList();

  final styles = <int>[
    for (var i = 0; i < selected.length; i++) i % 3,
  ]..shuffle(random);

  final questions = <Question>[];
  for (var i = 0; i < selected.length; i++) {
    final target = selected[i];
    final style = styles[i];

    if (subjectId == 'kannada') {
      Question? q;
      if (style == 0) {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: 'ಈ ಪದದ ಮೊದಲ ಅಕ್ಷರ ಯಾವುದು?',
          promptEn: 'Which letter starts this word?',
          bigDisplay: '${target.emoji}\n${target.word}',
          valueOf: (item) => item.symbol,
          optionFontSize: 28,
          preserveTargetOptions: true,
        );
      } else if (style == 1) {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: 'ಈ ಚಿತ್ರಕ್ಕೆ ಸರಿಯಾದ ಕನ್ನಡ ಪದ ಆರಿಸಿ',
          promptEn: 'Pick the Kannada word for this picture',
          bigDisplay: target.emoji,
          valueOf: (item) => item.word,
          optionFontSize: 20,
          preserveTargetOptions: true,
        );
      } else {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: '"${target.symbol}" ಅಕ್ಷರದಿಂದ ಶುರುವಾಗುವ ಪದ ಯಾವುದು?',
          promptEn: 'Which word starts with "${target.symbol}"?',
          bigDisplay: target.symbol,
          valueOf: (item) => item.word,
          optionFontSize: 20,
          preserveTargetOptions: true,
        );
      }
      if (q != null) {
        questions.add(q);
      }
    } else if (subjectId == 'english') {
      Question? q;
      if (style == 0) {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: 'ಈ ಪದದ ಮೊದಲ ಇಂಗ್ಲಿಷ್ ಅಕ್ಷರ ಯಾವುದು?',
          promptEn: 'Which letter starts this word?',
          bigDisplay: '${target.emoji}\n${target.word}',
          valueOf: (item) => item.symbol,
          optionFontSize: 26,
          preserveTargetOptions: true,
        );
      } else if (style == 1) {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: 'ಈ ಚಿತ್ರದ ಇಂಗ್ಲಿಷ್ ಹೆಸರು ಯಾವುದು?',
          promptEn: 'Which English word matches this picture?',
          bigDisplay: target.emoji,
          valueOf: (item) => item.word,
          optionFontSize: 18,
          preserveTargetOptions: true,
        );
      } else {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: 'ಈ ಅಕ್ಷರದ ಕನ್ನಡ ಉಚ್ಚಾರಣೆ ಯಾವುದು?',
          promptEn: 'How is this letter pronounced in Kannada?',
          bigDisplay: target.symbol,
          valueOf: (item) => item.sound,
          optionFontSize: 22,
          preserveTargetOptions: true,
        );
      }
      if (q != null) {
        questions.add(q);
      }
    } else {
      // EVS
      Question? q;
      if (style == 0) {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: 'ಈ ಚಿತ್ರದ ಹೆಸರು ಏನು?',
          promptEn: 'What is this picture called?',
          bigDisplay: target.emoji,
          valueOf: (item) => item.meaning,
          valueOfKn: (item) => item.word,
          valueOfEn: (item) => item.meaning,
          optionFontSize: 18,
          dedupMedium: medium,
        );
      } else if (style == 1) {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: '"${target.word}" ಚಿತ್ರವನ್ನು ಆರಿಸಿ',
          promptEn: 'Pick the picture for "${target.meaning}"',
          bigDisplay: target.meaning,
          bigDisplayKn: target.word,
          bigDisplayEn: target.meaning,
          valueOf: (item) => item.emoji,
          optionFontSize: 30,
          dedupMedium: medium,
        );
      } else {
        q = _buildItemQuestion(
          random: random,
          pool: allItems,
          target: target,
          promptKn: 'ಈ ಚಿತ್ರದ ಇಂಗ್ಲಿಷ್ ಹೆಸರು ಯಾವುದು?',
          promptEn: 'What is this called in English?',
          bigDisplay: target.emoji,
          valueOf: (item) => item.meaning,
          optionFontSize: 18,
          preserveTargetOptions: true,
        );
      }
      if (q != null) {
        questions.add(q);
      }
    }
  }

  return questions;
}

/// Builds a 4-option question, deduplicating options using the *final rendered*
/// display string for [dedupMedium]. Returns `null` if fewer than 4 distinct
/// valid options are available.
Question? _buildItemQuestion({
  required Random random,
  required List<Item> pool,
  required Item target,
  required String promptKn,
  required String promptEn,
  required String bigDisplay,
  String? bigDisplayKn,
  String? bigDisplayEn,
  required String Function(Item item) valueOf,
  String Function(Item item)? valueOfKn,
  String Function(Item item)? valueOfEn,
  required double optionFontSize,
  bool preserveTargetOptions = false,
  TextbookMedium? dedupMedium,
}) {
  final effectiveMedium = dedupMedium ?? TextbookMedium.en;

  String? renderedFor(Item item) {
    if (!preserveTargetOptions && valueOfKn != null && valueOfEn != null) {
      return formatStrictForMedium(
        effectiveMedium,
        kn: valueOfKn(item),
        en: valueOfEn(item),
        separator: ' / ',
      );
    }
    final raw = valueOf(item).trim();
    return raw.isEmpty ? null : raw;
  }

  final targetRendered = renderedFor(target);
  if (targetRendered == null) {
    return null;
  }

  final chosenItems = <Item>[target];
  final seenRendered = <String>{targetRendered};
  final candidates = List<Item>.from(pool)..shuffle(random);

  for (final candidate in candidates) {
    if (chosenItems.length >= 4) {
      break;
    }
    final rendered = renderedFor(candidate);
    if (rendered != null && seenRendered.add(rendered)) {
      chosenItems.add(candidate);
    }
  }

  if (chosenItems.length < 4) {
    return null;
  }

  chosenItems.shuffle(random);
  final options = [for (final item in chosenItems) valueOf(item)];
  final optionsKn = valueOfKn == null
      ? null
      : [for (final item in chosenItems) valueOfKn(item)];
  final optionsEn = valueOfEn == null
      ? null
      : [for (final item in chosenItems) valueOfEn(item)];

  return Question(
    promptKn: promptKn,
    promptEn: promptEn,
    bigDisplay: bigDisplay,
    bigDisplayKn: bigDisplayKn,
    bigDisplayEn: bigDisplayEn,
    options: options,
    optionsKn: optionsKn,
    optionsEn: optionsEn,
    answerIndex: chosenItems.indexOf(target),
    optionFontSize: optionFontSize,
    preserveTargetOptions: preserveTargetOptions,
  );
}

List<Item> _pickUniqueGameItems(String subjectId, int count) {
  final random = Random();
  final subject = findSubject(subjectId);
  if (subject == null || subject.lessons.isEmpty) {
    return const [];
  }

  // For maths, use the numerals lesson so game tiles stay crisp and clear.
  final source = subjectId == 'maths'
      ? subject.lessons.first.items
      : [for (final lesson in subject.lessons) ...lesson.items];

  final shuffled = List<Item>.from(source)..shuffle(random);
  final seenSymbols = <String>{};
  final seenEmojis = <String>{};
  final result = <Item>[];

  for (final item in shuffled) {
    if (result.length >= count) {
      break;
    }
    if (seenSymbols.add(item.symbol) && seenEmojis.add(item.emoji)) {
      result.add(item);
    }
  }

  return result;
}

/// Returns up to [count] unique shuffled [Item]s for Memory Match.
List<Item> pickMemoryItems(String subjectId, {int count = 6}) {
  return _pickUniqueGameItems(subjectId, count);
}

/// Returns up to [count] unique shuffled [Item]s for Drag and Match.
List<Item> pickDragItems(String subjectId, {int count = 4}) {
  return _pickUniqueGameItems(subjectId, count);
}

// ---------------------------------------------------------------------------
// Stage 2 – Part 2: Class- & Medium-Aware Curriculum Registry (Facade)
// ---------------------------------------------------------------------------

/// Metadata entries for the Karnataka State Board curriculum subjects.
/// Existing IDs (`kannada`, `maths`, `english`, `evs`) are preserved verbatim
/// so historical student progress maps remain compatible.
const List<CurriculumSubject> kCurriculumSubjects = kKarnatakaSubjects;

/// Registry for verified class- and medium-specific chapters.
/// Intentionally empty until official Karnataka State Board lesson content is
/// authored and verified.
const List<CurriculumChapter> kCurriculumChapters = [];

/// Retrieves textbook edition records matching the supplied filters.
/// Pass [academicYear] to avoid mixing editions from different years.
List<TextbookRecord> getTextbooksFor({
  String? subjectId,
  int? studentClass,
  TextbookMedium? medium,
  LanguageSlot? languageSlot,
  String? academicYear,
  VerificationStatus? verificationStatus,
  bool includeBilingual = true,
}) {
  return filterTextbooks(
    records: kKarnatakaTextbooks,
    subjectId: subjectId,
    studentClass: studentClass,
    medium: medium,
    languageSlot: languageSlot,
    academicYear: academicYear,
    verificationStatus: verificationStatus,
    includeBilingual: includeBilingual,
  );
}

/// Returns distinct confirmed academic years available for the matching
/// textbook records, sorted newest first.
List<String> getTextbookAcademicYears({
  String? subjectId,
  int? studentClass,
  TextbookMedium? medium,
}) {
  final scoped = filterTextbooks(
    records: kKarnatakaTextbooks,
    subjectId: subjectId,
    studentClass: studentClass,
    medium: medium,
  );
  return availableAcademicYears(scoped);
}

/// Returns the verified ordered chapter list for [textbook].
List<TextbookChapterRef> getChaptersForTextbook(TextbookRecord textbook) {
  return orderedChaptersForTextbook(textbook);
}

/// Retrieves curriculum subjects matching [studentClass] and [medium].
List<CurriculumSubject> getSubjectsFor(
  int studentClass,
  TextbookMedium medium,
) {
  return filterSubjectsForClassAndMedium(
    subjects: kCurriculumSubjects,
    studentClass: studentClass,
    medium: medium,
  );
}

/// Retrieves verified curriculum chapters for [subjectId], [studentClass],
/// and [medium]. Returns an empty list until chapters are populated.
List<CurriculumChapter> getChaptersFor(
  String subjectId,
  int studentClass,
  TextbookMedium medium,
) {
  return filterChaptersForSubjectClassAndMedium(
    chapters: kCurriculumChapters,
    subjectId: subjectId,
    studentClass: studentClass,
    medium: medium,
  );
}

/// Convenience facade delegating to [lessonsForChapter].
List<CurriculumLesson> getLessonsForChapter(CurriculumChapter chapter) {
  return lessonsForChapter(chapter);
}

/// Convenience facade delegating to [questionsForLesson].
List<CurriculumQuestion> getQuestionsForLesson(CurriculumLesson lesson) {
  return questionsForLesson(lesson);
}

/// Convenience facade delegating to [supportedActivitiesForLesson].
Set<ActivityType> getSupportedActivities(CurriculumLesson lesson) {
  return supportedActivitiesForLesson(lesson);
}
