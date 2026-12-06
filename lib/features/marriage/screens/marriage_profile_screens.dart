import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../safety/safety_flow_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../../core/widgets/design_widgets.dart';

Widget marriageProfile(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Marriage profile',
    band: true,
    action: 'Marriage preferences',
    onAction: () => context.push('/marriage/mr-05'),
    children: [
      InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => context.push('/marriage/mr-02'),
        child: const FlowCallout(
          'Your photos are blurred here by\ndefault',
          icon: 'flow-lock',
          bold: true,
        ),
      ),
      form.field('Marriage timeline', hint: 'Within 1 to 2 years'),
      form.field('Family', hint: 'Close with parents, want children'),
      form.field('Faith (optional)', hint: 'Prefer not to say'),
      form.toggle('Pledge', subtitle: 'I am here for marriage', enabled: true),
    ],
  ),
);

Widget marriagePhotoPrivacy(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Photo privacy',
    band: true,
    action: 'Photo reveal request received',
    onAction: () async {
      if (await confirmChatAction(
            context,
            'Photo reveal request received',
            'Preview a timed reveal for you and Ali.',
            'Continue',
          ) &&
          context.mounted) {
        context.push('/marriage/mr-11');
      }
    },
    children: [
      const DesignHeading('Who can see my photos'),
      const DesignCopy('Photos are blurred in Marriage until you allow them.'),
      flowRows([
        form.toggle('Ali', subtitle: 'Matched 5 days ago', enabled: true),
        form.toggle('Hamza', subtitle: 'Matched yesterday'),
        form.toggle('Usman', subtitle: 'Matched last week'),
      ]),
      form.toggle('Block screenshots', enabled: true),
    ],
  ),
);

Widget marriageNextStep(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Next step request',
    band: true,
    action: 'Next-step request received',
    onAction: () async {
      if (await confirmChatAction(
            context,
            'Next-step request received',
            'Preview the family introduction options for this demo.',
            'Continue',
          ) &&
          context.mounted) {
        context.push('/marriage/mr-04');
      }
    },
    children: [
      const DesignHeading('Next step with Ali'),
      form.choices('Next step', const [
        'Voice or video call',
        'Reveal my photos',
        'Meet in person',
        'Introduce families',
      ]),
      form.field(
        'Add a note',
        initial: 'Would you like to talk this weekend?',
        multiline: true,
      ),
    ],
  ),
);

Widget marriageFamilySetup(BuildContext context) => FlowForm(
  (context, form) => SafetyFlowPage(
    title: 'Family introduction setup',
    band: true,
    action: 'Guest invite',
    onAction: () => context.push('/family/fg-01'),
    children: [
      const DesignHeading('Invite a family member'),
      form.field('Name', hint: 'Rubina (Mum)'),
      form.field('Phone', hint: '+61 4…', keyboard: TextInputType.phone),
      const DesignCopy('They can see'),
      form.pills('Guest access', const [
        "Ali's intro",
        'My shortlist',
        'Family call',
      ], multiple: true),
      form.editableRow('Access ends', '20 Dec'),
    ],
  ),
);
