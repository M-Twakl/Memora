import '../../../../core/constants/app_assets.dart';

/// Semantic color tone for clinical status chips and lab flags.
enum MedicalRecordBadgeTone {
  neutralBlue,
  criticalRed,
}

/// Represents a single vital sign measurement tile (e.g., Blood pressure).
class VitalMetricItem {
  const VitalMetricItem({
    required this.label,
    required this.value,
    required this.unit,
  });

  final String label;
  final String value;
  final String unit;
}

/// Generic clinical row entry supporting a title, optional status badge, and detail lines.
class RecordChipRowItem {
  const RecordChipRowItem({
    required this.title,
    required this.details,
    this.statusLabel,
    this.statusTone = MedicalRecordBadgeTone.neutralBlue,
  });

  final String title;
  final List<String> details;
  final String? statusLabel;
  final MedicalRecordBadgeTone statusTone;
}

/// Represents a single laboratory test result with reference range and flag chip.
class LabResultItem {
  const LabResultItem({
    required this.testName,
    required this.value,
    required this.flagLabel,
    required this.flagTone,
    required this.referenceRange,
    required this.testDate,
  });

  final String testName;
  final String value;
  final String flagLabel;
  final MedicalRecordBadgeTone flagTone;
  final String referenceRange;
  final String testDate;
}

/// Represents an imaging or diagnostic study entry with an action to inspect the report.
class ImagingStudyItem {
  const ImagingStudyItem({
    required this.title,
    required this.date,
    required this.summary,
    this.reportDetails,
  });

  final String title;
  final String date;
  final String summary;
  final String? reportDetails;
}

/// Represents a section inside Doctor Notes (e.g., Assessment, Plan).
class DoctorNoteItem {
  const DoctorNoteItem({
    required this.heading,
    required this.content,
  });

  final String heading;
  final String content;
}

/// Complete domain model representing a Patient Medical Record
/// matching Figma Frames `1:2797` (`<patient view>`) and `1:2835` (`<doctor view>`).
class PatientMedicalRecordModel {
  const PatientMedicalRecordModel({
    required this.patientName,
    required this.demographics,
    required this.medicalIdentifiers,
    required this.recordMetadata,
    this.avatarAssetPath = AppAssets.patientNoah,
    this.avatarUrl,
    this.severeAllergyTitle,
    this.severeAllergyReaction,
    required this.vitalsMeasuredDate,
    required this.vitals,
    required this.allergies,
    required this.conditions,
    required this.medicationsSummary,
    required this.medications,
    required this.labsCollectedDate,
    required this.labResults,
    required this.imagingStudies,
    required this.surgeries,
    required this.familyHistory,
    required this.visits,
    required this.immunizations,
    required this.lifestyle,
    required this.contactsAndInsurance,
    required this.doctorNotesAuthorAndDate,
    required this.doctorNotes,
  });

  final String patientName;
  final String demographics;
  final String medicalIdentifiers;
  final String recordMetadata;
  final String avatarAssetPath;
  final String? avatarUrl;
  final String? severeAllergyTitle;
  final String? severeAllergyReaction;

  final String vitalsMeasuredDate;
  final List<VitalMetricItem> vitals;

  final List<RecordChipRowItem> allergies;
  final List<RecordChipRowItem> conditions;

  final String medicationsSummary;
  final List<RecordChipRowItem> medications;

  final String labsCollectedDate;
  final List<LabResultItem> labResults;

  final List<ImagingStudyItem> imagingStudies;
  final List<RecordChipRowItem> surgeries;
  final List<RecordChipRowItem> familyHistory;
  final List<RecordChipRowItem> visits;
  final List<RecordChipRowItem> immunizations;
  final List<RecordChipRowItem> lifestyle;
  final List<RecordChipRowItem> contactsAndInsurance;

  final String doctorNotesAuthorAndDate;
  final List<DoctorNoteItem> doctorNotes;

  /// Canonical clinical sample dataset matching the Figma specification.
  static const PatientMedicalRecordModel sample = PatientMedicalRecordModel(
    patientName: 'Noah Hassan',
    demographics: '28 years · Male · DOB 14 May 1985',
    medicalIdentifiers: 'MRN MR-204816 · Blood O+',
    recordMetadata: 'Fictional sample · 08 Nov 2026',
    avatarAssetPath: AppAssets.patientNoah,
    severeAllergyTitle: 'Penicillin — severe allergy',
    severeAllergyReaction: 'Anaphylaxis',
    vitalsMeasuredDate: 'Measured 07 Nov 2026',
    vitals: [
      VitalMetricItem(label: 'Blood pressure', value: '128 / 78', unit: 'mmHg'),
      VitalMetricItem(label: 'Heart rate', value: '72', unit: 'bpm'),
      VitalMetricItem(label: 'Temperature', value: '36.7', unit: '°C'),
      VitalMetricItem(label: 'SpO2', value: '98', unit: '%'),
      VitalMetricItem(label: 'Weight', value: '78', unit: 'kg'),
      VitalMetricItem(label: 'BMI', value: '25.5', unit: 'kg/m²'),
    ],
    allergies: [
      RecordChipRowItem(
        title: 'Penicillin',
        statusLabel: 'Severe',
        statusTone: MedicalRecordBadgeTone.criticalRed,
        details: ['Reaction: anaphylaxis'],
      ),
      RecordChipRowItem(
        title: 'Latex',
        statusLabel: 'Moderate',
        statusTone: MedicalRecordBadgeTone.neutralBlue,
        details: ['Reaction: contact rash'],
      ),
    ],
    conditions: [
      RecordChipRowItem(
        title: 'Essential hypertension',
        statusLabel: 'Active',
        details: [
          'Diagnosed 12 Mar 2021',
          'Treating doctor: Dr. Salma Nabil',
        ],
      ),
      RecordChipRowItem(
        title: 'Hyperlipidemia',
        statusLabel: 'Active',
        details: [
          'Diagnosed 18 Jun 2023',
          'Treating doctor: Dr. Salma Nabil',
        ],
      ),
      RecordChipRowItem(
        title: 'Pneumonia',
        statusLabel: 'Resolved',
        details: [
          'Diagnosed 17 Oct 2024',
          'Treating doctor: Dr. Omar Farid',
          'Resolved 24 Oct 2024',
        ],
      ),
    ],
    medicationsSummary: '2 current therapies · 1 historical medication',
    medications: [
      RecordChipRowItem(
        title: 'Amlodipine 5 mg',
        statusLabel: 'Active',
        details: [
          'Oral · Once daily',
          'Started 12 Mar 2021',
        ],
      ),
      RecordChipRowItem(
        title: 'Atorvastatin 20 mg',
        statusLabel: 'Active',
        details: [
          'Oral · Nightly',
          'Started 18 Jun 2023',
        ],
      ),
      RecordChipRowItem(
        title: 'Doxycycline 100 mg',
        statusLabel: 'Stopped',
        details: [
          'Medication history · Not current therapy',
          'Oral · Twice daily',
          'Started 17 Oct 2024 · Stopped 24 Oct 2024',
          'Stop reason: course completed',
        ],
      ),
    ],
    labsCollectedDate: 'Collected 07 Nov 2026',
    labResults: [
      LabResultItem(
        testName: 'HbA1c',
        value: '5.5 %',
        flagLabel: 'Normal',
        flagTone: MedicalRecordBadgeTone.neutralBlue,
        referenceRange: 'Reference: 4.0–5.6 %',
        testDate: 'Test date: 07 Nov 2026',
      ),
      LabResultItem(
        testName: 'LDL cholesterol',
        value: '142 mg/dL',
        flagLabel: 'High',
        flagTone: MedicalRecordBadgeTone.criticalRed,
        referenceRange: 'Reference: <100 mg/dL',
        testDate: 'Test date: 07 Nov 2026',
      ),
      LabResultItem(
        testName: 'Vitamin D',
        value: '18 ng/mL',
        flagLabel: 'Low',
        flagTone: MedicalRecordBadgeTone.criticalRed,
        referenceRange: 'Reference: 20–50 ng/mL',
        testDate: 'Test date: 07 Nov 2026',
      ),
      LabResultItem(
        testName: 'eGFR',
        value: '94 mL/min/1.73m²',
        flagLabel: 'Normal',
        flagTone: MedicalRecordBadgeTone.neutralBlue,
        referenceRange: 'Reference: ≥90 mL/min/1.73m²',
        testDate: 'Test date: 07 Nov 2026',
      ),
    ],
    imagingStudies: [
      ImagingStudyItem(
        title: 'X-ray · Chest',
        date: '14 Nov 2024',
        summary: 'Clear on follow-up',
        reportDetails:
            'PA and lateral chest radiographs show complete resolution of previously noted right lower lobe infiltrate. Cardiac silhouette and mediastinal contours are within normal limits.',
      ),
      ImagingStudyItem(
        title: 'CT · Head',
        date: '20 Feb 2022',
        summary: 'No acute findings',
        reportDetails:
            'Non-contrast CT of the head demonstrates normal ventricular caliber and sulcal pattern without acute intracranial hemorrhage, mass effect, or territorial infarction.',
      ),
      ImagingStudyItem(
        title: 'MRI · Lumbar spine',
        date: '03 Sep 2023',
        summary: 'Mild L4–L5 disc bulge',
        reportDetails:
            'Mild broad-based posterior disc bulge at L4–L5 without significant central canal stenosis or nerve root compression. Remaining lumbar discs are well hydrated.',
      ),
      ImagingStudyItem(
        title: 'Ultrasound · Abdomen',
        date: '12 Apr 2025',
        summary: 'No acute findings',
        reportDetails:
            'Normal hepatic echotexture without focal lesion. Gallbladder is clear without stones or wall thickening. Bilateral kidneys appear normal.',
      ),
      ImagingStudyItem(
        title: 'ECG · Heart',
        date: '07 Nov 2026',
        summary: 'Sinus rhythm',
        reportDetails:
            'Normal sinus rhythm at 72 bpm. Normal axis, PR interval 160 ms, QRS duration 88 ms, QTc 410 ms. No acute ST-T wave abnormalities.',
      ),
      ImagingStudyItem(
        title: 'Echocardiogram · Heart',
        date: '12 Apr 2025',
        summary: 'LVEF 60%',
        reportDetails:
            'Preserved left ventricular systolic function with LVEF 60%. Normal chamber dimensions and valvular morphology without significant regurgitation.',
      ),
    ],
    surgeries: [
      RecordChipRowItem(
        title: 'Appendectomy',
        details: [
          '18 Jul 2014 · Nile General Hospital',
          'Surgeon: Dr. Karim Adel',
          'Outcome: uncomplicated recovery',
        ],
      ),
      RecordChipRowItem(
        title: 'Right knee arthroscopy',
        details: [
          '06 May 2019 · Mansoura Surgical Center',
          'Surgeon: Dr. Youssef Amin',
          'Outcome: full recovery',
        ],
      ),
    ],
    familyHistory: [
      RecordChipRowItem(
        title: 'Father',
        details: ['Hypertension · Age at onset: 46'],
      ),
      RecordChipRowItem(
        title: 'Mother',
        details: ['Type 2 diabetes · Age at onset: 52'],
      ),
      RecordChipRowItem(
        title: 'Maternal grandmother',
        details: ['Breast cancer · Age at onset: 64'],
      ),
    ],
    visits: [
      RecordChipRowItem(
        title: '07 Nov 2026',
        details: [
          'Hypertension follow-up',
          'Dr. Salma Nabil',
          'Outcome: BP controlled',
        ],
      ),
      RecordChipRowItem(
        title: '17 Oct 2024',
        details: [
          'Cough / fever · Dr. Omar Farid',
          'Diagnosis: pneumonia',
          'Outcome: treated as outpatient',
        ],
      ),
      RecordChipRowItem(
        title: '06 May 2019',
        details: [
          'Right-knee procedure',
          'Dr. Youssef Amin',
          'Outcome: day-case discharge stable',
        ],
      ),
    ],
    immunizations: [
      RecordChipRowItem(
        title: 'Influenza',
        details: [
          'Given 15 Oct 2026',
          'Next due: Oct 2027',
        ],
      ),
      RecordChipRowItem(
        title: 'Td booster',
        details: [
          'Given 10 Mar 2022',
          'Next due: Mar 2032',
        ],
      ),
      RecordChipRowItem(
        title: 'Hepatitis B · Dose 2',
        statusLabel: 'Due',
        details: [
          'Given 08 Oct 2026',
          'Next dose due: 08 Nov 2026',
        ],
      ),
    ],
    lifestyle: [
      RecordChipRowItem(title: 'Smoking', details: ['Never smoked']),
      RecordChipRowItem(title: 'Alcohol', details: ['No alcohol']),
      RecordChipRowItem(
        title: 'Exercise',
        details: ['Walking 30 min · 5 days/week'],
      ),
      RecordChipRowItem(title: 'Occupation', details: ['School teacher']),
    ],
    contactsAndInsurance: [
      RecordChipRowItem(
        title: 'Emergency contact',
        details: [
          'Layla Hassan · Spouse',
          '+20 1XX XXX XXXX',
        ],
      ),
      RecordChipRowItem(
        title: 'Insurance',
        details: [
          'NileCare Demo',
          'Policy: NC-482761',
        ],
      ),
      RecordChipRowItem(
        title: 'Primary doctor',
        details: [
          'Dr. Salma Nabil',
          'Internal Medicine',
        ],
      ),
    ],
    doctorNotesAuthorAndDate: 'Dr. Salma Nabil · 07 Nov 2026',
    doctorNotes: [
      DoctorNoteItem(
        heading: 'Assessment',
        content:
            'BP controlled on current therapy; LDL above reference range; low vitamin D.',
      ),
      DoctorNoteItem(
        heading: 'Plan',
        content:
            'Review medication adherence and lipid management at follow-up; discuss vitamin D replacement with treating clinician; repeat labs in 3 months.',
      ),
    ],
  );
}
