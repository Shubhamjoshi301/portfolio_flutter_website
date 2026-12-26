import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/animations/entrance_fader.dart';
import 'package:portfolio/shared/animations/bottom_animator.dart';
import 'package:portfolio/shared/theme/app_theme.dart';
import 'package:portfolio/shared/widgets/social_icon.dart';

class HomePhone extends StatelessWidget {
  const HomePhone({super.key});

  static const _socialIcons = [
    'https://img.icons8.com/metro/208/ffffff/facebook-new--v2.png',
    'https://img.icons8.com/ios-glyphs/480/ffffff/instagram-new.png',
    'https://img.icons8.com/android/480/ffffff/twitter.png',
    'https://img.icons8.com/metro/308/ffffff/linkedin.png',
    'https://img.icons8.com/material-rounded/384/ffffff/github.png',
  ];

  static const _socialLinks = [
    'https://www.facebook.com/profile.php?id=100005460554654',
    'https://www.instagram.com/__shubhamj.35__/?hl=en',
    'https://twitter.com/Shubham5_3',
    'https://www.linkedin.com/in/shubham-joshi-471195191/',
    'https://github.com/Shubhamjoshi301',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = Theme.of(context).colorScheme.secondary;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height),
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WELCOME TO MY PORTFOLIO!',
                style: GoogleFonts.jetBrainsMono(
                  color: PortfolioColors.accentFor(context),
                  fontSize: 11,
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Shubham',
                style: GoogleFonts.spaceGrotesk(
                  color: foreground,
                  fontSize: 56,
                  height: 0.98,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -2,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Joshi',
                    style: GoogleFonts.spaceGrotesk(
                      color: foreground,
                      fontSize: 58,
                      height: 1.05,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -2.5,
                    ),
                  ),
                  const SizedBox(width: 8),
                  SvgPicture.asset(
                    'assets/images/eyeHair.svg',
                    height: 48,
                    colorFilter: isDark
                        ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              EntranceFader(
                offset: const Offset(-10, 0),
                delay: const Duration(seconds: 1),
                duration: const Duration(milliseconds: 800),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.play_arrow_rounded,
                      color: PortfolioColors.accentFor(context),
                    ),
                    Flexible(
                      child: AnimatedTextKit(
                        animatedTexts: [
                          for (final role in const [
                            'Flutter Developer',
                            'Python Developer',
                            'AWS Developer',
                          ])
                            TypewriterAnimatedText(
                              role,
                              textStyle: GoogleFonts.inter(
                                color: foreground,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              speed: const Duration(milliseconds: 60),
                            ),
                        ],
                        totalRepeatCount: 99999999999,
                        pause: const Duration(milliseconds: 200),
                        displayFullTextOnTap: true,
                        stopPauseOnTap: true,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 4,
                children: List.generate(
                  _socialIcons.length,
                  (index) => WidgetAnimator(
                    delay: Duration(milliseconds: (index + 1) * 100),
                    child: SocialMediaIconBtn(
                      icon: _socialIcons[index],
                      socialLink: _socialLinks[index],
                      height: 24,
                      horizontalPadding: 4,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Center(
                child: SvgPicture.asset(
                  isDark
                      ? 'assets/images/darkman.svg'
                      : 'assets/images/lightman.svg',
                  height: 300,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
