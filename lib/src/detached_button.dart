import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// A detached circular action button for the navigation bar.
///
/// Typically used for a primary action like "Run" or "Add".
/// Supports Lottie animations, custom colors, and an optional badge.
///
/// ```dart
/// DetachedButton(
///   icon: 'assets/run.json',
///   label: 'RUN !',
///   isActive: isWorkoutActive,
///   onTap: () => switchToWorkout(),
/// )
/// ```
class DetachedButton extends StatelessWidget {
  /// The icon to display.
  ///
  /// Can be [IconData] or a [String] Lottie asset path.
  final dynamic icon;

  /// Size of the icon.
  final double iconSize;

  /// The badge label displayed below the button.
  final String? label;

  /// Background color of the button.
  final Color? backgroundColor;

  /// Color applied to the icon when active.
  final Color activeColor;

  /// Color applied to the icon when inactive.
  final Color inactiveColor;

  /// Background color of the badge.
  final Color badgeColor;

  /// Whether the button is in its active state.
  final bool isActive;

  /// Callback when the button is tapped.
  final VoidCallback? onTap;

  /// Width and height of the circular button.
  final double size;

  /// Whether to show shimmer animation on the badge.
  final bool showShimmer;

  /// Duration of the shimmer animation.
  final Duration shimmerDuration;

  const DetachedButton({
    super.key,
    required this.icon,
    this.iconSize = 32,
    this.label,
    this.backgroundColor,
    this.activeColor = const Color(0xFF00BFFF),
    this.inactiveColor = Colors.grey,
    this.badgeColor = const Color(0xFF00BFFF),
    this.isActive = false,
    this.onTap,
    this.size = 64,
    this.showShimmer = true,
    this.shimmerDuration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBgColor = backgroundColor ??
        (Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF2C2C2E)
            : const Color(0xFFE8E8ED));

    final iconColor = isActive ? activeColor : inactiveColor;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Circular button
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            height: size,
            width: size,
            decoration: BoxDecoration(
              color: effectiveBgColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: _buildIcon(icon, iconColor),
            ),
          ),

          // Badge
          if (label != null)
            Positioned(
              bottom: -4,
              child: _Badge(
                label: label!,
                color: badgeColor,
                showShimmer: showShimmer,
                shimmerDuration: shimmerDuration,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildIcon(dynamic icon, Color color) {
    if (icon is String) {
      // Lottie asset
      return ColorFiltered(
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        child: Lottie.asset(
          icon,
          width: iconSize,
          height: iconSize,
        ),
      );
    } else if (icon is IconData) {
      return Icon(icon, color: color, size: iconSize);
    } else if (icon is Widget) {
      return icon;
    }
    return const SizedBox.shrink();
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  final bool showShimmer;
  final Duration shimmerDuration;

  const _Badge({
    required this.label,
    required this.color,
    required this.showShimmer,
    required this.shimmerDuration,
  });

  @override
  Widget build(BuildContext context) {
    Widget badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 10,
          letterSpacing: 0.5,
        ),
      ),
    );

    if (showShimmer) {
      badge = _ShimmerWrapper(
        duration: shimmerDuration,
        child: badge,
      );
    }

    return badge;
  }
}

/// Wraps a child with a repeating shimmer animation.
///
/// Uses a simple gradient-based shimmer that works on all platforms
/// including Flutter web.
class _ShimmerWrapper extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const _ShimmerWrapper({
    required this.child,
    required this.duration,
  });

  @override
  State<_ShimmerWrapper> createState() => _ShimmerWrapperState();
}

class _ShimmerWrapperState extends State<_ShimmerWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: const [
                Colors.transparent,
                Colors.white,
                Colors.transparent,
              ],
              stops: [
                (_controller.value - 0.3).clamp(0.0, 1.0),
                _controller.value,
                (_controller.value + 0.3).clamp(0.0, 1.0),
              ],
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: widget.child,
        );
      },
      child: widget.child,
    );
  }
}
