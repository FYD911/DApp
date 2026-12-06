import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';

class Pr23PollsScreen extends StatefulWidget {
  const Pr23PollsScreen({super.key});
  @override
  State<Pr23PollsScreen> createState() => _Pr23PollsScreenState();
}

class _Pr23PollsScreenState extends State<Pr23PollsScreen> {
  final _prompt = TextEditingController();
  final _options = ['Higher Ground', 'Hardware Société', ''];
  Future<void> _edit(int index) async {
    final value = await editDesignText(
      context,
      title: 'Option ${index + 1}',
      initialValue: _options[index],
    );
    if (mounted && value != null) setState(() => _options[index] = value);
  }

  @override
  void dispose() {
    _prompt.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Prompt polls",
    body: ScreenColumn(
      children: [
        const DesignHeading('Prompt poll'),
        DesignField(
          label: 'Prompt',
          hint: 'Best Melbourne brunch?',
          controller: _prompt,
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (index, value) in _options.indexed)
              DesignRow(
                title: 'Option ${index + 1}',
                subtitle: value.isEmpty ? 'Add' : value,
                trailing: const SizedBox.shrink(),
                onTap: () => _edit(index),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "Video prompts",
      onPressed: () => context.push('/profile/pr-24'),
    ),
  );
}
