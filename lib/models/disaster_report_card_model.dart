// package:astacala_rescue_mobile/models/disaster_report_card_model.dart

class DisasterReportCardModel {
  final int id;
  final String title;
  final String imageUrl;
  final int commentCount;
  final String weatherCondition;
  final int temperature;

  const DisasterReportCardModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.commentCount,
    required this.weatherCondition,
    required this.temperature,
  });
}
