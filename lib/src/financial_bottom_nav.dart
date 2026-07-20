import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'nav_item.dart';

/// A segmented navigation bar with strong active-state clarity and a glowing oval center button.
///
/// Designed for financial apps or any app requiring a prominent, pill-shaped
/// glowing action button in the center, while keeping the active navigation tabs
/// distinctly dark and readable.
class FinancialBottomNav extends StatelessWidget {
  /// Navigation items to be split equally on the left and right of the center item.
  /// Typically an even number of items (e.g., 4 items).
  final List<NavItem> items;
  
  /// The distinct center action item.
  final NavItem centerItem;
  
  /// Current active index of the navigation items.
  final int currentIndex;
  
  /// Callback when a side navigation tab is tapped.
  final ValueChanged<int>? onTap;
  
  /// Callback when the center action button is tapped.
  final VoidCallback? onCenterTap;
  
  /// Background color of the entire pill container.
  final Color backgroundColor;
  
  /// Primary color used for the center oval button background and its glow.
  final Color centerItemColor;
  
  /// Icon color inside the center action button.
  final Color centerIconColor;
  
  /// Color of active icon and text for side items (usually bold and dark).
  final Color activeColor;
  
  /// Color of inactive icons and text for side items.
  final Color inactiveColor;
  
  /// Height of the navigation pill.
  final double height;
  
  /// Outer padding for the entire widget.
  final EdgeInsetsGeometry padding;

  const FinancialBottomNav({
    super.key,
    required this.items,
    required this.centerItem,
    required this.currentIndex,
    this.onTap,
    this.onCenterTap,
    this.backgroundColor = Colors.white,
    this.centerItemColor = const Color(0xFF8B5CF6), // Vibrant Purple
    this.centerIconColor = Colors.white,
    this.activeColor = const Color(0xFF1E1E1E), // Near black for strong clarity
    this.inactiveColor = const Color(0xFF9E9E9E), // Gray
    this.height = 76,
    this.padding = const EdgeInsets.only(left: 16, right: 16, bottom: 24, top: 12),
  });

  @override
  Widget build(BuildContext context) {
    // Split items into left and right groups
    final halfLength = (items.length / 2).ceil();
    final leftItems = items.sublist(0, halfLength);
    final rightItems = items.sublist(halfLength);

    return SafeArea(
      child: Padding(
        padding: padding,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(height / 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Left side items
              ...leftItems.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isSelected = currentIndex == index;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (currentIndex != index && onTap != null) {
                        onTap!(index);
                      }
                    },
                    behavior: HitTestBehavior.opaque,
                    child: _FinancialTab(
                      item: item,
                      isSelected: isSelected,
                      activeColor: activeColor,
                      inactiveColor: inactiveColor,
                    ),
                  ),
                );
              }),

              // Center Action Button (Oval Glow)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: GestureDetector(
                  onTap: onCenterTap,
                  child: Container(
                    height: height - 24,
                    width: height + 8, // Oval/Pill shape (wider than height)
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular((height - 24) / 2),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          centerItemColor.withValues(alpha: 0.7),
                          centerItemColor,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: centerItemColor.withValues(alpha: 0.4),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: _buildIcon(centerItem.activeIcon, centerIconColor, size: 24),
                    ),
                  ),
                ),
              ),

              // Right side items
              ...rightItems.asMap().entries.map((entry) {
                final index = entry.key + halfLength;
                final item = entry.value;
                final isSelected = currentIndex == index;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (currentIndex != index && onTap != null) {
                        onTap!(index);
                      }
                    },
                    behavior: HitTestBehavior.opaque,
                    child: _FinancialTab(
                      item: item,
                      isSelected: isSelected,
                      activeColor: activeColor,
                      inactiveColor: inactiveColor,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(dynamic icon, Color color, {double size = 24}) {
    if (icon is String) {
      return ColorFiltered(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        child: Lottie.asset(
          icon,
          width: size,
          height: size,
        ),
      );
    } else if (icon is IconData) {
      return Icon(icon, color: color, size: size);
    } else if (icon is Widget) {
      return icon;
    }
    return SizedBox(width: size, height: size);
  }
}

class _FinancialTab extends StatelessWidget {
  final NavItem item;
  final bool isSelected;
  final Color activeColor;
  final Color inactiveColor;

  const _FinancialTab({
    required this.item,
    required this.isSelected,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? activeColor : inactiveColor;
    final icon = isSelected ? item.activeIcon : item.inactiveIcon;

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: _buildIcon(icon, color),
        ),
        const SizedBox(height: 4),
        Text(
          item.label,
          style: TextStyle(
            color: color,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildIcon(dynamic icon, Color color) {
    if (icon is String) {
      return ColorFiltered(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        child: Lottie.asset(
          icon,
          width: 24,
          height: 24,
        ),
      );
    } else if (icon is IconData) {
      return Icon(icon, color: color, size: 24);
    } else if (icon is Widget) {
      return icon;
    }
    return const SizedBox(width: 24, height: 24);
  }
}
