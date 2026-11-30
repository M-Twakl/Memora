import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/models/donation_case_model.dart';

/// Card widget rendering a single donation case post matching Figma Frame 1:2786 / 1:2787.
class DonationCard extends StatefulWidget {
  const DonationCard({
    super.key,
    required this.caseItem,
    this.onDonateNow,
    this.onBookmarkToggle,
  });

  final DonationCaseModel caseItem;
  final VoidCallback? onDonateNow;
  final ValueChanged<bool>? onBookmarkToggle;

  @override
  State<DonationCard> createState() => _DonationCardState();
}

class _DonationCardState extends State<DonationCard> {
  late bool _isBookmarked;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.caseItem.isBookmarked;
  }

  @override
  void didUpdateWidget(covariant DonationCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.caseItem.isBookmarked != oldWidget.caseItem.isBookmarked) {
      _isBookmarked = widget.caseItem.isBookmarked;
    }
  }

  void _handleBookmarkTap() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
    if (widget.onBookmarkToggle != null) {
      widget.onBookmarkToggle!(_isBookmarked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F367BEA),
            blurRadius: 16,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Description Header
          _buildDescription(),
          const SizedBox(height: 12),

          // 2. Poster Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
            child: Image.asset(
              widget.caseItem.posterImagePath,
              width: double.infinity,
              fit: BoxFit.fitWidth,
            ),
          ),
          const SizedBox(height: 12),

          // 3. Actions Row: Donate Now Button & Save Button
          Row(
            children: [
              // Main Donate Now Button
              Expanded(
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x800472DB),
                        blurRadius: 0,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    key: Key('donate_now_button_${widget.caseItem.id}'),
                    onPressed: widget.onDonateNow ?? () => _showDonationDetails(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    child: const Text(
                      AppStrings.donateNow,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Save / Bookmark Button
              GestureDetector(
                key: Key('save_button_${widget.caseItem.id}'),
                onTap: _handleBookmarkTap,
                child: Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _isBookmarked
                        ? AppColors.primary
                        : const Color(0x3B00A2FF).withValues(alpha: 0.23),
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(
                    AppAssets.icBookmark,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      _isBookmarked ? Colors.white : AppColors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    final text = widget.caseItem.description;
    final hasSeeMore = text.contains('....See More');
    final cleanText = hasSeeMore ? text.replaceAll('....See More', '') : text;

    if (hasSeeMore) {
      return GestureDetector(
        key: const Key('donation_description_gesture'),
        onTap: () {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        },
        child: RichText(
          maxLines: _isExpanded ? null : 3,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          text: TextSpan(
            text: cleanText,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.black,
              height: 1.4,
            ),
            children: [
              TextSpan(
                text: _isExpanded ? AppStrings.seeLess : AppStrings.seeMore,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Colors.black,
        height: 1.4,
      ),
    );
  }

  void _showDonationDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.borderLight,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  widget.caseItem.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textOnboardingDark,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Donations are processed through the official supervised accounts shown in the case image (InstaPay, CIB, National Bank of Egypt).',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Thank you for supporting this case!'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
