import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memora/core/constants/app_assets.dart';
import 'package:memora/core/constants/app_strings.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/core/theme/app_colors.dart';
import 'package:memora/core/utils/validators.dart';
import 'package:memora/features/records/domain/models/clinic_item.dart';
import 'package:memora/shared/widgets/adaptive_layout.dart';

/// Flow covering AI Data Extraction / Clinic Record Request across all 4 steps:
/// - Step 1: "Which clinic should we ask?" (Figma Frame 91:2402 & 91:2997 search/empty)
/// - Step 2: "What should they send?" (Figma Frame 91:2436 categories & date range)
/// - Step 3: "Confirm your details" (Figma Frame 91:2480 & 91:2965 validation & consent)
/// - Step 4: "Request sent" & tracker (Figma Frame 91:2512) or "Send failure" (Figma Frame 91:3027)
class AiDataExtractionView extends StatefulWidget {
  final VoidCallback? onBackPressed;
  final VoidCallback? onDone;
  final Future<bool> Function()? sendRequestHandler;
  final List<ClinicItem>? initialClinics;
  final int initialStep;

  const AiDataExtractionView({
    super.key,
    this.onBackPressed,
    this.onDone,
    this.sendRequestHandler,
    this.initialClinics,
    this.initialStep = 1,
  });

  @override
  State<AiDataExtractionView> createState() => _AiDataExtractionViewState();
}

class _AiDataExtractionViewState extends State<AiDataExtractionView> {
  late int _currentStep; // 1, 2, 3, 4 (Success), 5 (Failure)
  late List<ClinicItem> _allClinics;
  final Set<ClinicItem> _selectedClinics = {};
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Step 2 selections
  final Set<RecordCategory> _selectedCategories = {RecordCategory.everything};
  RecordDateRange _selectedDateRange = RecordDateRange.lastYear;

  // Step 3 fields
  final TextEditingController _fullNameController =
      TextEditingController(text: 'Noah Hassan');
  final TextEditingController _dobController =
      TextEditingController(text: '15 / 04 / 1998');
  final TextEditingController _phoneController =
      TextEditingController(text: '01012345678');
  bool _consentGiven = true;
  String? _fullNameError;
  String? _dobError;
  String? _phoneError;
  String? _consentError;

  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _currentStep = widget.initialStep;
    _allClinics = widget.initialClinics ??
        const [
          ClinicItem(
            id: '1',
            name: 'Al Shifa Medical Center',
            lastVisit: 'Last visit: Mar 2025',
          ),
          ClinicItem(
            id: '2',
            name: 'Nile Family Clinic',
            lastVisit: 'Last visit: Nov 2024',
          ),
        ];

    if (_allClinics.isNotEmpty) {
      _selectedClinics.addAll(_allClinics);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _fullNameController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (_currentStep == 5) {
      // From failure back to details (Frame 91:3031)
      setState(() => _currentStep = 3);
      return;
    }
    if (_currentStep > 1 && _currentStep < 4) {
      setState(() => _currentStep--);
      return;
    }
    if (widget.onBackPressed != null) {
      widget.onBackPressed!();
    } else if (context.canPop()) {
      context.pop();
    }
  }

  void _handleNext() async {
    if (_currentStep == 1) {
      if (_selectedClinics.isEmpty) return;
      setState(() => _currentStep = 2);
    } else if (_currentStep == 2) {
      if (_selectedCategories.isEmpty) return;
      setState(() => _currentStep = 3);
    } else if (_currentStep == 3) {
      // Validate details and consent (Frame 91:2965)
      bool valid = true;
      setState(() {
        _fullNameError = null;
        _dobError = null;
        _phoneError = null;
        _consentError = null;

        // 1. Full Name validation (Same as Registration screen)
        final nameErr = AppValidators.validateFullName(_fullNameController.text);
        if (nameErr != null) {
          _fullNameError = nameErr;
          valid = false;
        }

        // 2. Date of Birth validation (Same as Child Details screen)
        final dob = _dobController.text.trim();
        if (dob.isEmpty || _calculateAgeFromDob(dob) == null) {
          _dobError = AppStrings.enterValidDateOfBirth;
          valid = false;
        }

        // 3. Phone Number validation (Same as Registration screen)
        final phoneErr = AppValidators.validatePhone(_phoneController.text);
        if (phoneErr != null) {
          _phoneError = phoneErr;
          valid = false;
        }

        // 4. Consent validation (Red border around consent field)
        if (!_consentGiven) {
          _consentError = AppStrings.giveConsentError;
          valid = false;
        }
      });

      if (!valid) return;

      setState(() => _isSending = true);
      bool success = true;
      if (widget.sendRequestHandler != null) {
        success = await widget.sendRequestHandler!();
      }
      if (!mounted) return;
      setState(() {
        _isSending = false;
        _currentStep = success ? 4 : 5;
      });
    } else if (_currentStep == 4) {
      if (widget.onDone != null) {
        widget.onDone!();
      } else {
        context.push(AppRoutes.verifyIdentityStep);
      }
    } else if (_currentStep == 5) {
      // Retry sending from failure screen (Frame 91:3030)
      setState(() => _isSending = true);
      bool success = true;
      if (widget.sendRequestHandler != null) {
        success = await widget.sendRequestHandler!();
      }
      if (!mounted) return;
      setState(() {
        _isSending = false;
        _currentStep = success ? 4 : 5;
      });
    }
  }

  /// Calculates age in years from a DD/MM/YYYY string, matching Child Details.
  static String? _calculateAgeFromDob(String dobText, [DateTime? referenceNow]) {
    final clean = dobText.trim();
    if (clean.isEmpty) return null;

    final parts = clean.split(RegExp(r'[/.-]')).map((p) => p.trim()).toList();
    if (parts.length != 3) return null;

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    int? year = int.tryParse(parts[2]);

    if (day == null || month == null || year == null) return null;
    if (year < 100) {
      year += 1900;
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
    return '$years ${years == 1 ? "yr" : "yrs"}';
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1998, 4, 15),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked != null) {
      final day = picked.day.toString().padLeft(2, '0');
      final month = picked.month.toString().padLeft(2, '0');
      final year = picked.year.toString();
      setState(() {
        _dobController.text = '$day / $month / $year';
        _dobError = null;
      });
    }
  }

  List<ClinicItem> get _filteredClinics {
    if (_searchQuery.trim().isEmpty) return _allClinics;
    return _allClinics
        .where((c) =>
            c.name.toLowerCase().contains(_searchQuery.trim().toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: AdaptiveMaxWidthContainer(
          child: Column(
            children: [
              _buildTopBar(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _buildCurrentStepContent(),
                  ),
                ),
              ),
              _buildBottomButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 8, bottom: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: InkWell(
          onTap: _handleBack,
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppAssets.icBack,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.textOnboardingDark,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(double fraction) {
    return Container(
      width: double.infinity,
      height: 6,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.progressBarBg,
        borderRadius: BorderRadius.circular(13),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: fraction.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(13),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStepContent() {
    switch (_currentStep) {
      case 1:
        return _buildStep1WhichClinic();
      case 2:
        return _buildStep2WhatToSend();
      case 3:
        return _buildStep3ConfirmDetails();
      case 4:
        return _buildStep4RequestSent();
      case 5:
        return _buildStep5SendFailure();
      default:
        return const SizedBox.shrink();
    }
  }

  // ==========================================
  // STEP 1: Which clinic should we ask?
  // ==========================================
  Widget _buildStep1WhichClinic() {
    final clinics = _filteredClinics;
    final bool hasResults = clinics.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProgressBar(1 / 3),
        Text(
          AppStrings.whichClinicTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.whichClinicSubtitle,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textOnboardingDark,
            height: 1.33,
          ),
        ),
        const SizedBox(height: 24),

        // Search Field (Frame 5)
        Container(
          width: double.infinity,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.inputBorder),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              SvgPicture.asset(
                AppAssets.icSearch,
                width: 20,
                height: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) {
                    setState(() => _searchQuery = val);
                  },
                  decoration: const InputDecoration(
                    hintText: AppStrings.searchByClinicName,
                    hintStyle: TextStyle(
                      color: AppColors.inputHint,
                      fontSize: 16,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              if (_searchQuery.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                  child: const Icon(
                    Icons.close,
                    size: 20,
                    color: AppColors.submittingText,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        if (!hasResults)
          _buildNoClinicsFound()
        else ...[
          ...clinics.map((clinic) {
            final isSelected = _selectedClinics.contains(clinic);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedClinics.remove(clinic);
                  } else {
                    _selectedClinics.add(clinic);
                  }
                });
              },
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primaryBlue
                        : AppColors.uploadCardBorder,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          clinic.name,
                          style: GoogleFonts.alexandria(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textOnboardingDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          clinic.lastVisit,
                          style: GoogleFonts.alexandria(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnboardingDark,
                          ),
                        ),
                      ],
                    ),
                    if (isSelected)
                      Container(
                        width: 28,
                        height: 28,
                        decoration: const BoxDecoration(
                          color: AppColors.successGreenBg,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          AppAssets.icCheck,
                          width: 16,
                          height: 16,
                        ),
                      )
                    else
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.uploadCardBorder,
                            width: 1.5,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ],

        const SizedBox(height: 8),
        InkWell(
          onTap: () {
            // Manual clinic addition placeholder
          },
          child: Text(
            AppStrings.addClinicManually,
            style: GoogleFonts.alexandria(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryBlue,
            ),
          ),
        ),
        if (_selectedClinics.isEmpty) ...[
          const SizedBox(height: 12),
          Text(
            AppStrings.noClinicsSelectedGuidance,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.submittingText,
            ),
          ),
        ],
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildNoClinicsFound() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      alignment: Alignment.center,
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF00A2FF).withValues(alpha: 0.23),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppAssets.icSearchX,
              width: 24,
              height: 24,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            AppStrings.noClinicsFoundTitle,
            style: GoogleFonts.alexandria(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.textOnboardingDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'No matches for “$_searchQuery”. Try a different name or add your clinic manually.',
            textAlign: TextAlign.center,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.textOnboardingDark,
            ),
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () {
              _searchController.clear();
              setState(() => _searchQuery = '');
            },
            child: Text(
              AppStrings.clearSearch,
              style: GoogleFonts.alexandria(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // STEP 2: What should they send?
  // ==========================================
  Widget _buildStep2WhatToSend() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProgressBar(2 / 3),
        Text(
          AppStrings.whatShouldTheySendTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.whatShouldTheySendSubtitle,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textOnboardingDark,
            height: 1.33,
          ),
        ),
        const SizedBox(height: 20),

        // Record Categories
        ...RecordCategory.values.map((category) {
          final isSelected = _selectedCategories.contains(category);
          return GestureDetector(
            onTap: () {
              setState(() {
                if (category == RecordCategory.everything) {
                  _selectedCategories.clear();
                  _selectedCategories.add(RecordCategory.everything);
                } else {
                  _selectedCategories.remove(RecordCategory.everything);
                  if (isSelected) {
                    _selectedCategories.remove(category);
                  } else {
                    _selectedCategories.add(category);
                  }
                }
              });
            },
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryBlue
                      : AppColors.uploadCardBorder,
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    category.label,
                    style: GoogleFonts.alexandria(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textOnboardingDark,
                    ),
                  ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryBlue
                            : AppColors.uploadCardBorder,
                        width: 1.5,
                      ),
                      color: isSelected ? AppColors.primaryBlue : AppColors.white,
                    ),
                    alignment: Alignment.center,
                    child: isSelected
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: AppColors.white,
                          )
                        : null,
                  ),
                ],
              ),
            ),
          );
        }),

        const SizedBox(height: 16),
        Text(
          AppStrings.dateRange,
          style: GoogleFonts.alexandria(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: RecordDateRange.values.map((range) {
            final isSelected = _selectedDateRange == range;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() => _selectedDateRange = range);
                },
                child: Container(
                  height: 48,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primaryBlue : AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryBlue
                          : AppColors.uploadCardBorder,
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    range.label,
                    style: GoogleFonts.alexandria(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? AppColors.white
                          : AppColors.primaryBlue,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // ==========================================
  // STEP 3: Confirm your details
  // ==========================================
  Widget _buildStep3ConfirmDetails() {
    final String? calculatedAge = _calculateAgeFromDob(_dobController.text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProgressBar(1.0),
        Text(
          AppStrings.confirmYourDetailsTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          AppStrings.confirmYourDetailsSubtitle,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textOnboardingDark,
            height: 1.33,
          ),
        ),
        const SizedBox(height: 24),

        // 1. Full name
        Text(
          AppStrings.fullName,
          style: GoogleFonts.alexandria(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textOnboardingDark,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 60.0,
          child: TextField(
            controller: _fullNameController,
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              if (_fullNameError != null) {
                setState(() => _fullNameError = null);
              }
            },
            style: GoogleFonts.alexandria(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.textOnboardingDark,
            ),
            decoration: InputDecoration(
              hintText: AppStrings.enterFullName,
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
                borderSide: BorderSide(
                  color: _fullNameError != null
                      ? AppColors.errorRed
                      : AppColors.inputBorder,
                  width: _fullNameError != null ? 1.5 : 2.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: BorderSide(
                  color: _fullNameError != null
                      ? AppColors.errorRed
                      : AppColors.primaryBlue,
                  width: 2.0,
                ),
              ),
            ),
          ),
        ),
        if (_fullNameError != null) ...[
          const SizedBox(height: 4),
          Text(
            _fullNameError!,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.errorRed,
            ),
          ),
        ],
        const SizedBox(height: 16),

        // 2. Date of birth (similar to Child Details with Age Pill and Calendar icon)
        Text(
          AppStrings.dateOfBirth,
          style: GoogleFonts.alexandria(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textOnboardingDark,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 60.0,
          child: TextField(
            controller: _dobController,
            keyboardType: TextInputType.datetime,
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              setState(() {
                if (_dobError != null) _dobError = null;
              });
            },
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
                      onPressed: _pickDate,
                    ),
                  ],
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: BorderSide(
                  color: _dobError != null
                      ? AppColors.errorRed
                      : AppColors.inputBorder,
                  width: _dobError != null ? 1.5 : 2.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: BorderSide(
                  color: _dobError != null
                      ? AppColors.errorRed
                      : AppColors.primaryBlue,
                  width: 2.0,
                ),
              ),
            ),
          ),
        ),
        if (_dobError != null) ...[
          const SizedBox(height: 4),
          Text(
            _dobError!,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.errorRed,
            ),
          ),
        ],
        const SizedBox(height: 16),

        // 3. Phone number used at clinic (Same validation as Register)
        Text(
          AppStrings.phoneUsedAtClinic,
          style: GoogleFonts.alexandria(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textOnboardingDark,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 60.0,
          child: TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            onChanged: (_) {
              if (_phoneError != null) {
                setState(() => _phoneError = null);
              }
            },
            style: GoogleFonts.alexandria(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.textOnboardingDark,
            ),
            decoration: InputDecoration(
              hintText: '01XXXXXXXXX',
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
                borderSide: BorderSide(
                  color: _phoneError != null
                      ? AppColors.errorRed
                      : AppColors.inputBorder,
                  width: _phoneError != null ? 1.5 : 2.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(40.0),
                borderSide: BorderSide(
                  color: _phoneError != null
                      ? AppColors.errorRed
                      : AppColors.primaryBlue,
                  width: 2.0,
                ),
              ),
            ),
          ),
        ),
        if (_phoneError != null) ...[
          const SizedBox(height: 4),
          Text(
            _phoneError!,
            style: GoogleFonts.alexandria(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.errorRed,
            ),
          ),
        ],
        const SizedBox(height: 24),

        // 4. Consent Card (Frame 91:2509 & 91:2989)
        GestureDetector(
          onTap: () {
            setState(() {
              _consentGiven = !_consentGiven;
              if (_consentGiven) _consentError = null;
            });
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: _consentError != null
                    ? AppColors.errorRed
                    : (_consentGiven
                        ? AppColors.primaryBlue
                        : AppColors.uploadCardBorder),
                width: 1.5,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _consentGiven
                          ? AppColors.primaryBlue
                          : (_consentError != null
                              ? AppColors.errorRed
                              : AppColors.uploadCardBorder),
                      width: 2.0,
                    ),
                    color: _consentGiven
                        ? AppColors.primaryBlue
                        : Colors.transparent,
                  ),
                  alignment: Alignment.center,
                  child: _consentGiven
                      ? const Icon(
                          Icons.check,
                          size: 16,
                          color: AppColors.white,
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    AppStrings.clinicConsentStatement,
                    style: GoogleFonts.alexandria(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textOnboardingDark,
                      height: 1.33,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_consentError != null) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              _consentError!,
              style: GoogleFonts.alexandria(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.errorRed,
              ),
            ),
          ),
        ],
        const SizedBox(height: 24),
      ],
    );
  }

  // ==========================================
  // STEP 4: Request sent (Success & Tracker)
  // ==========================================
  Widget _buildStep4RequestSent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 24),
        Container(
          width: 114,
          height: 114,
          decoration: BoxDecoration(
            color: const Color(0xFF00A2FF).withValues(alpha: 0.23),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Container(
            width: 75,
            height: 75,
            decoration: const BoxDecoration(
              color: AppColors.primaryBlue,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppAssets.icCheck,
              width: 36,
              height: 36,
              colorFilter: const ColorFilter.mode(
                AppColors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          AppStrings.requestSentTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          AppStrings.requestSentSubtitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textOnboardingDark,
          ),
        ),
        const SizedBox(height: 48),

        // Timeline Tracker (Frame 163, 166, Ellipse 4, Line 2, etc.)
        _buildTimelineItem(
          title: AppStrings.requested,
          subtitle: AppStrings.sentToTheClinics,
          isCompleted: true,
          showLine: true,
        ),
        _buildTimelineItem(
          title: AppStrings.received,
          subtitle: AppStrings.waitingForClinic,
          isCompleted: false,
          showLine: true,
        ),
        _buildTimelineItem(
          title: AppStrings.addedToYourRecord,
          subtitle: AppStrings.weWillGetNotification,
          isCompleted: false,
          showLine: false,
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildTimelineItem({
    required String title,
    required String subtitle,
    required bool isCompleted,
    required bool showLine,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? AppColors.primaryBlue
                    : AppColors.disabledButton,
              ),
              alignment: Alignment.center,
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      size: 18,
                      color: AppColors.white,
                    )
                  : Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
            ),
            if (showLine)
              Container(
                width: 2,
                height: 40,
                color: AppColors.inputBorder,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.alexandria(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: GoogleFonts.alexandria(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ==========================================
  // STEP 5: Send failure (Frame 91:3027)
  // ==========================================
  Widget _buildStep5SendFailure() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 16),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xFF00A2FF).withValues(alpha: 0.23),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            AppAssets.icCloudOff,
            width: 44,
            height: 44,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          AppStrings.requestNotSentTitle,
          style: GoogleFonts.alexandria(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textOnboardingDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          AppStrings.requestNotSentSubtitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textOnboardingDark,
          ),
        ),
        const SizedBox(height: 24),

        // Retained clinics
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            AppStrings.yourSelectedClinics,
            style: GoogleFonts.alexandria(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ..._selectedClinics.map((clinic) {
          return Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.uploadCardBorder),
            ),
            child: Text(
              clinic.name,
              style: GoogleFonts.alexandria(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryBlue,
              ),
            ),
          );
        }),
        const SizedBox(height: 12),

        // Retained user details
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.inputBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _fullNameController.text,
                style: GoogleFonts.alexandria(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_dobController.text} · ${_phoneController.text}',
                style: GoogleFonts.alexandria(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.submittingText,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.retainedDetailsGuidance,
          style: GoogleFonts.alexandria(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.submittingText,
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  // ==========================================
  // Bottom action buttons
  // ==========================================
  Widget _buildBottomButton() {
    String label = AppStrings.next;
    bool isEnabled = true;

    if (_currentStep == 1) {
      label = AppStrings.next;
      isEnabled = _selectedClinics.isNotEmpty;
    } else if (_currentStep == 2) {
      label = AppStrings.next;
      isEnabled = _selectedCategories.isNotEmpty;
    } else if (_currentStep == 3) {
      label = AppStrings.sendRequest;
      isEnabled = true;
    } else if (_currentStep == 4) {
      label = AppStrings.done;
      isEnabled = true;
    } else if (_currentStep == 5) {
      label = AppStrings.tryAgain;
      isEnabled = true;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: (isEnabled && !_isSending) ? _handleNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: isEnabled
                    ? AppColors.primaryBlue
                    : AppColors.disabledButton,
                disabledBackgroundColor: AppColors.disabledButton,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                elevation: 0,
              ),
              child: _isSending
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.white,
                      ),
                    )
                  : Text(
                      label,
                      style: GoogleFonts.alexandria(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isEnabled
                            ? AppColors.splashBackground
                            : AppColors.submittingText,
                      ),
                    ),
            ),
          ),
          if (_currentStep == 5) ...[
            const SizedBox(height: 8),
            InkWell(
              onTap: () {
                setState(() => _currentStep = 3);
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  AppStrings.backToDetails,
                  style: GoogleFonts.alexandria(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
