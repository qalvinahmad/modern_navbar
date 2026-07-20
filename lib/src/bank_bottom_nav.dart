import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'nav_item.dart';

/// A utility-focused navigation bar with a vibrant circular center button.
///
/// Designed for banking or finance apps where a prominent primary action
/// (like Transfer or Scan QR) is needed in the center. The active state
/// of side items uses a primary color to match the brand identity.
class BankBottomNav extends StatelessWidget {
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
  
  /// Primary color used for active side items and center button background/glow.
  final Color primaryColor;
  
  /// Icon color inside the center action button.
  final Color centerIconColor;
  
  /// Color of inactive icons and text for side items.
  final Color inactiveColor;
  
  /// Height of the navigation pill.
  final double height;
  
  /// Outer padding for the entire widget.
  final EdgeInsetsGeometry padding;

  const BankBottomNav({
    super.key,
    required this.items,
    required this.centerItem,
    required this.currentIndex,
    this.onTap,
    this.onCenterTap,
    this.backgroundColor = Colors.white,
    this.primaryColor = const Color(0xFF2962FF), // Vibrant Blue
    this.centerIconColor = Colors.white,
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
                    child: _BankTab(
                      item: item,
                      isSelected: isSelected,
                      primaryColor: primaryColor,
                      inactiveColor: inactiveColor,
                    ),
                  ),
                );
              }),

              // Center Action Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: GestureDetector(
                  onTap: onCenterTap,
                  child: Container(
                    height: height - 16,
                    width: height - 16, // Perfect circle
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          primaryColor.withValues(alpha: 0.8),
                          primaryColor,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withValues(alpha: 0.4),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: _buildIcon(centerItem.activeIcon, centerIconColor, size: 26),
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
                    child: _BankTab(
                      item: item,
                      isSelected: isSelected,
                      primaryColor: primaryColor,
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

class _BankTab extends StatelessWidget {
  final NavItem item;
  final bool isSelected;
  final Color primaryColor;
  final Color inactiveColor;

  const _BankTab({
    required this.item,
    required this.isSelected,
    required this.primaryColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? primaryColor : inactiveColor;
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
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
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
