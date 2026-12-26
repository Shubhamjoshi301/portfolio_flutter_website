import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/contact/presentation/contact_desktop_view.dart';
import 'package:portfolio/features/contact/presentation/contact_phone_view.dart';
import 'package:responsive_builder/responsive_builder.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        switch (sizingInformation.deviceScreenType) {
          case DeviceScreenType.desktop:
          case DeviceScreenType.tablet:
          case DeviceScreenType.watch:
            return const ContactDesktop();
          default:
            return const ContactPhone();
        }
      },
    );
  }
}
