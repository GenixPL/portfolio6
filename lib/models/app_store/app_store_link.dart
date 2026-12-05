import 'dart:ui';

import 'package:portfolio6/models/_models.dart';

class AppStoreLink {
  const AppStoreLink({
    required this.type,
    required this.onTap,
  });

  final AppStoreLinkType type;

  final VoidCallback onTap;
}
