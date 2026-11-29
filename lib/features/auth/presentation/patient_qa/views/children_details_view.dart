import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';
import 'package:memora/shared/widgets/custom_button.dart';
import '../widgets/qa_choice_card.dart';

/// Form data for a single child entry.
class ChildFormData {
  final TextEditingController nameController;
  final TextEditingController dobController;
  final TextEditingController illnessController;
  String? gender;
  String? stillReceivingVaccines;
  String? severeIllness;

  ChildFormData({
    String name = '',
    String dob = '',
    this.gender,
    this.stillReceivingVaccines,
    this.severeIllness,
    String illness = '',
  })  : nameController = TextEditingController(text: name),
        dobController = TextEditingController(text: dob),
        illnessController = TextEditingController(text: illness);

  void dispose() {
    nameController.dispose();
    dobController.dispose();
    illnessController.dispose();
  }

  void reset() {
    nameController.clear();
    dobController.clear();
    illnessController.clear();
    gender = null;
    stillReceivingVaccines = null;
    severeIllness = null;
  }
}

/// Children details form screen matching Figma Frames 91:2714 & 91:2751.
class ChildrenDetailsView extends StatefulWidget {
  final VoidCallback? onBackPressed;
  final ValueChanged<List<ChildFormData>>? onSave;

  const ChildrenDetailsView({
    super.key,
    this.onBackPressed,
    this.onSave,
  });

  @override
  State<ChildrenDetailsView> createState() => _ChildrenDetailsViewState();
}

class _ChildrenDetailsViewState extends State<ChildrenDetailsView> {
  final List<ChildFormData> _children = [];

  @override
  void initState() {
    super.initState();
    _children.add(ChildFormData());
  }

  @override
  void dispose() {
    for (final child in _children) {
      child.dispose();
    }
    super.dispose();
  }

  /// Calculates child's age in years and months from a DD/MM/YYYY string.
  static String? calculateAgeFromDob(String dobText, [DateTime? referenceNow]) {
    final clean = dobText.trim();
    if (clean.isEmpty) return null;

    final parts = clean.split(RegExp(r'[/.-]')).map((p) => p.trim()).toList();
    if (parts.length != 3) return null;

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    int? year = int.tryParse(parts[2]);

    if (day == null || month == null || year == null) return null;
    if (year < 100) {
      year += 2000;
    }

    final now = referenceNow ?? DateTime.now();
    if (year < 1900 || year > now.year) return null;
    if (month < 1 || month > 12) return null;
    if (day < 1 || day > 31) return null;

    DateTime dob;
    try {
      dob = DateTime(year, month, day);
      if (dob.year != year || dob.month != month || dob.day != day) {
        return null;
      }
    } catch (_) {
      return null;
    }

    if (dob.isAfter(now)) return null;

    int years = now.year - dob.year;
    int months = now.month - dob.month;
    int days = now.day - dob.day;

    if (days < 0) {
      months -= 1;
    }
    if (months < 0) {
      years -= 1;
      months += 12;
    }

    if (years < 0) return null;

    if (years == 0 && months == 0) {
      return '0 mos';
    } else if (years == 0) {
      return '$months ${months == 1 ? "mo" : "mos"}';
    } else if (months == 0) {
      return '$years ${years == 1 ? "yr" : "yrs"}';
    } else {
      return '$years ${years == 1 ? "yr" : "yrs"}, $months ${months == 1 ? "mo" : "mos"}';
    }
  }

  /// Checks if any required field in a child form is left blank or incomplete.
  bool _isChildIncomplete(ChildFormData child) {
    if (child.nameController.text.trim().isEmpty) return true;
    if (child.dobController.text.trim().isEmpty) return true;
    if (child.gender == null) return true;
    if (child.stillReceivingVaccines == null) return true;
    if (child.severeIllness == null) return true;
    if (child.severeIllness == AppStrings.smokeYes &&
        child.illnessController.text.trim().isEmpty) {
      return true;
    }
    return false;
  }

  void _showEmptyFieldsAlert() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          AppStrings.emptyFieldsAlertTitle,
          style: GoogleFonts.alexandria(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textOnboardingDark,
          ),
        ),
        content: Text(
          AppStrings.emptyFieldsAlertMessage,
          style: GoogleFonts.alexandria(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'OK',
              style: GoogleFonts.alexandria(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addChild() {
    // If any existing child is incomplete, alert the user
    if (_children.any(_isChildIncomplete)) {
      _showEmptyFieldsAlert();
      return;
    }

    setState(() {
      _children.add(ChildFormData());
    });
  }

  void _removeChild(int index) {
    if (_children.length <= 1) {
      setState(() {
        _children.first.reset();
      });
      return;
    }
    setState(() {
      final removed = _children.removeAt(index);
      removed.dispose();
    });
  }

  Future<void> _pickDate(ChildFormData child) async {
    final now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 5, now.month, now.day),
      firstDate: DateTime(now.year - 25, 1, 1),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryBlue,
              onPrimary: AppColors.white,
              onSurface: AppColors.textOnboardingDark,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        final day = picked.day.toString().padLeft(2, '0');
        final month = picked.month.toString().padLeft(2, '0');
        final year = picked.year.toString();
        child.dobController.text = '$day/$month/$year';
      });
    }
  }

  void _handleBack() {
    if (widget.onBackPressed != null) {
      widget.onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.patientQa);
    }
  }

  void _handleSave() {
    // If any child is incomplete, alert the user
    if (_children.any(_isChildIncomplete)) {
      _showEmptyFieldsAlert();
      return;
    }

    if (widget.onSave != null) {
      widget.onSave!(_children);
    } else {
      context.go(AppRoutes.chooseInputMethod);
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
                          // 1. Back Navigation Button (Frame 8)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: InkWell(
                              onTap: _handleBack,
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

                          // 2. Header (Frame 137)
                          Text(
                            AppStrings.yourChildrenDetailsTitle,
                            style: GoogleFonts.alexandria(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textOnboardingDark,
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            AppStrings.yourChildrenDetailsSubtitle,
                            style: GoogleFonts.alexandria(
                              fontSize: 12,
                              fontWeight: FontWeight.w300,
                              color: AppColors.textOnboardingDark,
                              height: 1.33,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // 3. Child Form(s)
                          for (int i = 0; i < _children.length; i++) ...[
                            if (i > 0) ...[
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Child ${i + 1}',
                                    style: GoogleFonts.alexandria(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryBlue,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.close,
                                        color: AppColors.errorRed, size: 20),
                                    onPressed: () => _removeChild(i),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                            ],
                            _buildChildSection(_children[i]),
                          ],

                          const SizedBox(height: 16),

                          // 4. Add Another Child Button
                          Align(
                            alignment: Alignment.centerLeft,
                            child: InkWell(
                              onTap: _addChild,
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                  horizontal: 4.0,
                                ),
                                child: Text(
                                  AppStrings.addAnotherChild,
                                  style: GoogleFonts.alexandria(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.primaryBlue,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const Spacer(),
                          const SizedBox(height: 24),

                          // 5. Save Button
                          CustomButton(
                            text: AppStrings.save,
                            height: 56,
                            borderRadius: 40,
                            onPressed: _handleSave,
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

  Widget _buildChildSection(ChildFormData child) {
    final String? calculatedAge = calculateAgeFromDob(child.dobController.text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Full Name Field
        _buildTextFieldSection(
          label: AppStrings.childFullNameLabel,
          hintText: AppStrings.childFullNameLabel,
          controller: child.nameController,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),

        // Date of Birth Field
        _buildDateOfBirthSection(
          child: child,
          calculatedAge: calculatedAge,
        ),
        const SizedBox(height: 16),

        // Gender Row
        _buildLabel(AppStrings.childGenderLabel),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: QaChoiceCard(
                label: AppStrings.femaleGender,
                isSelected: child.gender == AppStrings.femaleGender,
                onTap: () {
                  setState(() {
                    child.gender = child.gender == AppStrings.femaleGender
                        ? null
                        : AppStrings.femaleGender;
                  });
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: QaChoiceCard(
                label: AppStrings.maleGender,
                isSelected: child.gender == AppStrings.maleGender,
                onTap: () {
                  setState(() {
                    child.gender = child.gender == AppStrings.maleGender
                        ? null
                        : AppStrings.maleGender;
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Still Receiving Vaccines? Row
        _buildLabel(AppStrings.stillReceivingVaccines),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: QaChoiceCard(
                label: AppStrings.smokeYes,
                isSelected: child.stillReceivingVaccines == AppStrings.smokeYes,
                onTap: () {
                  setState(() {
                    child.stillReceivingVaccines =
                        child.stillReceivingVaccines == AppStrings.smokeYes
                            ? null
                            : AppStrings.smokeYes;
                  });
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: QaChoiceCard(
                label: AppStrings.smokeNo,
                isSelected: child.stillReceivingVaccines == AppStrings.smokeNo,
                onTap: () {
                  setState(() {
                    child.stillReceivingVaccines =
                        child.stillReceivingVaccines == AppStrings.smokeNo
                            ? null
                            : AppStrings.smokeNo;
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Severe Or Long-Term Illness? Row
        _buildLabel(AppStrings.severeOrLongTermIllness),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: QaChoiceCard(
                label: AppStrings.smokeYes,
                isSelected: child.severeIllness == AppStrings.smokeYes,
                onTap: () {
                  setState(() {
                    child.severeIllness =
                        child.severeIllness == AppStrings.smokeYes
                            ? null
                            : AppStrings.smokeYes;
                    if (child.severeIllness != AppStrings.smokeYes) {
                      child.illnessController.clear();
                    }
                  });
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: QaChoiceCard(
                label: AppStrings.smokeNo,
                isSelected: child.severeIllness == AppStrings.smokeNo,
                onTap: () {
                  setState(() {
                    child.severeIllness =
                        child.severeIllness == AppStrings.smokeNo
                            ? null
                            : AppStrings.smokeNo;
                    child.illnessController.clear();
                  });
                },
              ),
            ),
          ],
        ),

        // Illness Name Field (visible only when severeIllness == Yes, matching Frame 91:2751)
        if (child.severeIllness == AppStrings.smokeYes) ...[
          const SizedBox(height: 16),
          _buildTextFieldSection(
            label: AppStrings.illnessNameLabel,
            hintText: AppStrings.illnessNameLabel,
            controller: child.illnessController,
            onChanged: (_) => setState(() {}),
          ),
        ],
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.alexandria(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.textOnboardingDark,
        height: 1.5,
      ),
    );
  }

  Widget _buildDateOfBirthSection({
    required ChildFormData child,
    required String? calculatedAge,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildLabel(AppStrings.childDateOfBirthLabel),
        const SizedBox(height: 6),
        SizedBox(
          height: 60.0,
          child: TextField(
            controller: child.dobController,
            keyboardType: TextInputType.datetime,
            textInputAction: TextInputAction.next,
            onChanged: (_) => setState(() {}),
            style: GoogleFonts.alexandria(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.textOnboardingDark,
            ),
            decoration: InputDecoration(
              hintText: AppStrings.datePlaceholder,
              hintStyle: GoogleFonts.alexandria(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                color: AppColors.inputHint,
              ),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 18.0,
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (calculatedAge != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.infoBackground,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppColors.primaryBlue.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          calculatedAge,
                          style: GoogleFonts.alexandria(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                    ],
                    IconButton(
                      icon: const Icon(
                        Icons.calendar_today_outlined,
                        size: 20,
                        color: AppColors.primaryBlue,
                      ),
                      onPressed: () => _pickDate(child),
                    ),
                  ],
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: const BorderSide(
                  color: AppColors.inputBorder,
                  width: 2.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: const BorderSide(
                  color: AppColors.primaryBlue,
                  width: 2.0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextFieldSection({
    required String label,
    required String hintText,
    required TextEditingController controller,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildLabel(label),
        const SizedBox(height: 6),
        SizedBox(
          height: 60.0,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.next,
            onChanged: onChanged,
            style: GoogleFonts.alexandria(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.textOnboardingDark,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: GoogleFonts.alexandria(
                fontSize: 16,
                fontWeight: FontWeight.w300,
                color: AppColors.inputHint,
              ),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 18.0,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: const BorderSide(
                  color: AppColors.inputBorder,
                  width: 2.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: const BorderSide(
                  color: AppColors.primaryBlue,
                  width: 2.0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
