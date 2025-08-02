import 'dart:async';
import 'dart:convert';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class WebSocketService {
  static const String _reverbAppKey = 'tzqjqphkvinqop5drju6';
  static const String _cluster = 'mt1';

  late PusherChannelsFlutter pusher;
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  // Stream controllers for different event types
  final StreamController<Map<String, dynamic>> _reportVerifiedController =
      StreamController<Map<String, dynamic>>.broadcast();
  final StreamController<Map<String, dynamic>> _systemNotificationController =
      StreamController<Map<String, dynamic>>.broadcast();
  final StreamController<Map<String, dynamic>> _forumMessageController =
      StreamController<Map<String, dynamic>>.broadcast();

  // Streams for listening to events
  Stream<Map<String, dynamic>> get reportVerifiedStream =>
      _reportVerifiedController.stream;
  Stream<Map<String, dynamic>> get systemNotificationStream =>
      _systemNotificationController.stream;
  Stream<Map<String, dynamic>> get forumMessageStream =>
      _forumMessageController.stream;

  bool _isConnected = false;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 5;
  static const Duration _reconnectDelay = Duration(seconds: 5);

  WebSocketService._internal();
  static final WebSocketService _instance = WebSocketService._internal();
  factory WebSocketService() => _instance;

  /// Initialize the WebSocket connection
  Future<void> initialize() async {
    try {
      pusher = PusherChannelsFlutter.getInstance();

      await pusher.init(
        apiKey: _reverbAppKey,
        cluster: _cluster,
        onConnectionStateChange: _onConnectionStateChange,
        onError: _onError,
        onSubscriptionSucceeded: _onSubscriptionSucceeded,
        onEvent: _onEvent,
        onDecryptionFailure: _onDecryptionFailure,
        onMemberAdded: _onMemberAdded,
        onMemberRemoved: _onMemberRemoved,
        onSubscriptionError: _onSubscriptionError,
      );

      await pusher.connect();
      print('WebSocket service initialized successfully');
    } catch (e) {
      print('Error initializing WebSocket service: $e');
      _scheduleReconnect();
    }
  }

  /// Subscribe to user-specific private channel for report notifications
  Future<void> subscribeToUserChannel(int userId) async {
    try {
      final token = await _secureStorage.read(key: 'auth_token');
      if (token == null) {
        print('No auth token available for WebSocket subscription');
        return;
      }

      await pusher.subscribe(
        channelName: 'private-user.$userId',
        onEvent: _handleUserChannelEvent,
      );

      print('Subscribed to user channel: private-user.$userId');
    } catch (e) {
      print('Error subscribing to user channel: $e');
    }
  }

  /// Subscribe to public notification channels
  Future<void> subscribeToNotificationChannels() async {
    try {
      // Subscribe to system-wide notifications
      await pusher.subscribe(
        channelName: 'system-notifications',
        onEvent: _handleSystemNotificationEvent,
      );

      print('Subscribed to system notification channels');
    } catch (e) {
      print('Error subscribing to notification channels: $e');
    }
  }

  /// Handle events from user-specific private channel
  void _handleUserChannelEvent(PusherEvent event) {
    try {
      final data = jsonDecode(event.data);

      switch (event.eventName) {
        case 'report-verified':
          _reportVerifiedController.add(data);
          print('Report verified event received: ${data['report_id']}');
          break;
        case 'new-forum-message':
          _forumMessageController.add(data);
          print('New forum message received');
          break;
        default:
          print('Unknown user channel event: ${event.eventName}');
      }
    } catch (e) {
      print('Error handling user channel event: $e');
    }
  }

  /// Handle system notification events
  void _handleSystemNotificationEvent(PusherEvent event) {
    try {
      final data = jsonDecode(event.data);

      switch (event.eventName) {
        case 'system-notification':
          _systemNotificationController.add(data);
          print('System notification received: ${data['title']}');
          break;
        default:
          print('Unknown system notification event: ${event.eventName}');
      }
    } catch (e) {
      print('Error handling system notification event: $e');
    }
  }

  /// Connection state change handler
  void _onConnectionStateChange(dynamic currentState, dynamic previousState) {
    print(
        'WebSocket connection state changed from $previousState to $currentState');

    if (currentState == 'connected') {
      _isConnected = true;
      _reconnectAttempts = 0;
      _reconnectTimer?.cancel();
      print('WebSocket connected successfully');
    } else if (currentState == 'disconnected') {
      _isConnected = false;
      print('WebSocket disconnected');
      _scheduleReconnect();
    }
  }

  /// Error handler
  void _onError(String message, int? code, dynamic e) {
    print('WebSocket error: $message (Code: $code)');
    _isConnected = false;
    _scheduleReconnect();
  }

  /// Subscription success handler
  void _onSubscriptionSucceeded(String channelName, dynamic data) {
    print('Successfully subscribed to channel: $channelName');
  }

  /// General event handler
  void _onEvent(PusherEvent event) {
    print(
        'WebSocket event received: ${event.eventName} on ${event.channelName}');
  }

  /// Decryption failure handler
  void _onDecryptionFailure(String event, String reason) {
    print('WebSocket decryption failed for event $event: $reason');
  }

  /// Member added handler (for presence channels)
  void _onMemberAdded(String channelName, PusherMember member) {
    print('Member added to $channelName: ${member.userId}');
  }

  /// Member removed handler (for presence channels)
  void _onMemberRemoved(String channelName, PusherMember member) {
    print('Member removed from $channelName: ${member.userId}');
  }

  /// Subscription error handler
  void _onSubscriptionError(String message, dynamic e) {
    print('WebSocket subscription error: $message');
  }

  /// Schedule reconnection attempt
  void _scheduleReconnect() {
    if (_reconnectAttempts >= _maxReconnectAttempts) {
      print('Max reconnection attempts reached. Stopping reconnection.');
      return;
    }

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(_reconnectDelay, () {
      _reconnectAttempts++;
      print(
          'Attempting to reconnect (attempt $_reconnectAttempts/$_maxReconnectAttempts)');
      _reconnect();
    });
  }

  /// Attempt to reconnect
  Future<void> _reconnect() async {
    try {
      await pusher.connect();
      print('Reconnection attempt completed');
    } catch (e) {
      print('Reconnection failed: $e');
      _scheduleReconnect();
    }
  }

  /// Check if WebSocket is connected
  bool get isConnected => _isConnected;

  /// Disconnect and cleanup
  Future<void> disconnect() async {
    try {
      _reconnectTimer?.cancel();
      await pusher.disconnect();
      _isConnected = false;
      print('WebSocket disconnected successfully');
    } catch (e) {
      print('Error disconnecting WebSocket: $e');
    }
  }

  /// Dispose resources
  void dispose() {
    _reconnectTimer?.cancel();
    _reportVerifiedController.close();
    _systemNotificationController.close();
    _forumMessageController.close();
    disconnect();
  }

  /// Unsubscribe from a channel
  Future<void> unsubscribeFromChannel(String channelName) async {
    try {
      await pusher.unsubscribe(channelName: channelName);
      print('Unsubscribed from channel: $channelName');
    } catch (e) {
      print('Error unsubscribing from channel $channelName: $e');
    }
  }

  /// Get connection info for debugging
  Map<String, dynamic> getConnectionInfo() {
    return {
      'isConnected': _isConnected,
      'reconnectAttempts': _reconnectAttempts,
      'appKey': _reverbAppKey,
      'cluster': _cluster,
    };
  }
}
