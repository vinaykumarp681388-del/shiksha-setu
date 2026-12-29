import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';

class CurriculumSetupScreen extends StatefulWidget {
  final String studentId;

  const CurriculumSetupScreen({
    super.key,
    required this.studentId,
  });

  @override
  State<CurriculumSetupScreen> createState() => _CurriculumSetupScreenState();
}

class _CurriculumSetupScreenState extends State<CurriculumSetupScreen> {
  bool _initialized = false;
  TextbookMedium? _selectedMedium;
  final Map<String, SelectedSubjectConfig> _draftSelections = {};
  String? _validationError;

  void _initFromStudent(Student student) {
    if (_initialized) {
      return;
    }
    _initialized = true;
    _selectedMedium = student.textbookMedium;
    for (final entry in student.selectedSubjects.entries) {
      _draftSelections[entry.key] = SelectedSubjectConfig(
        subjectId: entry.value.subjectId,
        languageSlot: entry.value.languageSlot,
        textbookIds: List<String>.from(entry.value.textbookIds),
      );
    }
  }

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

  String _categoryLabel(AppState app, SubjectCategory category) {
    switch (category) {
      case SubjectCategory.language:
        return app.t('cat_language');
      case SubjectCategory.scholastic:
        return app.t('cat_scholastic');
      case SubjectCategory.coScholastic:
        return app.t('cat_co_scholastic');
      case SubjectCategory.vocational:
        return app.t('cat_vocational');
    }
  }

  String _slotLabel(AppState app, LanguageSlot slot) {
    switch (slot) {
      case LanguageSlot.firstLanguage:
        return app.t('slot_fl');
      case LanguageSlot.secondLanguage:
        return app.t('slot_sl');
      case LanguageSlot.thirdLanguage:
        return app.t('slot_tl');
    }
  }

  String _statusLabel(AppState app, VerificationStatus status) {
    switch (status) {
      case VerificationStatus.verified:
        return app.t('status_verified');
      case VerificationStatus.listed:
        return app.t('status_listed');
      case VerificationStatus.unverified:
        return app.t('status_unverified');
    }
  }

  Color _statusColor(VerificationStatus status) {
    switch (status) {
      case VerificationStatus.verified:
        return kGreen;
      case VerificationStatus.listed:
        return kIndigo;
      case VerificationStatus.unverified:
        return kOrange;
    }
  }

  Set<LanguageSlot> _duplicateSlots() {
    final counts = <LanguageSlot, int>{};
    for (final config in _draftSelections.values) {
      final slot = config.languageSlot;
      if (slot != null) {
        counts[slot] = (counts[slot] ?? 0) + 1;
      }
    }
    return counts.entries
        .where((entry) => entry.value > 1)
        .map((entry) => entry.key)
        .toSet();
  }

  void _toggleSubject(CurriculumSubject subject, bool enabled) {
    setState(() {
      _validationError = null;
      if (enabled) {
        _draftSelections.putIfAbsent(
          subject.id,
          () => SelectedSubjectConfig(subjectId: subject.id),
        );
      } else {
        _draftSelections.remove(subject.id);
      }
    });
  }

  void _setLanguageSlot(String subjectId, LanguageSlot? slot) {
    final current = _draftSelections[subjectId];
    if (current == null) {
      return;
    }
    setState(() {
      _draftSelections[subjectId] = current.copyWith(
        languageSlot: slot,
        clearLanguageSlot: slot == null,
      );
    });
  }

  void _toggleTextbook(String subjectId, String textbookId) {
    final current = _draftSelections[subjectId];
    if (current == null) {
      return;
    }
    final nextIds = List<String>.from(current.textbookIds);
    if (nextIds.contains(textbookId)) {
      nextIds.remove(textbookId);
    } else {
      nextIds.add(textbookId);
    }
    setState(() {
      _draftSelections[subjectId] = current.copyWith(textbookIds: nextIds);
    });
  }

  Student? _findStudent(AppState app) {
    for (final s in app.students) {
      if (s.id == widget.studentId) {
        return s;
      }
    }
    return null;
  }

  void _save(AppState app, Student student) {
    if (_findStudent(app) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(app.t('student_unavailable')),
          backgroundColor: kRed,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (student.studentClass != null && _selectedMedium == null) {
      setState(() {
        _validationError = app.t('medium_required');
      });
      return;
    }

    app.saveStudentCurriculum(
      student.id,
      medium: _selectedMedium,
      selections: _draftSelections,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(app.t('subjects_saved')),
        backgroundColor: kGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).pop();
  }

  Widget _buildUnavailableStudent(AppState app) {
    return AppPage(
      title: app.t('configure_subjects'),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SoftCard(
            padding: const EdgeInsets.all(24),
            borderColor: kRed.withValues(alpha: 0.3),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.person_off_rounded,
                  size: 48,
                  color: kRed,
                ),
                const SizedBox(height: 12),
                Text(
                  app.t('student_unavailable'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2433),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  style: kBigButton,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: Text(app.t('back')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final maybeStudent = _findStudent(app);

    if (maybeStudent == null) {
      return _buildUnavailableStudent(app);
    }

    // Bind to a non-nullable final local so nested builders and callbacks
    // receive a guaranteed non-null Student without `!` assertions.
    final Student student = maybeStudent;

    _initFromStudent(student);
    final studentClass = student.studentClass;
    final classDisplay = studentClass == null
        ? app.t('unassigned')
        : '${app.t('class_label')} ${app.lang == Lang.kn ? toKannadaDigits(studentClass) : studentClass}';

    final availableSubjects = (studentClass != null && _selectedMedium != null)
        ? app.availableSubjectsForStudent(
            student,
            mediumOverride: _selectedMedium,
          )
        : const <CurriculumSubject>[];
    final availableIds = {for (final s in availableSubjects) s.id};

    // Keep any earlier selections visible instead of silently removing them.
    final preservedIds = _draftSelections.keys
        .where((id) => !availableIds.contains(id))
        .toList();
    final duplicateSlots = _duplicateSlots();

    return AppPage(
      title: app.t('configure_subjects'),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth >= 640 ? 24.0 : 16.0;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Student & Class Summary
                SoftCard(
                  color: kIndigo.withValues(alpha: 0.08),
                  borderColor: kIndigo.withValues(alpha: 0.25),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      AvatarBadge(emoji: student.avatar, size: 52),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              student.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: kIndigo,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              classDisplay,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF4F566B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  app.t('setup_hint'),
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF4F566B),
                  ),
                ),
                const SizedBox(height: 20),

                // Unassigned class guard
                if (studentClass == null)
                  SoftCard(
                    color: kOrange.withValues(alpha: 0.08),
                    borderColor: kOrange.withValues(alpha: 0.35),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline_rounded, color: kOrange),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            app.t('class_unassigned_curriculum'),
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF3E2723),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else ...[
                  // Textbook Medium Selector (independent of UI language)
                  Text(
                    app.t('textbook_medium'),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2433),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    app.t('medium_independent_note'),
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final medium in TextbookMedium.values)
                        ChoiceChip(
                          label: Text(_mediumLabel(app, medium)),
                          selected: _selectedMedium == medium,
                          selectedColor: kIndigo.withValues(alpha: 0.16),
                          checkmarkColor: kIndigo,
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _selectedMedium == medium
                                ? kIndigo
                                : const Color(0xFF3E4659),
                          ),
                          onSelected: (_) {
                            setState(() {
                              _selectedMedium = medium;
                              _validationError = null;
                            });
                          },
                        ),
                    ],
                  ),
                  if (_validationError != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _validationError!,
                      style: const TextStyle(
                        color: kRed,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  const SizedBox(height: 22),

                  // Duplicate language slot note
                  if (duplicateSlots.isNotEmpty) ...[
                    SoftCard(
                      color: kOrange.withValues(alpha: 0.08),
                      borderColor: kOrange.withValues(alpha: 0.35),
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          const Icon(Icons.warning_amber_rounded, color: kOrange),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              app.t('duplicate_slot_warning'),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF5D4037),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // Available Subjects
                  Text(
                    app.t('available_subjects'),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2433),
                    ),
                  ),
                  const SizedBox(height: 10),

                  if (_selectedMedium == null)
                    SoftCard(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        app.t('medium_required'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14.5,
                          color: Color(0xFF5A6275),
                        ),
                      ),
                    )
                  else if (availableSubjects.isEmpty)
                    SoftCard(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        app.t('no_subjects_for_filter'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14.5,
                          color: Color(0xFF5A6275),
                        ),
                      ),
                    )
                  else
                    for (final subject in availableSubjects) ...[
                      _buildSubjectConfigCard(
                        app: app,
                        student: student,
                        subject: subject,
                      ),
                      const SizedBox(height: 12),
                    ],
                ],

                // Preserved Earlier Selections outside current filter
                if (preservedIds.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  SoftCard(
                    color: const Color(0xFFFFF8E1),
                    borderColor: const Color(0xFFFFD54F),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          app.t('preserved_selections_title'),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF7A4F00),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          app.t('preserved_selections_note'),
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF5A5132),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final id in preservedIds)
                              InputChip(
                                label: Text(
                                  _subjectDisplayName(app, id),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                deleteButtonTooltipMessage: app.t('remove'),
                                onDeleted: () {
                                  setState(() {
                                    _draftSelections.remove(id);
                                  });
                                },
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                // Review Summary & Save
                SoftCard(
                  color: Colors.white,
                  borderColor: kIndigo.withValues(alpha: 0.28),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '${app.t('my_subjects')} (${_draftSelections.length})',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: kIndigo,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (_draftSelections.isEmpty)
                        Text(
                          app.t('no_subjects_selected'),
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFF6B7280),
                          ),
                        )
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final cfg in _draftSelections.values)
                              Chip(
                                label: Text(
                                  cfg.languageSlot == null
                                      ? _subjectDisplayName(app, cfg.subjectId)
                                      : '${_subjectDisplayName(app, cfg.subjectId)} (${_slotLabel(app, cfg.languageSlot!)})',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                ElevatedButton.icon(
                  style: kBigButton,
                  onPressed: studentClass == null
                      ? null
                      : () => _save(app, student),
                  icon: const Icon(Icons.check_rounded),
                  label: Text(app.t('save_subjects')),
                ),
                const SizedBox(height: 12),
              ],
            ),
          );
        },
      ),
    );
  }

  String _subjectDisplayName(AppState app, String subjectId) {
    final subject = app.findCurriculumSubject(subjectId);
    if (subject == null) {
      return subjectId;
    }
    return app.t(subject.nameKey);
  }

  Widget _buildSubjectConfigCard({
    required AppState app,
    required Student student,
    required CurriculumSubject subject,
  }) {
    final config = _draftSelections[subject.id];
    final isSelected = config != null;
    final textbooks = isSelected
        ? app.availableTextbooksForStudent(
            student,
            subject.id,
            mediumOverride: _selectedMedium,
            languageSlot: config.languageSlot,
            includeBilingual: true,
          )
        : const <TextbookRecord>[];

    return SoftCard(
      color: isSelected
          ? subject.color.withValues(alpha: 0.06)
          : Colors.white,
      borderColor: isSelected
          ? subject.color.withValues(alpha: 0.55)
          : const Color(0xFFDDE3EF),
      borderWidth: isSelected ? 1.8 : 1.2,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(subject.emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.t(subject.nameKey),
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: isSelected
                            ? subject.color
                            : const Color(0xFF1F2433),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _categoryLabel(app, subject.category),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              Checkbox(
                value: isSelected,
                activeColor: subject.color,
                onChanged: (value) => _toggleSubject(subject, value ?? false),
              ),
            ],
          ),
          if (isSelected) ...[
            if (subject.supportedLanguageSlots.isNotEmpty) ...[
              const Divider(height: 20),
              Text(
                app.t('language_slot'),
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2B3245),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChoiceChip(
                    label: Text(app.t('slot_none')),
                    selected: config.languageSlot == null,
                    onSelected: (_) => _setLanguageSlot(subject.id, null),
                  ),
                  for (final slot in subject.supportedLanguageSlots)
                    ChoiceChip(
                      label: Text(_slotLabel(app, slot)),
                      selected: config.languageSlot == slot,
                      selectedColor: subject.color.withValues(alpha: 0.16),
                      checkmarkColor: subject.color,
                      onSelected: (_) => _setLanguageSlot(subject.id, slot),
                    ),
                ],
              ),
            ],
            const Divider(height: 20),
            Text(
              app.t('textbook_editions'),
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2B3245),
              ),
            ),
            const SizedBox(height: 6),
            if (textbooks.isEmpty)
              Text(
                app.t('no_textbooks_available'),
                style: const TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF6B7280),
                ),
              )
            else ...[
              Text(
                app.t('choose_edition_hint'),
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 8),
              for (final book in textbooks) ...[
                _buildTextbookTile(
                  app: app,
                  subject: subject,
                  book: book,
                  selected: config.textbookIds.contains(book.id),
                  onTap: () => _toggleTextbook(subject.id, book.id),
                ),
                const SizedBox(height: 6),
              ],
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildTextbookTile({
    required AppState app,
    required CurriculumSubject subject,
    required TextbookRecord book,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final yearText = book.academicYear ?? app.t('year_unspecified');
    final mediumText = book.bilingualPair != null
        ? '${_mediumLabel(app, book.medium)} (${book.bilingualPair})'
        : _mediumLabel(app, book.medium);
    final metaParts = <String>[
      yearText,
      mediumText,
      if (book.partLabel != null) book.partLabel!,
      if (book.editionLabel != null) book.editionLabel!,
    ];
    final statusColor = _statusColor(book.verificationStatus);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? subject.color.withValues(alpha: 0.1)
              : const Color(0xFFF6F8FC),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? subject.color : const Color(0xFFDCE2EE),
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              selected
                  ? Icons.check_box_rounded
                  : Icons.check_box_outline_blank_rounded,
              color: selected ? subject.color : const Color(0xFF7A8296),
              size: 22,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F2433),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    metaParts.join(' · '),
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF5A6275),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      _statusLabel(app, book.verificationStatus),
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
