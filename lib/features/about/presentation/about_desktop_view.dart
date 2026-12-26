import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/about/presentation/about_body.dart';
import 'package:portfolio/shared/widgets/section_heading.dart';

class AboutDesktop extends StatelessWidget {
  const AboutDesktop({super.key});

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
      padding: const EdgeInsets.fromLTRB(48, 112, 48, 112),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(title: 'About Me', number: '01'),
              const SizedBox(height: 44),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 480),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                      padding: const EdgeInsets.all(28),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/images/laptopGuy.svg',
                          height: 360,
                          fit: BoxFit.contain,
                          colorFilter: ColorFilter.mode(
                            isDark ? Colors.grey : Colors.blueGrey.shade600,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 56),
                  const Expanded(
                    flex: 6,
                    child: AboutBody(
                      introduction:
                          'Hey, I am Shubham Joshi, a Computer Science Engineer and tech enthusiast.',
                      compact: false,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
