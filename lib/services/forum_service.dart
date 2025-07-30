// package:astacala_rescue_mobile/services/forum_service.dart

import 'dart:convert';
import 'package:astacala_rescue_mobile/models/forum_message_model.dart';
import 'package:astacala_rescue_mobile/services/http_client_service.dart';
import 'package:flutter/foundation.dart';

class ForumService {
  final HttpClientService _httpClient = HttpClientService();

  /// Get all forum messages for a disaster report
  Future<List<ForumMessageModel>> getForumMessages(int disasterReportId) async {
    try {
      final response =
          await _httpClient.get('/disasters/$disasterReportId/forum');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final data = jsonData['data'];

        if (data is Map && data['data'] is List) {
          // Handle paginated response
          final messages = data['data'] as List;
          return messages
              .map((json) => ForumMessageModel.fromJson(json))
              .toList();
        } else if (data is List) {
          // Handle direct array response
          return data.map((json) => ForumMessageModel.fromJson(json)).toList();
        } else {
          debugPrint(
              'Unexpected forum messages response format: ${data.runtimeType}');
          return [];
        }
      } else {
        throw Exception(
            'Failed to load forum messages: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error in getForumMessages: $e');
      rethrow;
    }
  }

  /// Post a new message
  Future<ForumMessageModel> postMessage({
    required int disasterReportId,
    required String message,
    int? parentMessageId,
    String messageType = 'text',
    String priorityLevel = 'normal',
  }) async {
    try {
      final body = {
        'message': message,
        'message_type': messageType,
        'priority_level': priorityLevel,
        if (parentMessageId != null) 'parent_message_id': parentMessageId,
      };

      final response = await _httpClient.post(
        '/disasters/$disasterReportId/forum',
        body: json.encode(body),
      );

      if (response.statusCode == 201) {
        final jsonData = json.decode(response.body);
        final newMessage = ForumMessageModel.fromJson(jsonData['data']);
        return newMessage;
      } else {
        final errorData = json.decode(response.body);
        final errorMessage = errorData['message'] ?? 'Failed to post message';
        throw Exception(errorMessage);
      }
    } catch (e) {
      debugPrint('ForumService: Error posting message: $e');
      rethrow;
    }
  }

  /// Update an existing message
  Future<ForumMessageModel> updateMessage({
    required int disasterReportId,
    required int messageId,
    required String message,
  }) async {
    try {
      final body = {'message': message};

      final response = await _httpClient.put(
        '/disasters/$disasterReportId/forum/$messageId',
        body: json.encode(body),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return ForumMessageModel.fromJson(jsonData['data']);
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to update message');
      }
    } catch (e) {
      debugPrint('Error in updateMessage: $e');
      rethrow;
    }
  }

  /// Delete a message
  Future<void> deleteMessage({
    required int disasterReportId,
    required int messageId,
  }) async {
    try {
      final response = await _httpClient.delete(
        '/disasters/$disasterReportId/forum/$messageId',
      );

      if (response.statusCode != 200) {
        final errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to delete message');
      }
    } catch (e) {
      debugPrint('Error in deleteMessage: $e');
      rethrow;
    }
  }

  /// Mark messages as read
  Future<void> markMessagesAsRead({
    required int disasterReportId,
    required List<int> messageIds,
  }) async {
    try {
      final body = {'message_ids': messageIds};

      final response = await _httpClient.post(
        '/disasters/$disasterReportId/forum/mark-read',
        body: json.encode(body),
      );

      if (response.statusCode != 200) {
        final errorData = json.decode(response.body);
        throw Exception(
            errorData['message'] ?? 'Failed to mark messages as read');
      }
    } catch (e) {
      debugPrint('Error in markMessagesAsRead: $e');
      rethrow;
    }
  }

  /// Get forum statistics
  Future<Map<String, dynamic>> getForumStatistics(int disasterReportId) async {
    try {
      final response = await _httpClient
          .get('/disasters/$disasterReportId/forum/statistics');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return jsonData['data'] as Map<String, dynamic>;
      } else {
        throw Exception(
            'Failed to load forum statistics: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error in getForumStatistics: $e');
      rethrow;
    }
  }

  /// Poll for new messages (simple polling for real-time updates)
  Future<List<ForumMessageModel>> pollForNewMessages({
    required int disasterReportId,
    required DateTime lastCheckTime,
  }) async {
    try {
      // For now, we'll get all messages and filter client-side
      // In a production environment, you'd want the API to support filtering by timestamp
      final allMessages = await getForumMessages(disasterReportId);

      // Filter messages created after the last check time
      return allMessages
          .where((message) => message.createdAt.isAfter(lastCheckTime))
          .toList();
    } catch (e) {
      debugPrint('Error in pollForNewMessages: $e');
      return [];
    }
  }
}
