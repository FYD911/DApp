import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/community_data.dart';
import '../../discover/discover_widgets.dart';

class Cm01HomeScreen extends StatefulWidget {
  const Cm01HomeScreen({super.key});

  @override
  State<Cm01HomeScreen> createState() => _Cm01HomeScreenState();
}

class _Cm01HomeScreenState extends State<Cm01HomeScreen> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  void _openGroup(int index) => context.push('/communities/cm-02?group=$index');

  @override
  Widget build(BuildContext context) => DiscoverPage(
    title: 'Communities home',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DesignField(
          label: 'Search groups',
          hint: 'Hiking, books, food',
          controller: _query,
        ),
        ValueListenableBuilder(
          valueListenable: _query,
          builder: (context, value, _) {
            final matches = communityGroups.indexed.where((entry) {
              final (name, _, _, _, tags) = entry.$2;
              return '$name $tags'.toLowerCase().contains(
                value.text.trim().toLowerCase(),
              );
            }).toList();
            return Column(
              spacing: 8,
              children: [
                for (final (index, group) in matches)
                  DesignRow(
                    icon: group.$4,
                    title: group.$1,
                    subtitle: group.$2,
                    minHeight: 63,
                    onTap: () => _openGroup(index),
                  ),
                if (matches.isEmpty) const DesignCopy('No groups found.'),
              ],
            );
          },
        ),
      ],
    ),
    footer: AppButton('Group page', onPressed: () => _openGroup(0)),
  );
}
