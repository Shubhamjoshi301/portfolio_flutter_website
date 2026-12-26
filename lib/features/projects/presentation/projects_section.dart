import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/projects/presentation/projects_desktop_view.dart';
import 'package:portfolio/features/projects/presentation/projects_mobile_view.dart';
import 'package:responsive_builder/responsive_builder.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        switch (sizingInformation.deviceScreenType) {
          case DeviceScreenType.desktop:
          case DeviceScreenType.tablet:
          case DeviceScreenType.watch:
            return const ProjectsDesktop();
          default:
            return const ProjectsMobile();
        }
      },
    );
  }
}
