import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_session.dart';

class Ch02ThreadScreen extends ConsumerStatefulWidget {
  const Ch02ThreadScreen({this.profileId, super.key});
  final String? profileId;

  @override
  ConsumerState<Ch02ThreadScreen> createState() => _Ch02ThreadScreenState();
}

class _Ch02ThreadScreenState extends ConsumerState<Ch02ThreadScreen> {
  final _controller = TextEditingController();
  final _messagesEnd = GlobalKey();
  Uint8List? _attachment;
  bool _picking = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send(String id) {
    final text = _controller.text.trim();
    final image = _attachment;
    if (text.isEmpty && image == null) return;
    ref
        .read(localMessagesProvider.notifier)
        .update(
          (messages) => Map.unmodifiable({
            ...messages,
            id: List<LocalChatMessage>.unmodifiable([
              ...?messages[id],
              LocalChatMessage(text, image: image),
            ]),
          }),
        );
    _controller.clear();
    setState(() => _attachment = null);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final anchor = _messagesEnd.currentContext;
      if (mounted && anchor != null)
        Scrollable.ensureVisible(anchor, alignment: .7);
    });
  }

  Future<void> _photo() async {
    if (_picking) return;
    _picking = true;
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200,
      );
      if (!mounted || photo == null) return;
      if (await photo.length() > 5 * 1024 * 1024) {
        if (mounted) showDiscoverMessage(context, 'Choose a photo under 5 MB.');
        return;
      }
      final data = await photo.readAsBytes();
      if (mounted) setState(() => _attachment = data);
    } on Exception {
      if (mounted)
        showDiscoverMessage(context, 'The photo could not be opened.');
    } finally {
      _picking = false;
    }
  }

  void _info(String title, String description) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(description),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    ),
  );

  Future<void> _suggest(String title, List<String> ideas) async {
    final selected = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(title),
        children: [
          for (final idea in ideas)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, idea),
              child: Text(idea),
            ),
        ],
      ),
    );
    if (mounted && selected != null) _controller.text = selected;
  }

  Future<void> _meeting(String id, bool open) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(open ? 'Clear open to meeting?' : 'Open to meeting?'),
        content: const Text('Save your preference for this demo conversation.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
    if (mounted && confirmed == true) {
      ref
          .read(openToMeetingProvider.notifier)
          .update(
            (ids) => Set.unmodifiable({
              ...ids.where((entry) => entry != id),
              if (!open) id,
            }),
          );
    }
  }

  void _preview() {
    final image = _attachment;
    if (image == null) {
      _info('Media preview', 'Choose a photo to preview it before sending.');
    } else {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Media preview'),
          content: Image.memory(image, fit: BoxFit.contain),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() => _attachment = null);
              },
              child: const Text('Remove'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Keep'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final profile = repo.discoverProfile(widget.profileId);
    final id = profile.person.id;
    final initial = repo.contactMessages[id] ?? const [];
    final sent = ref.watch(localMessagesProvider)[id] ?? const [];
    final open = ref.watch(openToMeetingProvider).contains(id);
    const openerIdeas = [
      'What’s the best thing you ate this week?',
      'Which Melbourne market should I try next?',
    ];

    return DiscoverPage(
      title: 'Chat',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DesignRow(
            title: profile.nameAndAge,
            subtitle: 'Online · Dating zone',
            leading: DiscoverInitial(profile.person.name[0]),
            trailing: const SizedBox.shrink(),
            onTap: () => openDiscoverProfile(context, profile),
          ),
          Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final message in initial)
                _ChatBubble(text: message.text, mine: message.fromCurrentUser),
              for (final message in sent)
                _ChatBubble(
                  text: message.text,
                  mine: true,
                  image: message.image,
                ),
              SizedBox(key: _messagesEnd),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DesignPill(
                'AI coach',
                onPressed: () => _suggest('AI coach', openerIdeas),
              ),
              DesignPill(
                'Call',
                onPressed: () => context.push('/chats/ch-03?profile=$id'),
              ),
              DesignPill(
                'Open to meeting',
                selected: open,
                onPressed: () => _meeting(id, open),
              ),
              DesignPill(
                'Game',
                onPressed: () => _suggest('Game', [
                  'Two truths and a lie?',
                  'Would you rather visit the beach or the mountains?',
                ]),
              ),
              DesignPill('Photo', onPressed: _photo),
            ],
          ),
          Column(
            spacing: 6,
            children: [
              AppButton(
                'Weak opener nudge with better ideas',
                primary: false,
                outlined: true,
                onPressed: () => _suggest('Better ideas', openerIdeas),
              ),
              AppButton(
                'Media preview',
                primary: false,
                outlined: true,
                onPressed: _preview,
              ),
              AppButton(
                'Verification request received',
                primary: false,
                outlined: true,
                onPressed: () => _info(
                  'Verification request received',
                  'Verification requests appear here in the demo.',
                ),
              ),
            ],
          ),
        ],
      ),
      footer: Row(
        spacing: 8,
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _send(id),
              decoration: InputDecoration(
                hintText: _attachment == null ? 'Message' : 'Photo attached',
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(
                    color: AppColors.outline,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(
                    color: AppColors.hot,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
          DecoratedBox(
            decoration: const ShapeDecoration(
              shape: CircleBorder(),
              gradient: AppColors.actionGradient,
            ),
            child: IconButton(
              tooltip: 'Send',
              color: Colors.white,
              constraints: const BoxConstraints.tightFor(width: 48, height: 48),
              icon: const Icon(Icons.send_outlined),
              onPressed: () => _send(id),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.text, required this.mine, this.image});
  final String text;
  final bool mine;
  final Uint8List? image;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: constraints.maxWidth * .78),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: mine ? null : AppColors.surface,
          gradient: mine ? AppColors.actionGradient : null,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(mine ? 18 : 6),
            bottomRight: Radius.circular(mine ? 6 : 18),
          ),
        ),
        child: Column(
          spacing: 6,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.memory(
                  image!,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const Text('Photo unavailable'),
                ),
              ),
            if (text.isNotEmpty)
              Text(
                text,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  color: Colors.white,
                  letterSpacing: 0,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
