class UserStatistics {
  final int totalReports;
  final int helpedPeople;

  const UserStatistics({
    required this.totalReports,
    required this.helpedPeople,
  });

  factory UserStatistics.fromJson(Map<String, dynamic> json) {
    return UserStatistics(
      totalReports: json['activeReports'] ?? 0,
      helpedPeople: json['readyTeams'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalReports': totalReports,
      'helpedPeople': helpedPeople,
    };
  }

  @override
  String toString() {
    return 'UserStatistics(totalReports: $totalReports, helpedPeople: $helpedPeople)';
  }
}
