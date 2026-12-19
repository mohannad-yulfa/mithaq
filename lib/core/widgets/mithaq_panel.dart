import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Core flat #111114 hairline-bordered container used across all Mithaq Web screens.
class MithaqPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? borderColor;
  final double radius;

  const MithaqPanel({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.borderColor,
    this.radius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? AppColors.panel(context),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? AppColors.border(context)),
      ),
      child: child,
    );
  }
}
