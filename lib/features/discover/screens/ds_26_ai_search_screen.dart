import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../discover_extras_state.dart';
import '../discover_widgets.dart';

class Ds26AiSearchScreen extends ConsumerStatefulWidget {
  const Ds26AiSearchScreen({super.key});
  @override
  ConsumerState<Ds26AiSearchScreen> createState() => _Ds26AiSearchScreenState();
}

class _Ds26AiSearchScreenState extends ConsumerState<Ds26AiSearchScreen> {
  static const _example =
      'Someone kind who loves hiking, wants kids, lives near the inner north';
  final _text = TextEditingController(text: _example);
  late List<String> _filters = _suggest(_example);

  static List<String> _suggest(String text) {
    final query = text.toLowerCase();
    return [
      if (query.contains('hik')) 'Hiking',
      if (query.contains('kids') || query.contains('children')) 'Wants kids',
      if (query.contains('near')) 'Within 15 km',
      if (query.contains('book')) 'Book lovers',
      if (query.contains('carlton')) 'Carlton',
      if (query.contains('kind') || query.contains('long-term')) 'Long-term',
    ];
  }

  void _update() {
    setState(() => _filters = _suggest(_text.text));
  }

  @override
  void initState() {
    super.initState();
    _text.addListener(_update);
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _edit(int index) async {
    final value = await editDesignText(
      context,
      title: 'Edit filter',
      initialValue: _filters[index],
    );
    if (!mounted || value == null || index >= _filters.length) return;
    setState(() {
      if (value.trim().isEmpty) {
        _filters.removeAt(index);
      } else {
        _filters[index] = value.trim();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final hidden = ref.watch(hideAiSearchProvider);
    return DiscoverPage(
      title: 'AI search',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignHeading('Describe who you want'),
          DesignField(
            label: 'In your words',
            hint: _example,
            controller: _text,
            lines: 4,
            textStyle: const TextStyle(fontSize: 16, height: 1.25),
            fixedHeight: 109,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 11,
            children: [
              const DesignCopy('AI made these filters. Edit any.'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (index, value) in _filters.indexed)
                    DesignPill(value, onPressed: () => _edit(index)),
                ],
              ),
            ],
          ),
          Column(
            spacing: 9,
            children: [
              DesignRow(
                title: 'Recent: book lovers in Carlton',
                subtitle: '',
                onTap: () => _text.text = 'Book lovers in Carlton',
              ),
              Semantics(
                toggled: hidden,
                child: DesignRow(
                  title: "Don't include me in AI search",
                  subtitle: '',
                  trailing: DesignSwitch(enabled: hidden),
                  onTap: () =>
                      ref.read(hideAiSearchProvider.notifier).state = !hidden,
                ),
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Empty pool',
        onPressed: () => context.push('/discover/ds-06'),
      ),
    );
  }
}
