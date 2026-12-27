import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/about/presentation/about_desktop_view.dart';
import 'package:portfolio/features/about/presentation/about_phone_view.dart';
import 'package:portfolio/shared/widgets/responsive_layout_builder.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayoutBuilder(
      phone: AboutPhone(),
      tablet: AboutPhone(),
      desktop: AboutDesktop(),
    );
  }
}
