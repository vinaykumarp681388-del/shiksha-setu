import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'home_screen.dart';
import 'student_login_screen.dart';
import 'teacher_dashboard_screen.dart';

final RegExp _validStudentIdPattern = RegExp(r'^[a-zA-Z0-9._-]{3,}$');

const List<TextbookMedium> _registrationMediums = [
  TextbookMedium.en,
  TextbookMedium.kn,
];

/// Student registration screen with the exact 6 required fields:
/// 1. Student Name
/// 2. Student ID (unique school/institution ID, case-insensitive)
/// 3. Password
/// 4. Confirm Password
/// 5. Class (1–10)
/// 6. Textbook Medium (English / Kannada)
class StudentSetupScreen extends StatefulWidget {
  const StudentSetupScreen({super.key});

  @override
  State<StudentSetupScreen> createState() => _StudentSetupScreenState();
}

class _StudentSetupScreenState extends State<StudentSetupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _studentIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  int? _selectedClass;
  TextbookMedium? _selectedMedium = TextbookMedium.en;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  String? _nameError;
  String? _studentIdError;
  String? _passwordError;
  String? _confirmError;
  String? _classError;

  @override
  void dispose() {
    _nameController.dispose();
    _studentIdController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String _classDisplay(AppState app, int cls) {
    final numStr = app.lang == Lang.kn ? toKannadaDigits(cls) : '$cls';
    return '${app.t('class_label')} $numStr';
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

  void _submit(AppState app) {
    final name = _nameController.text.trim();
    final rawStudentId = _studentIdController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;
    final selectedClass = _selectedClass;

    final nameErr = name.isEmpty ? app.t('name_required') : null;

    String? studentIdErr;
    if (rawStudentId.isEmpty) {
      studentIdErr = app.t('login_id_required');
    } else if (!_validStudentIdPattern.hasMatch(rawStudentId)) {
      studentIdErr = app.t('login_id_invalid');
    } else if (app.isLoginIdTaken(rawStudentId)) {
      studentIdErr = app.t('login_id_taken');
    }

    final passwordErr = password.length < 4 ? app.t('password_required') : null;
    final confirmErr =
        confirmPassword != password ? app.t('password_mismatch') : null;
    final classErr = selectedClass == null ? app.t('class_required') : null;

    if (nameErr != null ||
        studentIdErr != null ||
        passwordErr != null ||
        confirmErr != null ||
        classErr != null ||
        selectedClass == null) {
      setState(() {
        _nameError = nameErr;
        _studentIdError = studentIdErr;
        _passwordError = passwordErr;
        _confirmError = confirmErr;
        _classError = classErr;
      });
      return;
    }

    final created = app.registerStudentAccount(
      loginId: rawStudentId,
      password: password,
      name: name,
      avatar: '👤',
      studentClass: selectedClass,
      textbookMedium: _selectedMedium,
    );

    if (created == null) {
      setState(() {
        _studentIdError = app.t('login_id_taken');
      });
      return;
    }

    if (!mounted) {
      return;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => const HomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    return AppPage(
      title: app.t('app_title'),
      actions: [
        IconButton(
          tooltip: app.t('teacher_area'),
          icon: const Icon(Icons.shield, color: Colors.white),
          onPressed: () => showTeacherLoginDialog(context),
        ),
      ],
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SoftCard(
                  color: kIndigo.withValues(alpha: 0.08),
                  borderColor: kIndigo.withValues(alpha: 0.22),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      const Text('🎓', style: TextStyle(fontSize: 42)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              app.t('student_setup_title'),
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: kIndigo,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              app.t('student_setup_subtitle'),
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2B3245),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SoftCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 1. Student Name
                      TextField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) {
                          if (_nameError != null) {
                            setState(() => _nameError = null);
                          }
                        },
                        decoration: InputDecoration(
                          labelText: app.t('student_name_label'),
                          hintText: app.t('name_hint'),
                          errorText: _nameError,
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // 2. Student ID (unique school/institution ID)
                      TextField(
                        controller: _studentIdController,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) {
                          if (_studentIdError != null) {
                            setState(() => _studentIdError = null);
                          }
                        },
                        decoration: InputDecoration(
                          labelText: app.t('login_id_label'),
                          hintText: app.t('login_id_hint'),
                          errorText: _studentIdError,
                          prefixIcon: const Icon(Icons.badge_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // 3. Password
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) {
                          if (_passwordError != null) {
                            setState(() => _passwordError = null);
                          }
                        },
                        decoration: InputDecoration(
                          labelText: app.t('password_label'),
                          hintText: app.t('password_hint'),
                          errorText: _passwordError,
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // 4. Confirm Password
                      TextField(
                        controller: _confirmPasswordController,
                        obscureText: _obscureConfirm,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) {
                          if (_confirmError != null) {
                            setState(() => _confirmError = null);
                          }
                        },
                        decoration: InputDecoration(
                          labelText: app.t('confirm_password_label'),
                          errorText: _confirmError,
                          prefixIcon: const Icon(Icons.lock_reset_rounded),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscureConfirm = !_obscureConfirm;
                              });
                            },
                            icon: Icon(
                              _obscureConfirm
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 5. Class (1–10)
                      DropdownButtonFormField<int>(
                        initialValue: _selectedClass,
                        isExpanded: true,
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
                      const SizedBox(height: 16),

                      // 6. Textbook Medium (English / Kannada)
                      Text(
                        app.t('textbook_medium'),
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F2433),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        app.t('medium_independent_note'),
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF5A6275),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          for (final medium in _registrationMediums)
                            ChoiceChip(
                              label: Text(_mediumLabel(app, medium)),
                              selected: _selectedMedium == medium,
                              selectedColor: kIndigo.withValues(alpha: 0.16),
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: _selectedMedium == medium
                                    ? kIndigo
                                    : const Color(0xFF3E4558),
                              ),
                              onSelected: (_) {
                                setState(() {
                                  _selectedMedium = medium;
                                });
                              },
                            ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        style: kBigButton,
                        onPressed: () => _submit(app),
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: Text(app.t('start_learning')),
                      ),
                      const SizedBox(height: 12),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute<void>(
                              builder: (_) => const StudentLoginScreen(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.login_rounded),
                        label: Text(
                          app.t('have_account_login'),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        app.t('offline_auth_note'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
