import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/design_widgets.dart';
import '../../safety/safety_flow_widgets.dart';

final helperSuggestionsProvider = StateProvider<Map<String, String>>(
  (ref) => {
    'About me': 'Add that you volunteer at the mosque on weekends.',
    'Family': 'Mention your two younger sisters.',
  },
);

Widget helperInvite(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Helper invite',
    band: true,
    action: 'Suggest edits',
    onAction: () => context.push('/helper/hp-02'),
    children: [
      const FlowStatusHero(
        icon: 'family-guest',
        title: 'Help Zara with her profile',
        detail: 'Suggest edits. Zara decides what changes.',
      ),
      form.field('Your phone', hint: '+61 4…', keyboard: TextInputType.phone),
    ],
  ),
);

Widget helperEdits(BuildContext context) => Consumer(
  builder: (context, ref, _) => FlowForm(
    (context, form) => SafetyFlowPage(
      title: 'Suggest edits',
      band: true,
      action: 'Helper suggestions',
      onAction: () {
        ref
            .read(helperSuggestionsProvider.notifier)
            .update(
              (previous) => {
                ...previous,
                for (final label in ['About me', 'Family'])
                  if (form.value(label).trim().isNotEmpty)
                    label: form.value(label).trim(),
              },
            );
        context.push('/marriage/mr-07');
      },
      children: [
        const DesignHeading('Suggest edits'),
        form.field(
          'About me',
          initial: 'Weekend market regular…',
          multiline: true,
        ),
        form.field('Family', initial: 'Close with parents…', multiline: true),
        const DesignCopy('You see only these 2 fields.', size: 13),
      ],
    ),
  ),
);
