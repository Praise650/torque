import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import 'map_places.dart';

/// One bookable time. [label] is display text such as "8:00".
class BookingSlot extends Equatable {
  const BookingSlot({
    required this.id,
    required this.label,
    this.available = true,
  });

  final String id;
  final String label;
  final bool available;

  @override
  List<Object?> get props => [id, label, available];
}

/// A day column of slots. [label] is display text such as "Thu 24".
class BookingDay extends Equatable {
  const BookingDay({required this.id, required this.label, required this.slots});

  final String id;
  final String label;
  final List<BookingSlot> slots;

  @override
  List<Object?> get props => [id, label, slots];
}

/// Sample days for previews until real availability exists.
const sampleBookingDays = [
  BookingDay(id: 'thu', label: 'Thu', slots: [
    BookingSlot(id: 'thu-0800', label: '8:00'),
    BookingSlot(id: 'thu-0930', label: '9:30', available: false),
    BookingSlot(id: 'thu-1100', label: '11:00'),
    BookingSlot(id: 'thu-1300', label: '1:00'),
    BookingSlot(id: 'thu-1430', label: '2:30'),
    BookingSlot(id: 'thu-1600', label: '4:00'),
  ]),
  BookingDay(id: 'fri', label: 'Fri', slots: [
    BookingSlot(id: 'fri-0800', label: '8:00', available: false),
    BookingSlot(id: 'fri-0930', label: '9:30'),
    BookingSlot(id: 'fri-1100', label: '11:00'),
    BookingSlot(id: 'fri-1300', label: '1:00'),
  ]),
  BookingDay(id: 'sat', label: 'Sat', slots: []),
];

/// Opens the time-slot picker. Resolves to the confirmed slot, or null if the
/// sheet was dismissed.
Future<BookingSlot?> showBookingSheet(
  BuildContext context, {
  required MapPlace place,
  required List<BookingDay> days,
  String? initialSlotId,
}) => showModalBottomSheet<BookingSlot>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: TorqueColors.bg,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(TorqueRadius.hero)),
  ),
  builder: (_) => BookingSheet(
    place: place,
    days: days,
    initialSlotId: initialSlotId,
    onConfirm: (slot) => Navigator.of(context).pop(slot),
  ),
);

/// Day tabs plus a grid of time slots; "Confirm" stays disabled until an
/// available slot is picked. Holds only the selection, no booking logic.
class BookingSheet extends StatefulWidget {
  const BookingSheet({
    super.key,
    required this.place,
    required this.days,
    required this.onConfirm,
    this.initialSlotId,
  });

  final MapPlace place;
  final List<BookingDay> days;
  final ValueChanged<BookingSlot> onConfirm;
  final String? initialSlotId;

  @override
  State<BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<BookingSheet> {
  late int _dayIndex = _initialDay();
  BookingSlot? _slot;

  @override
  void initState() {
    super.initState();
    _slot = _find(widget.initialSlotId);
  }

  int _initialDay() {
    final i = widget.days.indexWhere(
      (d) => d.slots.any((s) => s.id == widget.initialSlotId && s.available),
    );
    if (i >= 0) return i;
    final firstOpen = widget.days.indexWhere(
      (d) => d.slots.any((s) => s.available),
    );
    return firstOpen >= 0 ? firstOpen : 0;
  }

  BookingSlot? _find(String? id) {
    for (final d in widget.days) {
      for (final s in d.slots) {
        if (s.id == id && s.available) return s;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final days = widget.days;
    final day = days.isEmpty ? null : days[_dayIndex];
    final slot = _slot;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        TorqueSpace.screenX,
        20,
        TorqueSpace.screenX,
        20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Pick a time', style: TorqueText.heading(26)),
          Text(
            widget.place.name,
            style: TorqueText.body(14, color: TorqueColors.neutral700),
          ),
          const SizedBox(height: 16),
          if (days.isEmpty)
            _Empty(text: 'No times available right now.')
          else ...[
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (var i = 0; i < days.length; i++) ...[
                    _DayChip(
                      label: days[i].label,
                      active: i == _dayIndex,
                      enabled: days[i].slots.any((s) => s.available),
                      onTap: () => setState(() => _dayIndex = i),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (day!.slots.isEmpty)
              _Empty(text: 'Nothing open on ${day.label}.')
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final s in day.slots)
                    _SlotChip(
                      label: s.label,
                      selected: s == slot,
                      enabled: s.available,
                      onTap: () => setState(() => _slot = s),
                    ),
                ],
              ),
          ],
          const SizedBox(height: 20),
          TorqueButton(
            label: slot == null ? 'Choose a time' : 'Confirm ${_summary(slot)}',
            height: 50,
            fontSize: 16,
            expand: true,
            onPressed: slot == null ? null : () => widget.onConfirm(slot),
          ),
        ],
      ),
    );
  }

  String _summary(BookingSlot slot) {
    for (final d in widget.days) {
      if (d.slots.contains(slot)) return '${d.label} ${slot.label}';
    }
    return slot.label;
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 16),
    child: Center(
      child: Text(
        text,
        style: TorqueText.body(14, color: TorqueColors.neutral700),
      ),
    ),
  );
}

class _DayChip extends StatelessWidget {
  const _DayChip({
    required this.label,
    required this.active,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final bool active;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: active,
    label: label,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: active ? TorqueColors.text : TorqueColors.neutral100,
          borderRadius: BorderRadius.circular(TorqueRadius.pill),
        ),
        child: Text(
          label,
          style: TorqueText.body(
            14,
            weight: FontWeight.w600,
            color: active
                ? TorqueColors.bg
                : enabled
                ? TorqueColors.neutral800
                : TorqueColors.neutral500,
            height: 1.3,
          ),
        ),
      ),
    ),
  );
}

class _SlotChip extends StatelessWidget {
  const _SlotChip({
    required this.label,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    enabled: enabled,
    selected: selected,
    label: enabled ? label : '$label, unavailable',
    excludeSemantics: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: enabled ? onTap : null,
      child: Container(
        width: 84,
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? TorqueColors.accent : TorqueColors.bg,
          borderRadius: BorderRadius.circular(TorqueRadius.row),
          border: selected
              ? null
              : Border.all(color: TorqueColors.divider),
        ),
        child: Text(
          label,
          style: TorqueText.body(
            15,
            weight: FontWeight.w600,
            color: selected
                ? TorqueColors.bg
                : enabled
                ? TorqueColors.text
                : TorqueColors.neutral500,
            height: 1.2,
          ).copyWith(
            decoration: enabled ? null : TextDecoration.lineThrough,
          ),
        ),
      ),
    ),
  );
}
