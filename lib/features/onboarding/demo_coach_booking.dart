import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/design_widgets.dart';
import '../../data/repositories/mock_repository.dart';

Future<void> showDemoCoachBooking(BuildContext context, WidgetRef ref) async {
  final selected = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            const DesignHeading('Coach booking', size: 24),
            const DesignCopy('Choose a sample time to save a demo booking.'),
            for (final slot in ['Tuesday at 6 pm', 'Thursday at 7 pm'])
              AppButton(
                slot,
                primary: false,
                outlined: true,
                onPressed: () => Navigator.pop(context, slot),
              ),
          ],
        ),
      ),
    ),
  );
  if (selected == null || !context.mounted) return;
  ref.read(onboardingProvider.notifier).save({'coachBooking': selected});
  await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Demo booking saved'),
      content: Text('Your sample appointment is $selected.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
