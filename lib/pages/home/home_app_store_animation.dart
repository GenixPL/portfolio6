import 'package:material_ui/material_ui.dart';

/// Phone with a download arrow, ported from `assets/lottie/app-store.lottie`.
///
/// Painted by a [CustomPainter] repainting on [progress] only, so the repaint
/// stays within its own [RepaintBoundary].
class HomeAppStoreAnimation extends StatelessWidget {
  const HomeAppStoreAnimation({
    super.key,
    required this.progress,
    this.size = 200,
  });

  /// Playback position, <0.0 - 1.0> over the whole original animation.
  final Animation<double> progress;

  final double size;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.square(size),
        painter: _Painter(progress: progress),
      ),
    );
  }
}

class _Painter extends CustomPainter {
  _Painter({
    required this.progress,
  }) : super(repaint: progress);

  /// Side of the original composition.
  static const double _sourceSize = 200;

  /// Length of the original animation in frames.
  static const double _frames = 163;

  /// Frame at which the elements start moving back up.
  static const double _returnStart = 125;

  static const Cubic _ease = Cubic(0.333, 0, 0.667, 1);

  // Arrow and bars are a pre-composition scaled by 35% around (300, 300).
  static const double _preScale = 0.35;
  static const double _preAnchor = 300;
  static const Offset _prePosition = Offset(102.75, 100.75);
  static const double _preContentScale = 1.57;
  static const double _preX = 288;

  static const _Track _arrowTrack = _Track(from: 281.44, to: 381.44, arrivesAt: 100);
  static const _Track _upperBarTrack = _Track(from: 152.24, to: 252.24, arrivesAt: 92);
  static const _Track _topBarTrack = _Track(from: 118.56, to: 218.56, arrivesAt: 83);

  static const Color _orange = Color(0xFFFFAB00);
  static const Color _black = Color(0xFF121212);
  static const Color _grey = Color(0xFF555248);
  static const Color _white = Color(0xFFFFFFFF);

  static const _Shape _circle = _Shape(
    vertices: [Offset(0, -63.64), Offset(63.64, 0), Offset(0, 63.64), Offset(-63.64, 0), Offset(0, -63.64)],
    inTangents: [Offset(0, 0), Offset(0, -35.148), Offset(35.148, 0), Offset(0, 35.149), Offset(-35.149, 0)],
    outTangents: [Offset(35.148, 0), Offset(0, 35.149), Offset(-35.149, 0), Offset(0, -35.148), Offset(0, 0)],
  );

  static const _Shape _outline = _Shape(
    vertices: [
      Offset(-47.3, 60.05),
      Offset(-47.3, -51.56),
      Offset(-43.34, -61.11),
      Offset(-33.79, -65.07),
      Offset(31.09, -65.07),
      Offset(40.64, -61.11),
      Offset(44.6, -51.56),
      Offset(44.6, -40.75),
      Offset(46.51, -39.95),
      Offset(47.3, -38.04),
      Offset(47.3, -29.93),
      Offset(46.51, -28.02),
      Offset(44.6, -27.23),
      Offset(44.6, -21.82),
      Offset(46.51, -21.03),
      Offset(47.3, -19.12),
      Offset(47.3, 2.5),
      Offset(46.51, 4.42),
      Offset(44.6, 5.21),
      Offset(44.6, 60.05),
      Offset(39.2, 65.07),
      Offset(39.2, -51.56),
      Offset(36.82, -57.29),
      Offset(31.09, -59.67),
      Offset(-33.79, -59.67),
      Offset(-39.52, -57.29),
      Offset(-41.9, -51.56),
      Offset(-41.9, 65.07),
      Offset(-47.3, 60.05),
    ],
    inTangents: [
      Offset(0, 0),
      Offset(0, 0),
      Offset(-2.533, 2.534),
      Offset(-3.583, 0.004),
      Offset(0, 0),
      Offset(-2.534, -2.533),
      Offset(-0.004, -3.583),
      Offset(0, 0),
      Offset(-0.506, -0.507),
      Offset(0, -0.717),
      Offset(0, 0),
      Offset(0.507, -0.507),
      Offset(0.717, 0),
      Offset(0, 0),
      Offset(-0.506, -0.507),
      Offset(0, -0.717),
      Offset(0, 0),
      Offset(0.507, -0.507),
      Offset(0.717, 0),
      Offset(0, 0),
      Offset(1.898, -1.57),
      Offset(0, 0),
      Offset(1.521, 1.52),
      Offset(2.151, 0),
      Offset(0, 0),
      Offset(1.521, -1.521),
      Offset(0, -2.151),
      Offset(0, 0),
      Offset(1.704, 1.776),
    ],
    outTangents: [
      Offset(0, 0),
      Offset(0.004, -3.583),
      Offset(2.535, -2.533),
      Offset(0, 0),
      Offset(3.583, 0.004),
      Offset(2.535, 2.534),
      Offset(0, 0),
      Offset(0.717, 0),
      Offset(0.507, 0.507),
      Offset(0, 0),
      Offset(0, 0.716),
      Offset(-0.506, 0.507),
      Offset(0, 0),
      Offset(0.717, 0),
      Offset(0.507, 0.507),
      Offset(0, 0),
      Offset(0, 0.717),
      Offset(-0.506, 0.507),
      Offset(0, 0),
      Offset(-1.703, 1.776),
      Offset(0, 0),
      Offset(0, -2.151),
      Offset(-1.521, -1.521),
      Offset(0, 0),
      Offset(-2.151, 0),
      Offset(-1.521, 1.52),
      Offset(0, 0),
      Offset(-1.898, -1.57),
      Offset(0, 0),
    ],
  );

  static const _Shape _body = _Shape(
    vertices: [
      Offset(-43.25, 54.06),
      Offset(-43.25, -60.2),
      Offset(-32.44, -71.02),
      Offset(32.44, -71.02),
      Offset(43.25, -60.2),
      Offset(43.25, 54.06),
      Offset(0, 71.02),
      Offset(-43.25, 54.06),
    ],
    inTangents: [
      Offset(0, 0),
      Offset(0, 0),
      Offset(-5.972, 0),
      Offset(0, 0),
      Offset(0, -5.971),
      Offset(0, 0),
      Offset(16.7, 0),
      Offset(11.353, 10.522),
    ],
    outTangents: [
      Offset(0, 0),
      Offset(0, -5.971),
      Offset(0, 0),
      Offset(5.972, 0),
      Offset(0, 0),
      Offset(-11.353, 10.522),
      Offset(-16.7, 0),
      Offset(0, 0),
    ],
  );

  static const _Shape _speakerDot = _Shape(
    vertices: [Offset(-14.49, -2.48), Offset(-14.52, -2.48), Offset(-16.98, 0), Offset(-14.49, 2.48), Offset(-12.02, 0), Offset(-14.49, -2.48)],
    inTangents: [Offset(0, 0), Offset(0, 0), Offset(0, -1.37), Offset(-1.372, 0), Offset(0, 1.367), Offset(1.367, 0)],
    outTangents: [Offset(0, 0), Offset(-1.366, 0), Offset(0, 1.367), Offset(1.367, 0), Offset(0, -1.37), Offset(0, 0)],
  );

  static const _Shape _speakerBar = _Shape(
    vertices: [Offset(14.5, -2.48), Offset(-5.04, -2.48), Offset(-7.52, 0), Offset(-5.04, 2.48), Offset(14.5, 2.48), Offset(16.98, 0), Offset(14.5, -2.48)],
    inTangents: [Offset(0, 0), Offset(0, 0), Offset(0, -1.37), Offset(-1.367, 0), Offset(0, 0), Offset(0, 1.367), Offset(1.372, 0)],
    outTangents: [Offset(0, 0), Offset(-1.367, 0), Offset(0, 1.367), Offset(0, 0), Offset(1.372, 0), Offset(-0.002, -1.37), Offset(0, 0)],
  );

  static const _Shape _arrow = _Shape(
    vertices: [
      Offset(-68.36, -9.08),
      Offset(-34.97, 27.99),
      Offset(-0.78, 65.95),
      Offset(0.78, 65.95),
      Offset(34.97, 27.99),
      Offset(68.36, -9.08),
      Offset(67.58, -10.82),
      Offset(35.24, -10.82),
      Offset(35.24, -66.41),
      Offset(-35.24, -66.41),
      Offset(-35.24, -10.82),
      Offset(-67.58, -10.82),
      Offset(-68.36, -9.08),
    ],
    inTangents: [
      Offset(0, 0),
      Offset(0, 0),
      Offset(0, 0),
      Offset(-0.415, 0.461),
      Offset(0, 0),
      Offset(0, 0),
      Offset(0.904, 0),
      Offset(0, 0),
      Offset(0, 0),
      Offset(0, 0),
      Offset(0, 0),
      Offset(0, 0),
      Offset(-0.606, -0.673),
    ],
    outTangents: [
      Offset(0, 0),
      Offset(0, 0),
      Offset(0.415, 0.461),
      Offset(0, 0),
      Offset(0, 0),
      Offset(0.607, -0.673),
      Offset(0, 0),
      Offset(0, 0),
      Offset(0, 0),
      Offset(0, 0),
      Offset(0, 0),
      Offset(-0.904, 0),
      Offset(0, 0),
    ],
  );

  static const _Shape _bar = _Shape(
    vertices: [Offset(35.24, -5.7), Offset(-35.24, -5.7), Offset(-35.24, 5.7), Offset(35.24, 5.7), Offset(35.24, -5.7)],
    inTangents: [Offset(0, 0), Offset(0, 0), Offset(0, 0), Offset(0, 0), Offset(0, 0)],
    outTangents: [Offset(0, 0), Offset(0, 0), Offset(0, 0), Offset(0, 0), Offset(0, 0)],
  );

  final Animation<double> progress;

  @override
  void paint(Canvas canvas, Size size) {
    final double frame = progress.value * _frames;

    canvas
      ..scale(size.width / _sourceSize, size.height / _sourceSize)
      ..clipRect(const Rect.fromLTWH(0, 0, _sourceSize, _sourceSize));

    // Bottom to top.
    _fill(canvas, _circle, _orange, const Offset(99.13, 112.02), 1.37);
    _fill(canvas, _outline, _grey, const Offset(100.98, 90.07), 1.37);
    // 0.55 lower than in the original so the top bezel matches the sides.
    _fill(canvas, _body, _black, const Offset(99.13, 102.47), 1.39);
    _fill(canvas, _speakerDot, _grey, const Offset(99.13, 14.88), 1.37);
    _fill(canvas, _speakerBar, _grey, const Offset(99.13, 14.88), 1.37);
    _fillPre(canvas, _bar, _topBarTrack.at(frame));
    _fillPre(canvas, _bar, _upperBarTrack.at(frame));
    _fillPre(canvas, _arrow, _arrowTrack.at(frame), _white);
  }

  void _fillPre(Canvas canvas, _Shape shape, double y, [Color color = _white]) {
    _fill(
      canvas,
      shape,
      color,
      Offset(
        _prePosition.dx + _preScale * (_preX - _preAnchor),
        _prePosition.dy + _preScale * (y - _preAnchor),
      ),
      _preScale * _preContentScale,
    );
  }

  void _fill(Canvas canvas, _Shape shape, Color color, Offset origin, double scale) {
    canvas.drawPath(
      shape.toPath(origin, scale),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _Painter oldDelegate) => oldDelegate.progress != progress;
}

/// Vertical position over time: eases down, holds, then eases back.
class _Track {
  const _Track({
    required this.from,
    required this.to,
    required this.arrivesAt,
  });

  final double from;
  final double to;

  /// Frame at which [to] is reached.
  final double arrivesAt;

  double at(double frame) {
    if (frame <= arrivesAt) {
      return from + (to - from) * _Painter._ease.transform(frame / arrivesAt);
    }

    if (frame <= _Painter._returnStart) {
      return to;
    }

    final double t = (frame - _Painter._returnStart) / (_Painter._frames - _Painter._returnStart);
    return to + (from - to) * _Painter._ease.transform(t);
  }
}

/// Closed cubic bezier outline, with tangents relative to their vertex.
class _Shape {
  const _Shape({
    required this.vertices,
    required this.inTangents,
    required this.outTangents,
  });

  final List<Offset> vertices;
  final List<Offset> inTangents;
  final List<Offset> outTangents;

  Path toPath(Offset origin, double scale) {
    Offset map(Offset point) => origin + point * scale;

    final Path path = Path()..moveTo(map(vertices[0]).dx, map(vertices[0]).dy);

    for (int i = 0; i < vertices.length; i++) {
      final int next = (i + 1) % vertices.length;
      final Offset c1 = map(vertices[i] + outTangents[i]);
      final Offset c2 = map(vertices[next] + inTangents[next]);
      final Offset end = map(vertices[next]);
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, end.dx, end.dy);
    }

    return path..close();
  }
}
