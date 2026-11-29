import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/core/utils/validators.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';
import 'package:memora/shared/widgets/custom_button.dart';
import '../widgets/patient_qa_header.dart';
import '../widgets/patient_qa_icon_badge.dart';
import '../widgets/patient_qa_progress_bar.dart';
import '../widgets/qa_age_input_field.dart';
import '../widgets/qa_choice_card.dart';
import '../widgets/qa_specify_input_field.dart';

/// Full-screen Patient Q&A flow:
/// - Step 1: Gender question (Figma Frame 91:2365)
/// - Step 2: Age / Date of birth question (Figma Frame 91:2623)
/// - Step 3: Smoking question (Figma Frame 91:2541)
/// - Step 4: Medications question (Figma Frame 91:2596)
/// - Step 5: Chronic diseases question (Figma Frame 91:2569)
/// - Step 6: Family genetic history question (Figma Frame 91:2792)
/// - Step 7: Marital status question (Figma Frame 91:2648)
/// - Step 8: Children question (Figma Frame 91:2672)
/// - Step 9: Add children prompt (Figma Frame 91:2697)
class PatientQaView extends StatefulWidget {
  final VoidCallback? onNextPressed;
  final VoidCallback? onSkipPressed;
  final VoidCallback? onAddChildrenNow;
  final VoidCallback? onMaybeLater;
  final String? initialGender;
  final String? initialAge;
  final String? initialSmokingStatus;
  final String? initialMedicationsStatus;
  final String? initialMedicationsText;
  final String? initialChronicDiseasesStatus;
  final String? initialChronicDiseasesText;
  final String? initialFamilyGeneticHistory;
  final String? initialMaritalStatus;
  final String? initialHasChildren;
  final int initialStep;

  const PatientQaView({
    super.key,
    this.onNextPressed,
    this.onSkipPressed,
    this.onAddChildrenNow,
    this.onMaybeLater,
    this.initialGender,
    this.initialAge,
    this.initialSmokingStatus,
    this.initialMedicationsStatus,
    this.initialMedicationsText,
    this.initialChronicDiseasesStatus,
    this.initialChronicDiseasesText,
    this.initialFamilyGeneticHistory,
    this.initialMaritalStatus,
    this.initialHasChildren,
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
  String? _selectedSmokingStatus;
  String? _takesMedications;
  late final TextEditingController _medicationsController;
  String? _hasChronicDiseases;
  late final TextEditingController _chronicDiseasesController;
  String? _familyGeneticHistory;
  String? _selectedMaritalStatus;
  String? _hasChildren;

  @override
  void initState() {
    super.initState();
    _currentStep = widget.initialStep;
    _selectedGender = widget.initialGender;
    _ageController = TextEditingController(text: widget.initialAge);
    _selectedSmokingStatus = widget.initialSmokingStatus;
    _takesMedications = widget.initialMedicationsStatus;
    _medicationsController =
        TextEditingController(text: widget.initialMedicationsText);
    _hasChronicDiseases = widget.initialChronicDiseasesStatus;
    _chronicDiseasesController =
        TextEditingController(text: widget.initialChronicDiseasesText);
    _familyGeneticHistory = widget.initialFamilyGeneticHistory;
    _selectedMaritalStatus = widget.initialMaritalStatus;
    _hasChildren = widget.initialHasChildren;
  }

  @override
  void dispose() {
    _ageController.dispose();
    _medicationsController.dispose();
    _chronicDiseasesController.dispose();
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

  void _selectSmokingStatus(String status) {
    setState(() {
      if (_selectedSmokingStatus == status) {
        _selectedSmokingStatus = null;
      } else {
        _selectedSmokingStatus = status;
      }
    });
  }

  void _selectMedications(String option) {
    setState(() {
      if (_takesMedications == option) {
        _takesMedications = null;
      } else {
        _takesMedications = option;
        if (option == AppStrings.smokeNo) {
          _medicationsController.clear();
        }
      }
    });
  }

  void _selectChronicDiseases(String option) {
    setState(() {
      if (_hasChronicDiseases == option) {
        _hasChronicDiseases = null;
      } else {
        _hasChronicDiseases = option;
        if (option == AppStrings.smokeNo) {
          _chronicDiseasesController.clear();
        }
      }
    });
  }

  void _selectFamilyGeneticHistory(String status) {
    setState(() {
      if (_familyGeneticHistory == status) {
        _familyGeneticHistory = null;
      } else {
        _familyGeneticHistory = status;
      }
    });
  }

  void _selectMaritalStatus(String status) {
    setState(() {
      if (_selectedMaritalStatus == status) {
        _selectedMaritalStatus = null;
      } else {
        _selectedMaritalStatus = status;
      }
    });
  }

  void _selectHasChildren(String option) {
    setState(() {
      if (_hasChildren == option) {
        _hasChildren = null;
      } else {
        _hasChildren = option;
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
        _currentStep = 3;
      });
    } else if (_currentStep == 3) {
      if (_selectedSmokingStatus == null) return;
      setState(() {
        _currentStep = 4;
      });
    } else if (_currentStep == 4) {
      if (_takesMedications == null) return;
      setState(() {
        _currentStep = 5;
      });
    } else if (_currentStep == 5) {
      if (_hasChronicDiseases == null) return;
      setState(() {
        _currentStep = 6;
      });
    } else if (_currentStep == 6) {
      if (_familyGeneticHistory == null) return;
      setState(() {
        _currentStep = 7;
      });
    } else if (_currentStep == 7) {
      if (_selectedMaritalStatus == null) return;
      if (_selectedMaritalStatus == AppStrings.smokeNo) {
        _finishQaFlow();
      } else {
        setState(() {
          _currentStep = 8;
        });
      }
    } else if (_currentStep == 8) {
      if (_hasChildren == null) return;

      if (_hasChildren == AppStrings.smokeYes) {
        setState(() {
          _currentStep = 9;
        });
      } else {
        _finishQaFlow();
      }
    }
  }

  void _finishQaFlow() {
    if (widget.onNextPressed != null) {
      widget.onNextPressed!();
    } else {
      context.push(AppRoutes.chooseInputMethod);
    }
  }

  void _handleAddChildrenNow() {
    if (widget.onAddChildrenNow != null) {
      widget.onAddChildrenNow!();
    } else {
      context.push(AppRoutes.childrenDetails);
    }
  }

  void _handleMaybeLater() {
    if (widget.onMaybeLater != null) {
      widget.onMaybeLater!();
    } else {
      _finishQaFlow();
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
      context.push(AppRoutes.chooseInputMethod);
    }
  }

  bool get _isNextButtonEnabled {
    if (_currentStep == 1) {
      return _selectedGender != null;
    } else if (_currentStep == 2) {
      return _ageController.text.trim().isNotEmpty && _ageError == null;
    } else if (_currentStep == 3) {
      return _selectedSmokingStatus != null;
    } else if (_currentStep == 4) {
      return _takesMedications != null;
    } else if (_currentStep == 5) {
      return _hasChronicDiseases != null;
    } else if (_currentStep == 6) {
      return _familyGeneticHistory != null;
    } else if (_currentStep == 7) {
      return _selectedMaritalStatus != null;
    } else if (_currentStep == 8) {
      return _hasChildren != null;
    }
    return false;
  }

  String get _stepBadgeAsset {
    switch (_currentStep) {
      case 1:
        return AppAssets.icGender;
      case 2:
        return AppAssets.icCalendar;
      case 3:
        return AppAssets.icSmoking;
      case 4:
        return AppAssets.icPill;
      case 5:
        return AppAssets.icActivity;
      case 6:
        return AppAssets.icDna;
      case 7:
        return AppAssets.icWedding;
      case 8:
      case 9:
      default:
        return AppAssets.icBaby;
    }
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

                          // 2. Section Header
                          const PatientQaHeader(),

                          const SizedBox(height: 22),

                          // 3. Step Progress Bar
                          PatientQaProgressBar(
                            currentStep: _currentStep,
                            totalSteps: 9,
                          ),

                          const SizedBox(height: 32),

                          // 4. Question Category Icon Badge (Steps 1-8)
                          if (_currentStep < 9) ...[
                            Align(
                              alignment: Alignment.centerLeft,
                              child: PatientQaIconBadge(
                                svgAsset: _stepBadgeAsset,
                              ),
                            ),
                            const SizedBox(height: 32),
                          ],

                          // 5. Question Title & Content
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
                          ] else if (_currentStep == 3) ...[
                            Text(
                              AppStrings.doYouSmoke,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppStrings.smokingGuidance,
                              style: GoogleFonts.alexandria(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            QaChoiceCard(
                              label: AppStrings.smokeYes,
                              isSelected:
                                  _selectedSmokingStatus == AppStrings.smokeYes,
                              onTap: () =>
                                  _selectSmokingStatus(AppStrings.smokeYes),
                            ),
                            const SizedBox(height: 16),
                            QaChoiceCard(
                              label: AppStrings.smokeNo,
                              isSelected:
                                  _selectedSmokingStatus == AppStrings.smokeNo,
                              onTap: () =>
                                  _selectSmokingStatus(AppStrings.smokeNo),
                            ),
                            const SizedBox(height: 16),
                            QaChoiceCard(
                              label: AppStrings.smokeFormer,
                              isSelected: _selectedSmokingStatus ==
                                  AppStrings.smokeFormer,
                              onTap: () =>
                                  _selectSmokingStatus(AppStrings.smokeFormer),
                            ),
                          ] else if (_currentStep == 4) ...[
                            Text(
                              AppStrings.areYouTakingMedications,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppStrings.medicationsGuidance,
                              style: GoogleFonts.alexandria(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Row(
                              children: [
                                Expanded(
                                  child: QaChoiceCard(
                                    label: AppStrings.smokeYes,
                                    isSelected: _takesMedications ==
                                        AppStrings.smokeYes,
                                    onTap: () =>
                                        _selectMedications(AppStrings.smokeYes),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: QaChoiceCard(
                                    label: AppStrings.smokeNo,
                                    isSelected:
                                        _takesMedications == AppStrings.smokeNo,
                                    onTap: () =>
                                        _selectMedications(AppStrings.smokeNo),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            QaSpecifyInputField(
                              controller: _medicationsController,
                              onChanged: (value) {
                                if (value.trim().isNotEmpty &&
                                    _takesMedications != AppStrings.smokeYes) {
                                  setState(() {
                                    _takesMedications = AppStrings.smokeYes;
                                  });
                                } else {
                                  setState(() {});
                                }
                              },
                            ),
                          ] else if (_currentStep == 5) ...[
                            Text(
                              AppStrings.doYouHaveChronicDiseases,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppStrings.chronicDiseasesGuidance,
                              style: GoogleFonts.alexandria(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Row(
                              children: [
                                Expanded(
                                  child: QaChoiceCard(
                                    label: AppStrings.smokeYes,
                                    isSelected: _hasChronicDiseases ==
                                        AppStrings.smokeYes,
                                    onTap: () => _selectChronicDiseases(
                                        AppStrings.smokeYes),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: QaChoiceCard(
                                    label: AppStrings.smokeNo,
                                    isSelected: _hasChronicDiseases ==
                                        AppStrings.smokeNo,
                                    onTap: () => _selectChronicDiseases(
                                        AppStrings.smokeNo),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            QaSpecifyInputField(
                              controller: _chronicDiseasesController,
                              onChanged: (value) {
                                if (value.trim().isNotEmpty &&
                                    _hasChronicDiseases !=
                                        AppStrings.smokeYes) {
                                  setState(() {
                                    _hasChronicDiseases = AppStrings.smokeYes;
                                  });
                                } else {
                                  setState(() {});
                                }
                              },
                            ),
                          ] else if (_currentStep == 6) ...[
                            Text(
                              AppStrings.familyGeneticHistory,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppStrings.familyGeneticHistoryGuidance,
                              style: GoogleFonts.alexandria(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            QaChoiceCard(
                              label: AppStrings.smokeYes,
                              isSelected: _familyGeneticHistory ==
                                  AppStrings.smokeYes,
                              onTap: () => _selectFamilyGeneticHistory(
                                  AppStrings.smokeYes),
                            ),
                            const SizedBox(height: 16),
                            QaChoiceCard(
                              label: AppStrings.smokeNo,
                              isSelected:
                                  _familyGeneticHistory == AppStrings.smokeNo,
                              onTap: () => _selectFamilyGeneticHistory(
                                  AppStrings.smokeNo),
                            ),
                            const SizedBox(height: 16),
                            QaChoiceCard(
                              label: AppStrings.notSure,
                              isSelected:
                                  _familyGeneticHistory == AppStrings.notSure,
                              onTap: () => _selectFamilyGeneticHistory(
                                  AppStrings.notSure),
                            ),
                          ] else if (_currentStep == 7) ...[
                            Text(
                              AppStrings.areYouMarried,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            QaChoiceCard(
                              label: AppStrings.smokeYes,
                              isSelected: _selectedMaritalStatus ==
                                  AppStrings.smokeYes,
                              onTap: () =>
                                  _selectMaritalStatus(AppStrings.smokeYes),
                            ),
                            const SizedBox(height: 16),
                            QaChoiceCard(
                              label: AppStrings.smokeNo,
                              isSelected:
                                  _selectedMaritalStatus == AppStrings.smokeNo,
                              onTap: () =>
                                  _selectMaritalStatus(AppStrings.smokeNo),
                            ),
                          ] else if (_currentStep == 8) ...[
                            Text(
                              AppStrings.doYouHaveChildren,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            QaChoiceCard(
                              label: AppStrings.smokeYes,
                              isSelected: _hasChildren == AppStrings.smokeYes,
                              onTap: () => _selectHasChildren(AppStrings.smokeYes),
                            ),
                            const SizedBox(height: 16),
                            QaChoiceCard(
                              label: AppStrings.smokeNo,
                              isSelected: _hasChildren == AppStrings.smokeNo,
                              onTap: () => _selectHasChildren(AppStrings.smokeNo),
                            ),
                          ] else if (_currentStep == 9) ...[
                            Text(
                              AppStrings.wouldYouLikeToAddChildren,
                              style: GoogleFonts.alexandria(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textOnboardingDark,
                              ),
                            ),
                            const SizedBox(height: 32),
                            CustomButton(
                              text: AppStrings.addNow,
                              onPressed: _handleAddChildrenNow,
                              height: 56.0,
                              borderRadius: 40.0,
                              backgroundColor: AppColors.primaryBlue,
                              textColor: AppColors.white,
                            ),
                            const SizedBox(height: 16),
                            Center(
                              child: InkWell(
                                onTap: _handleMaybeLater,
                                borderRadius: BorderRadius.circular(8),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                    vertical: 6.0,
                                  ),
                                  child: Text(
                                    AppStrings.maybeLater,
                                    style: GoogleFonts.alexandria(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                      color: AppColors.textOnboardingDark,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],

                          const Spacer(),

                          const SizedBox(height: 24),

                          // 6. Skip Questions Link (Steps 1-8)
                          if (_currentStep < 9) ...[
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
                            // 7. Next Button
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
