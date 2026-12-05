import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';

class On33RequiredDetailsScreen extends ConsumerStatefulWidget {
  const On33RequiredDetailsScreen({super.key});

  @override
  ConsumerState<On33RequiredDetailsScreen> createState() =>
      _On33RequiredDetailsScreenState();
}

class _On33RequiredDetailsScreenState
    extends ConsumerState<On33RequiredDetailsScreen> {
  late final _goal = TextEditingController(
    text: ref.read(onboardingProvider)['goal'],
  );
  late final _children = TextEditingController(
    text: ref.read(onboardingProvider)['children'],
  );

  @override
  void initState() {
    super.initState();
    _goal.addListener(_refresh);
    _children.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _goal.dispose();
    _children.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final goal = _goal.text.trim();
    final children = _children.text.trim();
    final remaining = (goal.isEmpty ? 1 : 0) + (children.isEmpty ? 1 : 0);
    return OnboardingScaffold(
      title: 'Required details gate',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DesignProgress('Almost there', '$remaining left', 1 - remaining * .1),
          const DesignHeading('Two quick questions'),
          const DesignCopy('We need these before you can send likes.'),
          DesignField(
            label: 'What are you looking for?',
            hint: 'Long-term',
            controller: _goal,
          ),
          DesignField(
            label: 'Do you want children?',
            hint: 'Open to it',
            controller: _children,
          ),
        ],
      ),
      footer: remaining == 0
          ? AppButton(
              'Save details',
              onPressed: () {
                ref.read(onboardingProvider.notifier).save({
                  'goal': goal,
                  'children': children,
                });
                context.push('/onboarding/complete');
              },
            )
          : AppButton(
              'Service outage',
              onPressed: () => context.push('/onboarding/on-30'),
            ),
    );
  }
}
