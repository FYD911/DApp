import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../settings_widgets.dart';

class St12PaymentScreen extends StatefulWidget {
  const St12PaymentScreen({super.key});
  @override
  State<St12PaymentScreen> createState() => _St12PaymentScreenState();
}

class _St12PaymentScreenState extends State<St12PaymentScreen> {
  String _method = 'Visa ending 4417';

  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "Payment methods",
    body: ScreenColumn(
      children: [
        const DesignHeading('Payment methods'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (method, detail) in const [
              ('Visa ending 4417', 'Default'),
              ('Apple Pay', ''),
              ('Pay on the web', 'Saves store fees'),
            ])
              DesignRow(
                title: method,
                subtitle: detail,
                onTap: () => setState(() => _method = method),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Purchase confirm',
      onPressed: () async {
        final result = await openDesignSheet(context, 24, person: _method);
        if (mounted && result?.confirmed == true) {
          showChatNotice(
            context,
            'Purchase confirmed',
            'Demo payment method: $_method.',
          );
        }
      },
    ),
  );
}
