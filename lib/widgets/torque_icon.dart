import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// An icon backed by an SVG asset. Stroke width is baked into the asset
/// (Lucide at 2.75, per the design) because the Lucide font only ships fixed
/// weights.
class TorqueIconData {
  const TorqueIconData(this.asset);

  final String asset;
}

/// Lucide icons used by the app. To add one, drop the SVG in `assets/icons/`
/// (viewBox 24, stroke-width 2.75) and list it here.
abstract final class TorqueIcons {
  static const bell = TorqueIconData('assets/icons/bell.svg');
  static const bookmark = TorqueIconData('assets/icons/bookmark.svg');
  static const bookmarkFilled = TorqueIconData('assets/icons/bookmark-filled.svg');
  static const bookOpen = TorqueIconData('assets/icons/book-open.svg');
  static const calendar = TorqueIconData('assets/icons/calendar.svg');
  static const calendarClock = TorqueIconData(
    'assets/icons/calendar-clock.svg',
  );
  static const car = TorqueIconData('assets/icons/car.svg');
  static const check = TorqueIconData('assets/icons/check.svg');
  static const chevronLeft = TorqueIconData('assets/icons/chevron-left.svg');
  static const chevronRight = TorqueIconData('assets/icons/chevron-right.svg');
  static const mapPin = TorqueIconData('assets/icons/map-pin.svg');
  static const minus = TorqueIconData('assets/icons/minus.svg');
  static const navigation = TorqueIconData('assets/icons/navigation.svg');
  static const plus = TorqueIconData('assets/icons/plus.svg');
  static const search = TorqueIconData('assets/icons/search.svg');
  static const trash2 = TorqueIconData('assets/icons/trash-2.svg');
  static const triangleAlert = TorqueIconData(
    'assets/icons/triangle-alert.svg',
  );
  static const user = TorqueIconData('assets/icons/user.svg');
  static const wrench = TorqueIconData('assets/icons/wrench.svg');
  static const x = TorqueIconData('assets/icons/x.svg');
}

/// Drop-in for [Icon]: size and color fall back to the ambient [IconTheme].
class TorqueIcon extends StatelessWidget {
  const TorqueIcon(this.icon, {super.key, this.size, this.color});

  final TorqueIconData icon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final resolvedSize = size ?? theme.size ?? 24;
    final resolvedColor = color ?? theme.color;
    return ExcludeSemantics(
      child: SvgPicture.asset(
        icon.asset,
        width: resolvedSize,
        height: resolvedSize,
        colorFilter: resolvedColor == null
            ? null
            : ColorFilter.mode(resolvedColor, BlendMode.srcIn),
      ),
    );
  }
}
