# modern_navbar

A highly customizable modern bottom navigation bar for Flutter with pill-shaped design, detached action button, Lottie animation support, and dark/light theme.

## Features

- Pill-shaped container with animated tab selection
- Detached circular action button with optional badge and shimmer
- Lottie animation support for all icons (tabs + detached button)
- Dark/light theme with adaptive colors
- Avatar builder for profile tabs
- Works on Flutter mobile, web, and desktop
- Tooltip support on tabs

## Installation

```yaml
dependencies:
  modern_navbar: ^1.0.0
```

```bash
flutter pub get
```

## Usage

### Basic

```dart
import 'package:modern_navbar/modern_navbar.dart';

ModernBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: Icons.home, inactiveIcon: Icons.home_outlined),
    NavItem(label: 'Chat', activeIcon: Icons.chat, inactiveIcon: Icons.chat_outlined),
    NavItem(label: 'Profile', activeIcon: Icons.person, inactiveIcon: Icons.person_outline),
  ],
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
)
```

### With Detached Button

```dart
ModernBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
    NavItem(label: 'Analytic', activeIcon: IconlyBold.chart, inactiveIcon: IconlyLight.chart),
    NavItem(label: 'Profile', activeIcon: IconlyBold.profile, inactiveIcon: IconlyLight.profile),
  ],
  detachedItem: const NavItem(
    label: 'RUN !',
    activeIcon: Icons.play_circle_filled,
    inactiveIcon: Icons.play_circle_outline,
  ),
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
)
```

### With Lottie Icons

```dart
ModernBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
  ],
  detachedItem: const NavItem(
    label: 'RUN !',
    activeIcon: 'assets/run.json',   // Lottie asset path
    inactiveIcon: 'assets/run.json',
  ),
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
)
```

### With Avatar Builder

```dart
ModernBottomNav(
  items: [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
    NavItem(label: 'Profile', activeIcon: IconlyBold.profile, inactiveIcon: IconlyLight.profile),
  ],
  avatarBuilder: (isSelected) => CircleAvatar(
    radius: 12,
    backgroundColor: isSelected ? Colors.blue : Colors.grey,
    child: const Icon(Icons.person, size: 16, color: Colors.white),
  ),
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
)
```

## Properties

### ModernBottomNav

| Property | Type | Default | Description |
|---|---|---|---|
| `items` | `List<NavItem>` | **required** | Navigation tab items |
| `detachedItem` | `NavItem?` | `null` | Optional detached action button |
| `currentIndex` | `int` | **required** | Currently selected tab index |
| `onTap` | `ValueChanged<int>?` | `null` | Tab tap callback |
| `isDark` | `bool?` | auto | Dark mode flag |
| `selectedColor` | `Color` | `#00BFFF` | Selected tab background color |
| `selectedTextColor` | `Color` | `Colors.white` | Selected tab text/icon color |
| `barHeight` | `double` | `64` | Pill container height |
| `animationDuration` | `Duration` | `250ms` | Selection animation duration |
| `detachedButtonSize` | `double` | `64` | Detached button size |
| `avatarBuilder` | `Widget Function(bool)?` | `null` | Custom avatar builder |

### NavItem

| Property | Type | Description |
|---|---|---|
| `label` | `String` | Tab label |
| `activeIcon` | `IconData` / `String` / `Widget` | Selected state icon |
| `inactiveIcon` | `IconData` / `String` / `Widget` | Unselected state icon |
| `tooltip` | `String?` | Optional tooltip |

## Platform Support

| Platform | Status |
|---|---|
| Android | Supported |
| iOS | Supported |
| Web | Supported |
| macOS | Supported |
| Linux | Supported |
| Windows | Supported |

## License

MIT License - see [LICENSE](LICENSE) for details.
