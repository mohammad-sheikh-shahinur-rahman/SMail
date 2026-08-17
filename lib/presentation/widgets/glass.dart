import 'dart:ui';
import 'package:flutter/material.dart';

/// Theme-aware replacements for the hardcoded black text colors used across
/// screens, so the UI stays readable in dark mode.
extension ThemeAwareColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get onSurface => isDark ? Colors.white : Colors.black;
  Color get onSurface87 => isDark ? Colors.white.withOpacity(0.87) : Colors.black87;
  Color get onSurface70 => isDark ? Colors.white.withOpacity(0.70) : Colors.black.withOpacity(0.70);
  Color get onSurface54 => isDark ? Colors.white.withOpacity(0.54) : Colors.black54;
  Color get onSurface45 => isDark ? Colors.white.withOpacity(0.45) : Colors.black45;
  Color get onSurface38 => isDark ? Colors.white.withOpacity(0.38) : Colors.black38;
  Color get onSurface26 => isDark ? Colors.white.withOpacity(0.26) : Colors.black26;
  Color get onSurface12 => isDark ? Colors.white.withOpacity(0.12) : Colors.black12;
  Color get onSurface06 => isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.06);
  Color get onSurface05 => isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05);
  Color get onSurface04 => isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.04);

  /// Background for modal bottom sheets.
  Color get sheetBackground => isDark ? const Color(0xFF1E1E24) : Colors.white;
}

/// Vibrant color blobs painted behind app content for the Liquid Glass look.
///
/// Wrap the whole [Scaffold] in this widget so the colored blobs sit behind
/// every glass surface (app bars, cards, bottom bars) and get blurred by
/// [GlassCard]'s BackdropFilter.
class GlassBackground extends StatelessWidget {
  final Widget child;

  const GlassBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(
          color: dark ? const Color(0xFF0B0B10) : const Color(0xFFF3F6FF),
        ),
        Positioned(
          left: -90,
          top: -90,
          child: _blob(const Color(0xFF5AC8FA), 260, dark),
        ),
        Positioned(
          right: -70,
          top: 110,
          child: _blob(const Color(0xFFBF5AF2), 280, dark),
        ),
        Positioned(
          left: -50,
          top: 430,
          child: _blob(const Color(0xFFFF375F), 250, dark),
        ),
        Positioned(
          right: -90,
          top: 640,
          child: _blob(const Color(0xFF64D2FF), 290, dark),
        ),
        Positioned(
          left: 70,
          bottom: -90,
          child: _blob(const Color(0xFFFFD60A), 230, dark),
        ),
        child,
      ],
    );
  }

  Widget _blob(Color color, double size, bool dark) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withOpacity(dark ? 0.42 : 0.34),
              color.withOpacity(0),
            ],
          ),
        ),
      ),
    );
  }
}

/// A frosted-glass surface: translucent tint, backdrop blur, a light border
/// and a soft shadow. Optionally tappable.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius borderRadius;
  final VoidCallback? onTap;
  final double blur;
  final double opacity;
  final Color? tint;
  final Color? borderColor;
  final List<BoxShadow>? boxShadow;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.margin,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.onTap,
    this.blur = 24,
    this.opacity = 0.6,
    this.tint,
    this.borderColor,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final base = tint ?? Colors.white;
    final bg = dark ? Colors.black : base;

    Widget surface = ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: bg.withOpacity(dark ? 0.32 : opacity),
            borderRadius: borderRadius,
            border: Border.all(
              color: (borderColor ?? Colors.white).withOpacity(dark ? 0.16 : 0.45),
              width: 0.8,
            ),
            boxShadow: boxShadow ??
                [
                  BoxShadow(
                    color: Colors.black.withOpacity(dark ? 0.35 : 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      surface = Material(
        color: Colors.transparent,
        borderRadius: borderRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: surface,
        ),
      );
    }

    if (margin != null) {
      surface = Padding(padding: margin!, child: surface);
    }

    return surface;
  }
}
