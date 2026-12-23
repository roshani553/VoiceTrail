import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

Widget _buttonContent({
  required String label,
  required bool large,
  required bool expanded,
  IconData? icon,
  Color color = AppColors.textPrimary,
}) {
  return Row(
    mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      if (icon != null) ...[
        Icon(icon, size: large ? 22 : 18, color: color),
        const SizedBox(width: 8),
      ],
      Flexible(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(
            fontSize: large ? 16 : 14,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ),
    ],
  );
}

/// Primary action button: gradient fill with a soft glow.
/// Pass `onPressed: null` to show the disabled state.
class GradientButton extends StatefulWidget {
  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.large = false,
    this.expanded = false,
    this.gradient = AppColors.primaryGradient,
    this.glowColor = AppColors.blue,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool large;
  final bool expanded;
  final LinearGradient gradient;
  final Color glowColor;

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final hover = enabled && _hover;

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: MouseRegion(
        cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onPressed,
          child: AnimatedScale(
            scale: hover ? 1.03 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: AnimatedOpacity(
              opacity: enabled ? 1.0 : 0.45,
              duration: const Duration(milliseconds: 200),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                  horizontal: widget.large ? 30 : 20,
                  vertical: widget.large ? 17 : 12,
                ),
                decoration: BoxDecoration(
                  gradient: widget.gradient,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: enabled
                      ? [
                          BoxShadow(
                            color: widget.glowColor
                                .withValues(alpha: hover ? 0.6 : 0.38),
                            blurRadius: hover ? 34 : 22,
                            spreadRadius: -4,
                            offset: const Offset(0, 8),
                          ),
                        ]
                      : const [],
                ),
                child: _buttonContent(
                  label: widget.label,
                  icon: widget.icon,
                  large: widget.large,
                  expanded: widget.expanded,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Secondary button: transparent with a glass border.
class GhostButton extends StatefulWidget {
  const GhostButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.large = false,
    this.expanded = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool large;
  final bool expanded;

  @override
  State<GhostButton> createState() => _GhostButtonState();
}

class _GhostButtonState extends State<GhostButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final hover = enabled && _hover;

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: MouseRegion(
        cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onPressed,
          child: AnimatedOpacity(
            opacity: enabled ? 1.0 : 0.45,
            duration: const Duration(milliseconds: 200),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(
                horizontal: widget.large ? 30 : 20,
                vertical: widget.large ? 17 : 12,
              ),
              decoration: BoxDecoration(
                color: hover
                    ? AppColors.glassFillStrong
                    : Colors.white.withValues(alpha: 0.0),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: hover
                      ? AppColors.textPrimary.withValues(alpha: 0.35)
                      : AppColors.glassBorder,
                ),
              ),
              child: _buttonContent(
                label: widget.label,
                icon: widget.icon,
                large: widget.large,
                expanded: widget.expanded,
              ),
            ),
          ),
        ),
      ),
    );
  }
}