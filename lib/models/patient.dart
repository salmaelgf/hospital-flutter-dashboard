class PatientModel {
  final int id;
  final int? patientId;
  final int? age;
  final String? gender;
  final String? diagnosis;
  final int? symptomSeverity;
  final int? moodScore;
  final int? sleepQuality;
  final int? physicalActivity;
  final String? medication;
  final String? therapyType;
  final String? treatmentStartDate;
  final int? treatmentDuration;
  final int? stressLevel;
  final String? outcome;
  final int? treatmentProgress;
  final String? aiEmotionalState;
  final String? adherence;

  PatientModel({
    required this.id,
    this.patientId,
    this.age,
    this.gender,
    this.diagnosis,
    this.symptomSeverity,
    this.moodScore,
    this.sleepQuality,
    this.physicalActivity,
    this.medication,
    this.therapyType,
    this.treatmentStartDate,
    this.treatmentDuration,
    this.stressLevel,
    this.outcome,
    this.treatmentProgress,
    this.aiEmotionalState,
    this.adherence,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id'],
      patientId: json['patientId'],
      age: json['age'],
      gender: json['gender'],
      diagnosis: json['diagnosis'],
      symptomSeverity: json['symptomSeverity'],
      moodScore: json['moodScore'],
      sleepQuality: json['sleepQuality'],
      physicalActivity: json['physicalActivity'],
      medication: json['medication'],
      therapyType: json['therapyType'],
      treatmentStartDate: json['treatmentStartDate'],
      treatmentDuration: json['treatmentDuration'],
      stressLevel: json['stressLevel'],
      outcome: json['outcome'],
      treatmentProgress: json['treatmentProgress'],
      aiEmotionalState: json['aiEmotionalState'],
      adherence: json['adherence'],
    );
  }
}
