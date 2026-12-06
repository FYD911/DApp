import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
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
            for (final (method, detail, icon) in const [
              ('Visa ending 4417', 'Default', 'device-check'),
              ('Apple Pay', '', 'passkey'),
              ('Pay on the web', 'Saves store fees', 'discover-invite'),
            ])
              DesignRow(
                title: method,
                subtitle: detail,
                icon: icon,
                trailing: _method == method
                    ? const Icon(Icons.check, color: AppColors.hot, size: 18)
                    : null,
                onTap: () => setState(() => _method = method),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Purchase confirm',
      onPressed: () => showChatNotice(
        context,
        'Purchase confirm',
        'Demo payment method: $_method.',
      ),
    ),
  );
}
