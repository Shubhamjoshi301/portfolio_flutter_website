import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/widgets/contact_card.dart';
import 'package:portfolio/shared/widgets/section_heading.dart';

class ContactDesktop extends StatelessWidget {
  const ContactDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(48, 112, 48, 112),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(title: 'Contacts', number: '03'),
              const SizedBox(height: 44),
              // The section lives in an unbounded-height scroll list, so the
              // stretched cards need an intrinsic height to resolve against.
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: const [
                    Expanded(
                      child: ContactCard(
                        icon: Icons.home_outlined,
                        title: 'Location',
                        detail: 'Nagpur, Maharashtra, India.',
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: ContactCard(
                        icon: Icons.call_outlined,
                        title: 'Phone',
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: ContactCard(
                        icon: Icons.email_outlined,
                        title: 'Email',
                        detail: 'joshishubham0301@gmail.com',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
