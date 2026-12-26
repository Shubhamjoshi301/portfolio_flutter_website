import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/about/presentation/about_body.dart';
import 'package:portfolio/shared/widgets/section_heading.dart';

class AboutPhone extends StatelessWidget {
  const AboutPhone({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
            children: [
              const SectionHeading(title: 'About Me', number: '01'),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                height: 230,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: SvgPicture.asset(
                  'assets/images/laptopGuy.svg',
                  fit: BoxFit.contain,
                  colorFilter: ColorFilter.mode(
                    isDark ? Colors.grey : Colors.blueGrey.shade600,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const AboutBody(
                introduction:
                    'I am Shubham Joshi, a Computer Science Engineer and tech enthusiast .',
                compact: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
