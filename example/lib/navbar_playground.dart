import 'package:material_ui/material_ui.dart';
import 'package:modern_navbar/modern_navbar.dart';

import 'playground.dart';

const _tabs = [
  NavItem(
    label: 'Home',
    activeIcon: Icons.home_rounded,
    inactiveIcon: Icons.home_outlined,
  ),
  NavItem(
    label: 'Saved',
    activeIcon: Icons.bookmark,
    inactiveIcon: Icons.bookmark_border,
  ),
  NavItem(
    label: 'Alerts',
    activeIcon: Icons.notifications,
    inactiveIcon: Icons.notifications_none,
  ),
  NavItem(
    label: 'Profile',
    activeIcon: Icons.person,
    inactiveIcon: Icons.person_outline,
  ),
];
const _tabIcons = [
  ('home_rounded', 'home_outlined'),
  ('bookmark', 'bookmark_border'),
  ('notifications', 'notifications_none'),
  ('person', 'person_outline'),
];

/// One color or size of a bar: control name, parameter name, package default.
typedef _Option = (String label, String parameter, num initial);

/// What can be changed on each bar. The numbers are the package defaults.
const _options = <String, List<_Option>>{
  'ModernBottomNav': [
    ('Active', 'selectedColor', 0xFF00BFFF),
    ('Active text', 'selectedTextColor', 0xFFFFFFFF),
    ('Height', 'barHeight', 64),
    ('Icon size', 'iconSize', 22),
    ('Button size', 'detachedButtonSize', 64),
  ],
  'BankBottomNav': [
    ('Bar', 'backgroundColor', 0xFFFFFFFF),
    ('Accent', 'primaryColor', 0xFF2962FF),
    ('Button icon', 'centerIconColor', 0xFFFFFFFF),
    ('Inactive', 'inactiveColor', 0xFF9E9E9E),
    ('Height', 'height', 76),
  ],
  'FinancialBottomNav': [
    ('Bar', 'backgroundColor', 0xFFFFFFFF),
    ('Button', 'centerItemColor', 0xFF8B5CF6),
    ('Button icon', 'centerIconColor', 0xFFFFFFFF),
    ('Active', 'activeColor', 0xFF1E1E1E),
    ('Inactive', 'inactiveColor', 0xFF9E9E9E),
    ('Height', 'height', 76),
  ],
  'HealthBottomNav': [
    ('Bar', 'backgroundColor', 0xFFFFFFFF),
    ('Button', 'centerItemColor', 0xFF000000),
    ('Button icon', 'centerIconColor', 0xFFFFFFFF),
    ('Active', 'activeColor', 0xFF1E1E1E),
    ('Inactive', 'inactiveColor', 0xFF9E9E9E),
    ('Height', 'height', 76),
  ],
  'ToolBottomNav': [
    ('Bar', 'backgroundColor', 0xFFFFFFFF),
    ('Button', 'centerItemColor', 0xFF2D2D2D),
    ('Button icon', 'centerIconColor', 0xFFFFFFFF),
    ('Active', 'activeColor', 0xFF1E1E1E),
    ('Inactive', 'inactiveColor', 0xFF9E9E9E),
    ('Height', 'height', 76),
  ],
  'ShopBottomNav': [
    ('Bar', 'barColor', 0xFFF2F2F7),
    ('Highlight', 'highlightColor', 0xFFFDECEE),
    ('Badge color', 'badgeColor', 0xFFFF3B30),
    ('Active', 'selectedColor', 0xFF1C1C1E),
    ('Inactive', 'unselectedColor', 0xFF8E8E93),
    ('Height', 'barHeight', 72),
  ],
  'MinimalShoppingNav': [
    ('Bar', 'backgroundColor', 0xFFFFFFFF),
    ('Active', 'activeColor', 0xFF1E1E1E),
    ('Inactive', 'inactiveColor', 0xFF9E9E9E),
    ('Badge color', 'badgeColor', 0xFFFF3B30),
    ('Height', 'height', 70),
  ],
  'WorkoutBottomNav': [
    ('Bar', 'backgroundColor', 0xFFFFFFFF),
    ('Button', 'actionButtonColor', 0xFFE6FF00),
    ('Active', 'activeColor', 0xFF1E1E1E),
    ('Inactive', 'inactiveColor', 0xFF9E9E9E),
    ('Height', 'height', 70),
  ],
};

/// The bars with a center button, and the icon used for it here.
const _centers = {
  'BankBottomNav': ('Transfer', 'swap_horiz', Icons.swap_horiz),
  'FinancialBottomNav': ('Swap', 'swap_horiz', Icons.swap_horiz),
  'HealthBottomNav': ('Play', 'play_arrow_rounded', Icons.play_arrow_rounded),
  'ToolBottomNav': ('Edit', 'auto_fix_high', Icons.auto_fix_high),
};

/// Pick a bar of the package, change it and copy the code for it.
class NavbarPlayground extends StatelessWidget {
  const NavbarPlayground({super.key});

  @override
  Widget build(BuildContext context) {
    return Playground(
      title: 'modern_navbar',
      command: 'flutter pub add modern_navbar material_ui',
      controls: navbarControls,
      preview: (context, values, set) => ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: _bar(values, (index) => set('index', index.toDouble())),
      ),
      code: navbarCode,
      app: (code) => """
import 'package:material_ui/material_ui.dart';
import 'package:modern_navbar/modern_navbar.dart';

void main() => runApp(const MaterialApp(home: HomePage()));

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('Tab \$_index')),
      bottomNavigationBar: ${indent(code, 6).trimLeft()},
    );
  }
}
""",
    );
  }
}

List<Control> navbarControls(String? Function(String id) selected) {
  final bar = selected('bar') ?? 'ModernBottomNav';
  return [
    ChoiceControl('bar', 'Bar', 'ModernBottomNav', _options.keys.toList()),
    const SliderControl('index', 'Selected tab', 0, min: 0, max: 3),
    const TextControl('badge', 'Alerts badge', '2'),
    if (bar == 'ModernBottomNav')
      const ToggleControl('detached', 'Separate button', true),
    if (bar == 'ShopBottomNav')
      const SliderControl('highlight', 'Highlighted tab', 2, min: 0, max: 3),
    if (bar == 'WorkoutBottomNav')
      const TextControl('action', 'Button text', 'Start'),
    for (final (label, parameter, initial) in _options[bar]!)
      if (initial is int && initial > 0xFFFFFF)
        ColorControl('$bar.$parameter', label, initial)
      else
        SliderControl(
          '$bar.$parameter',
          label,
          initial.toDouble(),
          min: parameter == 'iconSize' ? 14 : 48,
          max: parameter == 'iconSize' ? 36 : 100,
          unit: 'px',
        ),
  ];
}

Widget _bar(Values values, ValueChanged<int> onTap) {
  final bar = values.text('bar');
  final badge = values.text('badge');
  final items = [
    for (final tab in _tabs)
      NavItem(
        label: tab.label,
        activeIcon: tab.activeIcon,
        inactiveIcon: tab.inactiveIcon,
        badge: tab.label == 'Alerts' && badge.isNotEmpty ? badge : null,
      ),
  ];
  final index = values.whole('index');
  Color color(String name) => values.color('$bar.$name');
  double size(String name) => values.number('$bar.$name');
  void nothing() {}

  if (_centers[bar] case (final label, _, final icon)) {
    final center = NavItem(label: label, activeIcon: icon, inactiveIcon: icon);
    if (bar == 'BankBottomNav') {
      return BankBottomNav(
        items: items,
        centerItem: center,
        currentIndex: index,
        onTap: onTap,
        onCenterTap: nothing,
        backgroundColor: color('backgroundColor'),
        primaryColor: color('primaryColor'),
        centerIconColor: color('centerIconColor'),
        inactiveColor: color('inactiveColor'),
        height: size('height'),
      );
    }
    final build = switch (bar) {
      'FinancialBottomNav' => FinancialBottomNav.new,
      'HealthBottomNav' => HealthBottomNav.new,
      _ => ToolBottomNav.new,
    };
    return build(
      items: items,
      centerItem: center,
      currentIndex: index,
      onTap: onTap,
      onCenterTap: nothing,
      backgroundColor: color('backgroundColor'),
      centerItemColor: color('centerItemColor'),
      centerIconColor: color('centerIconColor'),
      activeColor: color('activeColor'),
      inactiveColor: color('inactiveColor'),
      height: size('height'),
    );
  }
  return switch (bar) {
    'ShopBottomNav' => ShopBottomNav(
        items: items,
        currentIndex: index,
        onTap: onTap,
        highlightedIndex: values.whole('highlight'),
        barColor: color('barColor'),
        highlightColor: color('highlightColor'),
        badgeColor: color('badgeColor'),
        selectedColor: color('selectedColor'),
        unselectedColor: color('unselectedColor'),
        barHeight: size('barHeight'),
      ),
    'MinimalShoppingNav' => MinimalShoppingNav(
        items: items,
        cartItem: const NavItem(
          label: 'Cart',
          activeIcon: Icons.shopping_cart,
          inactiveIcon: Icons.shopping_cart,
          badge: '3',
        ),
        currentIndex: index,
        onTap: onTap,
        onCartTap: nothing,
        backgroundColor: color('backgroundColor'),
        activeColor: color('activeColor'),
        inactiveColor: color('inactiveColor'),
        badgeColor: color('badgeColor'),
        height: size('height'),
      ),
    'WorkoutBottomNav' => WorkoutBottomNav(
        items: items,
        actionButtonText: values.text('action'),
        currentIndex: index,
        onTap: onTap,
        onActionTap: nothing,
        backgroundColor: color('backgroundColor'),
        actionButtonColor: color('actionButtonColor'),
        activeColor: color('activeColor'),
        inactiveColor: color('inactiveColor'),
        height: size('height'),
      ),
    _ => ModernBottomNav(
        items: items,
        detachedItem: values.flag('detached')
            ? const NavItem(
                label: 'RUN',
                activeIcon: Icons.directions_run,
                inactiveIcon: Icons.directions_run,
              )
            : null,
        currentIndex: index,
        // The separate button reports items.length.
        onTap: (index) => index < items.length ? onTap(index) : null,
        selectedColor: color('selectedColor'),
        selectedTextColor: color('selectedTextColor'),
        barHeight: size('barHeight'),
        iconSize: size('iconSize'),
        detachedButtonSize: size('detachedButtonSize'),
      ),
  };
}

String navbarCode(Values values) {
  final bar = values.text('bar');
  String item(String label, String active, String inactive, [String? badge]) =>
      callCode('NavItem', [
        "label: '$label',",
        'activeIcon: Icons.$active,',
        'inactiveIcon: Icons.$inactive,',
        if (badge != null) 'badge: $badge,',
      ]);
  final items = [
    for (final (i, (active, inactive)) in _tabIcons.indexed)
      '${item(
        _tabs[i].label,
        active,
        inactive,
        _tabs[i].label == 'Alerts' && values.text('badge').isNotEmpty
            ? values.code('badge')
            : null,
      )},',
  ];

  return callCode(bar, [
    'items: const [\n${indent(items.join('\n'), 2)}\n],',
    if (_centers[bar] case (final label, final icon, _))
      'centerItem: const ${item(label, icon, icon)},',
    if (bar == 'ModernBottomNav' && values.flag('detached'))
      'detachedItem: const '
          '${item('RUN', 'directions_run', 'directions_run')},',
    if (bar == 'MinimalShoppingNav')
      'cartItem: const '
          '${item('Cart', 'shopping_cart', 'shopping_cart', "'3'")},',
    if (bar == 'WorkoutBottomNav')
      'actionButtonText: ${values.code('action')},',
    'currentIndex: _index,',
    if (bar == 'ModernBottomNav' && values.flag('detached'))
      'onTap: (index) {\n'
          '  if (index == ${_tabs.length}) return; // the separate button\n'
          '  setState(() => _index = index);\n'
          '},'
    else
      'onTap: (index) => setState(() => _index = index),',
    if (_centers.containsKey(bar)) 'onCenterTap: () {},',
    if (bar == 'MinimalShoppingNav') 'onCartTap: () {},',
    if (bar == 'WorkoutBottomNav') 'onActionTap: () {},',
    if (bar == 'ShopBottomNav')
      values.arg('highlightedIndex', 'highlight', 2.0),
    for (final (_, parameter, initial) in _options[bar]!)
      if (values.get<num>('$bar.$parameter') != initial)
        '$parameter: ${initial > 0xFFFFFF ? 'const ' : ''}'
            '${values.code('$bar.$parameter')},',
  ]);
}
