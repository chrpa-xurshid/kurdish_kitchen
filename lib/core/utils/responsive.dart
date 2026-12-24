import 'package:flutter/widgets.dart';

/// Device layout buckets for responsive mobile, tablet, and desktop presentation.
enum DeviceSize { mobile, tablet, desktop }

class Responsive {
  Responsive._();

  static const double mobileBreakpoint = 640;
  static const double desktopBreakpoint = 1024;

  static DeviceSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) return DeviceSize.desktop;
    if (width >= mobileBreakpoint) return DeviceSize.tablet;
    return DeviceSize.mobile;
  }

  static bool isMobile(BuildContext context) => of(context) == DeviceSize.mobile;
  static bool isTablet(BuildContext context) => of(context) == DeviceSize.tablet;
  static bool isDesktop(BuildContext context) => of(context) == DeviceSize.desktop;

  static double value(
    BuildContext context, {
    required double mobile,
    double? tablet,
    required double desktop,
  }) {
    switch (of(context)) {
      case DeviceSize.mobile:
        return mobile;
      case DeviceSize.tablet:
        return tablet ?? (mobile + desktop) / 2;
      case DeviceSize.desktop:
        return desktop;
    }
  }
}
