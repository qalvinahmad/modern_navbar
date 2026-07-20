/// A highly customizable modern bottom navigation bar for Flutter.
///
/// Features pill-shaped design, detached action button, Lottie animation
/// support, and dark/light theme. Works on mobile, web, and desktop.
///
/// ```dart
/// import 'package:modern_navbar/modern_navbar.dart';
///
/// ModernBottomNav(
///   items: [
///     NavItem(label: 'Home', activeIcon: Icons.home, inactiveIcon: Icons.home_outlined),
///   ],
///   currentIndex: 0,
///   onTap: (index) {},
/// )
/// ```
library;

export 'src/modern_bottom_nav.dart';
export 'src/nav_item.dart';
export 'src/detached_button.dart';
