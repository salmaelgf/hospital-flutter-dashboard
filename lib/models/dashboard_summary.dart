class DashboardSummary {
  final int totalPatients;
  final double averageAdherence;
  final int adherentCount;
  final int nonAdherentCount;
  final int improvingCount;

  DashboardSummary({
    required this.totalPatients,
    required this.averageAdherence,
    required this.adherentCount,
    required this.nonAdherentCount,
    required this.improvingCount,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    return DashboardSummary(
      totalPatients: json['totalPatients'] ?? 0,
      averageAdherence: (json['averageAdherence'] ?? 0).toDouble(),
      adherentCount: json['adherentCount'] ?? 0,
      nonAdherentCount: json['nonAdherentCount'] ?? 0,
      improvingCount: json['improvingCount'] ?? 0,
    );
  }
}
