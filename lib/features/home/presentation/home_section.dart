import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/home/presentation/home_desktop_view.dart';
import 'package:portfolio/features/home/presentation/home_phone_view.dart';
import 'package:portfolio/shared/widgets/responsive_layout_builder.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayoutBuilder(
      phone: HomePhone(),
      tablet: HomePhone(),
      desktop: HomeDesktop(),
    );
  }
}
