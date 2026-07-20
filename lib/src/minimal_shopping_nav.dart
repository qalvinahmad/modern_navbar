import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'nav_item.dart';

/// A minimalist split navigation bar for shopping apps.
///
/// It features a main pill-shaped container on the left for primary navigation,
/// and a detached circular button on the right, heavily emphasizing the cart.
/// Active items in the main pill expand to show their text labels.
class MinimalShoppingNav extends StatelessWidget {
  /// Navigation items for the main pill container.
  final List<NavItem> items;
  
  /// The detached cart item for the right side circular button.
  final NavItem cartItem;
  
  /// Current active index in the main pill.
  final int currentIndex;
  
  /// Callback when a tab in the main pill is tapped.
  final ValueChanged<int>? onTap;
  
  /// Callback when the cart button is tapped.
  final VoidCallback? onCartTap;
  
  /// Background color of the pill and circle.
  final Color backgroundColor;
  
  /// Color of active icon and text.
  final Color activeColor;
  
  /// Color of inactive icons.
  final Color inactiveColor;
  
  /// Color of the badge background.
  final Color badgeColor;
  
  /// Height of the navigation elements.
  final double height;
  
  /// Outer padding for the entire widget.
  final EdgeInsetsGeometry padding;

  const MinimalShoppingNav({
    super.key,
    required this.items,
    required this.cartItem,
    required this.currentIndex,
    this.onTap,
    this.onCartTap,
    this.backgroundColor = Colors.white,
    this.activeColor = const Color(0xFF1E1E1E), // Near black
    this.inactiveColor = const Color(0xFF9E9E9E), // Gray
    this.badgeColor = const Color(0xFFFF3B30), // Red
    this.height = 70,
    this.padding = const EdgeInsets.only(left: 20, right: 20, bottom: 24, top: 12),
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            // Main Pill Navigation
            Expanded(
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: items.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    final isSelected = currentIndex == index;

                    return GestureDetector(
                      onTap: () {
                        if (currentIndex != index && onTap != null) {
                          onTap!(index);
                        }
                      },
                      behavior: HitTestBehavior.opaque,
                      child: _ExpandableTab(
                        item: item,
                        isSelected: isSelected,
                        activeColor: activeColor,
                        inactiveColor: inactiveColor,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(width: 16),
            
            // Detached Cart Button
            GestureDetector(
              onTap: onCartTap,
              child: Container(
                height: height,
                width: height, // Perfect circle
                decoration: BoxDecoration(
                  color: backgroundColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: _CartIconWithBadge(
                    item: cartItem,
                    iconColor: activeColor,
                    badgeColor: badgeColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpandableTab extends StatelessWidget {
  final NavItem item;
  final bool isSelected;
  final Color activeColor;
  final Color inactiveColor;

  const _ExpandableTab({
    required this.item,
    required this.isSelected,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? activeColor : inactiveColor;
    final icon = isSelected ? item.activeIcon : item.inactiveIcon;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.symmetric(
        horizontal: isSelected ? 16 : 8,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: isSelected ? activeColor.withValues(alpha: 0.05) : Colors.transparent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildIcon(icon, color),
          // Use ClipRect & AnimatedSize or similar for smooth expansion
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            child: isSelected
                ? Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      item.label,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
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

class _CartIconWithBadge extends StatelessWidget {
  final NavItem item;
  final Color iconColor;
  final Color badgeColor;

  const _CartIconWithBadge({
    required this.item,
    required this.iconColor,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    Widget iconWidget;
    
    // Default cart icon rendering
    if (item.activeIcon is String) {
      iconWidget = ColorFiltered(
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        child: Lottie.asset(
          item.activeIcon,
          width: 26,
          height: 26,
        ),
      );
    } else if (item.activeIcon is IconData) {
      iconWidget = Icon(item.activeIcon, color: iconColor, size: 26);
    } else if (item.activeIcon is Widget) {
      iconWidget = item.activeIcon;
    } else {
      iconWidget = const SizedBox(width: 26, height: 26);
    }

    if (item.badge == null || item.badge!.isEmpty) {
      return iconWidget;
    }

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        iconWidget,
        Positioned(
          right: -8,
          top: -6,
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: badgeColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Text(
              item.badge!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
