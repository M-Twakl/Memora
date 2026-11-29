import 'package:flutter/foundation.dart';

/// Health diary status model for home dashboard.
@immutable
class HealthDiaryItem {
  const HealthDiaryItem({
    required this.title,
    required this.subtitle,
    required this.lastUpdatedText,
    this.isAvailable = true,
  });

  final String title;
  final String subtitle;
  final String lastUpdatedText;
  final bool isAvailable;

  HealthDiaryItem copyWith({
    String? title,
    String? subtitle,
    String? lastUpdatedText,
    bool? isAvailable,
  }) {
    return HealthDiaryItem(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      lastUpdatedText: lastUpdatedText ?? this.lastUpdatedText,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthDiaryItem &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          subtitle == other.subtitle &&
          lastUpdatedText == other.lastUpdatedText &&
          isAvailable == other.isAvailable;

  @override
  int get hashCode => Object.hash(
        title,
        subtitle,
        lastUpdatedText,
        isAvailable,
      );
}
