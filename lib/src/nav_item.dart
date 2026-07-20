import 'package:flutter/material.dart';

/// Represents a single navigation item.
///
/// Supports three icon types:
/// - [IconData] for standard Flutter icons
/// - Lottie asset path (String) for animations
/// - Custom [Widget] for full control
///
/// ```dart
/// NavItem(
///   label: 'Home',
///   activeIcon: IconlyBold.home,
///   inactiveIcon: IconlyLight.home,
/// )
/// ```
class NavItem {
  /// The label displayed below the icon when selected.
  final String label;

  /// Icon shown when this item is selected.
  ///
  /// Can be:
  /// - [IconData] (e.g., `IconlyBold.home`)
  /// - [String] Lottie asset path (e.g., `'assets/run.json'`)
  /// - [Widget] for custom rendering
  final dynamic activeIcon;

  /// Icon shown when this item is not selected.
  ///
  /// Same types as [activeIcon].
  final dynamic inactiveIcon;

  /// Optional tooltip displayed on long press.
  final String? tooltip;

  const NavItem({
    required this.label,
    required this.activeIcon,
    required this.inactiveIcon,
    this.tooltip,
  });
}
