import 'package:material_ui/material_ui.dart';

import 'nav_item.dart';
import 'nav_support.dart';

/// A commerce-first bottom navigation bar inspired by "Shop Market" design.
///
/// Features a floating pill-shaped container, stacked icon and text labels,
/// and a prominent highlighted item (typically a Cart) with badge support.
///
/// ```dart
/// ShopBottomNav(
///   items: [
///     NavItem(label: 'Home', activeIcon: Icons.home_rounded, inactiveIcon: Icons.home_outlined),
///     NavItem(label: 'Explore', activeIcon: Icons.explore, inactiveIcon: Icons.explore_outlined),
///     NavItem(label: 'Cart', activeIcon: Icons.shopping_cart, inactiveIcon: Icons.shopping_cart_outlined, badge: '3'),
///     NavItem(label: 'Saved', activeIcon: Icons.bookmark, inactiveIcon: Icons.bookmark_border),
///     NavItem(label: 'Profile', activeIcon: Icons.person, inactiveIcon: Icons.person_outline),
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
    this.padding =
        const EdgeInsets.only(left: 24, right: 24, bottom: 24, top: 10),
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
      iconWidget = buildNavIcon(
        isSelected ? item.activeIcon : item.inactiveIcon,
        color,
        24,
      );
    }

    // 3. Render the notification badge if the item has one configured
    iconWidget = withNavBadge(iconWidget, item.badge, color: badgeColor);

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

    return NavTapTarget(
      item: item,
      selected: isSelected,
      onTap: onTap,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: FittedBox(fit: BoxFit.scaleDown, child: content),
        ),
      ),
    );
  }
}
