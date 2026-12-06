import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr19StudentScreen extends ConsumerStatefulWidget {
  const Pr19StudentScreen({super.key});
  @override
  ConsumerState<Pr19StudentScreen> createState() => _Pr19StudentScreenState();
}

class _Pr19StudentScreenState extends ConsumerState<Pr19StudentScreen> {
  final _email = TextEditingController();
  String? _error;
  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final verified = ref.watch(profileStudentProvider);
    return ProfilePage(
      title: 'Student verification',
      body: ScreenColumn(
        children: [
          const DesignHeading('Student badge'),
          DesignField(
            label: 'University email',
            hint: 'zara@student.monash.edu',
            controller: _email,
            keyboard: TextInputType.emailAddress,
            error: _error,
          ),
          DesignCopy(
            verified
                ? 'Student badge verified.'
                : 'We send a code. Your email is never shown.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton(
        'Signals',
        onPressed: () async {
          if (verified) {
            showChatNotice(context, 'Signals', '5 of 7 this month');
            return;
          }
          if (!RegExp(
            r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
          ).hasMatch(_email.text.trim())) {
            setState(() => _error = 'Enter a valid university email.');
            return;
          }
          setState(() => _error = null);
          final code = await editDesignText(
            context,
            title: 'Enter demo code 123456',
            initialValue: '',
          );
          if (!mounted || code == null) return;
          if (code == '123456') {
            ref.read(profileStudentProvider.notifier).state = true;
            ref
                .read(profileBadgeProvider.notifier)
                .update((badges) => {...badges, 'Student'});
            showChatNotice(
              context,
              'Signals',
              'Student badge verified. You have 5 of 7 Signals this month.',
            );
          } else {
            setState(() => _error = 'That code did not match. Try 123456.');
          }
        },
      ),
    );
  }
}
