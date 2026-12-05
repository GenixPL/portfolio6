import 'dart:async';

import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class HomeAppStoreWidget extends StatefulWidget {
  const HomeAppStoreWidget({super.key});

  @override
  State<HomeAppStoreWidget> createState() => _HomeAppStoreWidgetState();
}

class _HomeAppStoreWidgetState extends State<HomeAppStoreWidget> with SingleTickerProviderStateMixin {
  /// Playback speed multiplier, where 1 is the original speed.
  static final _speed = 1; //0.5;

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
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Row(
        children: [
          Lottie.asset(
            'assets/lottie/app-store.lottie',
            height: 200,
            controller: _controller,
            onLoaded: _animateLoop,
          ),
        ],
      ),
    );
  }

  Future<void> _animateLoop(LottieComposition composition) async {
    if (!mounted) {
      return;
    }

    await Future<void>.delayed(_pause);
    _controller.value = 0.1;
    await _controller.animateTo(
      _stopPoint,
      curve: _curve,
      duration: composition.duration * (1 / _speed),
    );
    unawaited(_animateLoop(composition));
  }
}
