import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:modern_navbar/modern_navbar.dart';

void main() {
  group('ModernBottomNav', () {
    testWidgets('renders with required parameters', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: ModernBottomNav(
              items: const [
                NavItem(
                  label: 'Home',
                  activeIcon: Icons.home,
                  inactiveIcon: Icons.home_outlined,
                ),
                NavItem(
                  label: 'Profile',
                  activeIcon: Icons.person,
                  inactiveIcon: Icons.person_outline,
                ),
              ],
              currentIndex: 0,
              onTap: (_) {},
            ),
          ),
        ),
      );

      expect(find.byType(ModernBottomNav), findsOneWidget);
    });

    testWidgets('renders with detached button', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: ModernBottomNav(
              items: const [
                NavItem(
                  label: 'Home',
                  activeIcon: Icons.home,
                  inactiveIcon: Icons.home_outlined,
                ),
              ],
              detachedItem: const NavItem(
                label: 'ADD',
                activeIcon: Icons.add,
                inactiveIcon: Icons.add,
              ),
              currentIndex: 0,
              onTap: (_) {},
            ),
          ),
        ),
      );

      expect(find.byType(ModernBottomNav), findsOneWidget);
      expect(find.byType(DetachedButton), findsOneWidget);
    });

    testWidgets('calls onTap when tab is tapped', (tester) async {
      int? tappedIndex;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: ModernBottomNav(
              items: const [
                NavItem(
                  label: 'Home',
                  activeIcon: Icons.home,
                  inactiveIcon: Icons.home_outlined,
                ),
                NavItem(
                  label: 'Profile',
                  activeIcon: Icons.person,
                  inactiveIcon: Icons.person_outline,
                ),
              ],
              currentIndex: 0,
              onTap: (index) => tappedIndex = index,
            ),
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.person_outline));
      await tester.pump();

      expect(tappedIndex, 1);
    });

    testWidgets('does not call onTap for already selected tab', (tester) async {
      int? tappedIndex;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: ModernBottomNav(
              items: const [
                NavItem(
                  label: 'Home',
                  activeIcon: Icons.home,
                  inactiveIcon: Icons.home_outlined,
                ),
              ],
              currentIndex: 0,
              onTap: (index) => tappedIndex = index,
            ),
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.home));
      await tester.pump();

      expect(tappedIndex, isNull);
    });

    testWidgets('supports tooltip', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: ModernBottomNav(
              items: const [
                NavItem(
                  label: 'Home',
                  activeIcon: Icons.home,
                  inactiveIcon: Icons.home_outlined,
                  tooltip: 'Go home',
                ),
              ],
              currentIndex: 0,
              onTap: (_) {},
            ),
          ),
        ),
      );

      expect(find.byType(Tooltip), findsOneWidget);
    });
  });
}
