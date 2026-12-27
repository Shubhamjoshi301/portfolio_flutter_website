import 'package:material_ui/material_ui.dart';

/// The portfolio's shared width-based layout classes.
enum AppLayout {
  phone,
  tablet,
  desktop;

  static const double tabletMinWidth = 600;
  static const double desktopMinWidth = 1024;

  static AppLayout fromWidth(double width) {
    if (width < tabletMinWidth) return AppLayout.phone;
    if (width < desktopMinWidth) return AppLayout.tablet;
    return AppLayout.desktop;
  }
}

/// Builds a layout from the available width using the shared app breakpoints.
class ResponsiveLayoutBuilder extends StatelessWidget {
  final Widget phone;
  final Widget tablet;
  final Widget desktop;

  const ResponsiveLayoutBuilder({
    super.key,
    required this.phone,
    required this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return switch (AppLayout.fromWidth(constraints.maxWidth)) {
          AppLayout.phone => phone,
          AppLayout.tablet => tablet,
          AppLayout.desktop => desktop,
        };
      },
    );
  }
}
