import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/animations/bottom_animator.dart';
import 'package:portfolio/shared/animations/entrance_fader.dart';
import 'package:portfolio/shared/theme/app_theme.dart';
import 'package:portfolio/shared/widgets/social_icon.dart';

class HomeDesktop extends StatelessWidget {
  const HomeDesktop({super.key});

  static const _socialIcons = [
    'https://img.icons8.com/metro/208/ffffff/facebook-new--v2.png',
    'https://img.icons8.com/ios-glyphs/480/ffffff/instagram-new.png',
    'https://img.icons8.com/android/480/ffffff/twitter.png',
    'https://img.icons8.com/metro/308/ffffff/linkedin.png',
    'https://img.icons8.com/material-rounded/384/ffffff/github.png',
  ];

  static const _socialLinks = [
    'https://www.facebook.com/profile.php?id=100005460554654',
    'https://www.instagram.com/_shubham.j35_/?hl=en',
    'https://x.com/Shubham5_3',
    'https://www.linkedin.com/in/shubham-joshi-471195191/',
    'https://github.com/Shubhamjoshi301',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = Theme.of(context).colorScheme.secondary;
    final accent = PortfolioColors.accentFor(context);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height),
      padding: const EdgeInsets.fromLTRB(48, 64, 48, 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 6,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'WELCOME TO MY PORTFOLIO!',
                          style: GoogleFonts.jetBrainsMono(
                            color: accent,
                            fontSize: 13,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(width: 10),
                        EntranceFader(
                          offset: Offset.zero,
                          delay: const Duration(seconds: 2),
                          duration: const Duration(milliseconds: 800),
                          child: Image.asset(
                            'assets/images/4AIB.gif',
                            height: 40,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'Shubham',
                      style: GoogleFonts.spaceGrotesk(
                        color: foreground,
                        fontSize: 84,
                        height: 0.98,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -3,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Joshi',
                          style: GoogleFonts.spaceGrotesk(
                            color: foreground,
                            fontSize: 92,
                            height: 1.02,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -3.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SvgPicture.asset(
                          'assets/images/eyeHair.svg',
                          height: 76,
                          colorFilter: isDark
                              ? const ColorFilter.mode(
                                  Colors.white,
                                  BlendMode.srcIn,
                                )
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    EntranceFader(
                      offset: const Offset(-10, 0),
                      delay: const Duration(seconds: 1),
                      duration: const Duration(milliseconds: 800),
                      child: _RoleAnimation(foreground: foreground),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        _socialIcons.length,
                        (index) => WidgetAnimator(
                          delay: Duration(milliseconds: (index + 1) * 100),
                          child: SocialMediaIconBtn(
                            icon: _socialIcons[index],
                            socialLink: _socialLinks[index],
                            height: 28,
                            horizontalPadding: 8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 48),
              Expanded(
                flex: 4,
                child: Align(
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    isDark
                        ? 'assets/images/darkman.svg'
                        : 'assets/images/lightman.svg',
                    height: 500,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleAnimation extends StatelessWidget {
  final Color foreground;

  const _RoleAnimation({required this.foreground});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.play_arrow_rounded,
          color: PortfolioColors.accentFor(context),
        ),
        AnimatedTextKit(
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
                  fontSize: 18,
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
      ],
    );
  }
}
