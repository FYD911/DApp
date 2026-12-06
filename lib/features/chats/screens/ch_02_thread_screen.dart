import '../../sheets/sheet_navigation.dart';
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
import '../chat_widgets.dart';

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
  bool _viewOnce = false;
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
              LocalChatMessage(
                text,
                image: image,
                viewOnce: image != null && _viewOnce,
              ),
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
      if (mounted)
        setState(() {
          _attachment = data;
          _viewOnce = false;
        });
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

  Future<void> _preview() async {
    final options = await context.push<ChatPhotoOptions>(
      '/chats/ch-08',
      extra: _attachment,
    );
    if (!mounted || options == null) return;
    setState(() {
      if (options.remove) {
        _attachment = null;
        _viewOnce = false;
      } else {
        if (options.caption.isNotEmpty) _controller.text = options.caption;
        _viewOnce = options.viewOnce;
      }
    });
  }

  Future<void> _openCoach() async {
    final draft = await context.push<String>('/chats/ch-12?draft=1');
    if (mounted && draft != null) _controller.text = draft;
  }

  Future<void> _showConversationMenu(String id) async {
    final route = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final (label, route) in [
              ('Match options', '/chats/ch-06?profile=$id'),
              ('Conversation settings', '/chats/ch-10?profile=$id'),
              ('Chaperone', '/chats/ch-05'),
              ('Group call', '/chats/ch-09'),
              ('Chat export', '/chats/ch-18'),
              ('New group chat', '/chats/ch-20'),
              ('Team inbox', '/chats/ch-16'),
            ])
              ListTile(
                title: Text(label),
                onTap: () => Navigator.pop(sheet, route),
              ),
          ],
        ),
      ),
    );
    if (mounted && route != null) context.push(route);
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final profile = repo.discoverProfile(widget.profileId);
    final id = profile.person.id;
    final initial = repo.contactMessages[id] ?? const [];
    final sent = ref.watch(localMessagesProvider)[id] ?? const [];
    final open = ref.watch(openToMeetingProvider).contains(id);
    final theme = ref.watch(chatThemesProvider)[id];
    final outgoingColor = theme == null || theme == 'Rose'
        ? null
        : chatPalette[theme];
    const openerIdeas = [
      'What’s the best thing you ate this week?',
      'Which Melbourne market should I try next?',
    ];

    return ChatPage(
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
            onTap: () => _showConversationMenu(id),
          ),
          Stack(
            children: [
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final message in initial)
                    ChatBubble(
                      text: message.text,
                      mine: message.fromCurrentUser,
                      outgoingColor: outgoingColor,
                    ),
                  for (final message in sent)
                    GestureDetector(
                      onLongPress: () async {
                        final result = await openDesignSheet(
                          context,
                          10,
                          title: message.image == null
                              ? 'Remove this message?'
                              : null,
                        );
                        if (!mounted || result?.confirmed != true) return;
                        ref
                            .read(localMessagesProvider.notifier)
                            .update(
                              (messages) => {
                                ...messages,
                                id: [...?messages[id]]..remove(message),
                              },
                            );
                      },
                      child: ChatBubble(
                        text: message.text,
                        mine: true,
                        image: message.image,
                        viewOnce: message.viewOnce,
                        outgoingColor: outgoingColor,
                      ),
                    ),
                ],
              ),
              Positioned(bottom: 0, child: SizedBox(key: _messagesEnd)),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                DesignPill('AI coach', onPressed: _openCoach),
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
                  onPressed: () => context.push('/chats/ch-04'),
                ),
                DesignPill('Photo', onPressed: _photo),
              ],
            ),
          ),
          Column(
            spacing: 6,
            children: [
              AppButton(
                'Weak opener nudge with better ideas',
                primary: false,
                outlined: true,
                minHeight: 53,
                onPressed: () => _suggest('Better ideas', openerIdeas),
              ),
              AppButton(
                'Media preview',
                primary: false,
                outlined: true,
                minHeight: 53,
                onPressed: _preview,
              ),
              AppButton(
                'Verification request received',
                primary: false,
                outlined: true,
                minHeight: 53,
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
              icon: const DesignIcon('chat-send', 18),
              onPressed: () => _send(id),
            ),
          ),
        ],
      ),
    );
  }
}
