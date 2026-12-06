import 'sheet_spec.dart';

const sheetBatch3 = <int, SheetSpec>{
  21: SheetSpec(
    background: '/communities/cm-02',
    title: 'Group rules',
    detail: 'Melbourne Hikers',
    icon: 'sheet-21',
    scrimAlpha: 158,
    actions: ['I agree, join', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [
          ('Be kind and inclusive', ''),
          ('No selling or spam', ''),
          ('Meet in public places', ''),
        ],
      ),
    ],
  ),
  22: SheetSpec(
    background: '/plans/pl-07',
    title: 'You are booked',
    detail: 'Singles dinner, Fitzroy · Thu 12 Dec, 7 pm',
    icon: 'sheet-22',
    scrimAlpha: 173,
    actions: ['See ticket', 'Close'],
    sections: [
      SheetSection(
        SheetSectionKind.notice,
        entries: [('Free refund until 24 hours before.', '')],
        alternate: true,
      ),
    ],
  ),
  23: SheetSpec(
    background: '/plans/pl-24',
    title: 'Ask for a refund?',
    detail: 'Less than 24 hours left, so the host decides.',
    icon: 'sheet-23',
    scrimAlpha: 173,
    actions: ['Send request', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.note,
        entries: [('Reason', 'I am unwell')],
        alternate: true,
      ),
    ],
  ),
  24: SheetSpec(
    background: '/settings/st-12',
    title: 'Confirm purchase',
    detail: 'Plus · 3 months',
    icon: 'sheet-03',
    scrimAlpha: 158,
    actions: ['Pay', 'Cancel'],
    sections: [
      SheetSection(
        SheetSectionKind.rows,
        entries: [('Total', 'A\$[PRICE]'), ('Pay with', 'Visa ending 4417')],
      ),
      SheetSection(
        SheetSectionKind.footnote,
        entries: [('Renews automatically. Cancel any time.', '')],
      ),
    ],
  ),
  25: SheetSpec(
    background: '/chats/ch-12',
    title: 'AI draft',
    detail: '',
    icon: 'sheet-25',
    scrimAlpha: 158,
    actions: ['Use this', 'Discard'],
    sections: [
      SheetSection(
        SheetSectionKind.quote,
        entries: [('"Any trails you are saving for summer?"', '')],
      ),
      SheetSection(
        SheetSectionKind.chips,
        entries: [('Warmer', ''), ('Shorter', ''), ('Funnier', '')],
      ),
    ],
  ),
  26: SheetSpec(
    background: '/onboarding/on-12',
    title: 'Photo tip',
    detail: 'This photo is a bit dark. Faces in daylight get more likes.',
    icon: 'sheet-26',
    scrimAlpha: 158,
    actions: ['Choose another', 'Keep it'],
    sections: [SheetSection(SheetSectionKind.photo)],
  ),
  27: SheetSpec(
    background: '/settings/st-03',
    title: 'Pause Dating?',
    detail: 'You are hidden in Dating. Chats stay. Other zones keep working.',
    icon: 'sheet-23',
    scrimAlpha: 158,
    actions: ['Pause', 'Cancel'],
  ),
  28: SheetSpec(
    background: '/settings/st-16',
    title: 'Delete your account?',
    detail:
        'You have 30 days to change your mind. After that everything is gone.',
    icon: 'sheet-04',
    scrimAlpha: 158,
    actions: ['Delete account', 'Keep my account'],
    sections: [
      SheetSection(
        SheetSectionKind.note,
        entries: [('Why are you leaving? (optional)', '')],
      ),
    ],
  ),
  29: SheetSpec(
    background: '/settings/st-06',
    title: 'Log out?',
    detail: '',
    icon: 'sheet-29',
    scrimAlpha: 158,
    actions: ['Log out', 'Cancel'],
  ),
  30: SheetSpec(
    background: '/settings/st-01',
    title: 'Enjoying Dating to Marry?',
    detail: '',
    icon: 'sheet-03',
    scrimAlpha: 158,
    actions: ['Rate', 'Not now'],
    sections: [SheetSection(SheetSectionKind.stars, selected: 3)],
  ),
};
