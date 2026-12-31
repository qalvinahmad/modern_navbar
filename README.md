<p align="center"><img src="screenshots/logo.png" width="96" alt="Modern Navbar icon" /></p>

# modern_navbar

Eight ready-made bottom navigation bars for Flutter. They share one `NavItem`
model, take Material icons, Lottie files or your own widgets, and support
badges and tooltips.

**[Try it in your browser](https://qalvinahmad.github.io/modern_navbar/)**: change the options and copy the code.

![The eight navigation bars from the example app](https://raw.githubusercontent.com/qalvinahmad/modern_navbar/main/screenshots/example.png)

| Widget | Layout |
|---|---|
| `ModernBottomNav` | Pill with a labelled active tab and an optional separate round button |
| `BankBottomNav` | Round center button with a glow |
| `FinancialBottomNav` | Oval center button with a glow |
| `HealthBottomNav` | Solid round center button |
| `ToolBottomNav` | Wide dark center button |
| `ShopBottomNav` | One tab highlighted with a colored background |
| `MinimalShoppingNav` | Labelled active tab and a separate cart button |
| `WorkoutBottomNav` | Icon tabs and a text button with an arrow |

## Install

```bash
flutter pub add modern_navbar
```

Needs Flutter 3.47 or newer and an app that uses
[`material_ui`](https://pub.dev/packages/material_ui). For older apps, use
version 1.1.0. The package also depends on
[lottie](https://pub.dev/packages/lottie).

## Use

```dart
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
      body: Center(child: Text('Tab $_index')),
      bottomNavigationBar: ModernBottomNav(
        items: const [
          NavItem(
            label: 'Home',
            activeIcon: Icons.home,
            inactiveIcon: Icons.home_outlined,
          ),
          NavItem(
            label: 'Chat',
            activeIcon: Icons.chat,
            inactiveIcon: Icons.chat_outlined,
            badge: '3',
            tooltip: 'Messages',
          ),
        ],
        currentIndex: _index,
        onTap: (index) => setState(() => _index = index),
      ),
    );
  }
}
```

`onTap` is not called for the tab that is already selected.

### A bar with a center button

`BankBottomNav`, `FinancialBottomNav`, `HealthBottomNav` and `ToolBottomNav`
work the same way. `items` are split over both sides, so use an even number.

```dart
BankBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: Icons.home, inactiveIcon: Icons.home_outlined),
    NavItem(label: 'Search', activeIcon: Icons.search, inactiveIcon: Icons.search),
  ],
  centerItem: const NavItem(
    label: 'Transfer',
    activeIcon: Icons.swap_horiz,
    inactiveIcon: Icons.swap_horiz,
  ),
  currentIndex: 0,
  onTap: (index) {},
  onCenterTap: () {},
)
```

### Shop and workout bars

```dart
MinimalShoppingNav(
  items: const [
    NavItem(label: 'Home', activeIcon: Icons.home, inactiveIcon: Icons.home_outlined),
    NavItem(label: 'Saved', activeIcon: Icons.favorite, inactiveIcon: Icons.favorite_border),
  ],
  cartItem: const NavItem(
    label: 'Cart',
    activeIcon: Icons.shopping_cart,
    inactiveIcon: Icons.shopping_cart,
    badge: '3',
  ),
  currentIndex: 0,
  onTap: (index) {},
  onCartTap: () {},
)

WorkoutBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: Icons.home, inactiveIcon: Icons.home_outlined),
  ],
  actionButtonText: 'Start',
  currentIndex: 0,
  onTap: (index) {},
  onActionTap: () {},
)
```

`ShopBottomNav` highlights the third tab. Change it with `highlightedIndex`.

### Lottie icons

Pass the asset path as a string and list the file under `flutter: assets:` in
your `pubspec.yaml`. The animation is tinted with the icon color.

```dart
const NavItem(
  label: 'Run',
  activeIcon: 'assets/run.json',
  inactiveIcon: 'assets/run.json',
)
```

## NavItem

| Field | Type | Meaning |
|---|---|---|
| `label` | `String` | Tab text, also read out by screen readers |
| `activeIcon`, `inactiveIcon` | `IconData`, `String` or `Widget` | Icon, Lottie asset path or your own widget |
| `badge` | `String?` | Small text on the icon |
| `tooltip` | `String?` | Shown on long press or hover |

## ModernBottomNav

| Field | Default | Meaning |
|---|---|---|
| `detachedItem` | none | Separate round button. Tapping it calls `onTap` with `items.length`. Its label is shown as a pill, its badge is not used. |
| `isDark` | from the theme | Forces the dark or light colors |
| `barColor`, `unselectedIconColor` | from brightness | Bar and inactive icon colors |
| `selectedColor`, `selectedTextColor` | `#00BFFF`, white | Active tab colors |
| `barHeight`, `iconSize`, `detachedButtonSize` | 64, 22, 64 | Sizes |
| `animationDuration` | 250 ms | Tab change animation |
| `avatarBuilder` | none | Builds the icon of **every** tab. For one avatar, pass a widget as that item's icon. |

The other bars have their own color, height and padding options, listed in the
[API reference](https://pub.dev/documentation/modern_navbar/latest/). They use
fixed light colors, so set the colors yourself for a dark theme.

On screens that are too narrow, the content scales down instead of overflowing.

## Example

The example app has a playground: change the options, watch the widget update and
copy the matching code.

[![The playground with a live preview, controls and code](https://raw.githubusercontent.com/qalvinahmad/modern_navbar/main/screenshots/playground.png)](https://qalvinahmad.github.io/modern_navbar/)

```bash
git clone https://github.com/qalvinahmad/modern_navbar.git
cd modern_navbar/example
flutter run -d chrome
```

## Tech stack

Flutter · Dart

## How it works

1. You give a bar a list of `NavItem`s, the current index and an `onTap` callback. The bars keep no state of their own: your app stores the index and rebuilds.
2. For each item, the bar shows the active or inactive icon. An icon can be Material icon data, the path of a Lottie file, or your own widget.
3. When the index changes, the selected tab animates to its new look.
4. In `ModernBottomNav`, the separate round button reports the index after the last tab, so one callback handles everything.
5. On narrow screens the row is scaled down instead of overflowing, and each tab is announced to screen readers as a button.

## Documentation

- [Documentation](docs/README.md): features, platforms and how to try it
- [Changelog](CHANGELOG.md): what changed and when

## License

MIT, see [LICENSE](LICENSE).

## Previews

| | |
|---|---|
| ![](assets/previews/preview-1.png) | ![](assets/previews/preview-2.png) |
| ![](assets/previews/preview-3.png) | ![](assets/previews/preview-4.png) |
| ![](assets/previews/preview-5.png) | ![](assets/previews/preview-6.png) |

[Watch the demo video](assets/demo.mp4)
