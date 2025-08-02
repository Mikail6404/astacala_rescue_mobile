import 'dart:async';
import 'dart:io';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

void main() async {
  print('=== WebSocket Integration Test ===');

  try {
    final pusher = PusherChannelsFlutter.getInstance();

    print('🔄 Initializing WebSocket connection...');

    await pusher.init(
      apiKey: 'tzqjqphkvinqop5drju6',
      cluster: 'mt1',
      onConnectionStateChange: (currentState, previousState) {
        print(
            '� Connection state changed from $previousState to $currentState');
      },
      onError: (message, code, e) {
        print('❌ WebSocket error: $message (Code: $code)');
      },
      onEvent: (event) {
        print('� Event received: ${event.eventName} on ${event.channelName}');
        print('   Data: ${event.data}');
      },
      onSubscriptionSucceeded: (channelName, data) {
        print('✅ Successfully subscribed to channel: $channelName');
      },
    );

    print('📡 Connecting to WebSocket...');
    await pusher.connect();

    print('🔔 Subscribing to test channel...');
    await pusher.subscribe(
      channelName: 'system-notifications',
      onEvent: (event) {
        print('� System Notification: ${event.eventName} - ${event.data}');
      },
    );

    print('✅ WebSocket service setup complete!');
    print('⏱️  Listening for events for 10 seconds...');

    // Keep the test running for 10 seconds to listen for events
    await Future.delayed(Duration(seconds: 10));
  } catch (e) {
    print('❌ Error testing WebSocket: $e');
  }

  print('✅ WebSocket test completed');
  exit(0);
}
