import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../content.dart';
import '../strings.dart';
import '../widgets.dart';
import 'add_student_dialog.dart';

const int _kFilterAll = -1;
const int _kFilterUnassigned = 0;

const Color _kDashIndigo = Color(0xFF3F51B5);
const Color _kDashBg = Color(0xFFF5F6FA);
const Color _kKannadaBar = Color(0xFFFF9800);
const Color _kMathsBar = Color(0xFF2196F3);
const Color _kEnglishBar = Color(0xFF4CAF50);
const Color _kEvsBar = Color(0xFF00ACC1);

/// Opens the Teacher Login dialog and launches the dashboard on success.
Future<void> showTeacherLoginDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _TeacherLoginDialog(),
  );
}

class _TeacherLoginDialog extends StatefulWidget {
  const _TeacherLoginDialog();

  @override
  State<_TeacherLoginDialog> createState() =>
      _TeacherLoginDialogState();
}

class _TeacherLoginDialogState extends State<_TeacherLoginDialog> {
  final TextEditingController _usernameController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  String? _errorText;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    if (username == 'teacher' && password == '1234') {
      final navigator = Navigator.of(context);

      navigator.pop();

      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => const TeacherDashboardScreen(),
        ),
      );
    } else {
      setState(() {
        _errorText = 'Incorrect username or password.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      title: const Text(
        'Teacher Login',
        style: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w800,
          color: Color(0xFF1F2433),
        ),
      ),
      content: SizedBox(
        width: 340,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _usernameController,
              autofocus: true,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Username',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) {
                if (_errorText != null) {
                  setState(() => _errorText = null);
                }
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) {
                if (_errorText != null) {
                  setState(() => _errorText = null);
                }
              },
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorText!,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Login'),
        ),
      ],
    );
  }
}

class TeacherDashboardScreen extends StatefulWidget {
  const TeacherDashboardScreen({super.key});

  @override
  State<TeacherDashboardScreen> createState() =>
      _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState extends State<TeacherDashboardScreen> {
  int _selectedFilter = _kFilterAll;

  String _formatClassName(AppState app, int cls) {
    final numStr = app.lang == Lang.kn ? toKannadaDigits(cls) : '$cls';
    return '${app.t('class_label')} $numStr';
  }

  String _activeFilterLabel(AppState app) {
    if (_selectedFilter == _kFilterAll) {
      return app.t('all_classes');
    }
    if (_selectedFilter == _kFilterUnassigned) {
      return app.t('unassigned_students');
    }
    return _formatClassName(app, _selectedFilter);
  }

  List<Student> _filteredStudents(AppState app) {
    if (_selectedFilter == _kFilterAll) {
      return app.students;
    }
    if (_selectedFilter == _kFilterUnassigned) {
      return app.unassignedStudents;
    }
    return app.studentsInClass(_selectedFilter);
  }

  Future<void> _showAssignClassDialog(
    BuildContext context,
    AppState app,
    Student student,
  ) async {
    final assigned = await showDialog<int>(
      context: context,
      builder: (_) => _AssignClassDialog(student: student),
    );
    if (assigned == null || !context.mounted) {
      return;
    }
    app.updateStudentClass(student.id, assigned);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${student.name} → ${_formatClassName(app, assigned)}',
        ),
        backgroundColor: kGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _copyReport(
    BuildContext context,
    AppState app,
  ) async {
    final report = app.generateTeacherReport();

    await Clipboard.setData(
      ClipboardData(text: report),
    );

    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(app.t('report_copied')),
        backgroundColor: kGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _syncToCloud(
    BuildContext context,
    AppState app,
  ) async {
    try {
      await app.syncDemoBackup();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Student data uploaded successfully!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Cloud backup failed: $error'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    AppState app,
    Student student,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: Text(
          app.t('confirm_delete'),
          style: const TextStyle(
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(
          '${app.t('confirm_delete_msg')}\n\n'
          '${student.avatar} ${student.name}',
          style: const TextStyle(fontSize: 15.5),
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(false),
            style: TextButton.styleFrom(
              foregroundColor: _kDashIndigo,
            ),
            child: Text(app.t('cancel')),
          ),
          TextButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: kRed,
              textStyle: const TextStyle(
                fontWeight: FontWeight.w700,
              ),
            ),
            child: Text(app.t('delete')),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      app.deleteStudent(student.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final allStudents = app.students;
    final students = _filteredStudents(app);
    final filterLabel = _activeFilterLabel(app);

    var totalQuizzes = 0;
    var classRight = 0;
    var classAsked = 0;

    for (final s in students) {
      totalQuizzes += s.quizzes;

      for (final entry in s.total.entries) {
        classAsked += entry.value;
        classRight += s.right[entry.key] ?? 0;
      }
    }

    final classAccuracy = classAsked > 0
        ? ((classRight / classAsked) * 100).round()
        : 0;

    final emptyMessage = _selectedFilter == _kFilterUnassigned
        ? app.t('no_unassigned_students')
        : (_selectedFilter == _kFilterAll
              ? app.t('no_students')
              : app.t('no_students_in_class'));

    final addInitialClass =
        (_selectedFilter >= AppState.minClass &&
            _selectedFilter <= AppState.maxClass)
        ? _selectedFilter
        : null;

    return AppPage(
      title: app.t('teacher_dashboard'),
      appBarColor: _kDashIndigo,
      backgroundColor: _kDashBg,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Class Filter Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.filter_list_rounded,
                            color: _kDashIndigo,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              app.t('filter_by_class'),
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2B3245),
                              ),
                            ),
                          ),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _kDashIndigo.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '$filterLabel · ${students.length}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: _kDashIndigo,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<int>(
                        initialValue: _selectedFilter,
                        isExpanded: true,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color(0xFFD5DCE9),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: _kDashIndigo,
                              width: 1.8,
                            ),
                          ),
                        ),
                        items: [
                          DropdownMenuItem<int>(
                            value: _kFilterAll,
                            child: Text(app.t('all_classes')),
                          ),
                          for (
                            var cls = AppState.minClass;
                            cls <= AppState.maxClass;
                            cls++
                          )
                            DropdownMenuItem<int>(
                              value: cls,
                              child: Text(_formatClassName(app, cls)),
                            ),
                          DropdownMenuItem<int>(
                            value: _kFilterUnassigned,
                            child: Text(app.t('unassigned_students')),
                          ),
                        ],
                        onChanged: (value) {
                          if (value == null) {
                            return;
                          }
                          setState(() {
                            _selectedFilter = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Top Summary Row (scoped to selected filter)
                Row(
                  children: [
                    Expanded(
                      child: _SummaryCard(
                        value: '${students.length}',
                        label: app.t('total_students'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _SummaryCard(
                        value: '$totalQuizzes',
                        label: app.t('quizzes_played'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _SummaryCard(
                        value: '$classAccuracy%',
                        label: app.t('class_accuracy'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Per-Student Cards
                if (students.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: 0.05,
                          ),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Text(
                      emptyMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  )
                else
                  for (final student in students) ...[
                    _StudentDashboardCard(
                      student: student,
                      onDelete: () =>
                          _confirmDelete(context, app, student),
                      onAssignClass: student.studentClass == null
                          ? () => _showAssignClassDialog(
                              context,
                              app,
                              student,
                            )
                          : null,
                    ),
                    const SizedBox(height: 14),
                  ],

                const SizedBox(height: 10),

                // Add Student Button
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () => showAddStudentDialog(
                      context,
                      initialClass: addInitialClass,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _kDashIndigo,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 14,
                      ),
                      shape: const StadiumBorder(),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    icon: const Icon(
                      Icons.person_add_alt_1_rounded,
                    ),
                    label: Text(app.t('add_student')),
                  ),
                ),

                const SizedBox(height: 14),

                // Copy Report Button
                Center(
                  child: ElevatedButton.icon(
                    onPressed: allStudents.isEmpty
                        ? null
                        : () => _copyReport(context, app),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _kDashIndigo,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 14,
                      ),
                      shape: const StadiumBorder(),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    icon: const Icon(
                      Icons.copy_rounded,
                      size: 19,
                    ),
                    label: Text(
                      app.t('copy_report'),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Sync to Cloud Button
                Center(
                  child: ElevatedButton.icon(
                    onPressed: allStudents.isEmpty
                        ? null
                        : () => _syncToCloud(context, app),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 14,
                      ),
                      shape: const StadiumBorder(),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    icon: const Icon(
                      Icons.cloud_upload_rounded,
                      size: 20,
                    ),
                    label: const Text('Sync to Cloud'),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class _SummaryCard extends StatelessWidget {
  final String value;
  final String label;

  const _SummaryCard({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: _kDashIndigo,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudentDashboardCard extends StatelessWidget {
  final Student student;
  final VoidCallback onDelete;
  final VoidCallback? onAssignClass;

  const _StudentDashboardCard({
    required this.student,
    required this.onDelete,
    this.onAssignClass,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    final accPct = (student.overallAccuracy * 100).round();

    final lastActive = student.lastActive.isEmpty
        ? app.t('never')
        : student.lastActive;

    final cls = student.studentClass;
    final classBadgeText = cls == null
        ? app.t('unassigned')
        : '${app.t('class_label')} ${app.lang == Lang.kn ? toKannadaDigits(cls) : cls}';
    final classBadgeColor = cls == null
        ? const Color(0xFFE65100)
        : _kDashIndigo;

    final leftSubjects = [
      _SubjectBarEntry(
        label: app.t('subj_kannada'),
        progress: student.mastery('kannada'),
        color: _kKannadaBar,
      ),
      _SubjectBarEntry(
        label: app.t('subj_english'),
        progress: student.mastery('english'),
        color: _kEnglishBar,
      ),
    ];

    final rightSubjects = [
      _SubjectBarEntry(
        label: app.t('subj_maths'),
        progress: student.mastery('maths'),
        color: _kMathsBar,
      ),
      _SubjectBarEntry(
        label: app.t('teacher_evs'),
        progress: student.mastery('evs'),
        color: _kEvsBar,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Row: Avatar + Name + Score + Delete
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFE3F2FD),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  student.avatar,
                  style: const TextStyle(fontSize: 23),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: _kDashIndigo,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: classBadgeColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        classBadgeText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: classBadgeColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                flex: 0,
                child: Text(
                  '${app.t('score')}: ${student.score} ⭐',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFE68900),
                  ),
                ),
              ),
              IconButton(
                tooltip: app.t('delete'),
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.only(left: 6),
                constraints: const BoxConstraints(
                  minWidth: 34,
                  minHeight: 34,
                ),
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline,
                  size: 20,
                  color: Color(0xFF8E95A5),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Subject Progress Grid
          LayoutBuilder(
            builder: (context, constraints) {
              final twoColumn = constraints.maxWidth >= 420;

              if (twoColumn) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          _SubjectProgressRow(
                            entry: leftSubjects[0],
                          ),
                          const SizedBox(height: 10),
                          _SubjectProgressRow(
                            entry: leftSubjects[1],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        children: [
                          _SubjectProgressRow(
                            entry: rightSubjects[0],
                          ),
                          const SizedBox(height: 10),
                          _SubjectProgressRow(
                            entry: rightSubjects[1],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }

              return Column(
                children: [
                  _SubjectProgressRow(
                    entry: leftSubjects[0],
                  ),
                  const SizedBox(height: 10),
                  _SubjectProgressRow(
                    entry: rightSubjects[0],
                  ),
                  const SizedBox(height: 10),
                  _SubjectProgressRow(
                    entry: leftSubjects[1],
                  ),
                  const SizedBox(height: 10),
                  _SubjectProgressRow(
                    entry: rightSubjects[1],
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 14),

          // Bottom Metadata Line
          Text(
            '${app.t('quizzes_short')} ${student.quizzes} · '
            '${app.t('games')} ${student.games} · '
            '${app.t('accuracy')} $accPct% · '
            '${app.t('streak_short')} ${student.streak} · '
            '${app.t('last_active')} $lastActive',
            style: const TextStyle(
              fontSize: 12.5,
              color: Color(0xFF7B8190),
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),

          if (onAssignClass != null) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton.icon(
                onPressed: onAssignClass,
                style: OutlinedButton.styleFrom(
                  foregroundColor: _kDashIndigo,
                  side: const BorderSide(color: _kDashIndigo, width: 1.4),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                icon: const Icon(Icons.school_outlined, size: 18),
                label: Text(app.t('assign_class')),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AssignClassDialog extends StatefulWidget {
  final Student student;

  const _AssignClassDialog({required this.student});

  @override
  State<_AssignClassDialog> createState() => _AssignClassDialogState();
}

class _AssignClassDialogState extends State<_AssignClassDialog> {
  int? _selectedClass;
  String? _errorText;

  String _formatClass(AppState app, int cls) {
    final numStr = app.lang == Lang.kn ? toKannadaDigits(cls) : '$cls';
    return '${app.t('class_label')} $numStr';
  }

  void _submit(AppState app) {
    final selected = _selectedClass;
    if (selected == null) {
      setState(() {
        _errorText = app.t('class_required');
      });
      return;
    }
    Navigator.of(context).pop(selected);
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);

    return AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Text(
        app.t('assign_class'),
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: Color(0xFF1F2433),
        ),
      ),
      content: SizedBox(
        width: 320,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  AvatarBadge(emoji: widget.student.avatar, size: 42),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.student.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: _kDashIndigo,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                initialValue: _selectedClass,
                decoration: InputDecoration(
                  labelText: app.t('class_label'),
                  hintText: app.t('select_class_hint'),
                  errorText: _errorText,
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
                      child: Text(_formatClass(app, cls)),
                    ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedClass = value;
                    _errorText = null;
                  });
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(foregroundColor: _kDashIndigo),
          child: Text(app.t('cancel')),
        ),
        ElevatedButton(
          onPressed: () => _submit(app),
          style: ElevatedButton.styleFrom(
            backgroundColor: _kDashIndigo,
            foregroundColor: Colors.white,
            shape: const StadiumBorder(),
          ),
          child: Text(app.t('assign')),
        ),
      ],
    );
  }
}

class _SubjectBarEntry {
  final String label;
  final double progress;
  final Color color;

  const _SubjectBarEntry({
    required this.label,
    required this.progress,
    required this.color,
  });
}

class _SubjectProgressRow extends StatelessWidget {
  final _SubjectBarEntry entry;

  const _SubjectProgressRow({
    required this.entry,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = entry.progress.clamp(0.0, 1.0);
    final pct = (clamped * 100).round();

    return Row(
      children: [
        SizedBox(
          width: 92,
          child: Text(
            entry.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2B3245),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: clamped,
              minHeight: 8,
              backgroundColor: const Color(0xFFEBEEF5),
              valueColor: AlwaysStoppedAnimation<Color>(
                entry.color,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 38,
          child: Text(
            '$pct%',
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF4F566B),
            ),
          ),
        ),
      ],
    );
  }
}