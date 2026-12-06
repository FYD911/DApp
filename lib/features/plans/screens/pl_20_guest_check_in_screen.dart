import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';

class Pl20GuestCheckInScreen extends StatefulWidget {
  const Pl20GuestCheckInScreen({super.key});
  @override
  State<Pl20GuestCheckInScreen> createState() => _Pl20GuestCheckInScreenState();
}

class _Pl20GuestCheckInScreenState extends State<Pl20GuestCheckInScreen> {
  final _name = TextEditingController(), _code = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Guest check-in",
    body: ScreenColumn(
      children: [
        const DesignHeading('Check in'),
        const DesignCopy('No full profile needed for tonight.'),
        DesignField(label: 'First name', hint: 'Zara', controller: _name),
        DesignField(
          label: 'Ticket code',
          hint: 'DTM-4421',
          controller: _code,
          error: _error,
        ),
        const DesignCopy(
          'After the event you can finish your profile to match.',
          size: 13,
        ),
      ],
    ),
    footer: AppButton(
      'Event referral claim',
      onPressed: () {
        if (_name.text.trim().isEmpty ||
            !RegExp(
              r'^DTM-[0-9]{4}$',
              caseSensitive: false,
            ).hasMatch(_code.text.trim())) {
          setState(
            () => _error =
                'Enter your first name and a ticket code like DTM-4421.',
          );
          return;
        }
        context.push('/plans/pl-21');
      },
    ),
  );
}
