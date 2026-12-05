import 'package:material_ui/material_ui.dart';
import 'package:portfolio6/theme/gen_theme.dart';
import 'package:portfolio6/widgets/mouse_region_builder.dart';

class Logo extends StatelessWidget {
  const Logo({
    super.key,
    required this.onTap,
    required this.child,
    this.size = 40,
  });

  Logo.android({
    super.key,
    required this.onTap,
    this.size = 40,
  }) : child = Image.asset('assets/images/logos/apk_logo.png');

  const Logo.web({
    super.key,
    required this.onTap,
    this.size = 40,
  }) : child = const Icon(Icons.public_sharp);

  final VoidCallback? onTap;
  final Widget child;
  final double size;

  @override
  Widget build(BuildContext context) {
    return MouseRegionBuilder(
      builder: (BuildContext context, bool hovered) {
        return SizedBox.square(
          dimension: size,
          child: Stack(
            alignment: .center,
            children: [
              Padding(
                padding: const EdgeInsets.all(1),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: .circle,
                  ),
                ),
              ),
              child,
              Positioned.fill(
                child: AnimatedContainer(
                  decoration: BoxDecoration(
                    color: hovered ? Colors.black.withAlpha(200) : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  duration: context.theme.basicAnimationDuration,
                  curve: context.theme.basicAnimationCurve,
                ),
              ),
            ],
          ),
        );
      },
      onTap: onTap,
    );
  }
}
