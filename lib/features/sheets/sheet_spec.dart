enum SheetSectionKind {
  choices,
  rows,
  chips,
  note,
  footnote,
  stats,
  person,
  toggle,
  avatar,
  quote,
  notice,
  photo,
  stars,
}

class SheetSection {
  const SheetSection(
    this.kind, {
    this.entries = const [],
    this.selected = -1,
    this.alternate = false,
  });
  final SheetSectionKind kind;
  final List<(String, String)> entries;
  final int selected;
  final bool alternate;
}

class SheetSpec {
  const SheetSpec({
    required this.background,
    required this.title,
    required this.icon,
    required this.detail,
    required this.scrimAlpha,
    required this.actions,
    this.sections = const [],
    this.outlinedSecond = false,
  });

  final String background;
  final String title;
  final String icon;
  final String detail;
  final int scrimAlpha;
  final List<String> actions;
  final List<SheetSection> sections;
  final bool outlinedSecond;
}

class SheetResult {
  const SheetResult({
    required this.action,
    this.choice,
    this.note = '',
    this.checked = false,
  });
  final int action;
  final String? choice;
  final String note;
  final bool checked;
  bool get confirmed => action == 0;
}
