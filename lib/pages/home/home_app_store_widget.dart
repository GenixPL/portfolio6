import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio6/pages/home/home_app_store_animation.dart';
import 'package:portfolio6/theme/_theme.dart';
import 'package:portfolio6/widgets/_widgets.dart';

class HomeAppStoreWidget extends StatefulWidget {
  const HomeAppStoreWidget({super.key});

  @override
  State<HomeAppStoreWidget> createState() => _HomeAppStoreWidgetState();
}

class _HomeAppStoreWidgetState extends State<HomeAppStoreWidget> with SingleTickerProviderStateMixin {
  /// Playback speed multiplier, where 1 is the original speed.
  static final _speed = 1; //0.5;

  /// Length of one pass of the original animation.
  static const _duration = Duration(milliseconds: 1630);

  /// Delay between the end of one loop and the start of the next.
  static const _pause = Duration(seconds: 2);

  // WARNING
  // These two should be changed together.
  //
  // Easing applied to each loop of the animation.
  static final _curve = Curves.easeOutCubic;
  // Defines <0.0 - 1.0> the point at which the animation stops
  // at the bottom.
  static final double _stopPoint = 0.7;

  late final AnimationController _controller = AnimationController(
    vsync: this,
  );

  @override
  void initState() {
    super.initState();
    unawaited(_animateLoop());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        HomeAppStoreAnimation(
          progress: _controller,
        ),
        IntrinsicWidth(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              _buildRow(.centerLeft, 'android'),
              _buildRow(const Alignment(-0.25, 0), 'and   '),
              _buildRow(const Alignment(0.25, 0), 'web '),
              _buildRow(.centerRight, 'apps  '),
              ReadMore(
                text: 'app store',
                onTap: () => context.goNamed('app-store'),
                external: false,
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Zero [Align.widthFactor] keeps the text out of the intrinsic width, so
  /// the width is dictated by [ReadMore] alone.
  Widget _buildRow(AlignmentGeometry alignment, String text) {
    return Align(
      alignment: alignment,
      widthFactor: 0,
      child: _buildText(text),
    );
  }

  Text _buildText(String text) {
    return Text(
      text.toUpperCase(),
      style: context.theme.textTheme.headlineSmall!.copyWith(
        height: 1,
        fontSize: 16,
      ),
      textHeightBehavior: const TextHeightBehavior(
        applyHeightToFirstAscent: false,
        applyHeightToLastDescent: false,
      ),
    );
  }

  Future<void> _animateLoop() async {
    if (!mounted) {
      return;
    }

    await Future<void>.delayed(_pause);
    if (!mounted) {
      return;
    }

    _controller.value = 0.1;
    await _controller.animateTo(
      _stopPoint,
      curve: _curve,
      duration: _duration * (1 / _speed),
    );
    unawaited(_animateLoop());
  }
}
