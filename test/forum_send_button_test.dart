import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:astacala_rescue_mobile/screens/forum/forum_screen.dart';
import 'package:astacala_rescue_mobile/cubits/forum/forum_cubit.dart';
import 'package:astacala_rescue_mobile/services/forum_service.dart';
import 'package:astacala_rescue_mobile/models/disaster_report_card_model.dart';

void main() {
  testWidgets('Forum send button test', (WidgetTester tester) async {
    // Create test report
    final testReport = DisasterReportCardModel(
      id: 1,
      title: 'Test Disaster',
      imageUrl: '',
      commentCount: 0,
      weatherCondition: 'Clear',
      temperature: 25,
    );

    // Create widget
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (context) => ForumCubit(
            forumService: ForumService(),
            disasterReportId: testReport.id,
          )..loadMessages(),
          child: ForumScreen(report: testReport),
        ),
      ),
    );

    // Find the text input and send button
    final textField = find.byType(TextField);
    final sendButton = find.byIcon(Icons.send);

    // Verify elements exist
    expect(textField, findsOneWidget);
    expect(sendButton, findsOneWidget);

    print('✅ Text field and send button found');

    // Enter test message
    await tester.enterText(textField, 'Test message');
    await tester.pump();

    print('✅ Test message entered');

    // Tap send button
    await tester.tap(sendButton);
    await tester.pump();

    print('✅ Send button tapped');
  });
}
