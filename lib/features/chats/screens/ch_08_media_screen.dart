import '../../sheets/sheet_navigation.dart';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch08MediaScreen extends ConsumerStatefulWidget {
  const Ch08MediaScreen({this.image, super.key});
  final Uint8List? image;

  @override
  ConsumerState<Ch08MediaScreen> createState() => _Ch08MediaScreenState();
}

class _Ch08MediaScreenState extends ConsumerState<Ch08MediaScreen> {
  bool _once = true;
  String _caption = '';

  @override
  Widget build(BuildContext context) {
    final image = widget.image;
    return ChatPage(
      title: 'Media preview',
      body: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (image == null)
            ProfilePhoto(
              profile: ref
                  .watch(mockRepositoryProvider)
                  .discoverProfile('person-4'),
              height: 436,
            )
          else
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.memory(image, height: 436, fit: BoxFit.cover),
            ),
          Column(
            spacing: 8,
            children: [
              ChatToggle(
                'View once',
                subtitle: 'Disappears after it is opened',
                value: _once,
                onChanged: (value) => setState(() => _once = value),
              ),
              DesignRow(
                title: 'Voice note transcript',
                subtitle: '',
                onTap: () => openDesignSheet(context, 59),
              ),
              DesignRow(
                title: 'Add a caption',
                subtitle: _caption,
                onTap: () async {
                  final caption = await editDesignText(
                    context,
                    title: 'Add a caption',
                    initialValue: _caption,
                  );
                  if (mounted && caption != null)
                    setState(() => _caption = caption);
                },
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Message options',
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          showDragHandle: true,
          builder: (sheet) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(
                    image == null ? Icons.info_outline : Icons.check,
                  ),
                  title: Text(
                    image == null
                        ? (_once ? 'View once enabled' : 'Standard photo')
                        : 'Use photo',
                  ),
                  onTap: () {
                    Navigator.pop(sheet);
                    if (image != null)
                      Navigator.pop(context, ChatPhotoOptions(_caption, _once));
                  },
                ),
                if (image != null)
                  ListTile(
                    leading: const Icon(Icons.delete_outline),
                    title: const Text('Remove photo'),
                    onTap: () {
                      Navigator.pop(sheet);
                      Navigator.pop(
                        context,
                        const ChatPhotoOptions('', false, remove: true),
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
