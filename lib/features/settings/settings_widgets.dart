import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/design_widgets.dart';
import '../discover/discover_widgets.dart';

const settingsHome = '/settings/st-01';

class SettingsPage extends DiscoverPage {
  const SettingsPage({
    required super.title,
    required super.body,
    super.footer,
    super.footerBand,
    super.footerLift = 2,
    super.key,
  });
}

class SettingsLink extends StatelessWidget {
  const SettingsLink(this.label, this.detail, this.route, {super.key});
  final String label, detail, route;

  @override
  Widget build(BuildContext context) => DesignRow(
    title: label,
    subtitle: detail,
    onTap: () => context.push(route),
  );
}
