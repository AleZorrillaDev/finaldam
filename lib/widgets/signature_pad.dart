
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SignaturePad extends StatefulWidget {
  const SignaturePad({super.key});
  @override
  SignaturePadState createState() => SignaturePadState();
}

/// Estado PUBLICO para poder usar GlobalKey desde otros archivos.
class SignaturePadState extends State<SignaturePad> {
  final List<Offset?> _points = [];

  void clear() => setState(_points.clear);
  bool get hasInk => _points.any((p) => p != null);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadii.cardRadius,
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(color: Theme.of(context).colorScheme.secondary.withOpacity(0.35)),
        ),
        child: GestureDetector(
          onPanStart: (d) => _addPoint(d.localPosition),
          onPanUpdate: (d) => _addPoint(d.localPosition),
          onPanEnd: (_) => _endLine(),
          child: CustomPaint(
            painter: _Painter(points: _points, color: Theme.of(context).colorScheme.secondary),
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
  }

  void _addPoint(Offset p) => setState(() => _points.add(p));
  void _endLine() => setState(() => _points.add(null));
}

class _Painter extends CustomPainter {
  final List<Offset?> points;
  final Color color;

  const _Painter({required this.points, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < points.length - 1; i++) {
      final p1 = points[i];
      final p2 = points[i + 1];
      if (p1 != null && p2 != null) canvas.drawLine(p1, p2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _Painter oldDelegate) => true;
}
