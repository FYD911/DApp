enum AnswerKind {
  text,
  phone,
  email,
  otp,
  invite,
  birthDate,
  human,
  choice,
  multiple,
  consent,
}

class OnboardingField {
  const OnboardingField(
    this.key,
    this.label,
    this.kind, {
    this.options = const [],
    this.required = true,
    this.hint,
  });

  final String key;
  final String label;
  final AnswerKind kind;
  final List<String> options;
  final bool required;
  final String? hint;
}

class OnboardingScreen {
  const OnboardingScreen({
    required this.title,
    required this.body,
    required this.action,
    required this.next,
    this.fields = const [],
    this.alternatives = const {},
    this.symbol = 'heart',
  });

  final String title;
  final String body;
  final String action;
  final String next;
  final List<OnboardingField> fields;
  final Map<String, String> alternatives;
  final String symbol;
}
