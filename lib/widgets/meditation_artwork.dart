import 'dart:math' as math;

import 'package:flutter/material.dart';

enum MeditationArt {
  stairs,
  sitting,
  moonSong,
  sleep,
  moon,
  sun,
  energy,
}

class MeditationArtwork extends StatelessWidget {
  const MeditationArtwork({
    required this.art,
    super.key,
  });

  final MeditationArt art;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _MeditationArtworkPainter(art),
      child: const SizedBox.expand(),
    );
  }
}

class _MeditationArtworkPainter extends CustomPainter {
  const _MeditationArtworkPainter(this.art);

  final MeditationArt art;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.save();
    canvas.scale(size.width, size.height);

    final colors = switch (art) {
      MeditationArt.stairs => (
          const Color(0xFFF4C744),
          const Color(0xFF3B5974),
          const Color(0xFFFCF1D0),
        ),
      MeditationArt.sitting => (
          const Color(0xFF078F91),
          const Color(0xFFB7DDCF),
          const Color(0xFFE7F4EA),
        ),
      MeditationArt.moonSong => (
          const Color(0xFFF6CA42),
          const Color(0xFFF08A4A),
          const Color(0xFF6CA8DA),
        ),
      MeditationArt.sleep => (
          const Color(0xFFF49A3C),
          const Color(0xFFFFD979),
          const Color(0xFFFFF3D0),
        ),
      MeditationArt.moon => (
          const Color(0xFFF3CB4F),
          const Color(0xFF384A64),
          const Color(0xFFE9F2FA),
        ),
      MeditationArt.sun => (
          const Color(0xFF347FDF),
          const Color(0xFFF8D249),
          const Color(0xFFEAF7FF),
        ),
      MeditationArt.energy => (
          const Color(0xFF099C9C),
          const Color(0xFFB3E1D2),
          const Color(0xFFFFD26C),
        ),
    };

    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 1, 1),
      Paint()..color = colors.$1,
    );

    if (art == MeditationArt.stairs) {
      _drawStairs(canvas, colors);
    } else if (art == MeditationArt.sitting) {
      _drawSitting(canvas, colors);
    } else if (art == MeditationArt.moonSong) {
      _drawSunFace(canvas, colors);
      _drawCloud(canvas, 0.18, 0.77, 0.2, colors.$3);
    } else if (art == MeditationArt.sleep) {
      _drawCloud(canvas, 0.12, 0.48, 0.24, colors.$3);
      _drawStar(canvas, 0.22, 0.2, 0.035, colors.$2);
      _drawStar(canvas, 0.74, 0.72, 0.03, colors.$2);
      _drawStar(canvas, 0.82, 0.22, 0.02, colors.$3);
    } else if (art == MeditationArt.moon) {
      _drawCloud(canvas, 0.16, 0.38, 0.25, colors.$3);
      canvas.drawCircle(
        const Offset(0.69, 0.5),
        0.22,
        Paint()..color = colors.$2,
      );
      canvas.drawCircle(
        const Offset(0.77, 0.42),
        0.19,
        Paint()..color = colors.$1,
      );
      _drawStar(canvas, 0.49, 0.24, 0.025, colors.$3);
    } else if (art == MeditationArt.sun) {
      _drawCloud(canvas, 0.08, 0.23, 0.15, colors.$3);
      _drawCloud(canvas, 0.76, 0.28, 0.13, colors.$3);
      _drawSunFace(canvas, colors);
    } else {
      _drawCloud(canvas, 0.12, 0.62, 0.21, colors.$3);
      _drawStar(canvas, 0.25, 0.2, 0.04, colors.$2);
      _drawStar(canvas, 0.73, 0.3, 0.025, colors.$2);
      _drawStar(canvas, 0.8, 0.74, 0.04, colors.$2);
    }

    canvas.restore();
  }

  void _drawStairs(Canvas canvas, (Color, Color, Color) colors) {
    final distantHill = Path()
      ..moveTo(0, 0.63)
      ..lineTo(0.27, 0.34)
      ..lineTo(0.52, 0.63)
      ..lineTo(0.72, 0.4)
      ..lineTo(1, 0.62)
      ..lineTo(1, 1)
      ..lineTo(0, 1)
      ..close();
    canvas.drawPath(distantHill, Paint()..color = colors.$2);
    final foreground = Path()
      ..moveTo(0, 0.76)
      ..lineTo(0.3, 0.62)
      ..lineTo(0.58, 0.79)
      ..lineTo(0.78, 0.63)
      ..lineTo(1, 0.77)
      ..lineTo(1, 1)
      ..lineTo(0, 1)
      ..close();
    canvas.drawPath(foreground, Paint()..color = const Color(0xFF86734B));
    for (var index = 0; index < 5; index++) {
      final y = 0.94 - index * 0.055;
      final inset = 0.31 + index * 0.045;
      final path = Path()
        ..moveTo(inset, y)
        ..lineTo(1 - inset, y)
        ..lineTo(0.58, y - 0.045)
        ..lineTo(0.42, y - 0.045)
        ..close();
      canvas.drawPath(path, Paint()..color = colors.$3);
    }
    _drawPerson(canvas, 0.5, 0.55, const Color(0xFF27313A));
    _drawCloud(canvas, 0.1, 0.24, 0.14, colors.$3);
    _drawCloud(canvas, 0.77, 0.19, 0.11, colors.$3);
  }

  void _drawSitting(Canvas canvas, (Color, Color, Color) colors) {
    final leaves = Paint()..color = colors.$2;
    for (var index = 0; index < 7; index++) {
      final x = 0.14 + index * 0.12;
      final height = index.isEven ? 0.34 : 0.23;
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(x, 0.87 - height / 2),
          width: 0.08,
          height: height,
        ),
        leaves,
      );
    }
    canvas.drawOval(
      const Rect.fromLTWH(0.2, 0.76, 0.6, 0.15),
      Paint()..color = const Color(0xFF075C60),
    );
    canvas.drawCircle(
      const Offset(0.5, 0.4),
      0.065,
      Paint()..color = const Color(0xFFE8BBA0),
    );
    canvas.drawLine(
      const Offset(0.5, 0.46),
      const Offset(0.5, 0.63),
      Paint()
        ..color = const Color(0xFF27313A)
        ..strokeWidth = 0.035
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(0.5, 0.51),
      const Offset(0.42, 0.57),
      Paint()
        ..color = const Color(0xFF27313A)
        ..strokeWidth = 0.025
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(0.5, 0.51),
      const Offset(0.58, 0.57),
      Paint()
        ..color = const Color(0xFF27313A)
        ..strokeWidth = 0.025
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(0.5, 0.63),
      const Offset(0.42, 0.68),
      Paint()
        ..color = const Color(0xFF27313A)
        ..strokeWidth = 0.025
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(0.5, 0.63),
      const Offset(0.59, 0.68),
      Paint()
        ..color = const Color(0xFF27313A)
        ..strokeWidth = 0.025
        ..strokeCap = StrokeCap.round,
    );
  }

  void _drawPerson(Canvas canvas, double x, double y, Color color) {
    canvas.drawCircle(
      Offset(x, y),
      0.028,
      Paint()..color = const Color(0xFFE9B99D),
    );
    canvas.drawLine(
      Offset(x, y + 0.03),
      Offset(x, y + 0.12),
      Paint()
        ..color = color
        ..strokeWidth = 0.032
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(x, y + 0.05),
      Offset(x - 0.04, y + 0.09),
      Paint()
        ..color = color
        ..strokeWidth = 0.022
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(x, y + 0.05),
      Offset(x + 0.04, y + 0.09),
      Paint()
        ..color = color
        ..strokeWidth = 0.022
        ..strokeCap = StrokeCap.round,
    );
  }

  void _drawSunFace(Canvas canvas, (Color, Color, Color) colors) {
    canvas.drawCircle(
      const Offset(0.52, 0.51),
      0.24,
      Paint()..color = colors.$2,
    );
    canvas.drawCircle(
      const Offset(0.52, 0.51),
      0.19,
      Paint()..color = colors.$3.withValues(alpha: 0.34),
    );
    final features = Paint()
      ..color = const Color(0xFFB15B41)
      ..strokeWidth = 0.012
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(const Offset(0.46, 0.49), 0.012, features);
    canvas.drawCircle(const Offset(0.58, 0.49), 0.012, features);
    canvas.drawArc(
      const Rect.fromLTWH(0.47, 0.5, 0.1, 0.08),
      0.15,
      2.8,
      false,
      features..style = PaintingStyle.stroke,
    );
  }

  void _drawCloud(
    Canvas canvas,
    double x,
    double y,
    double width,
    Color color,
  ) {
    final paint = Paint()..color = color;
    canvas.drawOval(
      Rect.fromLTWH(x, y + width * 0.26, width, width * 0.38),
      paint,
    );
    canvas.drawCircle(
        Offset(x + width * 0.28, y + width * 0.35), width * 0.23, paint);
    canvas.drawCircle(
        Offset(x + width * 0.53, y + width * 0.24), width * 0.3, paint);
    canvas.drawCircle(
        Offset(x + width * 0.76, y + width * 0.37), width * 0.22, paint);
  }

  void _drawStar(
    Canvas canvas,
    double x,
    double y,
    double radius,
    Color color,
  ) {
    final path = Path();
    for (var point = 0; point < 16; point++) {
      final angle = -math.pi / 2 + point * math.pi / 8;
      final distance = point.isEven ? radius : radius * 0.3;
      final offset = Offset(
        x + math.cos(angle) * distance,
        y + math.sin(angle) * distance,
      );
      if (point == 0) {
        path.moveTo(offset.dx, offset.dy);
      } else {
        path.lineTo(offset.dx, offset.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_MeditationArtworkPainter oldDelegate) {
    return oldDelegate.art != art;
  }
}
