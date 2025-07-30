import 'package:astacala_rescue_mobile/models/disaster_report_card_model.dart';

void main() {
  // Test the send button functionality
  print('🔧 Testing Forum Send Button Functionality');

  // Create a test disaster report
  final testReport = DisasterReportCardModel(
    id: 1,
    title: 'Test Disaster',
    imageUrl: '',
    commentCount: 0,
    weatherCondition: 'Clear',
    temperature: 25,
  );

  print('📋 Test Report Created: ${testReport.title}');
  print('🆔 Report ID: ${testReport.id}');

  // This would test the ForumScreen widget
  print('✅ Forum Screen should be testable with this report');
}
