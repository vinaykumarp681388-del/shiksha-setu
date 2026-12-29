import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../subject_assessment_registry.dart';
import '../widgets.dart';
import 'drag_match_screen.dart';
import 'learn_screen.dart';
import 'memory_match_screen.dart';
import 'quiz_screen.dart';
import 'subject_assessment_screen.dart';
import 'textbook_chapters_screen.dart';

class SubjectScreen extends StatelessWidget {
  final Subject? subject;
  final CurriculumSubject? curriculumSubject;

  const SubjectScreen({
    super.key,
    this.subject,
    this.curriculumSubject,
  }) : assert(subject != null || curriculumSubject != null);

  String _mediumLabel(AppState app, TextbookMedium medium) {
    switch (medium) {
      case TextbookMedium.kn:
        return app.t('medium_kn');
      case TextbookMedium.en:
        return app.t('medium_en');
      case TextbookMedium.bilingual:
        return app.t('medium_bilingual');
    }
  }

  String _tocStatusLabel(AppState app, TocVerificationStatus status) {
    switch (status) {
      case TocVerificationStatus.tocVerified:
        return app.t('status_toc_verified');
      case TocVerificationStatus.metadataVerified:
        return app.t('status_metadata_verified');
      case TocVerificationStatus.catalogueListed:
        return app.t('status_catalogue_listed');
      case TocVerificationStatus.unverified:
        return app.t('status_unverified');
    }
  }

  Color _tocStatusColor(TocVerificationStatus status) {
    switch (status) {
      case TocVerificationStatus.tocVerified:
        return kGreen;
      case TocVerificationStatus.metadataVerified:
        return kIndigo;
      case TocVerificationStatus.catalogueListed:
        return const Color(0xFF5A6275);
      case TocVerificationStatus.unverified:
        return kOrange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final student = app.current;
    final legacySubject = subject;
    final subjectId = legacySubject?.id ?? curriculumSubject!.id;
    final nameKey = legacySubject?.nameKey ?? curriculumSubject!.nameKey;
    final emoji = legacySubject?.emoji ?? curriculumSubject!.emoji;
    final color = legacySubject?.color ?? curriculumSubject!.color;
    final mastery = student?.mastery(subjectId) ?? 0.0;

    final studentClass = student?.studentClass;
    final studentMedium = student?.textbookMedium;
    final contentMedium = resolveContentMedium(
      studentMedium: studentMedium,
      uiIsKannada: app.lang == Lang.kn,
    );
    final selectedIds =
        student?.selectedSubjects[subjectId]?.textbookIds ?? const <String>[];
    final subjectAssessment = findSubjectAssessment(
      subjectId: subjectId,
      studentClass: studentClass,
      medium: studentMedium,
    );

    // Strictly scoped to this student's class, textbook medium, and subject.
    final matchingBooks = (studentClass != null && studentMedium != null)
        ? getTextbooksFor(
            subjectId: subjectId,
            studentClass: studentClass,
            medium: studentMedium,
            includeBilingual: true,
          )
        : const <TextbookRecord>[];

    final orderedBooks = List<TextbookRecord>.from(matchingBooks)
      ..sort((a, b) {
        final aSel = selectedIds.contains(a.id) ? 0 : 1;
        final bSel = selectedIds.contains(b.id) ? 0 : 1;
        return aSel.compareTo(bSel);
      });

    return AppPage(
      title: app.t(nameKey),
      appBarColor: color,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 640;
          final horizontalPadding = isWide ? 24.0 : 16.0;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Subject Banner
                SoftCard(
                  color: color.withValues(alpha: 0.1),
                  borderColor: color.withValues(alpha: 0.35),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 34),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              app.t(nameKey),
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: color,
                              ),
                            ),
                            if (legacySubject != null) ...[
                              const SizedBox(height: 8),
                              SubjectProgressBar(
                                progress: mastery,
                                color: color,
                                showLabel: true,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Textbooks Section (filtered by student class & medium)
                Row(
                  children: [
                    Icon(Icons.auto_stories_rounded, color: color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        app.t('textbooks'),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F2433),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                if (studentClass == null || studentMedium == null)
                  SoftCard(
                    color: Colors.white,
                    borderColor: const Color(0xFFDDE2EC),
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      app.t('configure_class_medium_hint'),
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF5A6275),
                      ),
                    ),
                  )
                else if (orderedBooks.isEmpty)
                  SoftCard(
                    color: Colors.white,
                    borderColor: const Color(0xFFDDE2EC),
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      app.t('no_matching_textbooks'),
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF5A6275),
                      ),
                    ),
                  )
                else ...[
                  Text(
                    app.t('open_textbook_hint'),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF5A6275),
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final book in orderedBooks) ...[
                    _TextbookCard(
                      textbook: book,
                      isSelected: selectedIds.contains(book.id),
                      accentColor: color,
                      mediumLabel: _mediumLabel(app, book.medium),
                      yearLabel:
                          (book.academicYear != null &&
                                  book.academicYear!.isNotEmpty)
                              ? book.academicYear!
                              : app.t('year_unspecified'),
                      tocStatusLabel:
                          _tocStatusLabel(app, book.effectiveTocStatus),
                      tocStatusColor: _tocStatusColor(book.effectiveTocStatus),
                      selectedLabel: app.t('selected_edition'),
                      chaptersLabel: app.t('chapters_count'),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => TextbookChaptersScreen(
                              textbook: book,
                              accentColor: color,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                  ],
                ],

                // Optional Subject Assessment (strictly matching class,
                // subject, and textbook medium; never mixes languages).
                if (subjectAssessment != null) ...[
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Icon(Icons.assignment_turned_in_rounded, color: color),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          app.t('subject_assessment'),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1F2433),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Builder(
                    builder: (_) {
                      final last = app.latestAssessmentResult(
                        subjectAssessment.id,
                      );
                      return SoftCard(
                        color: color.withValues(alpha: 0.08),
                        borderColor: color.withValues(alpha: 0.4),
                        borderWidth: 1.5,
                        padding: const EdgeInsets.all(16),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => SubjectAssessmentIntroScreen(
                                spec: subjectAssessment,
                                accentColor: color,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  subjectAssessment.titleEn,
                                  style: TextStyle(
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w800,
                                    color: color,
                                  ),
                                ),
                                _TinyPill(
                                  label: app.t('subject_assessment_optional'),
                                  color: kIndigo,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              last == null
                                  ? '${subjectAssessment.chapters.length} chapters · ${subjectAssessment.defaultQuestionCount} questions · ~${subjectAssessment.suggestedDurationMinutes} min'
                                  : 'Last score: ${last.correctCount}/${last.totalQuestions} (${last.percentage}%) · Review weak chapters or retake',
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF4F566B),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              style: kBigButton.copyWith(
                                minimumSize: const WidgetStatePropertyAll<Size>(
                                  Size(160, 44),
                                ),
                                backgroundColor: WidgetStatePropertyAll<Color>(
                                  color,
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        SubjectAssessmentIntroScreen(
                                          spec: subjectAssessment,
                                          accentColor: color,
                                        ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: Text(app.t('open_assessment')),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],

                // Legacy 4-subject Learn & Activities sections (preserved)
                if (legacySubject != null) ...[
                  const SizedBox(height: 20),

                  // Section 1: Learn (Lessons)
                  Row(
                    children: [
                      Icon(Icons.menu_book_rounded, color: color),
                      const SizedBox(width: 8),
                      Text(
                        app.t('learn'),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F2433),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  for (final lesson in legacySubject.lessons) ...[
                    Builder(
                      builder: (_) {
                        final lessonTitle =
                            formatStrictForMedium(
                              contentMedium,
                              kn: lesson.titleKn,
                              en: lesson.titleEn,
                              separator: ' / ',
                            ) ??
                            app.t('content_not_available_title');
                        final previewText = lesson.items.isNotEmpty
                            ? (resolveLegacyItemText(
                                subjectId: legacySubject.id,
                                lessonId: lesson.id,
                                item: lesson.items.first,
                                medium: contentMedium,
                                separator: ' / ',
                              ).symbol ??
                              emoji)
                            : emoji;

                        return SoftCard(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => LearnScreen(
                                  subject: legacySubject,
                                  lesson: lesson,
                                ),
                              ),
                            );
                          },
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                padding: const EdgeInsets.all(6),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    previewText,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      color: color,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      lessonTitle,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF1F2433),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${lesson.items.length} ${app.t('items_count')}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF5A6275),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.play_circle_fill_rounded,
                                size: 32,
                                color: color,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                  ],

                  const SizedBox(height: 12),

                  // Section 2: Activities
                  Row(
                    children: [
                      Icon(Icons.extension_rounded, color: color),
                      const SizedBox(width: 8),
                      Text(
                        app.t('activities'),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F2433),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _ActivityCard(
                    emoji: '❓',
                    title: app.t('quiz'),
                    subtitle: app.t('quiz_desc'),
                    color: kIndigo,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => QuizScreen(subject: legacySubject),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  _ActivityCard(
                    emoji: '🃏',
                    title: app.t('memory_match'),
                    subtitle: app.t('memory_match_desc'),
                    color: kOrange,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              MemoryMatchScreen(subject: legacySubject),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  _ActivityCard(
                    emoji: '🎯',
                    title: app.t('drag_match'),
                    subtitle: app.t('drag_match_desc'),
                    color: kGreen,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              DragMatchScreen(subject: legacySubject),
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TextbookCard extends StatelessWidget {
  final TextbookRecord textbook;
  final bool isSelected;
  final Color accentColor;
  final String mediumLabel;
  final String yearLabel;
  final String tocStatusLabel;
  final Color tocStatusColor;
  final String selectedLabel;
  final String chaptersLabel;
  final VoidCallback onTap;

  const _TextbookCard({
    required this.textbook,
    required this.isSelected,
    required this.accentColor,
    required this.mediumLabel,
    required this.yearLabel,
    required this.tocStatusLabel,
    required this.tocStatusColor,
    required this.selectedLabel,
    required this.chaptersLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final chapterCount = textbook.chapters.length;
    final readyCount = textbook.chapters
        .where(
          (ch) =>
              findChapterLearningContent(
                textbookId: textbook.id,
                chapterOrder: ch.order,
              ) !=
              null,
        )
        .length;

    return SoftCard(
      onTap: onTap,
      color: isSelected ? accentColor.withValues(alpha: 0.06) : Colors.white,
      borderColor: isSelected
          ? accentColor.withValues(alpha: 0.55)
          : const Color(0xFFDDE2EC),
      borderWidth: isSelected ? 1.8 : 1.0,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.menu_book_rounded,
              color: accentColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  textbook.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2433),
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    if (isSelected)
                      _TinyPill(label: selectedLabel, color: kGreen),
                    if (readyCount > 0)
                      _TinyPill(
                        label: '$readyCount ${app.t('content_ready')}',
                        color: kGreen,
                      ),
                    _TinyPill(label: mediumLabel, color: kIndigo),
                    _TinyPill(
                      label:
                          (textbook.editionLabel != null &&
                                  textbook.editionLabel!.isNotEmpty)
                              ? textbook.editionLabel!
                              : yearLabel,
                      color: const Color(0xFF4F566B),
                    ),
                    if (chapterCount > 0)
                      _TinyPill(
                        label: '$chapterCount $chaptersLabel',
                        color: accentColor,
                      ),
                    _TinyPill(label: tocStatusLabel, color: tocStatusColor),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: accentColor,
          ),
        ],
      ),
    );
  }
}

class _TinyPill extends StatelessWidget {
  final String label;
  final Color color;

  const _TinyPill({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ActivityCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      color: color.withValues(alpha: 0.08),
      borderColor: color.withValues(alpha: 0.35),
      borderWidth: 1.5,
      padding: const EdgeInsets.all(18),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withValues(alpha: 0.25)),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 30)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF3E4659),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_rounded,
            size: 26,
            color: color,
          ),
        ],
      ),
    );
  }
}
