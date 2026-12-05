import 'dart:math';

import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio6/models/_models.dart';
import 'package:portfolio6/theme/_theme.dart';
import 'package:portfolio6/widgets/_widgets.dart';

class AppStorePage extends StatelessWidget {
  const AppStorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final double spacing = context.theme.cardSpacing;

    return PageWrapper(
      pageId: 'hackathons',
      slivers: [
        SliverLayoutBuilder(
          builder: (context, constraints) {
            final double maxGridWidth = 2 * AppStoreCard.maxWith + spacing;
            final double sidePadding = max(0, (constraints.crossAxisExtent - maxGridWidth) / 2);

            return SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: sidePadding,
              ),
              sliver: SliverMasonryGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: spacing,
                crossAxisSpacing: spacing,
                childCount: appStoreItems.length,
                itemBuilder: (context, index) => AppStoreCard(
                  item: appStoreItems[index],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
