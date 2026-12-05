import '../../data/models/onboarding_models.dart';
import '../../data/repositories/mock_repository.dart';

String? validateAnswer(
  OnboardingField field,
  String value,
  MockRepository repo, {
  required DateTime today,
}) {
  if (field.kind == AnswerKind.consent) {
    return field.required && value != 'yes'
        ? 'Select ${field.label.toLowerCase()} to continue.'
        : null;
  }
  if (value.isEmpty) {
    return field.required
        ? 'Complete ${field.label.toLowerCase()} to continue.'
        : null;
  }

  return switch (field.kind) {
    AnswerKind.phone =>
      RegExp(r'^\+?[0-9][0-9 ()-]{6,18}$').hasMatch(value) &&
              value.replaceAll(RegExp(r'\D'), '').length >= 8
          ? null
          : 'Enter a valid phone number.',
    AnswerKind.email =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value)
          ? null
          : 'Enter a valid email address.',
    AnswerKind.otp =>
      value == repo.otp ? null : 'That code does not match. Use ${repo.otp}.',
    AnswerKind.invite =>
      value.toUpperCase() == repo.invite
          ? null
          : 'That invite code is invalid.',
    AnswerKind.birthDate => _validateBirthDate(value, today),
    AnswerKind.human =>
      value == '7' ? null : 'That answer is incorrect. Try again.',
    AnswerKind.multiple =>
      field.key == 'orientation' && value.split('|').length > 3
          ? 'Choose up to three orientations.'
          : null,
    _ => null,
  };
}

String? _validateBirthDate(String value, DateTime today) {
  final parts = value.split('/').map(int.tryParse).toList();
  if (parts.length != 3 || parts.contains(null)) return 'Use DD/MM/YYYY.';
  final [day, month, year] = parts.cast<int>();
  final date = DateTime(year, month, day);
  if (date.day != day ||
      date.month != month ||
      date.year != year ||
      year < today.year - 120 ||
      date.isAfter(today)) {
    return 'Enter a valid date of birth.';
  }
  final birthdayPassed =
      today.month > month || (today.month == month && today.day >= day);
  final age = today.year - year - (birthdayPassed ? 0 : 1);
  return age < 18 ? 'You must be 18 or older to continue.' : null;
}
