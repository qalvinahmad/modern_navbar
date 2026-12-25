import 'package:flutter/material.dart';
import 'package:modern_navbar/modern_navbar.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern Navbar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const GalleryPage(),
    );
  }
}

const _home = NavItem(
  label: 'Home',
  activeIcon: Icons.home_rounded,
  inactiveIcon: Icons.home_outlined,
);
const _explore = NavItem(
  label: 'Explore',
  activeIcon: Icons.explore,
  inactiveIcon: Icons.explore_outlined,
);
const _activity = NavItem(
  label: 'Activity',
  activeIcon: Icons.insert_chart,
  inactiveIcon: Icons.insert_chart_outlined,
);
const _saved = NavItem(
  label: 'Saved',
  activeIcon: Icons.bookmark,
  inactiveIcon: Icons.bookmark_border,
);
const _search = NavItem(
  label: 'Search',
  activeIcon: Icons.search,
  inactiveIcon: Icons.search,
);
const _profile = NavItem(
  label: 'Profile',
  activeIcon: Icons.person,
  inactiveIcon: Icons.person_outline,
);
const _alerts = NavItem(
  label: 'Alerts',
  activeIcon: Icons.notifications,
  inactiveIcon: Icons.notifications_none,
  badge: '2',
);
const _cart = NavItem(
  label: 'Cart',
  activeIcon: Icons.shopping_cart,
  inactiveIcon: Icons.shopping_cart_outlined,
  badge: '3',
);

/// Shows every bar at once, each with its own selected tab.
class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    void say(String text) => ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));

    final bars = <String, Widget Function(int, ValueChanged<int>)>{
      'ModernBottomNav': (index, onTap) => ModernBottomNav(
            items: const [_home, _activity, _profile],
            detachedItem: const NavItem(
              label: 'RUN',
              activeIcon: Icons.directions_run,
              inactiveIcon: Icons.directions_run,
            ),
            currentIndex: index,
            onTap: onTap,
          ),
      'BankBottomNav': (index, onTap) => BankBottomNav(
            items: const [_home, _activity, _alerts, _search],
            centerItem: const NavItem(
              label: 'Transfer',
              activeIcon: Icons.swap_horiz,
              inactiveIcon: Icons.swap_horiz,
            ),
            currentIndex: index,
            onTap: onTap,
            onCenterTap: () => say('Transfer'),
          ),
      'FinancialBottomNav': (index, onTap) => FinancialBottomNav(
            items: const [_home, _explore, _activity, _profile],
            centerItem: const NavItem(
              label: 'Swap',
              activeIcon: Icons.swap_horiz,
              inactiveIcon: Icons.swap_horiz,
            ),
            currentIndex: index,
            onTap: onTap,
            onCenterTap: () => say('Swap'),
          ),
      'HealthBottomNav': (index, onTap) => HealthBottomNav(
            items: const [_home, _activity, _saved, _profile],
            centerItem: const NavItem(
              label: 'Play',
              activeIcon: Icons.play_arrow_rounded,
              inactiveIcon: Icons.play_arrow_rounded,
            ),
            currentIndex: index,
            onTap: onTap,
            onCenterTap: () => say('Play'),
          ),
      'ShopBottomNav': (index, onTap) => ShopBottomNav(
            items: const [_home, _explore, _cart, _saved, _profile],
            currentIndex: index,
            onTap: onTap,
          ),
      'MinimalShoppingNav': (index, onTap) => MinimalShoppingNav(
            items: const [_home, _search, _saved, _alerts],
            cartItem: _cart,
            currentIndex: index,
            onTap: onTap,
            onCartTap: () => say('Cart'),
          ),
      'WorkoutBottomNav': (index, onTap) => WorkoutBottomNav(
            items: const [_home, _activity, _saved],
            actionButtonText: 'Start',
            currentIndex: index,
            onTap: onTap,
            onActionTap: () => say('Start'),
          ),
      'ToolBottomNav': (index, onTap) => ToolBottomNav(
            items: const [
              NavItem(
                label: 'Adjust',
                activeIcon: Icons.tune,
                inactiveIcon: Icons.tune,
              ),
              NavItem(
                label: 'Crop',
                activeIcon: Icons.crop,
                inactiveIcon: Icons.crop,
              ),
              NavItem(
                label: 'Focus',
                activeIcon: Icons.center_focus_strong,
                inactiveIcon: Icons.center_focus_weak,
              ),
              NavItem(
                label: 'Filters',
                activeIcon: Icons.palette,
                inactiveIcon: Icons.palette_outlined,
              ),
            ],
            centerItem: const NavItem(
              label: 'Edit',
              activeIcon: Icons.auto_fix_high,
              inactiveIcon: Icons.auto_fix_high,
            ),
            currentIndex: index,
            onTap: onTap,
            onCenterTap: () => say('Edit'),
          ),
    };

    return Scaffold(
      backgroundColor: const Color(0xFFECEDF1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Wrap(
              spacing: 24,
              runSpacing: 8,
              children: [
                for (final MapEntry(key: name, value: build) in bars.entries)
                  SizedBox(width: 390, child: _Demo(name: name, build: build)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Demo extends StatefulWidget {
  final String name;
  final Widget Function(int index, ValueChanged<int> onTap) build;

  const _Demo({required this.name, required this.build});

  @override
  State<_Demo> createState() => _DemoState();
}

class _DemoState extends State<_Demo> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, top: 8),
          child: Text(
            widget.name,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ),
        widget.build(_index, (index) => setState(() => _index = index)),
      ],
    );
  }
}
