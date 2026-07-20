# modern_navbar

A highly customizable modern bottom navigation bar for Flutter with pill-shaped design, detached action button, Lottie animation support, dark/light theme, and 7 ready-to-use presets.

## Features

- Pill-shaped container with animated tab selection
- Detached circular action button with optional badge and shimmer
- Lottie animation support for all icons (tabs + detached button)
- Dark/light theme with adaptive colors
- Avatar builder for profile tabs
- **7 preset configurations** for common app categories
- Works on Flutter mobile, web, and desktop
- Tooltip support on tabs

## Presets

| Preset | Style | Use Case |
|---|---|---|
| `ModernBottomNav` | Detached action button | General purpose, fitness apps |
| `BankBottomNav` | Glowing circle center | Banking, payments |
| `FinancialBottomNav` | Oval glow center | Trading, finance, analytics |
| `HealthBottomNav` | Solid black center | Health, fitness, media players |
| `ShopBottomNav` | Highlighted pill center | E-commerce, marketplaces |
| `MinimalShoppingNav` | Detached cart with badge | Shopping, minimal design |
| `WorkoutBottomNav` | Action button with arrow | Sports, workout apps |
| `ToolBottomNav` | Dark oval center | Photo editing, creative tools |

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

### Bank Preset

```dart
BankBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
    NavItem(label: 'Goals', activeIcon: IconlyBold.chart, inactiveIcon: IconlyLight.chart),
    NavItem(label: 'Bills', activeIcon: IconlyBold.paper, inactiveIcon: IconlyLight.paper),
    NavItem(label: 'Search', activeIcon: IconlyBold.search, inactiveIcon: IconlyLight.search),
  ],
  centerItem: const NavItem(
    label: 'Transfer',
    activeIcon: IconlyBold.swap,
    inactiveIcon: IconlyLight.swap,
  ),
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
  onCenterTap: () => print('Quick Transfer'),
)
```

### Financial Preset

```dart
FinancialBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
    NavItem(label: 'Explore', activeIcon: IconlyBold.discovery, inactiveIcon: IconlyLight.discovery),
    NavItem(label: 'Analyze', activeIcon: IconlyBold.chart, inactiveIcon: IconlyLight.chart),
    NavItem(label: 'Jobs', activeIcon: IconlyBold.work, inactiveIcon: IconlyLight.work),
  ],
  centerItem: const NavItem(
    label: 'Swap',
    activeIcon: IconlyBold.swap,
    inactiveIcon: IconlyLight.swap,
  ),
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
  onCenterTap: () => print('Exchange'),
)
```

### Health Preset

```dart
HealthBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
    NavItem(label: 'Activity', activeIcon: IconlyBold.chart, inactiveIcon: IconlyLight.chart),
    NavItem(label: 'Nutrition', activeIcon: IconlyBold.ticket_star, inactiveIcon: IconlyLight.ticket_star),
    NavItem(label: 'Sleep', activeIcon: IconlyBold.bookmark, inactiveIcon: IconlyLight.bookmark),
  ],
  centerItem: const NavItem(
    label: 'Play',
    activeIcon: IconlyBold.play,
    inactiveIcon: IconlyLight.play,
  ),
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
  onCenterTap: () => print('Start Workout'),
)
```

### Shop Preset

```dart
ShopBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
    NavItem(label: 'Explore', activeIcon: IconlyBold.discovery, inactiveIcon: IconlyLight.discovery),
    NavItem(label: 'Cart', activeIcon: IconlyBold.buy, inactiveIcon: IconlyLight.buy, badge: '3'),
    NavItem(label: 'Saved', activeIcon: IconlyBold.bookmark, inactiveIcon: IconlyLight.bookmark),
    NavItem(label: 'Profile', activeIcon: IconlyBold.profile, inactiveIcon: IconlyLight.profile),
  ],
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
)
```

### Minimal Shopping Preset

```dart
MinimalShoppingNav(
  items: const [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
    NavItem(label: 'Search', activeIcon: IconlyBold.search, inactiveIcon: IconlyLight.search),
    NavItem(label: 'Saved', activeIcon: IconlyBold.heart, inactiveIcon: IconlyLight.heart),
    NavItem(label: 'Alerts', activeIcon: IconlyBold.notification, inactiveIcon: IconlyLight.notification),
  ],
  cartItem: const NavItem(
    label: 'Cart',
    activeIcon: IconlyLight.buy,
    inactiveIcon: IconlyLight.buy,
    badge: '3',
  ),
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
  onCartTap: () => print('Open Cart'),
)
```

### Workout Preset

```dart
WorkoutBottomNav(
  items: const [
    NavItem(label: 'Home', activeIcon: IconlyBold.home, inactiveIcon: IconlyLight.home),
    NavItem(label: 'Activity', activeIcon: IconlyBold.chart, inactiveIcon: IconlyLight.chart),
    NavItem(label: 'Saved', activeIcon: IconlyBold.bookmark, inactiveIcon: IconlyLight.bookmark),
  ],
  actionButtonText: 'Start',
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
  onActionTap: () => print('Start Workout'),
)
```

### Tool Preset

```dart
ToolBottomNav(
  items: const [
    NavItem(label: 'Adjust', activeIcon: IconlyBold.setting, inactiveIcon: IconlyLight.setting),
    NavItem(label: 'Crop', activeIcon: IconlyBold.scan, inactiveIcon: IconlyLight.scan),
    NavItem(label: 'Focus', activeIcon: IconlyBold.camera, inactiveIcon: IconlyLight.camera),
    NavItem(label: 'Filters', activeIcon: IconlyBold.filter, inactiveIcon: IconlyLight.filter),
  ],
  centerItem: const NavItem(
    label: 'Magic Edit',
    activeIcon: IconlyBold.edit,
    inactiveIcon: IconlyLight.edit,
  ),
  currentIndex: _currentIndex,
  onTap: (index) => setState(() => _currentIndex = index),
  onCenterTap: () => print('Magic Edit'),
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
| `badge` | `String?` | Optional badge text on icon |

### Center-Button Presets (Bank, Financial, Health, Tool)

| Property | Type | Default | Description |
|---|---|---|---|
| `items` | `List<NavItem>` | **required** | Side navigation items |
| `centerItem` | `NavItem` | **required** | Center action button item |
| `currentIndex` | `int` | **required** | Currently selected index |
| `onTap` | `ValueChanged<int>?` | `null` | Side tab tap callback |
| `onCenterTap` | `VoidCallback?` | `null` | Center button tap callback |
| `centerItemColor` | `Color` | varies | Center button background color |

### Workout Preset

| Property | Type | Default | Description |
|---|---|---|---|
| `items` | `List<NavItem>` | **required** | Left-side navigation items |
| `actionButtonText` | `String` | **required** | Text for action button (e.g., "Start") |
| `onActionTap` | `VoidCallback?` | `null` | Action button tap callback |
| `actionButtonColor` | `Color` | `#E6FF00` | Action button background color |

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
