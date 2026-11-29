/// Model representing a medical clinic option for records extraction.
class ClinicItem {
  final String id;
  final String name;
  final String lastVisit;

  const ClinicItem({
    required this.id,
    required this.name,
    required this.lastVisit,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClinicItem &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

/// Date range filter selection matching Figma Frame 91:2436
enum RecordDateRange {
  lastYear('Last Year'),
  last5Years('Last 5 Year'),
  allTime('All Time');

  final String label;
  const RecordDateRange(this.label);
}

/// Record categories matching Figma Frame 91:2436
enum RecordCategory {
  everything('Everything'),
  vaccinationRecords('Vaccination records'),
  labResults('Lab results'),
  imaging('Imaging'),
  visitNotes('Visit notes'),
  prescriptions('Prescriptions');

  final String label;
  const RecordCategory(this.label);
}
