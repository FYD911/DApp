import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../community_widgets.dart';

class Cm13FeedBuilderScreen extends StatefulWidget {
  const Cm13FeedBuilderScreen({super.key});
  @override
  State<Cm13FeedBuilderScreen> createState() => _Cm13FeedBuilderScreenState();
}

class _Cm13FeedBuilderScreenState extends State<Cm13FeedBuilderScreen> {
  final _name = TextEditingController();
  String _age = '25 to 35',
      _location = 'Within 20 km',
      _interests = 'Hiking, camping';
  bool _verified = true;
  Future<void> _edit(
    String label,
    String value,
    ValueChanged<String> update,
  ) async {
    final next = await editDesignText(
      context,
      title: label,
      initialValue: value,
    );
    if (mounted && next != null && next.isNotEmpty)
      setState(() => update(next));
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Custom feed builder",
    body: ScreenColumn(
      children: [
        const DesignHeading('Build a feed'),
        DesignField(
          label: 'Feed name',
          hint: 'Hikers near me',
          controller: _name,
        ),
        ScreenColumn(
          gap: 8,
          children: [
            DesignRow(
              verticalPadding: 8,
              title: 'Age',
              subtitle: _age,
              onTap: () => _edit('Age', _age, (value) => _age = value),
            ),
            DesignRow(
              verticalPadding: 8,
              title: 'Location',
              subtitle: _location,
              onTap: () =>
                  _edit('Location', _location, (value) => _location = value),
            ),
            DesignRow(
              verticalPadding: 8,
              title: 'Interests',
              subtitle: _interests,
              onTap: () =>
                  _edit('Interests', _interests, (value) => _interests = value),
            ),
            ChatToggle(
              verticalPadding: 8,
              minHeight: 52,
              'Verified only',
              value: _verified,
              onChanged: (value) => setState(() => _verified = value),
            ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "Topic page",
      onPressed: () => context.push('/communities/cm-14'),
    ),
  );
}
