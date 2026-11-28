import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Circular category badge matching Figma Frame 1:1263.
/// 40x40 circular container with soft blue tint holding an SVG icon.
class PatientQaIconBadge extends StatelessWidget {
  final String svgAsset;
  final double size;

  const PatientQaIconBadge({
    super.key,
    required this.svgAsset,
    this.size = 40.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Color(0x3B00A2FF),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: SvgPicture.asset(
        svgAsset,
        width: 24,
        height: 24,
      ),
    );
  }
}
