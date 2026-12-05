import 'package:material_ui/material_ui.dart';
import 'package:portfolio6/models/_models.dart';
import 'package:portfolio6/widgets/_widgets.dart';

class AppStoreCard extends StatelessWidget {
  const AppStoreCard({
    super.key,
    required this.item,
  });

  static const double maxWith = 240;

  final AppStoreItem item;

  @override
  Widget build(BuildContext context) {
    const double padding = 16;
    final String? imagePath = item.assetImagePath;

    return CutCard(
      maxWidth: maxWith,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1280 / 720,
            child: imagePath != null
                ? Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  )
                : const NoImage(),
          ),
          Padding(
            padding: const EdgeInsets.all(padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: padding / 2,
              children: [
                ArticleTitle(item.title),
                ArticleDescription(item.description),
                Wrap(
                  spacing: padding,
                  runSpacing: padding,
                  children: [
                    for (final AppStoreLink link in item.links)
                      Logo(
                        onTap: link.onTap,
                        child: switch (link.type) {
                          .web => const Icon(Icons.public_sharp),
                          .android => Image.asset('assets/images/logos/apk_logo.png'),
                        },
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
