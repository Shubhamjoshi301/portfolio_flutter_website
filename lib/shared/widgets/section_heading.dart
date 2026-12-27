import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/theme/app_theme.dart';

/// Numbered heading used to give each portfolio section a consistent rhythm.
class SectionHeading extends StatelessWidget {
  final String title;
  final String number;

  const SectionHeading({super.key, required this.title, required this.number});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final titleSize = width >= 1024 ? 48.0 : 34.0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          number,
          style: GoogleFonts.jetBrainsMono(
            color: PortfolioColors.accentFor(context),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 14),
        Text(
          title,
          style: GoogleFonts.spaceGrotesk(
            color: Theme.of(context).colorScheme.secondary,
            fontSize: titleSize,
            height: 1.1,
            fontWeight: FontWeight.w600,
            letterSpacing: -titleSize * 0.02,
          ),
        ),
      ],
    );
  }
}
