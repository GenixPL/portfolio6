import 'package:material_ui/material_ui.dart';
import 'package:portfolio6/theme/_theme.dart';

/// Card shell with all four corners cut, capped at [maxWidth]
/// (defaults to [ThemeDataExtensions.maxHorizontalCardWidth]).
class CutCard extends StatelessWidget {
  const CutCard({
    super.key,
    required this.child,
    this.maxWidth,
  });

  final Widget child;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? context.theme.maxHorizontalCardWidth,
        ),
        clipBehavior: Clip.antiAlias,
        decoration: ShapeDecoration(
          color: const Color(0xff_09_09_09),
          shadows: const [
            BoxShadow(
              color: Colors.black,
              blurRadius: 6,
            ),
          ],
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(context.theme.cornerCut),
            ),
          ),
        ),
        child: child,
      ),
    );
  }
}
