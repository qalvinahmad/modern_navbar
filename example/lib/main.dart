import 'package:flutter/material.dart';
import 'package:modern_navbar/modern_navbar.dart';
import 'package:iconly/iconly.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern Navbar Example',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const ExamplePage(),
    );
  }
}

class ExamplePage extends StatefulWidget {
  const ExamplePage({super.key});

  @override
  State<ExamplePage> createState() => _ExamplePageState();
}

enum NavStyle { modern, shop, minimal, workout, tool, bank, health, financial }

class _ExamplePageState extends State<ExamplePage> {
  int _currentIndex = 0;
  NavStyle _navStyle = NavStyle.minimal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navbar Examples'),
        actions: [
          PopupMenuButton<NavStyle>(
            onSelected: (NavStyle style) {
              setState(() {
                _navStyle = style;
                _currentIndex = 0; // Reset index to avoid out of bounds
              });
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<NavStyle>>[
              const PopupMenuItem<NavStyle>(
                value: NavStyle.financial,
                child: Text('Financial Nav (Oval Glow)'),
              ),
              const PopupMenuItem<NavStyle>(
                value: NavStyle.health,
                child: Text('Health Nav (Solid Center)'),
              ),
              const PopupMenuItem<NavStyle>(
                value: NavStyle.bank,
                child: Text('Bank Nav (Glow Center)'),
              ),
              const PopupMenuItem<NavStyle>(
                value: NavStyle.tool,
                child: Text('Tool Nav (Photo Edit)'),
              ),
              const PopupMenuItem<NavStyle>(
                value: NavStyle.workout,
                child: Text('Workout Nav (Action-driven)'),
              ),
              const PopupMenuItem<NavStyle>(
                value: NavStyle.minimal,
                child: Text('Minimal Shopping Nav'),
              ),
              const PopupMenuItem<NavStyle>(
                value: NavStyle.shop,
                child: Text('Shop Nav (Pill)'),
              ),
              const PopupMenuItem<NavStyle>(
                value: NavStyle.modern,
                child: Text('Modern Nav (Detached)'),
              ),
            ],
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF9F9FB),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Tab: $_currentIndex',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            Text(
              'Style: ${_navStyle.name}',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    switch (_navStyle) {
      case NavStyle.financial:
        return _buildFinancialNav();
      case NavStyle.health:
        return _buildHealthNav();
      case NavStyle.bank:
        return _buildBankNav();
      case NavStyle.tool:
        return _buildToolNav();
      case NavStyle.workout:
        return _buildWorkoutNav();
      case NavStyle.minimal:
        return _buildMinimalNav();
      case NavStyle.shop:
        return _buildShopNav();
      case NavStyle.modern:
        return _buildModernNav();
    }
  }

  Widget _buildFinancialNav() {
    return FinancialBottomNav(
      items: const [
        NavItem(
          label: 'Home',
          activeIcon: IconlyBold.home,
          inactiveIcon: IconlyLight.home,
        ),
        NavItem(
          label: 'Explore',
          activeIcon: IconlyBold.discovery,
          inactiveIcon: IconlyLight.discovery,
        ),
        NavItem(
          label: 'Analyze',
          activeIcon: IconlyBold.chart,
          inactiveIcon: IconlyLight.chart,
        ),
        NavItem(
          label: 'Jobs',
          activeIcon: IconlyBold.work,
          inactiveIcon: IconlyLight.work,
        ),
      ],
      centerItem: const NavItem(
        label: 'Swap',
        activeIcon: IconlyBold.swap,
        inactiveIcon: IconlyLight.swap,
      ),
      currentIndex: _currentIndex >= 4 ? 0 : _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
      onCenterTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Financial Exchange Initiated!')),
        );
      },
    );
  }

  Widget _buildHealthNav() {
    return HealthBottomNav(
      items: const [
        NavItem(
          label: 'Home',
          activeIcon: IconlyBold.home,
          inactiveIcon: IconlyLight.home,
        ),
        NavItem(
          label: 'Activity',
          activeIcon: IconlyBold.chart,
          inactiveIcon: IconlyLight.chart,
        ),
        NavItem(
          label: 'Nutrition',
          activeIcon: IconlyBold.ticket_star, // Changed to a more fitting icon
          inactiveIcon: IconlyLight.ticket_star,
        ),
        NavItem(
          label: 'Sleep',
          activeIcon: IconlyBold.bookmark, // Changed to a more fitting icon
          inactiveIcon: IconlyLight.bookmark,
        ),
      ],
      centerItem: const NavItem(
        label: 'Play',
        activeIcon: IconlyBold.play,
        inactiveIcon: IconlyLight.play,
      ),
      currentIndex: _currentIndex >= 4 ? 0 : _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
      onCenterTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Starting Workout / Playing Media!')),
        );
      },
    );
  }

  Widget _buildBankNav() {
    return BankBottomNav(
      items: const [
        NavItem(
          label: 'Home',
          activeIcon: IconlyBold.home,
          inactiveIcon: IconlyLight.home,
        ),
        NavItem(
          label: 'Goals',
          activeIcon: IconlyBold.chart,
          inactiveIcon: IconlyLight.chart,
        ),
        NavItem(
          label: 'Bills',
          activeIcon: IconlyBold.paper,
          inactiveIcon: IconlyLight.paper,
        ),
        NavItem(
          label: 'Search',
          activeIcon: IconlyBold.search,
          inactiveIcon: IconlyLight.search,
        ),
      ],
      centerItem: const NavItem(
        label: 'Transfer',
        activeIcon: IconlyBold.swap,
        inactiveIcon: IconlyLight.swap,
      ),
      currentIndex: _currentIndex >= 4 ? 0 : _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
      onCenterTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Quick Transfer Modal Opened!')),
        );
      },
    );
  }

  Widget _buildToolNav() {
    return ToolBottomNav(
      items: const [
        NavItem(
          label: 'Adjust',
          activeIcon: IconlyBold.setting,
          inactiveIcon: IconlyLight.setting,
        ),
        NavItem(
          label: 'Crop',
          activeIcon: IconlyBold.scan,
          inactiveIcon: IconlyLight.scan,
        ),
        NavItem(
          label: 'Focus',
          activeIcon: IconlyBold.camera,
          inactiveIcon: IconlyLight.camera,
        ),
        NavItem(
          label: 'Filters',
          activeIcon: IconlyBold.filter,
          inactiveIcon: IconlyLight.filter,
        ),
      ],
      centerItem: const NavItem(
        label: 'Magic Edit',
        activeIcon: IconlyBold.edit,
        inactiveIcon: IconlyLight.edit,
      ),
      currentIndex: _currentIndex >= 4 ? 0 : _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
      onCenterTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Magic Edit Mode Activated!')),
        );
      },
    );
  }

  Widget _buildWorkoutNav() {
    return WorkoutBottomNav(
      items: const [
        NavItem(
          label: 'Home',
          activeIcon: IconlyBold.home,
          inactiveIcon: IconlyLight.home,
        ),
        NavItem(
          label: 'Activity',
          activeIcon: IconlyBold.chart,
          inactiveIcon: IconlyLight.chart,
        ),
        NavItem(
          label: 'Saved',
          activeIcon: IconlyBold.bookmark,
          inactiveIcon: IconlyLight.bookmark,
        ),
      ],
      actionButtonText: 'Start',
      currentIndex: _currentIndex >= 3 ? 0 : _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
      onActionTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Start Workout!')),
        );
      },
    );
  }

  Widget _buildMinimalNav() {
    return MinimalShoppingNav(
      items: const [
        NavItem(
          label: 'Home',
          activeIcon: IconlyBold.home,
          inactiveIcon: IconlyLight.home,
        ),
        NavItem(
          label: 'Search',
          activeIcon: IconlyBold.search,
          inactiveIcon: IconlyLight.search,
        ),
        NavItem(
          label: 'Saved',
          activeIcon: IconlyBold.heart,
          inactiveIcon: IconlyLight.heart,
        ),
        NavItem(
          label: 'Alerts',
          activeIcon: IconlyBold.notification,
          inactiveIcon: IconlyLight.notification,
        ),
      ],
      cartItem: const NavItem(
        label: 'Cart',
        activeIcon: IconlyLight.buy, // Outline icon for cart inside detached button
        inactiveIcon: IconlyLight.buy,
        badge: '3',
      ),
      currentIndex: _currentIndex >= 4 ? 0 : _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
      onCartTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cart tapped!')),
        );
      },
    );
  }

  Widget _buildShopNav() {
    return ShopBottomNav(
      items: const [
        NavItem(
          label: 'Home',
          activeIcon: IconlyBold.home,
          inactiveIcon: IconlyLight.home,
        ),
        NavItem(
          label: 'Explore',
          activeIcon: IconlyBold.discovery,
          inactiveIcon: IconlyLight.discovery,
        ),
        NavItem(
          label: 'Cart',
          activeIcon: IconlyBold.buy,
          inactiveIcon: IconlyLight.buy,
          badge: '3',
        ),
        NavItem(
          label: 'Saved',
          activeIcon: IconlyBold.bookmark,
          inactiveIcon: IconlyLight.bookmark,
        ),
        NavItem(
          label: 'Profile',
          activeIcon: IconlyBold.profile,
          inactiveIcon: IconlyLight.profile,
        ),
      ],
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
    );
  }

  Widget _buildModernNav() {
    return ModernBottomNav(
      items: const [
        NavItem(
          label: 'Home',
          activeIcon: IconlyBold.home,
          inactiveIcon: IconlyLight.home,
        ),
        NavItem(
          label: 'Analytic',
          activeIcon: IconlyBold.chart,
          inactiveIcon: IconlyLight.chart,
        ),
        NavItem(
          label: 'Profile',
          activeIcon: IconlyBold.profile,
          inactiveIcon: IconlyLight.profile,
        ),
      ],
      detachedItem: const NavItem(
        label: 'RUN !',
        activeIcon: IconlyBold.play,
        inactiveIcon: IconlyLight.play,
      ),
      currentIndex: _currentIndex >= 3 ? 0 : _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
    );
  }
}
