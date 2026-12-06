import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';
import 'package:flutter/services.dart';

class Pl21ReferralScreen extends StatefulWidget {
  const Pl21ReferralScreen({super.key});
  @override
  State<Pl21ReferralScreen> createState() => _Pl21ReferralScreenState();
}

class _Pl21ReferralScreenState extends State<Pl21ReferralScreen> {
  bool _claimed = false;

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Event referral claim",
    body: ScreenColumn(
      children: [
        const DesignHeading('Event referral'),
        const DesignCopy('Your friend shared this event. Claim your code.'),
        DesignPanel(
          strong: true,
          child: InkWell(
            onTap: () async {
              await Clipboard.setData(const ClipboardData(text: 'MIA-FITZ-12'));
              if (mounted) setState(() => _claimed = true);
            },
            child: const Text(
              'MIA-FITZ-12',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: 0,
              ),
            ),
          ),
        ),
        DesignCopy(
          _claimed ? 'Code copied.' : 'One code per person per event.',
          size: 13,
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/plans/pl-01')),
  );
}
