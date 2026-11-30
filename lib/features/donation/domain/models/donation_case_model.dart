import 'package:flutter/foundation.dart';
import '../../../../core/constants/app_assets.dart';

/// Represents a donation case displayed on the Donation screen.
/// Matches Figma Frame 1:2784 (Donation Post).
@immutable
class DonationCaseModel {
  const DonationCaseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.posterImagePath,
    this.isBookmarked = false,
  });

  final String id;
  final String title;
  final String description;
  final String posterImagePath;
  final bool isBookmarked;

  DonationCaseModel copyWith({
    String? id,
    String? title,
    String? description,
    String? posterImagePath,
    bool? isBookmarked,
  }) {
    return DonationCaseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      posterImagePath: posterImagePath ?? this.posterImagePath,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DonationCaseModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          description == other.description &&
          posterImagePath == other.posterImagePath &&
          isBookmarked == other.isBookmarked;

  @override
  int get hashCode => Object.hash(
        id,
        title,
        description,
        posterImagePath,
        isBookmarked,
      );

  /// Default mock cases extracted directly from Figma Frame 1:2784.
  static const List<DonationCaseModel> mockCases = [
    DonationCaseModel(
      id: 'case_youssef',
      title: 'Every contribution brings Youssef closer to treatment',
      description:
          'Every contribution brings Youssef closer to treatment Youssef is living with Duchenne Muscular Dystrophy and needs our support....See More',
      posterImagePath: AppAssets.donationYoussefPost,
      isBookmarked: false,
    ),
    DonationCaseModel(
      id: 'case_ali',
      title: 'Every contribution brings Ali closer to the care he needs.',
      description:
          'Every contribution brings Ali closer to the care he needs. 💜 Donate through the official account in the image, or share to help spread the word. #SaveAli #Donate',
      posterImagePath: AppAssets.donationAliPost,
      isBookmarked: false,
    ),
  ];
}
