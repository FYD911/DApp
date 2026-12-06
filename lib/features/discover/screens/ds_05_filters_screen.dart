import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/discover_models.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds05FiltersScreen extends ConsumerStatefulWidget {
  const Ds05FiltersScreen({
    this.openSearch = false,
    this.showSlowMode = false,
    super.key,
  });
  final bool openSearch;
  final bool showSlowMode;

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
          if (widget.showSlowMode)
            Semantics(
              toggled: state.slowMode,
              child: DesignRow(
                title: 'Slow Mode',
                subtitle: '3 people a day, 1 like',
                trailing: DesignSwitch(enabled: state.slowMode),
                onTap: () => session.setSlowMode(!state.slowMode),
              ),
            ),
          Column(
            spacing: 8,
            children: [
              for (final filter in DiscoverFilter.values)
                DesignRow(
                  title: filter.label,
                  verticalPadding: 7.5,
                  minHeight: 58,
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
                  verticalPadding: 7.5,
                  minHeight: 56,
                  subtitle: '',
                  trailing: DesignSwitch(enabled: state.signalsOnly),
                  onTap: () => session.setSignals(!state.signalsOnly),
                ),
              ),
              Semantics(
                toggled: state.prioritiseNearby,
                child: DesignRow(
                  title: 'Prioritise nearby',
                  verticalPadding: 7.5,
                  minHeight: 58,
                  subtitle: 'Not a hard filter',
                  trailing: DesignSwitch(enabled: state.prioritiseNearby),
                  onTap: () => session.setNearby(!state.prioritiseNearby),
                ),
              ),
            ],
          ),
          DesignPanel(
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  poolSize == 0 ? 'Your pool: Empty' : 'Your pool: Balanced',
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                Text(
                  poolSize == 0 ? '0 people' : '1,240 people',
                  key: const ValueKey('pool-count'),
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    color: AppColors.hot,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    fontVariations: [FontVariation('wght', 600)],
                    letterSpacing: 0,
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      key: const ValueKey('pool-progress'),
                      widthFactor: poolSize == 0 ? 0 : .56,
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: AppColors.actionGradient,
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                        child: SizedBox(height: 8),
                      ),
                    ),
                  ),
                ),
              ],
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
      footer: AppButton(
        'AI search',
        onPressed: () => context.push('/discover/ds-26'),
      ),
    );
  }
}
