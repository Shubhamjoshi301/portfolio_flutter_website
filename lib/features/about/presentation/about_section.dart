import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/about/presentation/about_desktop_view.dart';
import 'package:portfolio/features/about/presentation/about_phone_view.dart';
import 'package:responsive_builder/responsive_builder.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        switch (sizingInformation.deviceScreenType) {
          case DeviceScreenType.desktop:
          case DeviceScreenType.tablet:
          case DeviceScreenType.watch:
            return const AboutDesktop();
          default:
            return const AboutPhone();
        }
      },
    );
  }
}
