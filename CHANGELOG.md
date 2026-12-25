## 2.0.0

Works on Flutter 3.50.

- **Breaking:** uses `package:material_ui` instead of
  `package:flutter/material.dart`, which Flutter 3.47 deprecated. Needs Flutter
  3.47 and Dart 3.13 or later.
- To upgrade, [move your app to `material_ui`](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
  In an app that has not moved, `ModernBottomNav` does not see your theme: set
  `isDark` yourself, or stay on 1.1.0.
- Fixed overflows on narrow screens. `MinimalShoppingNav` overflowed on 360 px
  wide phones, others on 320 px. The content now scales down.
- `NavItem.badge` and `NavItem.tooltip` now work in every bar. Badges were only
  shown by `ShopBottomNav` and on the cart, tooltips only by `ModernBottomNav`.
- Tabs are announced to screen readers as buttons with a label and state.
- `ModernBottomNav.isDark` now also applies to the detached button.
- The shimmer on the detached button no longer darkens the label.
- The example no longer uses `iconly`, which does not compile on current
  Flutter.
- Example: a playground with a live preview, controls and code to copy.
  It also runs online, see the README.
- Removed the `preview/` reference images from the package.

## 1.1.0

- Added 7 preset configurations: Bank, Financial, Health, Shop, MinimalShopping, Workout, Tool.
- Each preset has pre-configured colors, icons, and layout for its use case.
- `BankBottomNav` - Banking/payments with glowing circle center button.
- `FinancialBottomNav` - Trading/analytics with oval glow center button.
- `HealthBottomNav` - Health/fitness with solid black center play button.
- `ShopBottomNav` - E-commerce with highlighted pill center and badge support.
- `MinimalShoppingNav` - Shopping with detached cart button and badge.
- `WorkoutBottomNav` - Sports with action-driven "Start" button.
- `ToolBottomNav` - Photo editing with dark oval center button.
- Added `badge` field to `NavItem`.

## 1.0.0

- Initial release.
- `ModernBottomNav` widget with pill-shaped container and animated selection.
- `NavItem` model supporting both `IconData` and Lottie asset paths.
- Detached circular action button with optional Lottie animation and badge.
- Dark/light theme support with adaptive colors.
- Shimmer animation on detached button badge.
- Works on Flutter mobile, web, and desktop.
