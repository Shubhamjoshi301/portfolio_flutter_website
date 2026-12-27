import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/projects/presentation/projects_carousel.dart';

class ProjectsDesktop extends StatelessWidget {
  const ProjectsDesktop({super.key});

  @override
  Widget build(BuildContext context) => const ProjectsCarousel(compact: false);
}
