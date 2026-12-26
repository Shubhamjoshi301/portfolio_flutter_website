import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/services/external_links.dart';
import 'package:portfolio/shared/theme/app_theme.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class MobileAppBar extends StatelessWidget {
  final ItemScrollController itemScrollController;

  const MobileAppBar({super.key, required this.itemScrollController});

  @override
  Widget build(BuildContext context) {
    final foreground = Theme.of(context).colorScheme.secondary;
    const sectionNames = ['Home', 'About', 'Projects', 'Contact'];

    return Drawer(
      width: MediaQuery.sizeOf(context).width * 0.9,
      child: Container(
        color: Theme.of(context).colorScheme.primary,
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '<Shubham/>',
              style: TextStyle(
                fontFamily: 'Brittany',
                color: foreground,
                fontSize: 28,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 28),
            Divider(color: Theme.of(context).colorScheme.outline, height: 1),
            const SizedBox(height: 16),
            for (var index = 0; index < sectionNames.length; index++) ...[
              _DrawerItem(
                label: sectionNames[index],
                onTap: () {
                  itemScrollController.scrollTo(
                    index: index,
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeInOutCubic,
                  );
                  Navigator.pop(context);
                },
              ),
            ],
            _DrawerItem(
              label: 'Resume',
              onTap: () {
                ExternalLinks.open(ExternalLinks.resume);
                Navigator.pop(context);
              },
            ),
            const Spacer(),
            Text(
              'Navigate the portfolio',
              style: GoogleFonts.jetBrainsMono(
                color: Theme.of(
                  context,
                ).textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DrawerItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.spaceGrotesk(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward,
                color: PortfolioColors.accentFor(context),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
