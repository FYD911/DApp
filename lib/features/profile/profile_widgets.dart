import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/design_widgets.dart';
import '../discover/discover_widgets.dart';
import 'profile_session.dart';

const profileHome = '/profile/pr-01';

class ProfilePage extends DiscoverPage {
  const ProfilePage({
    required super.title,
    required super.body,
    super.footer,
    super.topLevel,
    super.headerTopPadding,
    super.footerBand,
    super.footerLift = 2,
    super.key,
  });
}

class ProfileValueRow extends StatelessWidget {
  const ProfileValueRow(
    this.label,
    this.value, {
    this.visibility,
    this.onTap,
    super.key,
  });

  final String label;
  final String value;
  final String? visibility;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => DesignRow(
    title: label,
    subtitle: value,
    trailing: visibility == null ? null : DesignCopy(visibility!, size: 13),
    onTap: onTap,
  );
}

Future<void> showProfileSettings(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final (label, route) in const [
              ('Voice and AI', '/profile/pr-03'),
              ('Personality test', '/profile/pr-04'),
              ('Coach booking', '/profile/pr-07'),
              ('Host dashboard entry', '/profile/pr-08'),
              ('Identity', '/profile/pr-13'),
              ('Profile sharing', '/profile/pr-16'),
              ('Preferences', '/profile/pr-14'),
              ('Year in review', '/profile/pr-20'),
            ])
              ListTile(
                title: Text(label),
                onTap: () {
                  Navigator.pop(sheet);
                  context.push(route);
                },
              ),
          ],
        ),
      ),
    );

class ProfilePicker extends StatelessWidget {
  const ProfilePicker(
    this.values, {
    required this.selected,
    required this.onSelect,
    super.key,
  });

  final List<String> values;
  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final value in values)
        DesignPill(
          value,
          selected: value == selected,
          onPressed: () => onSelect(value),
        ),
    ],
  );
}

Future<String?> pickProfileValue(
  BuildContext context,
  String title,
  Iterable<String> values,
) => showDialog<String>(
  context: context,
  builder: (dialog) => SimpleDialog(
    title: Text(title),
    children: [
      for (final value in values)
        SimpleDialogOption(
          onPressed: () => Navigator.pop(dialog, value),
          child: Text(value),
        ),
    ],
  ),
);

class ProfileEditableRow extends ConsumerWidget {
  const ProfileEditableRow(
    this.label,
    this.initial, {
    required this.defaultVisibility,
    required this.visibilityOptions,
    super.key,
  });
  final String label;
  final String initial;
  final String defaultVisibility;
  final List<String> visibilityOptions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(profileTextProvider)[label] ?? initial;
    final visibility =
        ref.watch(profileVisibilityProvider)[label] ?? defaultVisibility;
    return ProfileValueRow(
      label,
      value,
      visibility: visibility,
      onTap: () async {
        String edited = value;
        String selected = visibility;
        final result = await showDialog<(String, String)>(
          context: context,
          builder: (dialog) => StatefulBuilder(
            builder: (context, setSelection) => AlertDialog(
              title: Text(label),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  TextFormField(
                    initialValue: value,
                    onChanged: (value) => edited = value,
                    decoration: InputDecoration(labelText: label),
                  ),
                  ProfilePicker(
                    visibilityOptions,
                    selected: selected,
                    onSelect: (value) => setSelection(() => selected = value),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialog),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    final text = edited.trim();
                    if (text.isNotEmpty)
                      Navigator.pop(dialog, (text, selected));
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        );
        if (!context.mounted || result == null) return;
        ref
            .read(profileTextProvider.notifier)
            .update((values) => {...values, label: result.$1});
        ref
            .read(profileVisibilityProvider.notifier)
            .update((values) => {...values, label: result.$2});
      },
    );
  }
}
