import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/core/utils/validators.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';
import 'package:memora/shared/widgets/custom_button.dart';
import '../widgets/patient_qa_header.dart';
import '../widgets/patient_qa_icon_badge.dart';
import '../widgets/patient_qa_progress_bar.dart';
import '../widgets/qa_age_input_field.dart';
import '../widgets/qa_choice_card.dart';

/// Full-screen Patient Q&A flow:
/// - Step 1: Gender question (Figma Frame 1:1253)
/// - Step 2: Age in years & Invalid age validation (Figma Frames 1:1512 & 1:1710)
class PatientQaView extends StatefulWidget {
  final VoidCallback? onNextPressed;
  final VoidCallback? onSkipPressed;
  final String? initialGender;
  final String? initialAge;
  final int initialStep;

  const PatientQaView({
    super.key,
    this.onNextPressed,
    this.onSkipPressed,
    this.initialGender,
    this.initialAge,
    this.initialStep = 1,
  });

  @override
  State<PatientQaView> createState() => _PatientQaViewState();
}

class _PatientQaViewState extends State<PatientQaView> {
  late int _currentStep;
  String? _selectedGender;
  late final TextEditingController _ageController;
  String? _ageError;

  @override
  void initState() {
    super.initState();
    _currentStep = widget.initialStep;
    _selectedGender = widget.initialGender;
    _ageController = TextEditingController(text: widget.initialAge);
  }

  @override
  void dispose() {
    _ageController.dispose();
    super.dispose();
  }

  void _selectGender(String gender) {
    setState(() {
      if (_selectedGender == gender) {
        _selectedGender = null;
      } else {
        _selectedGender = gender;
      }
    });
  }

  void _onNext() {
    if (_currentStep == 1) {
      if (_selectedGender == null) return;
      setState(() {
        _currentStep = 2;
      });
    } else if (_currentStep == 2) {
      final error = AppValidators.validateAge(_ageController.text);
      if (error != null) {
        setState(() {
          _ageError = error;
        });
        return;
      }

      setState(() {
        _ageError = null;
      });

      if (widget.onNextPressed != null) {
        widget.onNextPressed!();
      } else {
        // Subsequent Q&A steps
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Completed Q&A: Gender: $_selectedGender, Age: ${_ageController.text}',
            ),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  void _onBack() {
    if (_currentStep > 1) {
      setState(() {
        _currentStep--;
        _ageError = null;
      });
    } else {
      if (context.canPop()) {
        context.pop();
      }
    }
  }

  void _onSkip() {
    if (widget.onSkipPressed != null) {
      widget.onSkipPressed!();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Skipped patient questions.'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  bool get _isNextButtonEnabled {
    if (_currentStep == 1) {
      return _selectedGender != null;
    } else if (_currentStep == 2) {
      return _ageController.text.trim().isNotEmpty && _ageError == null;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: AdaptiveMaxWidthContainer(
          maxWidth: 480,
          alignment: Alignment.topCenter,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // 1. Back Navigation Button
                          Align(
                            alignment: Alignment.centerLeft,
                            child: InkWell(
                              onTap: _onBack,
                              borderRadius: BorderRadius.circular(22),
                              child: Container(
                                width: 44,
                                height: 44,
                                alignment: Alignment.centerLeft,
                                child: SvgPicture.asset(
                                  AppAssets.icBack,
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          // 2. Section Header (Figma Frame 1:1257 & 1:1516)
                          const PatientQaHeader(),

                          const SizedBox(height: 22),

                          // 3. Step Progress Bar (Step 1 or 2 of 8)
                          PatientQaProgressBar(
                            currentStep: _currentStep,
                            totalSteps: 8,
                          ),

                          const SizedBox(height: 32),

                          // 4. Question Category Icon Badge
                          Align(
                            alignment: Alignment.centerLeft,
                            child: PatientQaIconBadge(
                              svgAsset: _currentStep == 1
                                  ? AppAssets.icGender
                                  : AppAssets.icCalendar,
                            ),
                          ),

                          const SizedBox(height: 32),

                          // 5. Question Title & Guidance
                          if (_currentStep == 1) ...[
                            Text(
                              AppStrings.whatIsYourGender,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            QaChoiceCard(
                              label: AppStrings.femaleGender,
                              isSelected:
                                  _selectedGender == AppStrings.femaleGender,
                              onTap: () =>
                                  _selectGender(AppStrings.femaleGender),
                            ),
                            const SizedBox(height: 16),
                            QaChoiceCard(
                              label: AppStrings.maleGender,
                              isSelected:
                                  _selectedGender == AppStrings.maleGender,
                              onTap: () =>
                                  _selectGender(AppStrings.maleGender),
                            ),
                          ] else if (_currentStep == 2) ...[
                            Text(
                              AppStrings.whatIsYourAge,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppStrings.ageGuidance,
                              style: GoogleFonts.alexandria(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            QaAgeInputField(
                              controller: _ageController,
                              errorText: _ageError,
                              onChanged: (_) {
                                if (_ageError != null) {
                                  setState(() {
                                    _ageError = null;
                                  });
                                } else {
                                  setState(() {});
                                }
                              },
                            ),
                          ],

                          const Spacer(),

                          const SizedBox(height: 24),

                          // 6. Skip Questions Link (Figma Frame 1:1276 & 1:1536)
                          Center(
                            child: InkWell(
                              onTap: _onSkip,
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                  vertical: 6.0,
                                ),
                                child: Text(
                                  AppStrings.skipQuestions,
                                  style: GoogleFonts.alexandria(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w300,
                                    color: AppColors.textOnboardingDark,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // 7. Next Button (Figma Frame 1:1256 & 1:1515)
                          CustomButton(
                            text: AppStrings.next,
                            onPressed: _isNextButtonEnabled ? _onNext : () {},
                            height: 56.0,
                            borderRadius: 40.0,
                            backgroundColor: _isNextButtonEnabled
                                ? AppColors.primaryBlue
                                : AppColors.disabledButton,
                            textColor: _isNextButtonEnabled
                                ? AppColors.white
                                : AppColors.submittingText,
                          ),

                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
