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

class _ExamplePageState extends State<ExamplePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modern Navbar')),
      body: Center(
        child: Text(
          'Tab: $_currentIndex',
          style: const TextStyle(fontSize: 24),
        ),
      ),
      bottomNavigationBar: ModernBottomNav(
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
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
