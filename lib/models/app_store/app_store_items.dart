import 'package:portfolio6/models/_models.dart';
import 'package:url_launcher/url_launcher_string.dart';

final List<AppStoreItem> appStoreItems = [
  AppStoreItem(
    title: 'Android DNS Blocker',
    description: 'Block or limit access to distracting sites, with barely any battery drain.',
    assetImagePath: 'assets/images/projects/android-dns-blocker/android-dns-blocker-banner.png',
    links: [
      AppStoreLink(
        type: AppStoreLinkType.android,
        onTap: () => launchUrlString(
          'https://raw.githubusercontent.com/GenixPL/android_dns_blocker/builds/builds/dns_blocker.apk',
        ),
      ),
    ],
  ),
  AppStoreItem(
    title: 'Color Remover',
    description: 'Remove a chosen background color from your images, right in the browser.',
    assetImagePath: 'assets/images/projects/color-remover/color-remover-banner.png',
    links: [
      AppStoreLink(
        type: AppStoreLinkType.web,
        onTap: () => launchUrlString('https://genixpl.github.io/color-remover'),
      ),
    ],
  ),
  AppStoreItem(
    title: 'Sudoku',
    description: 'A simple sudoku game.',
    assetImagePath: 'assets/images/projects/sudoku/sudoku-banner.png',
    links: [
      AppStoreLink(
        type: AppStoreLinkType.web,
        onTap: () => launchUrlString('https://genixpl.github.io/sudoku'),
      ),
      AppStoreLink(
        type: AppStoreLinkType.android,
        onTap: () => launchUrlString(
          'https://raw.githubusercontent.com/GenixPL/portfolio6/main/assets/files/sudoku.apk',
        ),
      ),
    ],
  ),
  AppStoreItem(
    title: 'Sermopus',
    description: 'Language learning with your own sets, priorities and adaptive daily checkups.',
    links: [
      AppStoreLink(
        type: AppStoreLinkType.android,
        onTap: () => launchUrlString(
          'https://raw.githubusercontent.com/GenixPL/portfolio6/main/assets/files/sermopus.apk',
        ),
      ),
    ],
  ),
  AppStoreItem(
    title: 'The Hardest Game',
    description: 'A simple but difficult puzzle game about finding the right sequence of moves.',
    assetImagePath: 'assets/images/projects/thg/thg-banner.jpg',
    links: [
      AppStoreLink(
        type: AppStoreLinkType.android,
        onTap: () => launchUrlString(
          'https://raw.githubusercontent.com/GenixPL/portfolio6/main/assets/files/the_hardest_game.apk',
        ),
      ),
    ],
  ),
];
