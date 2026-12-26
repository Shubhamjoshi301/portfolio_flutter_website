import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/services/external_links.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class MobileAppBar extends StatelessWidget {
  final ItemScrollController itemScrollController;

  const MobileAppBar({super.key, required this.itemScrollController});

  @override
  Widget build(BuildContext context) {
    final foregroundColor = Theme.of(context).colorScheme.secondary;
    final sectionNames = ['Home', 'About', 'Projects', 'Contact'];

    return Drawer(
      width: MediaQuery.of(context).size.width / 3,
      child: Container(
        color: Theme.of(context).colorScheme.primary,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Text(
                'Menu',
                style: TextStyle(fontSize: 30, color: foregroundColor),
              ),
            ),
            const Divider(),
            const SizedBox(height: 30),
            for (var index = 0; index < sectionNames.length; index++) ...[
              _DrawerItem(
                label: sectionNames[index],
                foregroundColor: foregroundColor,
                onTap: () {
                  itemScrollController.scrollTo(
                    index: index,
                    duration: const Duration(seconds: 1),
                    curve: Curves.easeInOutCubic,
                  );
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 10),
            ],
            _DrawerItem(
              label: 'Resume',
              foregroundColor: foregroundColor,
              onTap: () {
                ExternalLinks.open(ExternalLinks.resume);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String label;
  final Color foregroundColor;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.label,
    required this.foregroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: InkWell(
        onTap: onTap,
        hoverColor: Colors.blueGrey.withValues(alpha: 0.25),
        child: Center(
          child: Text(
            label,
            style: TextStyle(fontSize: 20, color: foregroundColor),
          ),
        ),
      ),
    );
  }
}
