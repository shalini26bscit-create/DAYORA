import 'package:material_ui/material_ui.dart';

abstract final class ResponsiveLayout {
  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < tabletBreakpoint;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= tabletBreakpoint && width < desktopBreakpoint;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  static EdgeInsets pagePadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) {
      return const EdgeInsets.fromLTRB(32, 24, 32, 32);
    }
    if (width >= tabletBreakpoint) {
      return const EdgeInsets.fromLTRB(24, 20, 24, 28);
    }
    return const EdgeInsets.fromLTRB(16, 16, 16, 24);
  }
}
