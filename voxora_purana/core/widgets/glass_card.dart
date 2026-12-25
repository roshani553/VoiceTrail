import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Glassmorphism card: blur, translucent fill, soft border.
/// Tappable cards lift and glow on hover. Set [selected] to keep the glow on.
class GlassCard extends StatefulWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.radius = 22,
    this.glowColor = AppColors.blue,
    this.onTap,
    this.hoverable = true,
    this.selected = false,
    this.blur = 16,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color glowColor;
  final VoidCallback? onTap;
  final bool hoverable;
  final bool selected;
  final double blur;

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final interactive = widget.onTap != null;
    final hoverActive = interactive && widget.hoverable && _hovered;
    final glowing = hoverActive || widget.selected;
    final radius = BorderRadius.circular(widget.radius);

    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(0.0, hoverActive ? -4.0 : 0.0, 0.0),
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: widget.glowColor.withValues(alpha: glowing ? 0.28 : 0.0),
            blurRadius: 36,
            spreadRadius: -10,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: widget.blur, sigmaY: widget.blur),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: widget.padding,
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: glowing ? 0.10 : 0.07),
                  Colors.white.withValues(alpha: 0.03),
                ],
              ),
              border: Border.all(
                color: glowing
                    ? widget.glowColor.withValues(alpha: 0.55)
                    : AppColors.glassBorder,
              ),
            ),
            child: widget.child,
          ),
        ),
      ),
    );

    if (!interactive) return card;

    return Semantics(
      button: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: card,
        ),
      ),
    );
  }
}