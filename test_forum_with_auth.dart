import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:astacala_rescue_mobile/cubits/auth/auth_cubit.dart';
import 'package:astacala_rescue_mobile/cubits/auth/auth_state.dart';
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
      title: 'Forum Authentication Test',
      home: BlocProvider(
        create: (context) => AuthCubit()..checkAuthStatus(),
        child: TestScreen(),
      ),
    );
  }
}

class TestScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Forum Authentication Test'),
      ),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, authState) {
          print('🔧 DEBUG: Current auth state: ${authState.runtimeType}');

          if (authState is AuthInitial) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Not authenticated. Please login first.'),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    print('🔧 DEBUG: Login button pressed');
                    await context.read<AuthCubit>().login(
                          'testuser@example.com',
                          'password123',
                        );
                  },
                  child: Text('Login as Test User'),
                ),
              ],
            );
          } else if (authState is AuthLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text('Logging in...'),
                ],
              ),
            );
          } else if (authState is AuthSuccess) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('✅ Successfully authenticated!'),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final testReport = DisasterReportCardModel(
                      id: 1,
                      title: 'Test Disaster Report',
                      imageUrl: '',
                      commentCount: 0,
                      weatherCondition: 'Clear',
                      temperature: 25,
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BlocProvider(
                          create: (context) => ForumCubit(
                            forumService: ForumService(),
                            disasterReportId: testReport.id,
                          )..loadMessages(),
                          child: ForumScreen(report: testReport),
                        ),
                      ),
                    );
                  },
                  child: Text('Open Forum (Test Report)'),
                ),
              ],
            );
          } else if (authState is AuthFailure) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('❌ Authentication failed: ${authState.error}'),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    context.read<AuthCubit>().checkAuthStatus();
                  },
                  child: Text('Try Again'),
                ),
              ],
            );
          }

          return Center(
              child: Text('Unknown auth state: ${authState.runtimeType}'));
        },
      ),
    );
  }
}
