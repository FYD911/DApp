import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/demo_models.dart';
import '../../../data/repositories/mock_repository.dart';

class On12PhotosScreen extends ConsumerStatefulWidget {
  const On12PhotosScreen({super.key});

  @override
  ConsumerState<On12PhotosScreen> createState() => _On12PhotosScreenState();
}

class _On12PhotosScreenState extends ConsumerState<On12PhotosScreen> {
  late final List<DemoProfile?> _slots;
  bool _invalid = false;

  @override
  void initState() {
    super.initState();
    final saved = ref.read(onboardingProvider)['photos']?.split('|');
    final profiles = ref.read(mockRepositoryProvider).profiles;
    final initial = saved == null
        ? profiles.take(4).toList()
        : [for (final id in saved) ...profiles.where((p) => p.id == id)];
    _slots = List.generate(
      9,
      (index) => index < initial.length ? initial[index] : null,
    );
  }

  void _continue() {
    final photos = _slots
        .whereType<DemoProfile>()
        .map((profile) => profile.id)
        .toList();
    if (photos.length < 6) {
      setState(() => _invalid = true);
      return;
    }
    ref.read(onboardingProvider.notifier).save({'photos': photos.join('|')});
    context.push('/onboarding/on-13');
  }

  Future<void> _pick(int index) async {
    final profiles = ref.read(mockRepositoryProvider).profiles;
    final current = _slots[index];
    final selection = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          children: [
            const DesignHeading('Choose a sample photo', size: 24),
            if (current != null)
              ListTile(
                title: const Text('Remove photo'),
                onTap: () => Navigator.pop(context, 'remove'),
              ),
            for (final profile in profiles.where(
              (profile) => !_slots.contains(profile),
            ))
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage(profile.photo),
                ),
                title: Text(profile.name),
                onTap: () => Navigator.pop(context, profile.id),
              ),
          ],
        ),
      ),
    );
    if (!mounted || selection == null) return;
    setState(() {
      _slots[index] = selection == 'remove'
          ? null
          : profiles.firstWhere((item) => item.id == selection);
      _invalid = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final gridSize =
        _slots.skip(6).any((photo) => photo != null) ||
            _slots.take(6).every((photo) => photo != null)
        ? 9
        : 6;
    return OnboardingScaffold(
      footerBottom: 16,
      title: 'Photos and coach',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Add your photos'),
          const DesignCopy('6 to 9 photos. AI suggests the best order.'),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: gridSize,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              mainAxisExtent: 150,
            ),
            itemBuilder: (context, index) => _PhotoSlot(
              number: index + 1,
              profile: _slots[index],
              onTap: () => _pick(index),
            ),
          ),
          if (_invalid)
            Text(
              'Choose 6 to 9 sample photos.',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () async {
              final result = await openDesignSheet(context, 26);
              if (mounted && result?.confirmed == true) await _pick(0);
            },
            child: const DesignNotice(
              'waitlist-spark',
              'Tip: put a clear smiling face first.',
            ),
          ),
        ],
      ),
      footer: AppButton('Personality quiz', onPressed: _continue),
    );
  }
}

class _PhotoSlot extends StatelessWidget {
  const _PhotoSlot({required this.number, this.profile, required this.onTap});
  final int number;
  final DemoProfile? profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: profile == null
        ? 'Add photo $number'
        : 'Photo of ${profile!.name} (sample)',
    child: Material(
      type: MaterialType.transparency,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: profile == null
            ? const CustomPaint(
                painter: _DashedPhotoBorder(),
                child: Center(child: DesignIcon('photo-add', 28)),
              )
            : DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomRight,
                    colors: [AppColors.rich, AppColors.deepPurple],
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) => Align(
                    alignment: Alignment.bottomCenter,
                    child: Opacity(
                      opacity: .55,
                      child: DesignIcon(
                        'photo-avatar',
                        constraints.maxWidth * .84,
                      ),
                    ),
                  ),
                ),
              ),
      ),
    ),
  );
}

class _DashedPhotoBorder extends CustomPainter {
  const _DashedPhotoBorder();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = (Offset.zero & size).deflate(1);
    final shape = Path()
      ..addRRect(RRect.fromRectAndRadius(bounds, const Radius.circular(17)));
    final paint = Paint()
      ..color = AppColors.outline
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (final outline in shape.computeMetrics()) {
      for (double start = 0; start < outline.length; start += 10) {
        canvas.drawPath(outline.extractPath(start, start + 6), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedPhotoBorder oldDelegate) => false;
}
