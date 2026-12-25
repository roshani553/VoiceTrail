import 'package:flutter/widgets.dart';

/// Shared breakpoints and spacing so every screen behaves the same way.
class Responsive {
  Responsive._();

  static const double mobileBreakpoint = 700;
  static const double topNavBreakpoint = 900;
  static const double desktopBreakpoint = 1100;
  static const double maxContentWidth = 1200;

  /// Space reserved for the floating top nav (desktop/tablet).
  static const double topNavSpace = 96;

  /// Space reserved for the floating bottom nav (mobile).
  static const double bottomNavSpace = 104;

  static double widthOf(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static bool isMobile(BuildContext context) =>
      widthOf(context) < mobileBreakpoint;

  static bool isDesktop(BuildContext context) =>
      widthOf(context) >= desktopBreakpoint;

  static bool isTablet(BuildContext context) =>
      !isMobile(context) && !isDesktop(context);

  /// True when the navigation should float at the top instead of the bottom.
  static bool useTopNav(BuildContext context) =>
      widthOf(context) >= topNavBreakpoint;

  static double pagePadding(BuildContext context) {
    if (isMobile(context)) return 20;
    if (isDesktop(context)) return 48;
    return 32;
  }
}