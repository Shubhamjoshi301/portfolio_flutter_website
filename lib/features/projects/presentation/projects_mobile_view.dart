import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/projects/presentation/projects_carousel.dart';

class ProjectsMobile extends StatelessWidget {
  const ProjectsMobile({super.key});

  @override
  Widget build(BuildContext context) => const ProjectsCarousel(compact: true);
}
