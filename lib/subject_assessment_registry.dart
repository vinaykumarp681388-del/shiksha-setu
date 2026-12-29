import 'curriculum_models.dart';
import 'data/c10_science_assessment_data.dart';
import 'subject_assessment_models.dart';

/// Registry of verified, ready-to-use Subject Assessments.
/// Never register empty or unverified assessments here.
const List<SubjectAssessmentSpec> kSubjectAssessments = [
  kC10EnScienceSubjectAssessment,
];

/// Returns the verified [SubjectAssessmentSpec] matching the exact
/// ([subjectId], [studentClass], [medium]) combination, or `null` when no
/// assessment is available for that combination.
SubjectAssessmentSpec? findSubjectAssessment({
  required String subjectId,
  required int? studentClass,
  required TextbookMedium? medium,
}) {
  if (studentClass == null || medium == null) {
    return null;
  }
  for (final spec in kSubjectAssessments) {
    if (spec.subjectId == subjectId &&
        spec.studentClass == studentClass &&
        spec.medium == medium) {
      return spec;
    }
  }
  return null;
}

/// Returns the [SubjectAssessmentSpec] matching [id], or `null`.
SubjectAssessmentSpec? findSubjectAssessmentById(String id) {
  for (final spec in kSubjectAssessments) {
    if (spec.id == id) {
      return spec;
    }
  }
  return null;
}
