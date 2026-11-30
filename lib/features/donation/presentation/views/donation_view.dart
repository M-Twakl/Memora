import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/donation_case_model.dart';
import '../widgets/donation_card.dart';

/// Donation Screen reproducing Figma Frame 1:2784 (393 x 1419).
/// Displayed as Tab 3 in [MainScreen].
class DonationView extends StatefulWidget {
  const DonationView({
    super.key,
    this.cases,
    this.showBackButton = true,
    this.onBackPressed,
    this.onDonateNow,
  });

  final List<DonationCaseModel>? cases;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final ValueChanged<DonationCaseModel>? onDonateNow;

  @override
  State<DonationView> createState() => _DonationViewState();
}

class _DonationViewState extends State<DonationView> {
  late List<DonationCaseModel> _cases;

  @override
  void initState() {
    super.initState();
    _cases = widget.cases ?? List.of(DonationCaseModel.mockCases);
  }

  @override
  void didUpdateWidget(covariant DonationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.cases != oldWidget.cases && widget.cases != null) {
      _cases = List.of(widget.cases!);
    }
  }

  void _handleBookmarkToggle(int index, bool isBookmarked) {
    setState(() {
      _cases[index] = _cases[index].copyWith(isBookmarked: isBookmarked);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isBookmarked
              ? AppStrings.savedToBookmarks
              : AppStrings.removedFromBookmarks,
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          // 1. Top Header Bar (Matching Record title bar in Figma Frame 1:2788)
          Container(
            height: 48,
            margin: EdgeInsets.only(
              top: topPadding > 0 ? topPadding + 8 : 16,
              bottom: 12,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Center(
                  child: Text(
                    AppStrings.donation,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textOnboardingDark,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                if (widget.showBackButton && (canPop || widget.onBackPressed != null))
                  Positioned(
                    left: 16,
                    child: GestureDetector(
                      key: const Key('donation_back_button'),
                      onTap: () {
                        if (widget.onBackPressed != null) {
                          widget.onBackPressed!();
                        } else if (canPop) {
                          context.pop();
                        }
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20,
                          color: AppColors.textOnboardingDark,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // 2. Donation Posts List
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 4,
                bottom: bottomPadding + 96, // Content slides under the floating nav bar
              ),
              itemCount: _cases.length,
              separatorBuilder: (context, index) => const SizedBox(height: 24),
              itemBuilder: (context, index) {
                final caseItem = _cases[index];
                return DonationCard(
                  caseItem: caseItem,
                  onDonateNow: widget.onDonateNow != null
                      ? () => widget.onDonateNow!(caseItem)
                      : null,
                  onBookmarkToggle: (isBookmarked) =>
                      _handleBookmarkToggle(index, isBookmarked),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
