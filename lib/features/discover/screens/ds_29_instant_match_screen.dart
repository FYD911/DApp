import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../discover_extras_state.dart';
import '../discover_widgets.dart';

class Ds29InstantMatchScreen extends ConsumerStatefulWidget {
  const Ds29InstantMatchScreen({super.key});
  @override
  ConsumerState<Ds29InstantMatchScreen> createState() =>
      _Ds29InstantMatchScreenState();
}

class _Ds29InstantMatchScreenState
    extends ConsumerState<Ds29InstantMatchScreen> {
  String _zone = 'Dating';
  int _token = DateTime.now().millisecondsSinceEpoch;
  late final Timer _rotation;

  @override
  void initState() {
    super.initState();
    _rotation = Timer.periodic(const Duration(seconds: 60), (_) {
      setState(() => _token = DateTime.now().millisecondsSinceEpoch);
    });
  }

  @override
  void dispose() {
    _rotation.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DiscoverPage(
    title: 'Instant Match',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: QrImageView(
                data: 'dtm-demo:instant-match:$_zone:$_token',
                size: 220,
                semanticsLabel: 'Sample Instant Match QR code',
                eyeStyle: const QrEyeStyle(
                  eyeShape: QrEyeShape.square,
                  color: AppColors.dark,
                ),
                dataModuleStyle: const QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: AppColors.dark,
                ),
              ),
            ),
          ),
        ),
        const DesignCopy(
          'Met someone? Let them scan this. Both of you must be verified. The code changes every 60 seconds.',
          align: TextAlign.center,
        ),
        Wrap(
          spacing: 8,
          children: [
            for (final zone in ['Dating', 'Friendship'])
              DesignPill(
                zone,
                selected: _zone == zone,
                onPressed: () => setState(() => _zone = zone),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Instant Match confirmed',
      onPressed: () {
        ref.read(instantMatchProvider.notifier).state = InstantMatch(
          _zone,
          DateTime.now(),
        );
        context.push('/discover/ds-30');
      },
    ),
  );
}
