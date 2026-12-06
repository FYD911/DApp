import '../../sheets/sheet_navigation.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_widgets.dart';

class Ch03CallScreen extends ConsumerStatefulWidget {
  const Ch03CallScreen({this.profileId, super.key});
  final String? profileId;
  @override
  ConsumerState<Ch03CallScreen> createState() => _Ch03CallScreenState();
}

class _Ch03CallScreenState extends ConsumerState<Ch03CallScreen> {
  int _elapsed = 252;
  bool _muted = false;
  bool _video = false;
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => _elapsed++),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _endCall() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(MainTab.chats.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = ref
        .watch(mockRepositoryProvider)
        .discoverProfile(widget.profileId)
        .person
        .name;
    final minutes = (_elapsed ~/ 60).toString().padLeft(2, '0');
    final seconds = (_elapsed % 60).toString().padLeft(2, '0');
    return ChatPage(
      footerLift: 6,
      title: 'Call',
      body: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Column(
          spacing: 14,
          children: [
            Container(
              width: 140,
              height: 140,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppColors.hot, AppColors.rich],
                ),
              ),
              child: Text(
                name[0],
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0,
                ),
              ),
            ),
            Column(
              spacing: 9,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                Text(
                  '$minutes:$seconds',
                  style: const TextStyle(
                    color: AppColors.muted,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      footer: Row(
        spacing: 18,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _CallButton(
            label: _muted ? 'Unmute' : 'Mute',
            icon: _muted ? Icons.mic_off_outlined : Icons.mic_none,
            active: _muted,
            onPressed: () => setState(() => _muted = !_muted),
          ),
          _CallButton(
            label: _video ? 'Turn off video' : 'Video',
            icon: _video ? Icons.videocam : Icons.videocam_outlined,
            active: _video,
            onPressed: () => setState(() => _video = !_video),
          ),
          _CallButton(
            label: 'End call',
            icon: Icons.call_outlined,
            end: true,
            onPressed: _endCall,
            onLongPress: () async {
              final result = await openDesignSheet(context, 11);
              if (mounted && result?.action == 1) _endCall();
            },
          ),
        ],
      ),
    );
  }
}

class _CallButton extends StatelessWidget {
  const _CallButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.onLongPress,
    this.active = false,
    this.end = false,
  });
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;
  final bool active;
  final bool end;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPress: onLongPress,
    child: DecoratedBox(
      decoration: ShapeDecoration(
        shape: const CircleBorder(),
        gradient: end ? AppColors.actionGradient : null,
        color: end
            ? null
            : (active ? const Color(0x40ffffff) : const Color(0x2effffff)),
      ),
      child: IconButton(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon),
        color: Colors.white,
        constraints: const BoxConstraints.tightFor(width: 60, height: 60),
      ),
    ),
  );
}
