import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';

class Pr06PremiumScreen extends StatelessWidget {
  const Pr06PremiumScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Premium",
    body: ScreenColumn(
      children: [
        const DesignHeading('Choose your plan'),
        for (final (tier, features) in const [
          (
            'Plus',
            ['Unlimited likes', 'See who liked you', 'Rewind', 'Incognito'],
          ),
          (
            'Premium',
            ['Everything in Plus', 'Pro profile build', 'Daily Picks priority'],
          ),
        ])
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => context.push('/profile/pr-18?plan=$tier'),
            child: DesignPanel(
              strong: tier == 'Plus',
              child: ScreenColumn(
                gap: 10,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Text(
                          tier,
                          style: const TextStyle(
                            fontSize: 18,
                            height: 23 / 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Text(
                        r'A$[PRICE]/mo',
                        style: TextStyle(
                          color: AppColors.hot,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          height: 21 / 16,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  ),
                  for (final feature in features)
                    Row(
                      spacing: 8,
                      children: [
                        const Icon(Icons.check, size: 16, color: AppColors.hot),
                        Expanded(
                          child: Text(
                            feature,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 18 / 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        const DesignCopy(
          'Safety tools are free on every plan. Cancel in 2 taps.',
          size: 13,
        ),
      ],
    ),
    footer: AppButton(
      "Offers and free trial",
      onPressed: () => context.push('/profile/pr-18'),
    ),
  );
}
