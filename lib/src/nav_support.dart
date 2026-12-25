// Shared building blocks for the navigation bars. Not exported.
import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';

import 'nav_item.dart';

/// Builds an icon from [IconData], a Lottie asset path or a [Widget].
Widget buildNavIcon(dynamic icon, Color color, double size) {
  if (icon is String) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      child: Lottie.asset(icon, width: size, height: size),
    );
  } else if (icon is IconData) {
    return Icon(icon, color: color, size: size);
  } else if (icon is Widget) {
    return icon;
  }
  return SizedBox(width: size, height: size);
}

/// Puts [badge] on the top-right corner of [icon], if there is one.
Widget withNavBadge(
  Widget icon,
  String? badge, {
  Color color = const Color(0xFFFF3B30),
  double fontSize = 8,
}) {
  if (badge == null || badge.isEmpty) return icon;
  final size = fontSize + 10;
  return Stack(
    clipBehavior: Clip.none,
    children: [
      icon,
      Positioned(
        right: -8,
        top: -6,
        child: Container(
          height: size,
          constraints: BoxConstraints(minWidth: size),
          padding: const EdgeInsets.symmetric(horizontal: 3),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(size / 2),
            border: Border.all(color: Colors.white, width: 1.5),
          ),
          child: Text(
            badge,
            textScaler: TextScaler.noScaling,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              height: 1,
            ),
          ),
        ),
      ),
    ],
  );
}

/// Makes [child] tappable and announces it as a button with the item's label.
class NavTapTarget extends StatelessWidget {
  final NavItem item;
  final bool? selected;
  final VoidCallback? onTap;
  final Widget child;

  const NavTapTarget({
    super.key,
    required this.item,
    this.selected,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final badge = item.badge;
    final target = Semantics(
      container: true,
      button: true,
      selected: selected,
      label: item.label,
      value: badge == null || badge.isEmpty ? null : badge,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: child,
      ),
    );
    if (item.tooltip == null) return target;
    return Tooltip(
      message: item.tooltip!,
      excludeFromSemantics: true,
      child: target,
    );
  }
}

/// A row that keeps its normal layout when it fits and scales down when the
/// screen is too narrow, instead of overflowing.
class NavFitRow extends StatelessWidget {
  final MainAxisAlignment alignment;
  final List<Widget> children;

  const NavFitRow({
    super.key,
    required this.alignment,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => FittedBox(
        fit: BoxFit.scaleDown,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: Row(mainAxisAlignment: alignment, children: children),
        ),
      ),
    );
  }
}
