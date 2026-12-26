import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/content/portfolio_content.dart';
import 'package:portfolio/shared/theme/app_theme.dart';
import 'package:portfolio/shared/widgets/tech.dart';

class AboutBody extends StatelessWidget {
  final String introduction;
  final bool compact;

  const AboutBody({
    super.key,
    required this.introduction,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    final foreground = Theme.of(context).colorScheme.secondary;
    final muted = Theme.of(
      context,
    ).textTheme.bodyMedium?.color?.withValues(alpha: 0.76);
    const technologies = [
      'Flutter',
      'Firebase',
      'Python',
      'Tensorflow',
      'Keras',
      'AWS',
    ];
    const details = [
      ('Name', 'Shubham Joshi'),
      ('Age', '21'),
      ('Email', 'joshishubham0301@gmail.com'),
      ('From', 'Nagpur, Maharashtra, India.'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Who am I?',
          style: GoogleFonts.jetBrainsMono(
            color: PortfolioColors.accentFor(context),
            fontSize: 13,
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          introduction,
          style: GoogleFonts.spaceGrotesk(
            color: foreground,
            fontSize: compact ? 25 : 30,
            height: 1.25,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          PortfolioContent.aboutDescription,
          style: GoogleFonts.inter(
            color: muted,
            fontSize: compact ? 15 : 16,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 28),
        Divider(color: Theme.of(context).colorScheme.outline, height: 1),
        const SizedBox(height: 20),
        Text(
          'Technologies I have worked with:',
          style: GoogleFonts.inter(
            color: foreground,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: technologies.map((tech) => Tech(tech: tech)).toList(),
        ),
        const SizedBox(height: 24),
        Divider(color: Theme.of(context).colorScheme.outline, height: 1),
        for (final detail in details)
          _ProfileDetail(label: detail.$1, value: detail.$2),
      ],
    );
  }
}

class _ProfileDetail extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileDetail({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 74,
            child: Text(
              '$label:',
              style: GoogleFonts.inter(
                color: Theme.of(
                  context,
                ).colorScheme.secondary.withValues(alpha: 0.68),
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(
                color: Theme.of(context).colorScheme.secondary,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
