import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:astacala_rescue_mobile/screens/forum/forum_screen.dart';
import 'package:astacala_rescue_mobile/cubits/forum/forum_cubit.dart';
import 'package:astacala_rescue_mobile/services/forum_service.dart';
import 'package:astacala_rescue_mobile/models/disaster_report_card_model.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Forum Test',
      home: TestForumScreen(),
    );
  }
}

class TestForumScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Create test report
    final testReport = DisasterReportCardModel(
      id: 1,
      title: 'Test Disaster Report',
      imageUrl: '',
      commentCount: 0,
      weatherCondition: 'Clear',
      temperature: 25,
    );

    return BlocProvider(
      create: (context) => ForumCubit(
        forumService: ForumService(),
        disasterReportId: testReport.id,
      )..loadMessages(),
      child: ForumScreen(report: testReport),
    );
  }
}
