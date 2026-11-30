import 'package:flutter/foundation.dart';

/// Represents a single selectable time slot in Doctor Details.
@immutable
class TimeSlotItem {
  const TimeSlotItem({
    required this.time,
    this.isAvailable = true,
  });

  final String time;
  final bool isAvailable;

  TimeSlotItem copyWith({
    String? time,
    bool? isAvailable,
  }) {
    return TimeSlotItem(
      time: time ?? this.time,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TimeSlotItem &&
          runtimeType == other.runtimeType &&
          time == other.time &&
          isAvailable == other.isAvailable;

  @override
  int get hashCode => Object.hash(time, isAvailable);
}

/// Represents a day with its time slots.
@immutable
class DayScheduleItem {
  const DayScheduleItem({
    required this.dayLabel, // e.g. "Sat", "Sun"
    required this.slots,
  });

  final String dayLabel;
  final List<TimeSlotItem> slots;

  DayScheduleItem copyWith({
    String? dayLabel,
    List<TimeSlotItem>? slots,
  }) {
    return DayScheduleItem(
      dayLabel: dayLabel ?? this.dayLabel,
      slots: slots ?? this.slots,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DayScheduleItem &&
          runtimeType == other.runtimeType &&
          dayLabel == other.dayLabel &&
          listEquals(slots, other.slots);

  @override
  int get hashCode => Object.hash(dayLabel, Object.hashAll(slots));
}

/// Complete Doctor Details model matching Figma Frame 1:2124.
@immutable
class DoctorDetailsModel {
  const DoctorDetailsModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distanceKm,
    required this.yearsExperience,
    required this.biography,
    required this.clinicName,
    this.avatarUrl,
    this.assetImagePath,
    this.isOnline = true,
    this.isFavorite = false,
    this.schedules = const [],
    this.phoneNumber,
  });

  final String id;
  final String name;
  final String specialty;
  final double rating;
  final double distanceKm;
  final int yearsExperience;
  final String biography;
  final String clinicName;
  final String? avatarUrl;
  final String? assetImagePath;
  final bool isOnline;
  final bool isFavorite;
  final List<DayScheduleItem> schedules;
  final String? phoneNumber;

  DoctorDetailsModel copyWith({
    String? id,
    String? name,
    String? specialty,
    double? rating,
    double? distanceKm,
    int? yearsExperience,
    String? biography,
    String? clinicName,
    String? avatarUrl,
    String? assetImagePath,
    bool? isOnline,
    bool? isFavorite,
    List<DayScheduleItem>? schedules,
    String? phoneNumber,
  }) {
    return DoctorDetailsModel(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      rating: rating ?? this.rating,
      distanceKm: distanceKm ?? this.distanceKm,
      yearsExperience: yearsExperience ?? this.yearsExperience,
      biography: biography ?? this.biography,
      clinicName: clinicName ?? this.clinicName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      assetImagePath: assetImagePath ?? this.assetImagePath,
      isOnline: isOnline ?? this.isOnline,
      isFavorite: isFavorite ?? this.isFavorite,
      schedules: schedules ?? this.schedules,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DoctorDetailsModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          specialty == other.specialty &&
          rating == other.rating &&
          distanceKm == other.distanceKm &&
          yearsExperience == other.yearsExperience &&
          biography == other.biography &&
          clinicName == other.clinicName &&
          avatarUrl == other.avatarUrl &&
          assetImagePath == other.assetImagePath &&
          isOnline == other.isOnline &&
          isFavorite == other.isFavorite &&
          listEquals(schedules, other.schedules) &&
          phoneNumber == other.phoneNumber;

  @override
  int get hashCode => Object.hash(
        id,
        name,
        specialty,
        rating,
        distanceKm,
        yearsExperience,
        biography,
        clinicName,
        avatarUrl,
        assetImagePath,
        isOnline,
        isFavorite,
        Object.hashAll(schedules),
        phoneNumber,
      );
}
