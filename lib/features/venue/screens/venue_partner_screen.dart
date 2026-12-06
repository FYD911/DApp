import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';

class VenuePartnerScreen extends StatefulWidget {
  const VenuePartnerScreen({required this.updates, super.key});
  final bool updates;

  @override
  State<VenuePartnerScreen> createState() => _VenuePartnerScreenState();
}

class _VenuePartnerScreenState extends State<VenuePartnerScreen> {
  static const _requests = [
    ('#1040', 'Ava', 'Open', '1h ago'),
    ('#1041', 'Zara', 'In review', '2h ago'),
    ('#1042', 'Liam', 'Done', '3h ago'),
    ('#1043', 'Aisha', 'Open', '4h ago'),
    ('#1044', 'Noah', 'Waiting', '5h ago'),
  ];
  final _statuses = <String, String>{};

  String get _title =>
      widget.updates ? 'Venue updates' : 'Reservation requests';

  void _back() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(widget.updates ? '/venue/vp-01' : '/plans/pl-11');
    }
  }

  Future<void> _review(String id, String member) async {
    final result = await showDialog<String>(
      context: context,
      builder: (dialog) => SimpleDialog(
        title: Text('$id · $member'),
        children: [
          for (final (label, status)
              in widget.updates
                  ? const [
                      ('Update hours', 'Hours updated'),
                      ('Mark closed', 'Closed'),
                    ]
                  : const [
                      ('Confirm', 'Confirmed'),
                      ('Reject', 'Rejected'),
                      ('Request change', 'Change requested'),
                    ])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialog, status),
              child: Text(label),
            ),
        ],
      ),
    );
    if (mounted && result != null) setState(() => _statuses[id] = result);
  }

  Widget _table() => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.outline),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Padding(
      padding: const EdgeInsets.all(1),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Table(
          columnWidths: const {
            0: FlexColumnWidth(159),
            1: FlexColumnWidth(137),
            2: FlexColumnWidth(177),
            3: FlexColumnWidth(151),
          },
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          border: const TableBorder(
            horizontalInside: BorderSide(color: AppColors.outline),
          ),
          children: [
            TableRow(
              decoration: const BoxDecoration(color: AppColors.maroon),
              children: [
                for (final text
                    in widget.updates
                        ? const ['Hours', 'Closures', 'Status', 'Updated']
                        : const ['Confirm', 'Reject', 'Change', 'Status'])
                  _VenueCell(text, heading: true),
              ],
            ),
            for (final (id, member, status, time) in _requests)
              TableRow(
                children: [
                  for (final value in [
                    id,
                    member,
                    _statuses[id] ?? status,
                    time,
                  ])
                    _VenueCell(value, onTap: () => _review(id, member)),
                ],
              ),
          ],
        ),
      ),
    ),
  );

  Widget _content({required bool desktop}) => SingleChildScrollView(
    padding: EdgeInsets.all(desktop ? 24 : 18),
    child: ScreenColumn(
      gap: 18,
      children: [
        if (desktop) DesignHeading(_title),
        DesignCopy(
          widget.updates ? 'Hours, closures' : 'Confirm, reject, change',
        ),
        _table(),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            if (!widget.updates)
              SizedBox(
                width: desktop ? 157 : double.infinity,
                child: AppButton(
                  'Venue updates',
                  minHeight: 52,
                  onPressed: () => context.push('/venue/vp-02'),
                ),
              ),
            TextButton(
              onPressed: widget.updates
                  ? _back
                  : () => context.go('/plans/pl-11'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.hot,
                minimumSize: const Size(0, 52),
              ),
              child: Text(
                widget.updates
                    ? 'Back: Reservation requests'
                    : 'Back: Venue reservation status',
              ),
            ),
          ],
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, viewport) {
      if (viewport.maxWidth < 720) {
        return Column(
          children: [
            DesignTopBar(title: _title, onBack: _back),
            Expanded(child: _content(desktop: false)),
          ],
        );
      }
      return Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 884),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ColoredBox(
                color: AppColors.dark,
                child: SizedBox(
                  width: 210,
                  child: ScreenColumn(
                    gap: 4,
                    children: [
                      DesignTopBar(title: 'Venue partner', onBack: _back),
                      for (final (label, route) in const [
                        ('Reservation requests', '/venue/vp-01'),
                        ('Venue updates', '/venue/vp-02'),
                      ])
                        ListTile(
                          selected: label == _title,
                          selectedTileColor: AppColors.maroon,
                          selectedColor: designPink,
                          title: Text(
                            label,
                            style: const TextStyle(fontSize: 14),
                          ),
                          onTap: () {
                            if (label != _title) context.push(route);
                          },
                        ),
                    ],
                  ),
                ),
              ),
              Expanded(child: _content(desktop: true)),
            ],
          ),
        ),
      );
    },
  );
}

class _VenueCell extends StatelessWidget {
  const _VenueCell(this.text, {this.heading = false, this.onTap});
  final String text;
  final bool heading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      constraints: BoxConstraints(minHeight: heading ? 40.5 : 43),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: heading ? 12.5 : 14,
          height: 1.3,
          color: heading ? AppColors.muted : AppColors.text,
          fontWeight: heading ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
    ),
  );
}
