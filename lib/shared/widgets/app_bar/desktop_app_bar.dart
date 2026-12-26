import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/services/external_links.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class DesktopAppBar extends StatelessWidget {
  final ItemScrollController itemScrollController;
  final VoidCallback onThemeToggle;

  const DesktopAppBar({
    super.key,
    required this.itemScrollController,
    required this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    final foregroundColor = Theme.of(context).colorScheme.secondary;

    return Container(
      color: Theme.of(context).colorScheme.primary,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        children: [
          Text(
            '<Shubham/>',
            style: TextStyle(
              fontFamily: 'Brittany',
              fontSize: MediaQuery.of(context).size.width * 0.02,
              fontWeight: FontWeight.w400,
              color: foregroundColor,
            ),
          ),
          const Spacer(),
          _SectionButton(
            label: 'Home',
            onPressed: () => _scrollToSection(0),
            foregroundColor: foregroundColor,
          ),
          _SectionButton(
            label: 'About',
            onPressed: () => _scrollToSection(1),
            foregroundColor: foregroundColor,
          ),
          _SectionButton(
            label: 'Projects',
            onPressed: () => _scrollToSection(2),
            foregroundColor: foregroundColor,
          ),
          _SectionButton(
            label: 'Contact',
            onPressed: () => _scrollToSection(3),
            foregroundColor: foregroundColor,
          ),
          _SectionButton(
            label: 'Resume',
            onPressed: () => ExternalLinks.open(ExternalLinks.resume),
            foregroundColor: foregroundColor,
          ),
          IconButton(
            onPressed: onThemeToggle,
            tooltip: 'Toggle theme',
            icon: Icon(Icons.dark_mode, color: foregroundColor),
          ),
        ],
      ),
    );
  }

  void _scrollToSection(int index) {
    itemScrollController.scrollTo(
      index: index,
      curve: Curves.easeInOutCubic,
      duration: const Duration(milliseconds: 800),
    );
  }
}

class _SectionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color foregroundColor;

  const _SectionButton({
    required this.label,
    required this.onPressed,
    required this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(fontSize: 20, color: foregroundColor),
      ),
    );
  }
}
