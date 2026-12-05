import 'package:portfolio6/models/_models.dart';

class AppStoreItem {
  const AppStoreItem({
    required this.title,
    required this.description,
    this.assetImagePath,
    required this.links,
  });

  final String title;

  final String description;

  final String? assetImagePath;

  final List<AppStoreLink> links;
}
