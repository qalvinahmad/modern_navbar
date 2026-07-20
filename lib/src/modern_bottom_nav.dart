import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'nav_item.dart';
import 'detached_button.dart';

/// A highly customizable modern bottom navigation bar.
///
/// Features:
/// - Pill-shaped container with animated selection
/// - Detached circular action button (optional)
/// - Dark/light theme support with adaptive colors
/// - Lottie animation support for all icons
/// - Works on Flutter mobile, web, and desktop
///
/// ```dart
/// ModernBottomNav(
///   items: [
///     NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
///     NavItem(label: 'Analytic', activeIcon: IconlyBold.chart, inactiveIcon: IconlyLight.chart),
///     NavItem(label: 'Profile', activeIcon: IconlyBold.profile, inactiveIcon: IconlyLight.profile),
///   ],
///   detachedItem: NavItem(label: 'RUN !', activeIcon: 'assets/run.json', inactiveIcon: 'assets/run.json'),
///   currentIndex: 0,
///   onTap: (index) {},
/// )
/// ```
class ModernBottomNav extends StatelessWidget {
  /// The list of navigation items (typically 3).
  final List<NavItem> items;

  /// Optional detached action button displayed to the right of the pill.
  final NavItem? detachedItem;

  /// Index of the currently selected tab.
  final int currentIndex;

  /// Callback when a tab is tapped.
  ///
  /// The index corresponds to [items] indices.
  /// The detached button triggers this with the index equal to [items.length].
  final ValueChanged<int>? onTap;

  /// Whether the app is in dark mode.
  ///
  /// When null, uses [MediaQuery.brightness] to detect automatically.
  final bool? isDark;

  /// Background color of the pill container.
  ///
  /// When null, auto-detects based on theme.
  final Color? barColor;

  /// Background color of the selected tab.
  final Color selectedColor;

  /// Color of the selected tab's text and icon.
  final Color selectedTextColor;

  /// Color of unselected tab icons.
  final Color? unselectedIconColor;

  /// Height of the pill container.
  final double barHeight;

  /// Horizontal padding around the entire bar.
  final EdgeInsetsGeometry padding;

  /// Duration of the selection animation.
  final Duration animationDuration;

  /// Size of the detached button.
  final double detachedButtonSize;

  /// Icon size for tab icons.
  final double iconSize;

  /// Builder for custom profile/avatar icon when selected.
  final Widget Function(bool isSelected)? avatarBuilder;

  const ModernBottomNav({
    super.key,
    required this.items,
    this.detachedItem,
    required this.currentIndex,
    this.onTap,
    this.isDark,
    this.barColor,
    this.selectedColor = const Color(0xFF00BFFF),
    this.selectedTextColor = Colors.white,
    this.unselectedIconColor,
    this.barHeight = 64,
    this.padding = const EdgeInsets.only(left: 36, right: 36, bottom: 16, top: 10),
    this.animationDuration = const Duration(milliseconds: 250),
    this.detachedButtonSize = 64,
    this.iconSize = 22,
    this.avatarBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = isDark ?? Theme.of(context).brightness == Brightness.dark;
    final effectiveBarColor =
        barColor ?? (brightness ? const Color(0xFF2C2C2E) : const Color(0xFFE8E8ED));
    final effectiveUnselectedColor =
        unselectedIconColor ?? (brightness ? Colors.white54 : Colors.grey[600]!);

    return SafeArea(
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            // Main pill for tabs
            Expanded(
              child: Container(
                height: barHeight,
                decoration: BoxDecoration(
                  color: effectiveBarColor,
                  borderRadius: BorderRadius.circular(barHeight / 2),
                  boxShadow: [
                    BoxShadow(
                      color: brightness
                          ? Colors.black.withValues(alpha: 0.3)
                          : Colors.black.withValues(alpha: 0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: items.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    return _TabItem(
                      item: item,
                      index: index,
                      isSelected: currentIndex == index,
                      selectedColor: selectedColor,
                      selectedTextColor: selectedTextColor,
                      unselectedIconColor: effectiveUnselectedColor,
                      animationDuration: animationDuration,
                      iconSize: iconSize,
                      avatarBuilder: avatarBuilder,
                      onTap: () => _onItemTap(index),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Detached button
            if (detachedItem != null) ...[
              const SizedBox(width: 8),
              DetachedButton(
                icon: detachedItem!.activeIcon,
                label: detachedItem!.label,
                isActive: currentIndex == items.length,
                activeColor: selectedColor,
                inactiveColor: brightness ? Colors.white : Colors.grey[700]!,
                badgeColor: selectedColor,
                size: detachedButtonSize,
                onTap: () => _onItemTap(items.length),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _onItemTap(int index) {
    if (index == currentIndex) return;
    onTap?.call(index);
  }
}

class _TabItem extends StatelessWidget {
  final NavItem item;
  final int index;
  final bool isSelected;
  final Color selectedColor;
  final Color selectedTextColor;
  final Color unselectedIconColor;
  final Duration animationDuration;
  final double iconSize;
  final Widget Function(bool isSelected)? avatarBuilder;
  final VoidCallback onTap;

  const _TabItem({
    required this.item,
    required this.index,
    required this.isSelected,
    required this.selectedColor,
    required this.selectedTextColor,
    required this.unselectedIconColor,
    required this.animationDuration,
    required this.iconSize,
    this.avatarBuilder,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget iconWidget;

    if (avatarBuilder != null) {
      iconWidget = avatarBuilder!(isSelected);
    } else {
      iconWidget = _buildIcon(
        isSelected ? item.activeIcon : item.inactiveIcon,
        isSelected ? selectedTextColor : unselectedIconColor,
      );

      if (isSelected && avatarBuilder != null) {
        iconWidget = Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: selectedTextColor, width: 1.5),
          ),
          child: iconWidget,
        );
      }
    }

    Widget tab = GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: animationDuration,
        curve: Curves.easeOutCubic,
        padding: isSelected
            ? const EdgeInsets.symmetric(horizontal: 12, vertical: 12)
            : const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconWidget,
            if (isSelected) ...[
              const SizedBox(width: 10),
              Text(
                item.label,
                style: TextStyle(
                  color: selectedTextColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    if (item.tooltip != null) {
      tab = Tooltip(message: item.tooltip!, child: tab);
    }

    return tab;
  }

  Widget _buildIcon(dynamic icon, Color color) {
    if (icon is String) {
      return ColorFiltered(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        child: Lottie.asset(
          icon,
          width: iconSize,
          height: iconSize,
        ),
      );
    } else if (icon is IconData) {
      return Icon(icon, color: color, size: iconSize);
    } else if (icon is Widget) {
      return icon;
    }
    return const SizedBox.shrink();
  }
}
