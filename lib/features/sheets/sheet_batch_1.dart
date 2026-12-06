import 'sheet_spec.dart';

const sheetBatch1 = <int, SheetSpec>{
  1: SheetSpec(
    background: '/discover/ds-01',
    title: 'Switch zone',
    detail: 'Each zone has its own card, likes and chats.',
    icon: 'sheet-01',
    scrimAlpha: 158,
    actions: ['Switch', 'Manage zones', 'Cancel'],
    outlinedSecond: true,
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('Dating', 'Active · 3 new likes'),
          ('Serious & Marriage', 'Active · photos blurred'),
          ('Friendship', 'Paused'),
          ('Communities', 'Not joined'),
        ],
        selected: 0,
      ),
    ],
  ),
  2: SheetSpec(
    background: '/discover/ds-07',
    title: 'Like with a note',
    detail: 'Notes get 2x more replies.',
    icon: 'sheet-02',
    scrimAlpha: 173,
    actions: ['Send like', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.quote,
        entries: [
          ('Liked: "My perfect Sunday"', ''),
          ('Market, long walk, dinner with friends', ''),
        ],
      ),
      SheetSection(
        SheetSectionKind.note,
        entries: [('Your note', 'Which market? I am a Queen Vic person.')],
      ),
    ],
  ),
  3: SheetSpec(
    background: '/discover/ds-09',
    title: 'Send a priority like?',
    detail: 'Shown first in their Likes. Uses 1 credit.',
    icon: 'sheet-03',
    scrimAlpha: 173,
    actions: ['Send priority like', 'Not now'],
    sections: [
      SheetSection(
        SheetSectionKind.stats,
        entries: [('1', 'credit'), ('119', 'left after')],
      ),
    ],
  ),
  4: SheetSpec(
    background: '/discover/ds-03',
    title: 'Hide this person?',
    detail: 'They will not know.',
    icon: 'sheet-04',
    scrimAlpha: 173,
    actions: ['Hide', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('Hide for now', 'May show again later'),
          ('Don\'t recommend again', ''),
        ],
        selected: 0,
      ),
    ],
  ),
  5: SheetSpec(
    background: '/discover/ds-21',
    title: 'Bring Liam back?',
    detail: 'Rewinds your last pass. Free once a day.',
    icon: 'sheet-05',
    scrimAlpha: 173,
    actions: ['Rewind', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.person,
        entries: [('Liam, 31', 'Passed 2 hours ago')],
      ),
    ],
  ),
  6: SheetSpec(
    background: '/discover/ds-13',
    title: 'Get Plus',
    detail: 'Unlimited likes, see who liked you, 1 boost a week.',
    icon: 'sheet-03',
    scrimAlpha: 173,
    actions: ['Continue', 'Not now'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('1 month', 'A\$[PRICE]'),
          ('3 months', 'A\$[PRICE] · save 20%'),
          ('Day pass', 'A\$[PRICE]'),
        ],
        selected: 1,
      ),
    ],
  ),
  7: SheetSpec(
    background: '/safety/sf-02',
    title: 'Block Omar?',
    detail: 'He can not see you or message you. He is not told.',
    icon: 'sheet-07',
    scrimAlpha: 158,
    actions: ['Block', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.toggle,
        entries: [('Also report', 'Helps keep others safe')],
      ),
    ],
  ),
  8: SheetSpec(
    background: '/chats/ch-06',
    title: 'Unmatch Ava?',
    detail: 'Your chat is removed for both of you. This can not be undone.',
    icon: 'sheet-04',
    scrimAlpha: 173,
    actions: ['Unmatch', 'Cancel'],
  ),
  9: SheetSpec(
    background: '/chats/ch-06',
    title: 'Mute Ava',
    detail: 'You still get messages, just no alerts.',
    icon: 'sheet-09',
    scrimAlpha: 158,
    actions: ['Mute', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('1 hour', ''),
          ('8 hours', ''),
          ('1 week', ''),
          ('Until I turn it back on', ''),
        ],
        selected: 1,
      ),
    ],
  ),
  10: SheetSpec(
    background: '/chats/ch-02',
    title: 'Remove this photo?',
    detail: '',
    icon: 'sheet-04',
    scrimAlpha: 158,
    actions: ['Remove', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('Remove for me', ''),
          ('Remove for everyone', 'Within 1 hour of sending'),
        ],
        selected: 0,
      ),
    ],
  ),
};
