import 'sheet_spec.dart';

const sheetBatch6 = <int, SheetSpec>{
  51: SheetSpec(
    background: '/onboarding/on-07',
    title: 'You\'re 29',
    detail: 'Born 14 March 1997. You can change this once.',
    icon: 'sheet-51',
    scrimAlpha: 191,
    actions: ['Confirm', 'Edit'],
  ),
  52: SheetSpec(
    background: '/profile/pr-22',
    title: 'Voice story',
    detail: 'Up to 20 seconds about this photo.',
    icon: 'sheet-52',
    scrimAlpha: 173,
    actions: ['Save', 'Discard'],
    sections: [
      SheetSection(
        SheetSectionKind.preview,
        entries: [('sheet-voice-record', '')],
        alternate: true,
      ),
      SheetSection(SheetSectionKind.footnote, entries: [('0:08 / 0:20', '')]),
    ],
  ),
  53: SheetSpec(
    background: '/chats/ch-06',
    title: 'Delete or unmatch?',
    detail: '',
    icon: 'sheet-53',
    scrimAlpha: 173,
    actions: ['Continue', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('Delete chat for me', 'Ava keeps her copy'),
          ('Unmatch for both', ''),
        ],
        selected: 0,
      ),
    ],
  ),
  54: SheetSpec(
    background: '/discover/ds-01',
    title: 'Welcome to Dating to Marry',
    detail: '60 seconds on how it works. Replay in Settings.',
    icon: 'sheet-54',
    scrimAlpha: 158,
    actions: ['Play', 'Skip'],
    sections: [
      SheetSection(
        SheetSectionKind.preview,
        entries: [('sheet-video-player', '')],
      ),
    ],
  ),
  55: SheetSpec(
    background: '/coaching/co-02',
    title: 'Finish the last task first',
    detail: 'Values quiz unlocks after Week 1.',
    icon: 'sheet-33',
    scrimAlpha: 158,
    actions: ['Go to Week 1', 'Close'],
  ),
  56: SheetSpec(
    background: '/coaching/co-10',
    title: 'Share your result',
    detail: '',
    icon: 'sheet-56',
    scrimAlpha: 158,
    actions: ['Share', 'Close'],
    sections: [
      SheetSection(
        SheetSectionKind.quote,
        entries: [('Good Listener', ''), ('Week 2 complete', '')],
        alternate: true,
      ),
    ],
  ),
  57: SheetSpec(
    background: '/chats/ch-21',
    title: 'Where is this going?',
    detail: '',
    icon: 'sheet-47',
    scrimAlpha: 173,
    actions: ['Continue', 'Not now'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('Ask her out', 'With ideas from her profile'),
          ('End kindly', 'We send a polite note'),
        ],
        selected: 0,
      ),
    ],
  ),
  58: SheetSpec(
    background: '/chats/ch-21',
    title: 'End this chat?',
    detail: 'Closed for both. Kept in Hidden.',
    icon: 'sheet-53',
    scrimAlpha: 173,
    actions: ['End chat', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.quote,
        entries: [
          (
            '"Thanks for chatting, I do not think we are a match. Good luck!"',
            '',
          ),
        ],
      ),
    ],
  ),
  59: SheetSpec(
    background: '/chats/ch-08',
    title: 'Voice note',
    detail: '0:18',
    icon: 'sheet-52',
    scrimAlpha: 173,
    actions: ['Close'],
    sections: [
      SheetSection(
        SheetSectionKind.quote,
        entries: [('"Hey! Just saw your message, Saturday works for me."', '')],
      ),
    ],
  ),
  60: SheetSpec(
    background: '/likes/lk-08',
    title: 'Saved for later',
    detail: 'Ava comes back in about a week.',
    icon: 'sheet-60',
    scrimAlpha: 173,
    actions: ['OK'],
  ),
};
