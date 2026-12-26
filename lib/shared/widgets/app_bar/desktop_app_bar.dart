import 'package:google_fonts/google_fonts.dart';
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
    final foreground = Theme.of(context).colorScheme.secondary;

    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        border: Border(
          bottom: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Row(
            children: [
              Text(
                '<Shubham/>',
                style: TextStyle(
                  fontFamily: 'Brittany',
                  fontSize: 30,
                  fontWeight: FontWeight.w400,
                  color: foreground,
                ),
              ),
              const Spacer(),
              _SectionButton(
                label: 'Home',
                onPressed: () => _scrollToSection(0),
              ),
              _SectionButton(
                label: 'About',
                onPressed: () => _scrollToSection(1),
              ),
              _SectionButton(
                label: 'Projects',
                onPressed: () => _scrollToSection(2),
              ),
              _SectionButton(
                label: 'Contact',
                onPressed: () => _scrollToSection(3),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () => ExternalLinks.open(ExternalLinks.resume),
                style: OutlinedButton.styleFrom(
                  foregroundColor: foreground,
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  minimumSize: const Size(96, 42),
                  shape: const StadiumBorder(),
                ),
                child: const Text('Resume'),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: onThemeToggle,
                tooltip: 'Toggle theme',
                icon: Icon(
                  Theme.of(context).brightness == Brightness.dark
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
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

  const _SectionButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: Theme.of(
          context,
        ).colorScheme.secondary.withValues(alpha: 0.76),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        minimumSize: const Size(44, 44),
      ),
      child: Text(label, style: GoogleFonts.inter(fontSize: 14)),
    );
  }
}
