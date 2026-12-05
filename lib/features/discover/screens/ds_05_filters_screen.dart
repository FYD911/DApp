import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/discover_models.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds05FiltersScreen extends ConsumerStatefulWidget {
  const Ds05FiltersScreen({this.openSearch = false, super.key});
  final bool openSearch;

  @override
  ConsumerState<Ds05FiltersScreen> createState() => _Ds05FiltersScreenState();
}

class _Ds05FiltersScreenState extends ConsumerState<Ds05FiltersScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.openSearch) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _search();
      });
    }
  }

  Future<void> _edit(DiscoverFilter filter, DiscoverState state) async {
    var value = state.value(filter);
    var strict = state.strict.contains(filter);
    final result = await showDialog<(String, bool)>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(filter.label),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton<String>(
                value: value,
                isExpanded: true,
                items: [
                  for (final option in filter.options)
                    DropdownMenuItem(value: option, child: Text(option)),
                ],
                onChanged: (next) =>
                    setDialogState(() => value = next ?? value),
              ),
              SwitchListTile(
                title: const Text('Strict'),
                contentPadding: EdgeInsets.zero,
                value: strict,
                onChanged: (enabled) => setDialogState(() => strict = enabled),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, (value, strict)),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || result == null) return;
    ref.read(discoverProvider.notifier).setFilter(filter, result.$1, result.$2);
  }

  Future<void> _search() async {
    final profiles = ref.read(discoverPoolProvider);
    var query = '';
    final picked = await showModalBottomSheet<DiscoverProfile>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) {
          final terms = query
              .toLowerCase()
              .trim()
              .split(RegExp(r'\s+'))
              .where((term) => term.isNotEmpty);
          final results = profiles.where((profile) {
            final searchable = [
              profile.person.name,
              profile.location,
              profile.person.bio,
              profile.intent,
              ...profile.tags,
            ].join(' ').toLowerCase();
            return terms.every(searchable.contains);
          }).toList();
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                18,
                0,
                18,
                MediaQuery.viewInsetsOf(context).bottom + 16,
              ),
              child: SizedBox(
                height: 320,
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const DesignHeading('AI search', size: 24),
                    TextField(
                      onChanged: (value) => setSheetState(() => query = value),
                      decoration: const InputDecoration(
                        labelText: 'Search demo profiles',
                        hintText: 'Try hiking or cooking',
                      ),
                    ),
                    Expanded(
                      child: results.isEmpty
                          ? const Center(
                              child: DesignCopy(
                                'No profiles match this search.',
                              ),
                            )
                          : ListView(
                              children: [
                                for (final profile in results)
                                  ListTile(
                                    title: Text(profile.nameAndAge),
                                    subtitle: Text(profile.location),
                                    onTap: () =>
                                        Navigator.pop(context, profile),
                                  ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
    if (mounted && picked != null) openDiscoverProfile(context, picked);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(discoverProvider);
    final session = ref.read(discoverProvider.notifier);
    final poolSize = ref.watch(discoverPoolProvider).length;
    return DiscoverPage(
      title: 'Filters',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignHeading('Filters'),
          Column(
            spacing: 8,
            children: [
              for (final filter in DiscoverFilter.values)
                DesignRow(
                  title: filter.label,
                  subtitle: state.value(filter),
                  trailing: DesignCopy(
                    state.strict.contains(filter) ? 'Strict' : 'Flexible',
                    size: 13,
                  ),
                  onTap: () => _edit(filter, state),
                ),
              Semantics(
                toggled: state.signalsOnly,
                child: DesignRow(
                  title: 'Has Signals badge',
                  subtitle: '',
                  trailing: DesignSwitch(enabled: state.signalsOnly),
                  onTap: () => session.setSignals(!state.signalsOnly),
                ),
              ),
              Semantics(
                toggled: state.prioritiseNearby,
                child: DesignRow(
                  title: 'Prioritise nearby',
                  subtitle: 'Not a hard filter',
                  trailing: DesignSwitch(enabled: state.prioritiseNearby),
                  onTap: () => session.setNearby(!state.prioritiseNearby),
                ),
              ),
            ],
          ),
          DesignPanel(
            child: DesignProgress(
              poolSize == 0 ? 'Your pool: Empty' : 'Your pool: Balanced',
              '$poolSize people',
              (poolSize / 20).clamp(0, 1).toDouble(),
            ),
          ),
          if (poolSize == 0)
            DesignRow(
              title: 'See empty pool options',
              subtitle: '',
              onTap: () => context.push('/discover/ds-06'),
            ),
        ],
      ),
      footer: AppButton('AI search', onPressed: _search),
    );
  }
}
