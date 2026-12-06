import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';

class Pr25FriendTakeScreen extends StatefulWidget {
  const Pr25FriendTakeScreen({super.key});
  @override
  State<Pr25FriendTakeScreen> createState() => _Pr25FriendTakeScreenState();
}

class _Pr25FriendTakeScreenState extends State<Pr25FriendTakeScreen> {
  bool _shown = true;
  String _tone = 'Warm';

  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Friend's Take",
    body: ScreenColumn(
      children: [
        const DesignHeading("Friend's Take"),
        const DesignPanel(
          strong: true,
          child: ScreenColumn(
            gap: 10,
            children: [
              DesignCopy('From Mia', size: 13, weight: FontWeight.w600),
              Text(
                "Zara is the friend who remembers your coffee order and your mum's birthday.",
              ),
            ],
          ),
        ),
        ProfilePicker(
          const ['Show', 'Hide'],
          selected: _shown ? 'Show' : 'Hide',
          onSelect: (value) => setState(() => _shown = value == 'Show'),
        ),
        DesignRow(
          title: 'Ask another friend',
          subtitle: '',
          onTap: () async {
            final name = await editDesignText(
              context,
              title: 'Ask another friend',
              initialValue: '',
            );
            if (mounted && name != null && name.isNotEmpty)
              showChatNotice(
                context,
                'Friend request',
                'Drafted a request for $name.',
              );
          },
        ),
      ],
    ),
    footer: AppButton(
      "Friend's Take tone",
      onPressed: () async {
        final tone = await pickProfileValue(
          context,
          "Friend's Take tone",
          const ['Warm', 'Playful', 'Straightforward'],
        );
        if (mounted && tone != null) {
          setState(() => _tone = tone);
          showChatNotice(context, "Friend's Take tone", _tone);
        }
      },
    ),
  );
}
