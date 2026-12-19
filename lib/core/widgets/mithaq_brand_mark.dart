import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';

/// Exact geometric "M" square badge matching the 24x24 #7C3AED brand icon
/// in the top-left of every Mithaq Web screen.
class MithaqBrandMark extends StatelessWidget {
  final double size;
  final Color color;

  const MithaqBrandMark({
    super.key,
    this.size = 28,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * 0.24),
      ),
      child: CustomPaint(
        painter: _GeometricMPainter(),
      ),
    );
  }
}

class _GeometricMPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = size.width * 0.115
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter;

    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.24, h * 0.74)
      ..lineTo(w * 0.24, h * 0.28)
      ..lineTo(w * 0.50, h * 0.56)
      ..lineTo(w * 0.76, h * 0.28)
      ..lineTo(w * 0.76, h * 0.74);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MithaqWordmark extends StatelessWidget {
  final double markSize;
  const MithaqWordmark({super.key, this.markSize = 26});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        MithaqBrandMark(size: markSize),
        const SizedBox(width: 9),
        Text(
          'app_name'.tr,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
              ),
        ),
      ],
    );
  }
}
