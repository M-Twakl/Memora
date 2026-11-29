import 'package:flutter/foundation.dart';

/// Represents a doctor displayed in horizontal lists on the Home Screen.
@immutable
class DoctorCardItem {
  const DoctorCardItem({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distanceKm,
    required this.yearsExperience,
    this.avatarUrl,
    this.isOnline = false,
  });

  final String id;
  final String name;
  final String specialty;
  final double rating;
  final double distanceKm;
  final int yearsExperience;
  final String? avatarUrl;
  final bool isOnline;

  DoctorCardItem copyWith({
    String? id,
    String? name,
    String? specialty,
    double? rating,
    double? distanceKm,
    int? yearsExperience,
    String? avatarUrl,
    bool? isOnline,
  }) {
    return DoctorCardItem(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      rating: rating ?? this.rating,
      distanceKm: distanceKm ?? this.distanceKm,
      yearsExperience: yearsExperience ?? this.yearsExperience,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DoctorCardItem &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          specialty == other.specialty &&
          rating == other.rating &&
          distanceKm == other.distanceKm &&
          yearsExperience == other.yearsExperience &&
          avatarUrl == other.avatarUrl &&
          isOnline == other.isOnline;

  @override
  int get hashCode => Object.hash(
        id,
        name,
        specialty,
        rating,
        distanceKm,
        yearsExperience,
        avatarUrl,
        isOnline,
      );
}
