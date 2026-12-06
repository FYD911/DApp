import 'sheet_spec.dart';

const sheetBatch2 = <int, SheetSpec>{
  11: SheetSpec(
    background: '/chats/ch-03',
    title: 'Ava is calling',
    detail: 'Video call · Dating',
    icon: 'sheet-11',
    scrimAlpha: 173,
    actions: ['Answer', 'Decline'],
    outlinedSecond: true,
    sections: [
      SheetSection(SheetSectionKind.avatar, entries: [('A', '')]),
    ],
  ),
  12: SheetSpec(
    background: '/chats/ch-04',
    title: 'Ava invited you to a game',
    detail: 'Two truths and a lie · 5 minutes',
    icon: 'sheet-03',
    scrimAlpha: 163,
    actions: ['Play', 'Later'],
  ),
  13: SheetSpec(
    background: '/chats/ch-02',
    title: 'Open to meeting Ava?',
    detail: 'We only tell her if she says yes too.',
    icon: 'sheet-13',
    scrimAlpha: 173,
    actions: ['Yes, open to meeting', 'Not yet'],
    sections: [
      SheetSection(
        SheetSectionKind.notice,
        entries: [('Meet in public first. Share your date with a friend.', '')],
      ),
    ],
  ),
  14: SheetSpec(
    background: '/plans/pl-04',
    title: 'Cancel coffee with Ava?',
    detail: 'We tell her kindly. Add a note if you like.',
    icon: 'sheet-04',
    scrimAlpha: 173,
    actions: ['Cancel plan', 'Keep plan'],
    sections: [
      SheetSection(
        SheetSectionKind.note,
        entries: [('Note (optional)', 'So sorry, work came up. Next week?')],
        alternate: true,
      ),
    ],
  ),
  15: SheetSpec(
    background: '/plans/pl-04',
    title: 'Pick a new time',
    detail: 'Ava has to agree to the new time.',
    icon: 'sheet-13',
    scrimAlpha: 173,
    actions: ['Send new time', 'Cancel the plan instead', 'Back'],
    outlinedSecond: true,
    sections: [
      SheetSection(
        SheetSectionKind.chips,
        entries: [
          ('Sat 10:30', ''),
          ('Sat 2 pm', ''),
          ('Sun 11 am', ''),
          ('Sun 4 pm', ''),
        ],
        selected: 2,
        alternate: true,
      ),
    ],
  ),
  16: SheetSpec(
    background: '/plans/pl-22',
    title: 'Higher Ground',
    detail: 'Cafe · CBD · open until 4 pm',
    icon: 'sheet-16',
    scrimAlpha: 173,
    actions: ['Book a table', 'Close'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [
          ('Address', '650 Little Bourke St'),
          ('Good for', 'Quiet tables, step-free'),
          ('From each of you', '2 km'),
        ],
      ),
    ],
  ),
  17: SheetSpec(
    background: '/safety/sf-05',
    title: 'Share with who?',
    detail: 'They see who, where and when. Not your chats.',
    icon: 'sheet-17',
    scrimAlpha: 173,
    actions: ['Share', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [('Mum', '+61 4…'), ('Mia', '+61 4…'), ('Add a contact', '')],
        selected: 0,
      ),
    ],
  ),
  18: SheetSpec(
    background: '/marriage/mr-03',
    title: 'Ali suggests a next step',
    detail: 'Voice or video call this weekend.',
    icon: 'sheet-02',
    scrimAlpha: 186,
    actions: ['Accept', 'Not yet'],
    sections: [
      SheetSection(
        SheetSectionKind.quote,
        entries: [('"Would you like to talk this weekend?"', '')],
        alternate: true,
      ),
    ],
  ),
  19: SheetSpec(
    background: '/marriage/mr-10',
    title: 'Ali asks for a chaperone',
    detail: 'His sister can read your chat for 14 days.',
    icon: 'sheet-17',
    scrimAlpha: 186,
    actions: ['Allow', 'Decline'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [('Who', 'Sana (sister)'), ('Access', 'Read only')],
      ),
    ],
  ),
  20: SheetSpec(
    background: '/marriage/mr-02',
    title: 'Ali asks to see your photos',
    detail: 'Your photos unblur for him only. You can undo any time.',
    icon: 'sheet-07',
    scrimAlpha: 186,
    actions: ['Reveal to Ali', 'Not now'],
  ),
};
