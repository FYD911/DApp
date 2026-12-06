import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/design_widgets.dart';
import '../../data/models/discover_models.dart';

const discoverHome = '/discover/ds-01';

enum MainTab {
  discover('Discover', discoverHome, Icons.explore_outlined),
  likes('Likes', '/likes/lk-01', Icons.favorite_border_rounded),
  chats('Chats', '/chats/ch-01', Icons.chat_bubble_outline_rounded),
  coaching('Coaching', '/coaching/co-01', Icons.book_outlined),
  plans('Plans', '/plans/pl-01', Icons.calendar_today_outlined),
  profile('Profile', '/profile/pr-01', Icons.person_outline_rounded);

  const MainTab(this.label, this.path, this.icon);
  final String label;
  final String path;
  final IconData icon;
}

class MainTabShell extends StatelessWidget {
  const MainTabShell({required this.location, required this.child, super.key});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final showNav = MainTab.values.any((tab) => tab.path == location);
    final hasFullWidthFooter =
        !showNav &&
        (location.startsWith('/chats/') ||
            location.startsWith('/communities/') ||
            location.startsWith('/plans/') ||
            location == '/profile/pr-27' ||
            location == '/profile/pr-10' ||
            location == '/profile/pr-16' ||
            location == '/settings/st-02' ||
            location == '/settings/st-03');
    return Scaffold(
      body: DesignBackdrop(
        child: SafeArea(
          bottom: !showNav && !hasFullWidthFooter,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: hasFullWidthFooter || location.startsWith('/venue/')
                    ? double.infinity
                    : 500,
              ),
              child: child,
            ),
          ),
        ),
      ),
      bottomNavigationBar: !showNav
          ? null
          : Material(
              color: AppColors.wine,
              child: SafeArea(
                top: false,
                child: Center(
                  heightFactor: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: AppColors.outline),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
                        child: Row(
                          children: [
                            for (final tab in MainTab.values)
                              Expanded(
                                child: _TabButton(
                                  tab: tab,
                                  selected: location == tab.path,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({required this.tab, required this.selected});
  final MainTab tab;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.hot : AppColors.muted;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.go(tab.path),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 3,
            children: [
              if (tab == MainTab.chats)
                SvgPicture.asset(
                  'assets/icons/space-coffee.svg',
                  width: 22,
                  height: 22,
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                  excludeFromSemantics: true,
                )
              else
                Icon(tab.icon, color: color, size: 22),
              Text(
                tab.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w500,
                  fontSize: 11,
                  fontVariations: const [FontVariation('wght', 500)],
                  letterSpacing: 0,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TabRootLogo extends StatelessWidget {
  const TabRootLogo({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(9),
    child: DesignIcon('discover-brand', 26),
  );
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({
    required this.title,
    required this.body,
    this.footer,
    this.footerBand = false,
    this.footerBandColor = AppColors.dark,
    this.footerBandPadding,
    this.footerLift = 0,
    this.stackedFooter = false,
    this.topLevel = false,
    this.headerTopPadding = 24,
    this.bodyTopPadding = 8,
    this.titleMaxWidth,
    this.titleFontSize = 17,
    this.hasHeroIcon = false,
    this.leading,
    this.trailing,
    super.key,
  });

  final String title;
  final Widget body;
  final Widget? footer;
  final bool footerBand;
  final Color footerBandColor;
  final EdgeInsets? footerBandPadding;
  final double footerLift;
  final bool stackedFooter;
  final bool topLevel;
  final double headerTopPadding;
  final double bodyTopPadding;
  final double? titleMaxWidth;
  final double titleFontSize;
  final bool hasHeroIcon;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _PageWidth(
        child: DesignTopBar(
          title: title,
          topPadding: headerTopPadding,
          titleMaxWidth: titleMaxWidth,
          titleFontSize: titleFontSize,
          leading: topLevel ? const TabRootLogo() : leading,
          trailing: trailing,
          onBack: topLevel
              ? null
              : () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    final path = GoRouterState.of(context).uri.path;
                    context.go(switch (path.split('/').elementAtOrNull(1)) {
                      'likes' => MainTab.likes.path,
                      'chats' => MainTab.chats.path,
                      'plans' => MainTab.plans.path,
                      'profile' || 'safety' => MainTab.profile.path,
                      'settings' when path != '/settings/st-01' =>
                        '/settings/st-01',
                      'settings' => MainTab.profile.path,
                      'coaching' => MainTab.coaching.path,
                      'host' when path != '/host/ht-01' => '/host/ht-01',
                      'host' => '/profile/pr-08',
                      'helper' => '/marriage/mr-06',
                      'notifications' => '/settings/st-04',
                      'marriage' || 'family' => MainTab.profile.path,
                      'communities' when path != '/communities/cm-01' =>
                        '/communities/cm-01',
                      _ => discoverHome,
                    });
                  }
                },
        ),
      ),
      Expanded(
        child: DesignEntry(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              18,
              designBodyTopPadding(
                bodyTopPadding,
                hasHeroIcon: topLevel || hasHeroIcon,
              ),
              18,
              20,
            ),
            child: _PageWidth(maxWidth: 464, child: body),
          ),
        ),
      ),
      if (footer != null)
        if (footerBand || stackedFooter)
          ColoredBox(
            color: footerBandColor,
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.paddingOf(context).bottom,
              ),
              child: _PageWidth(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 78),
                  child: Align(
                    heightFactor: 1,
                    child: Padding(
                      padding:
                          footerBandPadding ??
                          (stackedFooter
                              ? _standardFooterPadding
                              : EdgeInsets.fromLTRB(
                                  20,
                                  9 - footerLift,
                                  20,
                                  9 + footerLift,
                                )),
                      child: footer!,
                    ),
                  ),
                ),
              ),
            ),
          )
        else
          Padding(padding: _standardFooterPadding, child: footer!),
    ],
  );
}

const _standardFooterPadding = EdgeInsets.fromLTRB(20, 12, 20, 16);

class _PageWidth extends StatelessWidget {
  const _PageWidth({required this.child, this.maxWidth = 500});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Align(
    heightFactor: 1,
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: SizedBox(width: double.infinity, child: child),
    ),
  );
}

class ProfilePhoto extends StatelessWidget {
  const ProfilePhoto({
    required this.profile,
    required this.height,
    this.radius = 24,
    this.overlay,
    this.cropPortrait = false,
    this.background,
    this.portraitOpacity = .38,
    this.portraitColor,
    super.key,
  });

  final DiscoverProfile profile;
  final double height;
  final double radius;
  final Widget? overlay;
  final bool cropPortrait;
  final Gradient? background;
  final double portraitOpacity;
  final Color? portraitColor;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Semantics(
            image: true,
            label: 'Sample portrait of ${profile.person.name}',
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient:
                    background ??
                    const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.rich,
                        AppColors.surfaceStrong,
                        AppColors.deepPurple,
                      ],
                      stops: [0, .45, 1],
                    ),
              ),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: FractionallySizedBox(
                  widthFactor: .7,
                  child: cropPortrait
                      ? OverflowBox(
                          maxHeight: double.infinity,
                          minHeight: 0,
                          alignment: Alignment.bottomCenter,
                          child: _SamplePortrait(
                            portraitOpacity,
                            portraitColor,
                          ),
                        )
                      : _SamplePortrait(portraitOpacity, portraitColor),
                ),
              ),
            ),
          ),
          if (overlay != null) overlay!,
        ],
      ),
    ),
  );
}

class _SamplePortrait extends StatelessWidget {
  const _SamplePortrait(this.opacity, this.color);

  final double opacity;
  final Color? color;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 200 / 240,
    child: Opacity(
      opacity: opacity,
      child: SvgPicture.asset(
        'assets/icons/photo-avatar.svg',
        colorFilter: color == null
            ? null
            : ColorFilter.mode(color!, BlendMode.srcIn),
        fit: BoxFit.contain,
        alignment: Alignment.bottomCenter,
      ),
    ),
  );
}

class DiscoverInitial extends StatelessWidget {
  const DiscoverInitial(
    this.initial, {
    this.size = 44,
    this.fontSize = 17,
    this.gradient = const LinearGradient(
      colors: [AppColors.rich, AppColors.deepPurple],
    ),
    super.key,
  });

  final String initial;
  final double size;
  final double fontSize;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, gradient: gradient),
      child: Text(
        initial,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
        ),
      ),
    ),
  );
}

class DiscoverProfileTile extends StatelessWidget {
  const DiscoverProfileTile(this.profile, {required this.height, super.key});

  final DiscoverProfile profile;
  final double height;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => openDiscoverProfile(context, profile),
    borderRadius: BorderRadius.circular(20),
    child: ProfilePhoto(
      profile: profile,
      height: height,
      radius: 20,
      cropPortrait: true,
      overlay: Align(
        alignment: Alignment.bottomLeft,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            profile.nameAndAge,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
            ),
          ),
        ),
      ),
    ),
  );
}

class ProfileSwipeCard extends StatelessWidget {
  const ProfileSwipeCard({
    required this.profile,
    required this.height,
    required this.onPass,
    required this.onLike,
    this.swipeEnabled = false,
    this.lowerDetails = false,
    super.key,
  });

  final DiscoverProfile profile;
  final double height;
  final VoidCallback onPass;
  final VoidCallback onLike;
  final bool swipeEnabled;
  final bool lowerDetails;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onHorizontalDragEnd: swipeEnabled
        ? (details) {
            final velocity = details.primaryVelocity ?? 0;
            if (velocity < -150) onPass();
            if (velocity > 150) onLike();
          }
        : null,
    child: ProfilePhoto(
      profile: profile,
      height: height,
      radius: 28,
      overlay: Stack(
        children: [
          Positioned(
            top: 14,
            left: 14,
            child: DecoratedBox(
              decoration: const ShapeDecoration(
                gradient: AppColors.actionGradient,
                shape: StadiumBorder(),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: Text(
                  '${profile.match}% match',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: lowerDetails ? 84 : 86,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: lowerDetails ? 0 : 4,
              children: [
                if (lowerDetails)
                  Text(
                    profile.nameAndAge,
                    style: const TextStyle(
                      fontSize: 28,
                      height: 35 / 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0,
                    ),
                  )
                else
                  DesignHeading(profile.nameAndAge),
                Row(
                  spacing: 6,
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.text,
                      size: 15,
                    ),
                    Flexible(
                      child: lowerDetails
                          ? Text(
                              profile.location,
                              style: const TextStyle(
                                fontSize: 13,
                                height: 16 / 13,
                                color: AppColors.text,
                              ),
                            )
                          : DesignCopy(profile.location, size: 13),
                    ),
                  ],
                ),
                if (lowerDetails) ...[
                  const SizedBox(height: 6),
                  Text(
                    profile.matchReason ?? profile.person.bio,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 16 / 13,
                      color: AppColors.text,
                    ),
                  ),
                ] else
                  DesignCopy(
                    profile.matchReason ?? profile.person.bio,
                    size: 14,
                  ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: lowerDetails
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              spacing: 16,
              children: [
                DiscoverAction(
                  label: 'Pass',
                  icon: const Icon(Icons.close_rounded),
                  onPressed: onPass,
                ),
                DiscoverAction(
                  label: 'Like',
                  icon: const Icon(Icons.favorite_border_rounded),
                  onPressed: onLike,
                  primary: true,
                ),
                DiscoverAction(
                  label: 'Open profile',
                  icon: SvgPicture.asset(
                    'assets/icons/space-coffee.svg',
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  onPressed: () => openDiscoverProfile(context, profile),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class DiscoverAction extends StatelessWidget {
  const DiscoverAction({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.primary = false,
    super.key,
  });

  final String label;
  final Widget icon;
  final VoidCallback onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: ShapeDecoration(
      color: primary ? null : AppColors.surface,
      gradient: primary ? AppColors.actionGradient : null,
      shape: const CircleBorder(),
    ),
    child: IconButton(
      tooltip: label,
      onPressed: onPressed,
      iconSize: primary ? 30 : 24,
      constraints: BoxConstraints.tightFor(
        width: primary ? 64 : 56,
        height: primary ? 64 : 56,
      ),
      color: AppColors.text,
      icon: icon,
    ),
  );
}

void openDiscoverProfile(BuildContext context, DiscoverProfile profile) {
  context.push(
    Uri(
      path: '/discover/ds-04',
      queryParameters: {'profile': profile.person.id},
    ).toString(),
  );
}

void showDiscoverMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
