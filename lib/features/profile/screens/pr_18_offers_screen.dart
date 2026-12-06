import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr18OffersScreen extends ConsumerStatefulWidget {
  const Pr18OffersScreen({super.key});
  @override
  ConsumerState<Pr18OffersScreen> createState() => _Pr18OffersScreenState();
}

class _Pr18OffersScreenState extends ConsumerState<Pr18OffersScreen> {
  final _promo = TextEditingController();
  String? _error;
  @override
  void dispose() {
    _promo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = ref.watch(profileTrialProvider);
    return ProfilePage(
      title: 'Offers and free trial',
      body: ScreenColumn(
        children: [
          DesignPanel(
            strong: true,
            child: ScreenColumn(
              gap: 8,
              children: [
                const DesignCopy('For you', size: 13),
                DesignHeading(
                  active ? 'Plus trial activated' : '7 days of Plus free',
                  size: 22,
                ),
                const DesignCopy('Ends in 2 days', size: 13),
              ],
            ),
          ),
          DesignRow(
            title: 'Day pass',
            subtitle: '24 hours of Plus',
            onTap: () => showChatNotice(
              context,
              'Day pass',
              'This demo includes a 24-hour Plus offer.',
            ),
          ),
          DesignField(
            label: 'Promo code',
            hint: 'WELCOME',
            controller: _promo,
            error: _error,
            onSubmitted: (_) => _apply(),
          ),
        ],
      ),
      footer: AppButton(
        'Personalized offer disclosure',
        onPressed: () async {
          final payment = await showDialog<bool>(
            context: context,
            builder: (dialog) => AlertDialog(
              title: const Text('Personalized offer disclosure'),
              content: const Text(
                'This sample offer is shown for the demo profile. Enter WELCOME to activate a demo trial.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialog),
                  child: const Text('Done'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(dialog, true),
                  child: const Text('Payment methods'),
                ),
              ],
            ),
          );
          if (mounted && payment == true) context.push('/settings/st-12');
        },
      ),
    );
  }

  void _apply() {
    if (_promo.text.trim().toUpperCase() == 'WELCOME') {
      ref.read(profileTrialProvider.notifier).state = true;
      setState(() => _error = null);
    } else {
      setState(() => _error = 'Use WELCOME for this demo.');
    }
  }
}
