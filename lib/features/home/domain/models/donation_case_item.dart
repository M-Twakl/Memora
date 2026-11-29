import 'package:flutter/foundation.dart';

/// Represents a donation case displayed in the "Cases Need Your Help" section.
@immutable
class DonationCaseItem {
  const DonationCaseItem({
    required this.id,
    required this.title,
    required this.description,
    this.posterImagePath,
    this.isBookmarked = false,
  });

  final String id;
  final String title;
  final String description;
  final String? posterImagePath;
  final bool isBookmarked;

  DonationCaseItem copyWith({
    String? id,
    String? title,
    String? description,
    String? posterImagePath,
    bool? isBookmarked,
  }) {
    return DonationCaseItem(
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
      other is DonationCaseItem &&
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
}
