import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../utils/responsive.dart';

class NavDestination {
  const NavDestination({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

/// Index order matters: 0 Home, 1 Studio, 2 Learn, 3 Play.
const List<NavDestination> voxoraDestinations = [
  NavDestination(label: 'Home', icon: Icons.home_rounded),
  NavDestination(label: 'Studio', icon: Icons.graphic_eq_rounded),
  NavDestination(label: 'Learn', icon: Icons.school_rounded),
  NavDestination(label: 'Play', icon: Icons.sports_esports_rounded),
];

/// Floating navigation.
/// Desktop/tablet: glass pill at the top. Mobile: glass bar at the bottom.
/// Place it inside a Stack using `Positioned.fill`.
class VoxoraNavigation extends StatelessWidget {
  const VoxoraNavigation({
    super.key,
    required this.currentIndex,
    required this.onSelected,
    this.onProfileTap,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    if (Responsive.useTopNav(context)) {
      return Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: _TopNav(
            currentIndex: currentIndex,
            onSelected: onSelected,
            onProfileTap: onProfileTap,
          ),
        ),
      );
    }

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: _BottomNav(
            currentIndex: currentIndex,
            onSelected: onSelected,
          ),
        ),
      ),
    );
  }
}

class VoxoraLogo extends StatelessWidget {
  const VoxoraLogo({super.key, this.size = 34, this.showWordmark = true});

  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: AppColors.blue.withValues(alpha: 0.45),
                blurRadius: 16,
                spreadRadius: -4,
              ),
            ],
          ),
          child: Icon(
            Icons.graphic_eq_rounded,
            size: size * 0.58,
            color: AppColors.textPrimary,
          ),
        ),
        if (showWordmark) ...[
          const SizedBox(width: 10),
          Text(
            'Voxora',
            style: GoogleFonts.sora(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ],
    );
  }
}

class _GlassBar extends StatelessWidget {
  const _GlassBar({
    required this.child,
    required this.radius,
    required this.padding,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.65),
              borderRadius: borderRadius,
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _TopNav extends StatelessWidget {
  const _TopNav({
    required this.currentIndex,
    required this.onSelected,
    this.onProfileTap,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return _GlassBar(
      radius: 999,
      padding: const EdgeInsets.fromLTRB(16, 8, 10, 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const VoxoraLogo(),
          const SizedBox(width: 24),
          for (var i = 0; i < voxoraDestinations.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: _NavChip(
                destination: voxoraDestinations[i],
                active: i == currentIndex,
                onTap: () => onSelected(i),
              ),
            ),
          const SizedBox(width: 12),
          Container(
            width: 1,
            height: 24,
            color: Colors.white.withValues(alpha: 0.12),
          ),
          const SizedBox(width: 12),
          _Avatar(onTap: onProfileTap),
        ],
      ),
    );
  }
}

class _NavChip extends StatefulWidget {
  const _NavChip({
    required this.destination,
    required this.active,
    required this.onTap,
  });

  final NavDestination destination;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavChip> createState() => _NavChipState();
}

class _NavChipState extends State<_NavChip> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.active;
    final color = active ? AppColors.textPrimary : AppColors.textMuted;

    return Semantics(
      button: true,
      selected: active,
      label: widget.destination.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              gradient: active ? AppColors.primaryGradient : null,
              color: (!active && _hover)
                  ? Colors.white.withValues(alpha: 0.07)
                  : null,
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: AppColors.blue.withValues(alpha: 0.35),
                        blurRadius: 18,
                        spreadRadius: -4,
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.destination.icon, size: 18, color: color),
                const SizedBox(width: 8),
                Text(
                  widget.destination.label,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({this.onTap, this.initials = 'V'});

  final VoidCallback? onTap;
  final String initials;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Profile',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 38,
            height: 38,
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.primaryGradient,
            ),
            child: Container(
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceHigh,
              ),
              child: Text(
                initials,
                style: GoogleFonts.sora(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.currentIndex, required this.onSelected});

  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return _GlassBar(
      radius: 28,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Row(
        children: [
          for (var i = 0; i < voxoraDestinations.length; i++)
            Expanded(
              child: _BottomItem(
                destination: voxoraDestinations[i],
                active: i == currentIndex,
                onTap: () => onSelected(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  const _BottomItem({
    required this.destination,
    required this.active,
    required this.onTap,
  });

  final NavDestination destination;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.textPrimary : AppColors.textMuted;

    return Semantics(
      button: true,
      selected: active,
      label: destination.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                gradient: active ? AppColors.primaryGradient : null,
              ),
              child: Icon(destination.icon, size: 22, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              destination.label,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}