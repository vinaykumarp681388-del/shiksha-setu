import 'package:flutter/material.dart';

import '../app_state.dart';
import '../widgets.dart';
import 'home_screen.dart';
import 'teacher_dashboard_screen.dart';

const List<String> _avatarOptions = [
  '👧',
  '👦',
  '🐯',
  '🦁',
  '🐼',
  '🐘',
  '🦊',
  '🐰',
  '🦋',
  '🦚',
  '🌟',
  '🚀',
];

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final students = app.students;

    return AppPage(
      title: app.t('app_title'),
      actions: [
        IconButton(
          tooltip: app.t('teacher_area'),
          icon: const Icon(Icons.shield, color: Colors.white),
          onPressed: () => showTeacherPinDialog(context),
        ),
      ],
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final columns = constraints.maxWidth >= 720
              ? 3
              : (constraints.maxWidth >= 340 ? 2 : 1);
          const spacing = 14.0;
          final horizontalPadding = isWide ? 24.0 : 16.0;
          final usableWidth =
              constraints.maxWidth - (horizontalPadding * 2) - (spacing * (columns - 1));
          final cardWidth = (usableWidth / columns).floorToDouble();

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SoftCard(
                  color: kIndigo.withValues(alpha: 0.08),
                  borderColor: kIndigo.withValues(alpha: 0.2),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      const Text('🎓', style: TextStyle(fontSize: 40)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              app.t('app_title'),
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: kIndigo,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              app.t('who_is_learning'),
                              style: const TextStyle(
                                fontSize: 16,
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
                const SizedBox(height: 20),
                if (students.isEmpty)
                  SoftCard(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        const Text('👋', style: TextStyle(fontSize: 44)),
                        const SizedBox(height: 12),
                        Text(
                          app.t('no_students'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final student in students)
                        SizedBox(
                          width: cardWidth,
                          child: _StudentCard(
                            student: student,
                            onTap: () {
                              app.selectStudent(student);
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const HomeScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                      SizedBox(
                        width: cardWidth,
                        child: SoftCard(
                          color: kIndigo.withValues(alpha: 0.05),
                          borderColor: kIndigo.withValues(alpha: 0.35),
                          borderWidth: 1.6,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 22,
                          ),
                          onTap: () => showDialog<void>(
                            context: context,
                            builder: (_) => const _AddStudentDialog(),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: kIndigo.withValues(alpha: 0.14),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.person_add_alt_1_rounded,
                                  color: kIndigo,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                app.t('add_student'),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: kIndigo,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                if (students.isEmpty) ...[
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: kBigButton,
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => const _AddStudentDialog(),
                    ),
                    icon: const Icon(Icons.person_add_alt_1_rounded),
                    label: Text(app.t('add_student')),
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

class _StudentCard extends StatelessWidget {
  final Student student;
  final VoidCallback onTap;

  const _StudentCard({
    required this.student,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AvatarBadge(emoji: student.avatar, size: 68),
          const SizedBox(height: 12),
          Text(
            student.name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1F2433),
            ),
          ),
          const SizedBox(height: 10),
          ScoreChip(score: student.score),
        ],
      ),
    );
  }
}

class _AddStudentDialog extends StatefulWidget {
  const _AddStudentDialog();

  @override
  State<_AddStudentDialog> createState() => _AddStudentDialogState();
}

class _AddStudentDialogState extends State<_AddStudentDialog> {
  final TextEditingController _nameController = TextEditingController();
  String _selectedAvatar = _avatarOptions.first;
  String? _errorText;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save(AppState app) {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() {
        _errorText = app.t('name_required');
      });
      return;
    }
    app.addStudent(name, _selectedAvatar);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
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
                onSubmitted: (_) => _save(app),
                decoration: InputDecoration(
                  labelText: app.t('enter_name'),
                  hintText: app.t('name_hint'),
                  errorText: _errorText,
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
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
