import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'nav_item.dart';

/// A commerce-first bottom navigation bar inspired by "Shop Market" design.
///
/// Features a floating pill-shaped container, stacked icon and text labels,
/// and a prominent highlighted item (typically a Cart) with badge support.
///
/// ```dart
/// ShopBottomNav(
///   items: [
///     NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
///     NavItem(label: 'Explore', activeIcon: IconlyBold.discovery, inactiveIcon: IconlyLight.discovery),
///     NavItem(label: 'Cart', activeIcon: IconlyBold.buy, inactiveIcon: IconlyLight.buy, badge: '3'),
///     NavItem(label: 'Saved', activeIcon: IconlyBold.bookmark, inactiveIcon: IconlyLight.bookmark),
///     NavItem(label: 'Profile', activeIcon: IconlyBold.profile, inactiveIcon: IconlyLight.profile),
///   ],
///   currentIndex: 0,
///   highlightedIndex: 2,
///   onTap: (index) {},
/// )
/// ```
class ShopBottomNav extends StatelessWidget {
  /// The list of navigation items.
  final List<NavItem> items;

  /// Index of the currently selected tab.
  final int currentIndex;

  /// Index of the item to be highlighted (e.g., the Cart).
  final int highlightedIndex;

  /// Callback when a tab is tapped.
  final ValueChanged<int>? onTap;

  /// Background color of the pill container.
  final Color barColor;

  /// Color of the highlighted item's background pill.
  final Color highlightColor;

  /// Color of the badge background.
  final Color badgeColor;

  /// Color of the selected tab's text and icon.
  final Color selectedColor;

  /// Color of unselected tab icons and text.
  final Color unselectedColor;

  /// Height of the pill container.
  final double barHeight;

  /// Horizontal padding around the entire bar.
  final EdgeInsetsGeometry padding;

  /// Builder for custom profile/avatar icon.
  /// If provided, this will be used when the item's icon is supposed to be rendered.
  final Widget Function(int index, bool isSelected)? avatarBuilder;

  const ShopBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    this.highlightedIndex = 2,
    this.onTap,
    this.barColor = const Color(0xFFF2F2F7),
    this.highlightColor = const Color(0xFFFDECEE),
    this.badgeColor = const Color(0xFFFF3B30),
    this.selectedColor = const Color(0xFF1C1C1E),
    this.unselectedColor = const Color(0xFF8E8E93),
    this.barHeight = 72,
    this.padding = const EdgeInsets.only(left: 24, right: 24, bottom: 24, top: 10),
    this.avatarBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: padding,
        child: Container(
          height: barHeight,
          decoration: BoxDecoration(
            color: barColor,
            borderRadius: BorderRadius.circular(barHeight / 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = currentIndex == index;
              final isHighlighted = highlightedIndex == index;

              return Expanded(
                child: _ShopTabItem(
                  item: item,
                  index: index,
                  isSelected: isSelected,
                  isHighlighted: isHighlighted,
                  selectedColor: selectedColor,
                  unselectedColor: unselectedColor,
                  highlightColor: highlightColor,
                  badgeColor: badgeColor,
                  avatarBuilder: avatarBuilder,
                  onTap: () {
                    if (currentIndex != index) {
                      onTap?.call(index);
                    }
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class _ShopTabItem extends StatelessWidget {
  final NavItem item;
  final int index;
  final bool isSelected;
  final bool isHighlighted;
  final Color selectedColor;
  final Color unselectedColor;
  final Color highlightColor;
  final Color badgeColor;
  final Widget Function(int index, bool isSelected)? avatarBuilder;
  final VoidCallback onTap;

  const _ShopTabItem({
    required this.item,
    required this.index,
    required this.isSelected,
    required this.isHighlighted,
    required this.selectedColor,
    required this.unselectedColor,
    required this.highlightColor,
    required this.badgeColor,
    this.avatarBuilder,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected || isHighlighted ? selectedColor : unselectedColor;
    final fontWeight = isSelected ? FontWeight.bold : FontWeight.w500;
    
    Widget iconWidget;
    
    // 1. Check if a custom avatar builder is provided and handles this index
    if (avatarBuilder != null) {
      final customAvatar = avatarBuilder!(index, isSelected);
      iconWidget = customAvatar;
    } else {
      // 2. Otherwise, build the standard icon (Lottie, IconData, or generic Widget)
      iconWidget = _buildIcon(
        isSelected ? item.activeIcon : item.inactiveIcon,
        color,
      );
    }

    // 3. Render the notification badge if the item has one configured
    if (item.badge != null && item.badge!.isNotEmpty) {
      iconWidget = Stack(
        clipBehavior: Clip.none,
        children: [
          iconWidget,
          // Position the badge at the top-right corner of the icon
          Positioned(
            right: -6,
            top: -4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: badgeColor,
                shape: BoxShape.circle,
                // Add a white border to make the badge pop against the background
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Text(
                item.badge!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      );
    }

    // 4. Combine the icon (and badge) with the text label vertically
    Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        iconWidget,
        const SizedBox(height: 4),
        Text(
          item.label,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: fontWeight,
          ),
        ),
      ],
    );

    // 5. Wrap the content in a highlighted capsule if this is the highlighted index
    if (isHighlighted) {
      content = Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: highlightColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: content,
      );
    }

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: content,
        ),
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
