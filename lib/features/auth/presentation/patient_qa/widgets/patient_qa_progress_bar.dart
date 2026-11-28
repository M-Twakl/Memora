import 'package:flutter/material.dart';
import 'package:memora/core/theme/app_colors.dart';

/// Progress bar indicator for Patient Q&A steps matching Figma Frame 1:1260.
/// 6dp height, 13dp radius, filled with primary blue over grey track.
class PatientQaProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const PatientQaProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 8,
  }) : assert(currentStep >= 1 && currentStep <= totalSteps);

  @override
  Widget build(BuildContext context) {
    final double progressFraction = (currentStep / totalSteps).clamp(0.0, 1.0);

    return Container(
      height: 6.0,
      decoration: BoxDecoration(
        color: AppColors.disabledButton,
        borderRadius: BorderRadius.circular(13.0),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Align(
            alignment: Alignment.centerLeft,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              width: constraints.maxWidth * progressFraction,
              height: 6.0,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.circular(13.0),
              ),
            ),
          );
        },
      ),
    );
  }
}
