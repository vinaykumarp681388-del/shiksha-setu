import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';

const List<String> _avatarOptions = [
  '👧', '👦', '🐯', '🦁', '🐼', '🐘',
  '🦊', '🐰', '🦋', '🦚', '🌟', '🚀',
];

Future<void> showAddStudentDialog(
  BuildContext context, {
  int? initialClass,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => AddStudentDialog(initialClass: initialClass),
  );
}

class AddStudentDialog extends StatefulWidget {
  final int? initialClass;

  const AddStudentDialog({
    super.key,
    this.initialClass,
  });

  @override
  State<AddStudentDialog> createState() => _AddStudentDialogState();
}

class _AddStudentDialogState extends State<AddStudentDialog> {
  final TextEditingController _nameController = TextEditingController();
  String _selectedAvatar = _avatarOptions.first;
  int? _selectedClass;
  String? _nameError;
  String? _classError;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialClass;
    if (initial != null &&
        initial >= AppState.minClass &&
        initial <= AppState.maxClass) {
      _selectedClass = initial;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save(AppState app) {
    final name = _nameController.text.trim();
    final selectedClass = _selectedClass;

    final nameErr = name.isEmpty ? app.t('name_required') : null;
    final classErr = selectedClass == null ? app.t('class_required') : null;

    if (nameErr != null || classErr != null) {
      setState(() {
        _nameError = nameErr;
        _classError = classErr;
      });
      return;
    }

    app.addStudent(name, _selectedAvatar, studentClass: selectedClass);
    Navigator.of(context).pop();
  }

  String _classDisplay(AppState app, int cls) {
    final numStr = app.lang == Lang.kn ? toKannadaDigits(cls) : '$cls';
    return '${app.t('class_label')} $numStr';
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      title: Text(app.t('add_student')),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                autofocus: true,
                onChanged: (_) {
                  if (_nameError != null) {
                    setState(() => _nameError = null);
                  }
                },
                onSubmitted: (_) => _save(app),
                decoration: InputDecoration(
                  labelText: app.t('enter_name'),
                  hintText: app.t('name_hint'),
                  errorText: _nameError,
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                initialValue: _selectedClass,
                decoration: InputDecoration(
                  labelText: app.t('class_label'),
                  hintText: app.t('select_class_hint'),
                  errorText: _classError,
                  prefixIcon: const Icon(Icons.school_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                items: [
                  for (
                    var cls = AppState.minClass;
                    cls <= AppState.maxClass;
                    cls++
                  )
                    DropdownMenuItem<int>(
                      value: cls,
                      child: Text(_classDisplay(app, cls)),
                    ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedClass = value;
                    _classError = null;
                  });
                },
              ),
              const SizedBox(height: 18),
              Text(
                app.t('choose_avatar'),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  for (final emoji in _avatarOptions)
                    InkWell(
                      onTap: () {
                        setState(() {
                          _selectedAvatar = emoji;
                        });
                      },
                      borderRadius: BorderRadius.circular(999),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        width: 56,
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _selectedAvatar == emoji
                              ? kIndigo.withValues(alpha: 0.16)
                              : const Color(0xFFF0F2F8),
                          border: Border.all(
                            color: _selectedAvatar == emoji
                                ? kIndigo
                                : Colors.transparent,
                            width: 2.5,
                          ),
                        ),
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(app.t('cancel')),
        ),
        ElevatedButton(
          style: kBigButton,
          onPressed: () => _save(app),
          child: Text(app.t('add')),
        ),
      ],
    );
  }
}
