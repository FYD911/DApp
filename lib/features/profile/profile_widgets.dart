import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/design_widgets.dart';
import '../discover/discover_widgets.dart';

const profileHome = '/profile/pr-01';

class ProfilePage extends DiscoverPage {
  const ProfilePage({
    required super.title,
    required super.body,
    super.footer,
    super.topLevel,
    super.headerTopPadding,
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
