import 'package:flutter/foundation.dart';

/// Represents user profile header metadata on the Home Screen.
@immutable
class UserProfileHeader {
  const UserProfileHeader({
    required this.name,
    required this.location,
    this.avatarUrl,
    this.unreadNotificationsCount = 0,
    this.healthQuestionsProgress = 0.3,
  });

  final String name;
  final String location;
  final String? avatarUrl;
  final int unreadNotificationsCount;
  final double healthQuestionsProgress;

  UserProfileHeader copyWith({
    String? name,
    String? location,
    String? avatarUrl,
    int? unreadNotificationsCount,
    double? healthQuestionsProgress,
  }) {
    return UserProfileHeader(
      name: name ?? this.name,
      location: location ?? this.location,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      unreadNotificationsCount:
          unreadNotificationsCount ?? this.unreadNotificationsCount,
      healthQuestionsProgress:
          healthQuestionsProgress ?? this.healthQuestionsProgress,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileHeader &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          location == other.location &&
          avatarUrl == other.avatarUrl &&
          unreadNotificationsCount == other.unreadNotificationsCount &&
          healthQuestionsProgress == other.healthQuestionsProgress;

  @override
  int get hashCode => Object.hash(
        name,
        location,
        avatarUrl,
        unreadNotificationsCount,
        healthQuestionsProgress,
      );
}
