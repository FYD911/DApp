import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter/services.dart';

class Pr20YearReviewScreen extends StatelessWidget {
  const Pr20YearReviewScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Year in review",
    body: ScreenColumn(
      children: [
        Container(
          height: 300,
          alignment: Alignment.bottomLeft,
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.maroon, AppColors.rich, AppColors.purple],
              stops: [0, .52, 1],
            ),
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              DesignCopy('Your 2026', size: 14),
              Text(
                '24 matches, 6 dates,\n1 Sunday regular',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
        ),
        DesignRow(
          title: 'Share',
          subtitle: '',
          onTap: () async {
            await Clipboard.setData(
              const ClipboardData(
                text: 'Your 2026 · 24 matches, 6 dates, 1 Sunday regular',
              ),
            );
            if (context.mounted)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Year in review copied.')),
              );
          },
        ),
      ],
    ),
    footer: AppButton(
      "Challenges and streaks",
      onPressed: () => context.push('/profile/pr-21'),
    ),
  );
}
