import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';

class Pr27DateIdeasScreen extends StatefulWidget {
  const Pr27DateIdeasScreen({super.key});
  @override
  State<Pr27DateIdeasScreen> createState() => _Pr27DateIdeasScreenState();
}

class _Pr27DateIdeasScreenState extends State<Pr27DateIdeasScreen> {
  final _ideas = {
    'Coffee and a walk by the bay': 3,
    'Dumplings in Chinatown': 1,
  };
  final _liked = <String>{};
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: 'Date ideas',
    footerBand: true,
    body: ScreenColumn(
      children: [
        const DesignHeading('Date ideas'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final entry in _ideas.entries)
              DesignRow(
                title: entry.key,
                subtitle:
                    "${entry.value} ${entry.value == 1 ? 'like' : 'likes'}",
                onTap: () => setState(() {
                  if (_liked.remove(entry.key)) {
                    _ideas[entry.key] = entry.value - 1;
                  } else {
                    _liked.add(entry.key);
                    _ideas[entry.key] = entry.value + 1;
                  }
                }),
                trailing: Icon(
                  _liked.contains(entry.key)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  size: 18,
                ),
              ),
          ],
        ),
        AppButton(
          'Add an idea',
          primary: false,
          outlined: true,
          onPressed: () async {
            final idea = await editDesignText(
              context,
              title: 'Add an idea',
              initialValue: '',
            );
            if (mounted && idea != null && idea.isNotEmpty)
              setState(() => _ideas.putIfAbsent(idea, () => 0));
          },
        ),
      ],
    ),
    footer: AppButton('Chat', onPressed: () => context.push('/chats/ch-02')),
  );
}
