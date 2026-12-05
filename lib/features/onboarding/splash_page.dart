import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/design_widgets.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );
  late final _glow = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  );
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_timer != null) return;
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    if (reducedMotion) {
      _entrance.value = 1;
    } else {
      _entrance.forward();
      _glow.repeat(reverse: true);
    }
    _timer = Timer(Duration(milliseconds: reducedMotion ? 350 : 3800), () {
      if (mounted) context.go('/onboarding/on-01');
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _entrance.dispose();
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = (MediaQuery.sizeOf(context).width * .35).clamp(112.0, 138.0);
    return Scaffold(
      body: DesignBackdrop(
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.sizeOf(context).height * .09,
            ),
            child: AnimatedBuilder(
              animation: Listenable.merge([_entrance, _glow]),
              builder: (context, _) {
                final logo = const Interval(
                  0,
                  .82,
                  curve: Curves.easeOut,
                ).transform(_entrance.value);
                final title = const Interval(
                  .32,
                  1,
                  curve: Curves.easeOut,
                ).transform(_entrance.value);
                final pulse = Curves.easeInOut.transform(_glow.value);
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 19,
                  children: [
                    Opacity(
                      opacity: logo,
                      child: Transform.scale(
                        scale: .9 + .1 * logo,
                        child: Container(
                          width: size,
                          height: size,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(size * .26),
                            border: Border.all(
                              color: AppColors.hot.withValues(alpha: .48),
                            ),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.rich,
                                AppColors.wine,
                                AppColors.maroon,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.pink.withValues(
                                  alpha: .14 + .13 * pulse,
                                ),
                                blurRadius: 16 + 18 * pulse,
                              ),
                            ],
                          ),
                          child: DesignIcon('heart-mark', size * .74),
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: title,
                      child: Transform.translate(
                        offset: Offset(0, 10 * (1 - title)),
                        child: Text.rich(
                          const TextSpan(
                            children: [
                              TextSpan(
                                text: 'Dating',
                                style: TextStyle(fontWeight: FontWeight.w800),
                              ),
                              TextSpan(text: ' App'),
                            ],
                          ),
                          style: TextStyle(
                            fontSize: (MediaQuery.sizeOf(context).width * .095)
                                .clamp(32, 39),
                            letterSpacing: -1.2,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
