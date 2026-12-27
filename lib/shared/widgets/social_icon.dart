import 'package:material_ui/material_ui.dart';
import 'package:portfolio/shared/services/external_links.dart';

class SocialMediaIconBtn extends StatelessWidget {
  final String icon;
  final String socialLink;
  final double height;
  final double horizontalPadding;

  const SocialMediaIconBtn({
    super.key,
    required this.icon,
    required this.socialLink,
    required this.height,
    required this.horizontalPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: IconButton(
        color: Theme.of(context).colorScheme.primary,
        icon: Image.network(
          icon,
          width: height,
          height: height,
          color: Theme.of(context).colorScheme.secondary,
          errorBuilder: (context, error, stackTrace) => Icon(
            Icons.link,
            size: height,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        onPressed: () => ExternalLinks.open(Uri.parse(socialLink)),
      ),
    );
  }
}
