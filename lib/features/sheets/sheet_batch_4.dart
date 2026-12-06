import 'sheet_spec.dart';

const sheetBatch4 = <int, SheetSpec>{
  31: SheetSpec(
    background: '/discover/ds-03',
    title: 'How Discover works',
    detail: '',
    icon: 'sheet-31',
    scrimAlpha: 158,
    actions: ['Got it'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [
          ('Like', 'Tap the heart or a photo'),
          ('Pass', 'Tap X, they are not told'),
          ('Rewind', 'Undo a pass once a day'),
        ],
        rowIcons: ['sheet-tutorial-1', 'sheet-tutorial-2', 'sheet-tutorial-3'],
      ),
    ],
  ),
  32: SheetSpec(
    background: '/safety/sf-09',
    title: 'Before you share numbers',
    detail: '',
    icon: 'sheet-32',
    scrimAlpha: 158,
    actions: ['OK'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [
          ('Keep chatting here first', ''),
          ('Never send money', ''),
          ('Video call before meeting', ''),
        ],
      ),
    ],
  ),
  33: SheetSpec(
    background: '/safety/sf-09',
    title: 'Hidden message',
    detail: 'This message may be hurtful.',
    icon: 'sheet-33',
    scrimAlpha: 158,
    actions: ['View anyway', 'Leave hidden'],
  ),
  34: SheetSpec(
    background: '/safety/sf-09',
    title: 'Did this bother you?',
    detail: '',
    icon: 'sheet-34',
    scrimAlpha: 158,
    actions: ['Continue', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('Keep chatting', ''),
          ('Unmatch', ''),
          ('Unmatch and report', ''),
        ],
        selected: 2,
      ),
    ],
  ),
  35: SheetSpec(
    background: '/chats/ch-10',
    title: 'Snooze this chat',
    detail: '',
    icon: 'sheet-35',
    scrimAlpha: 173,
    actions: ['Snooze', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.chips,
        entries: [('30 min', ''), ('1 hour', ''), ('1 day', '')],
        selected: 1,
        accent: true,
      ),
    ],
  ),
  36: SheetSpec(
    background: '/chats/ch-10',
    title: 'Quiet for a while',
    detail: 'Ava and you have not talked in 5 days. Try a question.',
    icon: 'sheet-36',
    scrimAlpha: 173,
    actions: ['Send', 'Not now'],
    sections: [
      SheetSection(
        SheetSectionKind.quote,
        entries: [('"What are you up to this weekend?"', '')],
      ),
    ],
  ),
  37: SheetSpec(
    background: '/chats/ch-06',
    title: 'Why did you unmatch?',
    detail: 'Private. Ava is never told.',
    icon: 'sheet-37',
    scrimAlpha: 173,
    actions: ['Done', 'Skip'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('Not a fit', ''),
          ('Stopped replying', ''),
          ('Made me uncomfortable', ''),
        ],
        selected: 0,
      ),
    ],
  ),
  38: SheetSpec(
    background: '/profile/pr-10',
    title: 'Turn on auto top-up?',
    detail: 'Adds 50 credits when you drop below 10. Off any time.',
    icon: 'sheet-38',
    scrimAlpha: 158,
    actions: ['Turn on', 'No thanks'],
  ),
  39: SheetSpec(
    background: '/settings/st-12',
    title: 'How your upgrade is charged',
    detail: 'You pay only for the days left on your old plan.',
    icon: 'sheet-37',
    scrimAlpha: 158,
    actions: ['OK'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [
          ('New plan', 'A\$[PRICE]'),
          ('Credit from old plan', '- A\$[X]'),
          ('Today', 'A\$[X]'),
        ],
      ),
    ],
  ),
  40: SheetSpec(
    background: '/settings/st-07',
    title: 'Before you go',
    detail: '50% off your next month. Cancelling is still one tap.',
    icon: 'sheet-40',
    scrimAlpha: 158,
    actions: ['Keep Plus at 50% off', 'Cancel anyway'],
  ),
};
