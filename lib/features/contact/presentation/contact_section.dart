import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/contact/presentation/contact_desktop_view.dart';
import 'package:portfolio/features/contact/presentation/contact_phone_view.dart';
import 'package:portfolio/shared/widgets/responsive_layout_builder.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayoutBuilder(
      phone: ContactPhone(),
      tablet: ContactPhone(),
      desktop: ContactDesktop(),
    );
  }
}
