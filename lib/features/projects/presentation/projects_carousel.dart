import 'package:carousel_slider/carousel_slider.dart' as carousel_slider;
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/theme/app_theme.dart';
import 'package:portfolio/shared/widgets/section_heading.dart';

class ProjectsCarousel extends StatefulWidget {
  final bool compact;

  const ProjectsCarousel({super.key, required this.compact});

  @override
  State<ProjectsCarousel> createState() => _ProjectsCarouselState();
}

class _ProjectsCarouselState extends State<ProjectsCarousel> {
  bool _isHovered = false;
  int _activeIndex = 0;

  static const _projectImages = [
    'assets/images/erx.png',
    'assets/images/cover.gif',
    'assets/images/mymc.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        widget.compact ? 20 : 48,
        widget.compact ? 72 : 112,
        widget.compact ? 20 : 48,
        widget.compact ? 72 : 112,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(title: 'Projects', number: '02'),
              SizedBox(height: widget.compact ? 28 : 44),
              MouseRegion(
                onEnter: (_) => setState(() => _isHovered = true),
                onExit: (_) => setState(() => _isHovered = false),
                child: carousel_slider.CarouselSlider.builder(
                  itemCount: _projectImages.length,
                  itemBuilder: (context, index, realIndex) {
                    return Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: widget.compact ? 4 : 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(
                          image: AssetImage(_projectImages[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                  options: carousel_slider.CarouselOptions(
                    height: widget.compact
                        ? 230
                        : (width * 0.35).clamp(340, 440).toDouble(),
                    autoPlay: !_isHovered,
                    autoPlayAnimationDuration: const Duration(
                      milliseconds: 800,
                    ),
                    autoPlayInterval: Duration(seconds: widget.compact ? 5 : 4),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    viewportFraction: widget.compact ? 0.9 : 0.82,
                    enlargeCenterPage: true,
                    enlargeStrategy:
                        carousel_slider.CenterPageEnlargeStrategy.scale,
                    onPageChanged: (index, reason) {
                      setState(() => _activeIndex = index);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _projectImages.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: index == _activeIndex ? 24 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: index == _activeIndex
                          ? PortfolioColors.accentFor(context)
                          : Theme.of(context).colorScheme.outline,
                      borderRadius: BorderRadius.circular(99),
                    ),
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
