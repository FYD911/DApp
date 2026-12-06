import 'sheet_spec.dart';

const sheetBatch5 = <int, SheetSpec>{
  41: SheetSpec(
    background: '/settings/st-18',
    title: 'Log out',
    detail: '',
    icon: 'sheet-41',
    scrimAlpha: 158,
    actions: ['Log out', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.choices,
        entries: [
          ('Remember this phone', 'Faster login next time'),
          ('Forget this phone', ''),
        ],
        selected: 0,
      ),
    ],
  ),
  42: SheetSpec(
    background: '/discover/ds-12',
    title: 'Coffee date space',
    detail: '1.2k people want a coffee date this week.',
    icon: 'sheet-42',
    scrimAlpha: 173,
    actions: ['Join space', 'Not now'],
  ),
  43: SheetSpec(
    background: '/discover/ds-04',
    title: 'What made you like Ava?',
    detail: 'Optional. Helps us show you better people.',
    icon: 'sheet-40',
    scrimAlpha: 158,
    actions: ['Done', 'Skip'],
    sections: [
      SheetSection(
        SheetSectionKind.chips,
        entries: [
          ('Her photos', ''),
          ('Her prompts', ''),
          ('Values', ''),
          ('Interests', ''),
        ],
        selected: 2,
      ),
    ],
  ),
  44: SheetSpec(
    background: '/chats/ch-02',
    title: 'Screenshot taken',
    detail: 'Ava is told when you screenshot this chat.',
    icon: 'sheet-44',
    scrimAlpha: 158,
    actions: ['OK'],
    banner: true,
  ),
  45: SheetSpec(
    background: '/onboarding/on-10',
    title: 'Leave setup?',
    detail: 'Your answers are saved. Come back any time.',
    icon: 'sheet-37',
    scrimAlpha: 158,
    actions: ['Leave', 'Keep going'],
  ),
  46: SheetSpec(
    background: '/discover/ds-19',
    title: 'Modes compatibility',
    detail: 'Interest modes work in Dating and Friendship, not in Marriage.',
    icon: 'sheet-42',
    scrimAlpha: 173,
    actions: ['OK'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [
          ('Dating', 'Yes'),
          ('Friendship', 'Yes'),
          ('Serious & Marriage', 'No'),
        ],
      ),
    ],
  ),
  47: SheetSpec(
    background: '/discover/ds-01',
    title: 'Ava sent a message',
    detail: '"See you Saturday!"',
    icon: 'sheet-47',
    scrimAlpha: 158,
    actions: ['Open', 'Dismiss'],
    banner: true,
  ),
  48: SheetSpec(
    background: '/settings/st-01',
    title: 'Report a bug?',
    detail: 'We add a screenshot and your app version.',
    icon: 'sheet-34',
    scrimAlpha: 158,
    actions: ['Send', 'Cancel'],
    sections: [
      SheetSection(SheetSectionKind.note, entries: [('What went wrong?', '')]),
    ],
  ),
  49: SheetSpec(
    background: '/discover/ds-03',
    title: 'Passed by mistake?',
    detail: 'Undo free within 24 hours.',
    icon: 'sheet-49',
    scrimAlpha: 173,
    actions: ['Undo', 'Dismiss'],
    sections: [
      SheetSection(
        SheetSectionKind.person,
        entries: [('Omar, 32', 'Passed just now')],
      ),
    ],
  ),
  50: SheetSpec(
    background: '/discover/ds-20',
    title: 'Match vs Explore',
    detail: '',
    icon: 'sheet-37',
    scrimAlpha: 158,
    actions: ['Got it'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [
          ('Match', 'Fits your must-haves'),
          ('Explore', 'Just outside, worth a look'),
        ],
      ),
    ],
  ),
};
