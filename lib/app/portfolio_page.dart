import 'package:material_ui/material_ui.dart';
import 'package:portfolio/features/about/presentation/about_section.dart';
import 'package:portfolio/features/contact/presentation/contact_section.dart';
import 'package:portfolio/features/home/presentation/home_section.dart';
import 'package:portfolio/features/projects/presentation/projects_section.dart';
import 'package:portfolio/shared/widgets/app_bar/desktop_app_bar.dart';
import 'package:portfolio/shared/widgets/app_bar/mobile_app_bar.dart';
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
    final screenSize = MediaQuery.of(context).size;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop =
            AppLayout.fromWidth(constraints.maxWidth) == AppLayout.desktop;

        return Scaffold(
          appBar: isDesktop
              ? PreferredSize(
                  preferredSize: Size(screenSize.width, 1000),
                  child: DesktopAppBar(
                    itemScrollController: _itemScrollController,
                    onThemeToggle: widget.onThemeToggle,
                  ),
                )
              : AppBar(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  title: const Text(
                    '<Shubham/>',
                    style: TextStyle(
                      fontFamily: 'Brittany',
                      fontSize: 25,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  actions: [
                    IconButton(
                      onPressed: widget.onThemeToggle,
                      icon: const Icon(Icons.dark_mode),
                      tooltip: 'Toggle theme',
                    ),
                  ],
                ),
          drawer: isDesktop
              ? null
              : MobileAppBar(itemScrollController: _itemScrollController),
          body: Container(
            color: Theme.of(context).colorScheme.primary,
            height: screenSize.height,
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
