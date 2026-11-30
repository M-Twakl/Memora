import 'package:flutter/foundation.dart';

/// Doctor map location and metadata model.
@immutable
class MapDoctorItem {
  const MapDoctorItem({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distanceKm,
    required this.yearsExperience,
    required this.latitude,
    required this.longitude,
    this.avatarUrl,
    this.assetImagePath,
  });

  final String id;
  final String name;
  final String specialty;
  final double rating;
  final double distanceKm;
  final int yearsExperience;
  final double latitude;
  final double longitude;
  final String? avatarUrl;
  final String? assetImagePath;

  MapDoctorItem copyWith({
    String? id,
    String? name,
    String? specialty,
    double? rating,
    double? distanceKm,
    int? yearsExperience,
    double? latitude,
    double? longitude,
    String? avatarUrl,
    String? assetImagePath,
  }) {
    return MapDoctorItem(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      rating: rating ?? this.rating,
      distanceKm: distanceKm ?? this.distanceKm,
      yearsExperience: yearsExperience ?? this.yearsExperience,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      assetImagePath: assetImagePath ?? this.assetImagePath,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MapDoctorItem &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          specialty == other.specialty &&
          rating == other.rating &&
          distanceKm == other.distanceKm &&
          yearsExperience == other.yearsExperience &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          avatarUrl == other.avatarUrl &&
          assetImagePath == other.assetImagePath;

  @override
  int get hashCode => Object.hash(
        id,
        name,
        specialty,
        rating,
        distanceKm,
        yearsExperience,
        latitude,
        longitude,
        avatarUrl,
        assetImagePath,
      );
}
