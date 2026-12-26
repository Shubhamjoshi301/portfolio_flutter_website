import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/home/presentation/home_desktop_view.dart';
import 'package:portfolio/features/home/presentation/home_phone_view.dart';
import 'package:responsive_builder/responsive_builder.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        switch (sizingInformation.deviceScreenType) {
          case DeviceScreenType.desktop:
          case DeviceScreenType.tablet:
          case DeviceScreenType.watch:
            return const HomeDesktop();
          default:
            return const HomePhone();
        }
      },
    );
  }
}
