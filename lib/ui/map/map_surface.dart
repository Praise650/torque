import 'dart:async';

import 'package:flutter/material.dart';
import 'package:maplibre/maplibre.dart';

import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import 'map_pin.dart';
import 'map_places.dart';

/// Free vector style from OpenFreeMap (OpenStreetMap data, no API key).
/// Swap for a self-hosted style if traffic grows.
const mapStyleUrl = 'https://tiles.openfreemap.org/styles/liberty';

const _userBlue = Color(0xFF3B82C4);

/// Where the camera starts when there are no places to frame.
const _fallbackCenter = Geographic(lon: -122.676, lat: 45.515);

/// The map area behind the search bar and sheet: a live MapLibre map, or a
/// static stand-in when [live] is false (widget tests).
class MapSurface extends StatelessWidget {
  const MapSurface({
    super.key,
    required this.live,
    required this.places,
    required this.selectedId,
    required this.onSelect,
  });

  final bool live;
  final List<MapPlace> places;
  final String? selectedId;
  final ValueChanged<MapPlace> onSelect;

  @override
  Widget build(BuildContext context) => live
      ? LiveMapSurface(
          places: places,
          selectedId: selectedId,
          onSelect: onSelect,
        )
      : PlaceholderMapSurface(
          places: places,
          selectedId: selectedId,
          onSelect: onSelect,
        );
}

/// Pins drawn on a MapLibre map; the user's position is the native location
/// puck, shown once the OS grants location access.
class LiveMapSurface extends StatefulWidget {
  const LiveMapSurface({
    super.key,
    required this.places,
    required this.selectedId,
    required this.onSelect,
  });

  final List<MapPlace> places;
  final String? selectedId;
  final ValueChanged<MapPlace> onSelect;

  @override
  State<LiveMapSurface> createState() => _LiveMapSurfaceState();
}

class _LiveMapSurfaceState extends State<LiveMapSurface> {
  static const _pinBox = Size(150, 44);
  static const _stopBox = Size(44, 44);

  MapController? _controller;
  bool _framed = false;

  Geographic _point(MapPlace p) => Geographic(lon: p.lng, lat: p.lat);

  @override
  void didUpdateWidget(LiveMapSurface old) {
    super.didUpdateWidget(old);
    final id = widget.selectedId;
    if (id != null && id != old.selectedId) {
      for (final p in widget.places) {
        if (p.id == id) {
          unawaited(_panTo(p));
          break;
        }
      }
    }
  }

  Future<void> _panTo(MapPlace p) async {
    final c = _controller;
    if (c == null) return;
    try {
      await c.animateCamera(
        center: _point(p),
        nativeDuration: const Duration(milliseconds: 450),
      );
    } catch (_) {
      // The map may be gone by the time the animation starts.
    }
  }

  Future<void> _onStyleLoaded(StyleController style) async {
    final c = _controller;
    if (c == null) return;
    if (!_framed && widget.places.isNotEmpty) {
      _framed = true;
      try {
        await c.fitBounds(
          bounds: LngLatBounds.fromPoints([
            for (final p in widget.places) _point(p),
          ]),
          padding: const EdgeInsets.fromLTRB(56, 130, 56, 40),
          nativeDuration: const Duration(milliseconds: 1),
        );
      } catch (_) {}
    }
    try {
      await c.enableLocation();
    } catch (_) {
      // Location denied or unavailable: the map still works without the dot.
    }
  }

  @override
  Widget build(BuildContext context) {
    // Selected pin last so it draws on top.
    final ordered = [
      ...widget.places.where((p) => p.id != widget.selectedId),
      ...widget.places.where((p) => p.id == widget.selectedId),
    ];
    return MapLibreMap(
      options: const MapOptions(
        initStyle: mapStyleUrl,
        initCenter: _fallbackCenter,
        initZoom: 11.5,
        maxPitch: 0,
      ),
      onMapCreated: (c) => _controller = c,
      onStyleLoaded: _onStyleLoaded,
      children: [
        WidgetLayer(
          allowInteraction: true,
          markers: [
            for (final p in ordered)
              Marker(
                point: _point(p),
                size: p.kind == PlaceKind.busStop ? _stopBox : _pinBox,
                child: Center(
                  child: MapPin(
                    place: p,
                    selected: p.id == widget.selectedId,
                    onTap: () => widget.onSelect(p),
                  ),
                ),
              ),
          ],
        ),
        const SourceAttribution(alignment: Alignment.bottomLeft),
      ],
    );
  }
}

/// Static stand-in for the map: the design's stripes, with pins projected
/// from their coordinates into the bounding box of [places].
class PlaceholderMapSurface extends StatelessWidget {
  const PlaceholderMapSurface({
    super.key,
    required this.places,
    required this.selectedId,
    required this.onSelect,
  });

  final List<MapPlace> places;
  final String? selectedId;
  final ValueChanged<MapPlace> onSelect;

  /// 0..1 position of [p] inside the pins' bounds, kept off the edges.
  Offset _project(MapPlace p) {
    double norm(double v, double lo, double hi) =>
        hi - lo < 1e-9 ? .5 : .12 + .76 * (v - lo) / (hi - lo);
    final lats = places.map((e) => e.lat);
    final lngs = places.map((e) => e.lng);
    return Offset(
      norm(
        p.lng,
        lngs.reduce((a, b) => a < b ? a : b),
        lngs.reduce((a, b) => a > b ? a : b),
      ),
      1 -
          norm(
            p.lat,
            lats.reduce((a, b) => a < b ? a : b),
            lats.reduce((a, b) => a > b ? a : b),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        Widget at(Offset o, Widget child) => Positioned(
          left: o.dx * box.maxWidth,
          top: o.dy * box.maxHeight,
          child: FractionalTranslation(
            translation: const Offset(-.5, -.5),
            child: child,
          ),
        );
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
            at(const Offset(.46, .5), const _UserDot()),
            for (final p in ordered)
              at(
                _project(p),
                MapPin(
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
