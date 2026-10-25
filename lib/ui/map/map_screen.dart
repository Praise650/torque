import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_tag.dart';
import 'booking_sheet.dart';
import 'map_places.dart';

const _userBlue = Color(0xFF3B82C4);
const _sheetHeight = 372.0;

/// Map tab: shops, dealers, bus stops and chargers with a detail sheet.
///
/// The map surface is a placeholder (as in the design) until a map library is
/// chosen; pins are laid out from [MapPlace.dx]/[MapPlace.dy].
class MapScreen extends StatefulWidget {
  const MapScreen({
    super.key,
    this.places = sampleMapPlaces,
    this.bookingDaysFor,
    this.onConfirmBooking,
    this.onNavigate,
  });

  final List<MapPlace> places;

  /// Availability shown in the booking sheet; sample days when null.
  final List<BookingDay> Function(MapPlace place)? bookingDaysFor;

  /// Called after the user confirms a slot in the booking sheet.
  final void Function(MapPlace place, BookingSlot slot)? onConfirmBooking;
  final ValueChanged<MapPlace>? onNavigate;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Set<PlaceKind> _filters = {PlaceKind.service};
  String _query = '';
  String? _selectedId;

  MapPlace? _byId(String? id) {
    for (final p in widget.places) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// Places matching the search and filters.
  List<MapPlace> get _matching => [
    for (final p in widget.places)
      if (p.matches(_query) && _filters.contains(p.kind)) p,
  ];

  MapPlace? get _selected {
    final matching = _matching;
    final chosen = matching.where((p) => p.id == _selectedId);
    if (chosen.isNotEmpty) return chosen.first;
    // A selected bus stop shown only as transit context stays selected.
    final stop = _byId(_selectedId);
    if (stop != null && _contextStopIds(matching).contains(stop.id)) {
      return stop;
    }
    return matching.isEmpty ? null : matching.first;
  }

  Set<String> _contextStopIds(List<MapPlace> matching) => {
    for (final p in matching)
      if (p.transit != null) p.transit!.stopId,
  };

  /// Matching places plus the bus stop that the selected place points at.
  List<MapPlace> _visibleFor(MapPlace? selected) {
    final matching = _matching;
    final extra = {
      selected?.transit?.stopId,
      if (selected?.kind == PlaceKind.busStop) selected?.id,
    };
    return [
      ...matching,
      for (final id in extra)
        if (_byId(id) case final p? when !matching.contains(p)) p,
    ];
  }

  Future<void> _book(MapPlace place) async {
    final slot = await showBookingSheet(
      context,
      place: place,
      days: widget.bookingDaysFor?.call(place) ?? sampleBookingDays,
    );
    if (slot != null) widget.onConfirmBooking?.call(place, slot);
  }

  void _toggle(PlaceKind kind) => setState(() {
    if (!_filters.remove(kind)) _filters.add(kind);
    _selectedId = null;
  });

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    final visible = _visibleFor(selected);
    return Stack(
      children: [
        Positioned.fill(
          bottom: _sheetHeight,
          child: _MapSurface(
            places: visible,
            selectedId: selected?.id,
            onSelect: (p) => setState(() => _selectedId = p.id),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          top: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SearchField(
                onChanged: (v) => setState(() {
                  _query = v;
                  _selectedId = null;
                }),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final kind in PlaceKind.values) ...[
                      _FilterChip(
                        label: kind.chipLabel,
                        active: _filters.contains(kind),
                        onTap: () => _toggle(kind),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: _sheetHeight,
          child: _PlaceSheet(
            place: selected,
            stop: _byId(selected?.transit?.stopId),
            onBook: _book,
            onNavigate: widget.onNavigate,
          ),
        ),
      ],
    );
  }
}

class _MapSurface extends StatelessWidget {
  const _MapSurface({
    required this.places,
    required this.selectedId,
    required this.onSelect,
  });

  final List<MapPlace> places;
  final String? selectedId;
  final ValueChanged<MapPlace> onSelect;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        Widget at(double dx, double dy, Widget child) => Positioned(
          left: dx * box.maxWidth,
          top: dy * box.maxHeight,
          child: FractionalTranslation(
            translation: const Offset(-.5, -.5),
            child: child,
          ),
        );
        // Selected pin last so it draws on top.
        final ordered = [
          ...places.where((p) => p.id != selectedId),
          ...places.where((p) => p.id == selectedId),
        ];
        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            const Positioned.fill(
              child: CustomPaint(painter: _StripePainter()),
            ),
            Align(
              alignment: const Alignment(0, -.45),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: TorqueColors.neutral100,
                  borderRadius: BorderRadius.circular(TorqueRadius.pill),
                ),
                child: Text(
                  'Map preview',
                  style: TorqueText.mono.copyWith(
                    fontSize: 12,
                    color: TorqueColors.neutral700,
                  ),
                ),
              ),
            ),
            at(.46, .5, const _UserDot()),
            for (final p in ordered)
              at(
                p.dx,
                p.dy,
                _Pin(
                  place: p,
                  selected: p.id == selectedId,
                  onTap: () => onSelect(p),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Diagonal stripes, the design's stand-in for map tiles.
class _StripePainter extends CustomPainter {
  const _StripePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = TorqueColors.neutral200,
    );
    final stripe = Paint()..color = TorqueColors.neutral300;
    const step = 24.0 * 1.4142;
    for (var x = -size.height; x < size.width; x += step) {
      final path = Path()
        ..moveTo(x, size.height)
        ..lineTo(x + size.height, 0)
        ..lineTo(x + size.height + step / 2, 0)
        ..lineTo(x + step / 2, size.height)
        ..close();
      canvas.drawPath(path, stripe);
    }
  }

  @override
  bool shouldRepaint(_StripePainter old) => false;
}

class _UserDot extends StatelessWidget {
  const _UserDot();

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Your location',
    child: Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: _userBlue,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: TorqueShadows.md,
      ),
    ),
  );
}

class _Pin extends StatelessWidget {
  const _Pin({
    required this.place,
    required this.selected,
    required this.onTap,
  });

  final MapPlace place;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isStop = place.kind == PlaceKind.busStop;
    final bg = switch (place.kind) {
      PlaceKind.service => TorqueColors.accent,
      PlaceKind.dealer => TorqueColors.text,
      PlaceKind.busStop => TorqueColors.accent2,
      PlaceKind.evCharging => TorqueColors.accent2_700,
    };
    final fg = isStop ? Colors.white : TorqueColors.bg;
    final ring = selected
        ? Border.all(color: TorqueColors.bg, width: 2.5)
        : null;
    final label = TorqueText.body(
      isStop ? 11 : 12,
      weight: FontWeight.w700,
      color: fg,
      height: 1.2,
    );

    return Semantics(
      button: true,
      selected: selected,
      excludeSemantics: true,
      label: isStop ? 'Bus stop ${place.name}' : place.name,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedScale(
          scale: selected ? 1.08 : 1,
          duration: const Duration(milliseconds: 120),
          child: isStop
              ? Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: bg,
                    shape: BoxShape.circle,
                    border: ring,
                    boxShadow: TorqueShadows.md,
                  ),
                  child: Text(place.markerLabel, style: label),
                )
              : Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(TorqueRadius.pill),
                    border: ring,
                    boxShadow: TorqueShadows.md,
                  ),
                  child: Text(place.markerLabel, style: label),
                ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: TorqueColors.neutral100,
        borderRadius: BorderRadius.circular(TorqueRadius.pill),
        boxShadow: TorqueShadows.md,
      ),
      child: Row(
        children: [
          Icon(LucideIcons.search, size: 18, color: TorqueColors.neutral700),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: TorqueText.body(15),
              cursorColor: TorqueColors.accent,
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                hintText: 'Search shops, bus stops, places',
                hintStyle: TorqueText.body(15, color: TorqueColors.neutral700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: active ? TorqueColors.text : TorqueColors.neutral100,
            borderRadius: BorderRadius.circular(TorqueRadius.pill),
            boxShadow: active ? null : TorqueShadows.sm,
          ),
          child: Text(
            label,
            style: TorqueText.body(
              12,
              weight: FontWeight.w600,
              color: active ? TorqueColors.bg : TorqueColors.neutral800,
              height: 1.3,
            ),
          ),
        ),
      ),
    );
  }
}

class _PlaceSheet extends StatelessWidget {
  const _PlaceSheet({
    required this.place,
    required this.stop,
    required this.onBook,
    required this.onNavigate,
  });

  final MapPlace? place;
  final MapPlace? stop;
  final ValueChanged<MapPlace> onBook;
  final ValueChanged<MapPlace>? onNavigate;

  @override
  Widget build(BuildContext context) {
    final p = place;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      decoration: BoxDecoration(
        color: TorqueColors.bg,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(TorqueRadius.hero),
        ),
        boxShadow: TorqueShadows.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: TorqueColors.neutral400,
                borderRadius: BorderRadius.circular(TorqueRadius.pill),
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (p == null)
            Expanded(
              child: Center(
                child: Text(
                  'Nothing matches. Try another filter or search.',
                  style: TorqueText.body(14, color: TorqueColors.neutral700),
                ),
              ),
            )
          else
            Expanded(
              child: SingleChildScrollView(
                child: _PlaceDetails(
                  place: p,
                  stop: stop,
                  onBook: onBook,
                  onNavigate: onNavigate,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PlaceDetails extends StatelessWidget {
  const _PlaceDetails({
    required this.place,
    required this.stop,
    required this.onBook,
    required this.onNavigate,
  });

  final MapPlace place;
  final MapPlace? stop;
  final ValueChanged<MapPlace> onBook;
  final ValueChanged<MapPlace>? onNavigate;

  @override
  Widget build(BuildContext context) {
    final transit = place.transit;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(place.name, style: TorqueText.heading(20)),
                  Text(
                    place.subtitle,
                    style: TorqueText.body(
                      12,
                      color: TorqueColors.neutral700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            if (place.openNote != null) ...[
              const SizedBox(width: 8),
              TorqueTag(place.openNote!, kind: TorqueTagKind.accent2),
            ],
          ],
        ),
        if (place.chips.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [for (final c in place.chips) TorqueTag(c)],
          ),
        ],
        if (transit != null) ...[
          const SizedBox(height: 12),
          _TransitCard(hint: transit),
        ],
        const SizedBox(height: 14),
        Row(
          children: [
            if (place.isBookable)
              Expanded(
                child: TorqueButton(
                  label: 'Book ${place.nextSlot}',
                  height: 50,
                  fontSize: 16,
                  expand: true,
                  onPressed: () => onBook(place),
                ),
              )
            else
              const Spacer(),
            if (place.isBookable) const SizedBox(width: 8),
            TorqueIconButton(
              icon: LucideIcons.navigation,
              size: 50,
              tooltip: 'Navigate',
              onPressed: onNavigate == null ? null : () => onNavigate!(place),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _TransitCard extends StatelessWidget {
  const _TransitCard({required this.hint});

  final TransitHint hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: TorqueColors.accent2_100,
        borderRadius: BorderRadius.circular(TorqueRadius.row),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: TorqueColors.accent2,
              shape: BoxShape.circle,
            ),
            child: Text(
              hint.route,
              style: TorqueText.body(
                13,
                weight: FontWeight.w700,
                color: Colors.white,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Getting home after drop-off',
                  style: TorqueText.body(
                    13,
                    weight: FontWeight.w700,
                    color: TorqueColors.accent2_900,
                    height: 1.4,
                  ),
                ),
                Text(
                  '${hint.stopName} stop · ${hint.walkMeters} m walk · '
                  'Bus ${hint.route} every ${hint.everyMinutes} min',
                  style: TorqueText.body(
                    12,
                    color: TorqueColors.accent2_800,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
