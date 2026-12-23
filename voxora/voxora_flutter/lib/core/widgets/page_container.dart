import 'package:flutter/material.dart';

import '../utils/responsive.dart';

/// Scrollable page body with a max width, responsive padding and
/// clearance for the floating navigation.
class PageContainer extends StatelessWidget {
  const PageContainer({
    super.key,
    required this.child,
    this.controller,
    this.maxWidth = Responsive.maxContentWidth,
  });

  final Widget child;
  final ScrollController? controller;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final topNav = Responsive.useTopNav(context);
    final horizontal = Responsive.pagePadding(context);
    final top = topNav ? Responsive.topNavSpace : 16.0;
    final bottom = topNav ? 48.0 : Responsive.bottomNavSpace + 16;

    return SingleChildScrollView(
      controller: controller,
      padding: EdgeInsets.fromLTRB(horizontal, top, horizontal, bottom),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    );
  }
}