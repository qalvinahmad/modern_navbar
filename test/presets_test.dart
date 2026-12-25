import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modern_navbar/modern_navbar.dart';

// `find.byTooltip` only knows the tooltip of package:flutter/material.dart.
Finder byTooltip(String message) => find.byWidgetPredicate(
    (widget) => widget is Tooltip && widget.message == message);

NavItem item(String label, {String? badge, String? tooltip}) => NavItem(
      label: label,
      activeIcon: Icons.home,
      inactiveIcon: Icons.home_outlined,
      badge: badge,
      tooltip: tooltip,
    );

typedef BarBuilder = Widget Function(ValueChanged<int> onTap);

final tabs = [
  item('One'),
  item('Two', badge: '7', tooltip: 'Second tab'),
  item('Three'),
  item('Four'),
];

final bars = <String, BarBuilder>{
  'ModernBottomNav': (onTap) =>
      ModernBottomNav(items: tabs, currentIndex: 0, onTap: onTap),
  'BankBottomNav': (onTap) => BankBottomNav(
      items: tabs, centerItem: item('Mid'), currentIndex: 0, onTap: onTap),
  'FinancialBottomNav': (onTap) => FinancialBottomNav(
      items: tabs, centerItem: item('Mid'), currentIndex: 0, onTap: onTap),
  'HealthBottomNav': (onTap) => HealthBottomNav(
      items: tabs, centerItem: item('Mid'), currentIndex: 0, onTap: onTap),
  'ToolBottomNav': (onTap) => ToolBottomNav(
      items: tabs, centerItem: item('Mid'), currentIndex: 0, onTap: onTap),
  'ShopBottomNav': (onTap) =>
      ShopBottomNav(items: tabs, currentIndex: 0, onTap: onTap),
  'MinimalShoppingNav': (onTap) => MinimalShoppingNav(
      items: tabs, cartItem: item('Cart'), currentIndex: 0, onTap: onTap),
  'WorkoutBottomNav': (onTap) => WorkoutBottomNav(
      items: tabs, actionButtonText: 'Start', currentIndex: 0, onTap: onTap),
};

Future<void> pumpBar(WidgetTester tester, Widget bar, {double width = 400}) {
  tester.view.physicalSize = Size(width, 700);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return tester
      .pumpWidget(MaterialApp(home: Scaffold(bottomNavigationBar: bar)));
}

void main() {
  for (final MapEntry(key: name, value: build) in bars.entries) {
    group(name, () {
      testWidgets('shows badges and tooltips, reports taps', (tester) async {
        final taps = <int>[];
        await pumpBar(tester, build(taps.add));

        expect(find.text('7'), findsOneWidget);
        expect(byTooltip('Second tab'), findsOneWidget);

        await tester.tap(byTooltip('Second tab'));
        expect(taps, [1]);
      });

      testWidgets('announces every tab as a button', (tester) async {
        final handle = tester.ensureSemantics();
        await pumpBar(tester, build((_) {}));

        for (final tab in tabs) {
          expect(
            tester.getSemantics(find.bySemanticsLabel(tab.label)),
            isSemantics(
              label: tab.label,
              isButton: true,
              hasTapAction: true,
              isSelected: tab.label == 'One',
            ),
          );
        }
        handle.dispose();
      });

      for (final width in [320.0, 360.0]) {
        testWidgets('does not overflow at $width', (tester) async {
          await pumpBar(tester, build((_) {}), width: width);
          expect(tester.takeException(), isNull);
        });
      }
    });
  }

  testWidgets('center, cart and action buttons call back', (tester) async {
    var calls = 0;
    void hit() => calls++;
    final buttons = <Widget, Finder>{
      BankBottomNav(
          items: tabs,
          centerItem: item('Mid', tooltip: 'mid'),
          currentIndex: 0,
          onCenterTap: hit): byTooltip('mid'),
      MinimalShoppingNav(
          items: tabs,
          cartItem: item('Cart', tooltip: 'cart'),
          currentIndex: 0,
          onCartTap: hit): byTooltip('cart'),
      WorkoutBottomNav(
          items: tabs,
          actionButtonText: 'Start',
          currentIndex: 0,
          onActionTap: hit): find.text('Start'),
    };
    for (final MapEntry(key: bar, value: finder) in buttons.entries) {
      await pumpBar(tester, bar);
      await tester.tap(finder);
    }
    expect(calls, 3);
  });

  testWidgets('isDark also applies to the detached button', (tester) async {
    await pumpBar(
      tester,
      ModernBottomNav(
        items: tabs,
        detachedItem: item('Run'),
        currentIndex: 0,
        isDark: true,
      ),
    );
    final button = tester.widget<DetachedButton>(find.byType(DetachedButton));
    expect(button.backgroundColor, const Color(0xFF2C2C2E));
  });
}
