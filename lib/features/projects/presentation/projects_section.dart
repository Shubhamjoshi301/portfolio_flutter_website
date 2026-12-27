import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/projects/presentation/projects_desktop_view.dart';
import 'package:portfolio/features/projects/presentation/projects_mobile_view.dart';
import 'package:portfolio/shared/widgets/responsive_layout_builder.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayoutBuilder(
      phone: ProjectsMobile(),
      tablet: ProjectsMobile(),
      desktop: ProjectsDesktop(),
    );
  }
}
