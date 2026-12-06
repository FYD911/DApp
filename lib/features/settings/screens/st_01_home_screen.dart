import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';

class St01HomeScreen extends StatelessWidget {
  const St01HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: 'Settings',
    body: ScreenColumn(
      gap: 8,
      children: [
        for (final (label, detail, number) in const [
          ('Privacy and visibility', 'Who can like, incognito', 2),
          ('Zones', 'Pause, add, leave', 3),
          ('Notifications', 'Quiet hours 10 pm to 8 am', 4),
          ('AI settings', 'On', 5),
          ('Account', 'Phone, email, sessions', 6),
          ('Subscription', 'Plus · renews 3 Jan', 7),
          ('Login and security', 'Passkeys, devices', 14),
          ('App lock', 'Face ID', 18),
          ('Language', 'English', 19),
          ('Pause or delete', '', 16),
        ])
          SettingsLink(
            label,
            detail,
            '/settings/st-${number.toString().padLeft(2, '0')}',
          ),
        DesignRow(
          title: 'Report a bug',
          subtitle: '',
          onTap: () async {
            final result = await openDesignSheet(context, 48);
            if (context.mounted && result?.confirmed == true) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Demo bug report saved')),
              );
            }
          },
        ),
        DesignRow(
          title: 'Rate the app',
          subtitle: '',
          onTap: () async {
            final result = await openDesignSheet(context, 30);
            if (context.mounted &&
                result?.confirmed == true &&
                result?.choice != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Thanks for rating the demo')),
              );
            }
          },
        ),
      ],
    ),
  );
}
