import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/widgets/contact_card.dart';
import 'package:portfolio/shared/widgets/section_heading.dart';

class ContactPhone extends StatelessWidget {
  const ContactPhone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 72, 20, 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SectionHeading(title: 'Contacts', number: '03'),
              SizedBox(height: 28),
              ContactCard(
                icon: Icons.home_outlined,
                title: 'Location',
                detail: 'Nagpur, Maharashtra, India.',
              ),
              SizedBox(height: 14),
              ContactCard(icon: Icons.call_outlined, title: 'Phone'),
              SizedBox(height: 14),
              ContactCard(
                icon: Icons.email_outlined,
                title: 'Email',
                detail: 'joshishubham0301@gmail.com',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
