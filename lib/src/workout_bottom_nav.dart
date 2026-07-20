import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'nav_item.dart';

/// A single-pill navigation bar focusing on a primary call-to-action button.
///
/// Inspired by workout/sports apps where the "Start" button is the main focus.
/// It displays standard navigation items on the left and a prominent action button
/// on the right, all within the same pill-shaped container.
class WorkoutBottomNav extends StatelessWidget {
  /// Navigation items for the left side of the pill container.
  final List<NavItem> items;
  
  /// Current active index of the navigation items.
  final int currentIndex;
  
  /// Callback when a navigation tab is tapped.
  final ValueChanged<int>? onTap;
  
  /// Text for the main action button (e.g., 'Start').
  final String actionButtonText;
  
  /// Callback when the action button is tapped.
  final VoidCallback? onActionTap;
  
  /// Background color of the entire pill container.
  final Color backgroundColor;
  
  /// Background color of the action button.
  final Color actionButtonColor;
  
  /// Color of active icon.
  final Color activeColor;
  
  /// Color of inactive icons.
  final Color inactiveColor;
  
  /// Height of the navigation pill.
  final double height;
  
  /// Outer padding for the entire widget.
  final EdgeInsetsGeometry padding;

  const WorkoutBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.actionButtonText,
    this.onTap,
    this.onActionTap,
    this.backgroundColor = Colors.white,
    this.actionButtonColor = const Color(0xFFE6FF00), // Neon Yellow/Green
    this.activeColor = const Color(0xFF1E1E1E), // Near black
    this.inactiveColor = const Color(0xFF9E9E9E), // Gray
    this.height = 70,
    this.padding = const EdgeInsets.only(left: 20, right: 20, bottom: 24, top: 12),
  });

  @override
  Widget build(BuildContext context) {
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
          padding: const EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 8),
          child: Row(
            children: [
              // Left Navigation Items
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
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
                        child: Padding(
                          padding: const EdgeInsets.only(right: 24.0),
                          child: _WorkoutTab(
                            item: item,
                            isSelected: isSelected,
                            activeColor: activeColor,
                            inactiveColor: inactiveColor,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              
              // Right Action Button
              GestureDetector(
                onTap: onActionTap,
                child: Container(
                  padding: const EdgeInsets.only(left: 20, right: 8, top: 6, bottom: 6),
                  decoration: BoxDecoration(
                    color: actionButtonColor,
                    borderRadius: BorderRadius.circular((height - 16) / 2),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        actionButtonText,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: height - 28,
                        height: height - 28,
                        decoration: const BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkoutTab extends StatelessWidget {
  final NavItem item;
  final bool isSelected;
  final Color activeColor;
  final Color inactiveColor;

  const _WorkoutTab({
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
      child: _buildIcon(icon, color),
    );
  }

  Widget _buildIcon(dynamic icon, Color color) {
    if (icon is String) {
      return ColorFiltered(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        child: Lottie.asset(
          icon,
          width: 26,
          height: 26,
        ),
      );
    } else if (icon is IconData) {
      return Icon(icon, color: color, size: 26);
    } else if (icon is Widget) {
      return icon;
    }
    return const SizedBox(width: 26, height: 26);
  }
}
