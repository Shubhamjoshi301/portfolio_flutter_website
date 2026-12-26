import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/about/presentation/about_section.dart';
import 'package:portfolio/features/contact/presentation/contact_section.dart';
import 'package:portfolio/features/home/presentation/home_section.dart';
import 'package:portfolio/features/projects/presentation/projects_section.dart';
import 'package:portfolio/shared/widgets/app_bar/desktop_app_bar.dart';
import 'package:portfolio/shared/widgets/app_bar/mobile_app_bar.dart';
import 'package:portfolio/shared/theme/app_theme.dart';
import 'package:portfolio/shared/widgets/responsive_layout_builder.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

/// Hosts the portfolio sections and the responsive navigation controls.
class PortfolioPage extends StatefulWidget {
  final VoidCallback onThemeToggle;

  const PortfolioPage({super.key, required this.onThemeToggle});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ItemScrollController _itemScrollController = ItemScrollController();

  static const List<Widget> _sections = [
    HomeSection(),
    AboutSection(),
    ProjectsSection(),
    ContactSection(),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop =
            AppLayout.fromWidth(constraints.maxWidth) == AppLayout.desktop;

        return Scaffold(
          appBar: isDesktop
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(72),
                  child: DesktopAppBar(
                    itemScrollController: _itemScrollController,
                    onThemeToggle: widget.onThemeToggle,
                  ),
                )
              : AppBar(
                  toolbarHeight: 72,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  title: Text(
                    '<Shubham/>',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                  actions: [
                    IconButton(
                      onPressed: widget.onThemeToggle,
                      icon: Icon(
                        Theme.of(context).brightness == Brightness.dark
                            ? Icons.light_mode_outlined
                            : Icons.dark_mode_outlined,
                        color: PortfolioColors.accentFor(context),
                      ),
                      tooltip: 'Toggle theme',
                    ),
                  ],
                ),
          drawer: isDesktop
              ? null
              : MobileAppBar(itemScrollController: _itemScrollController),
          body: ColoredBox(
            color: Theme.of(context).colorScheme.primary,
            child: ScrollablePositionedList.builder(
              itemCount: _sections.length,
              itemBuilder: (context, index) => _sections[index],
              itemScrollController: _itemScrollController,
            ),
          ),
        );
      },
    );
  }
}
