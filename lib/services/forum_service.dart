// package:astacala_rescue_mobile/services/forum_service.dart

import 'package:astacala_rescue_mobile/models/forum_message_model.dart';
import 'package:astacala_rescue_mobile/services/api_service.dart';
import 'package:flutter/foundation.dart';

class ForumService {
  /// Get all forum messages for a disaster report
  Future<List<ForumMessageModel>> getForumMessages(int disasterReportId) async {
    try {
      final response = await ApiService.getForumMessages(disasterReportId);

      final data = response['data'];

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
    } catch (e) {
      debugPrint('Error in getForumMessages: $e');
      rethrow;
    }
  }

  /// Get forum statistics for a report
  Future<Map<String, dynamic>> getForumStatistics(int disasterReportId) async {
    try {
      final response = await ApiService.getForumStatistics(disasterReportId);
      final data = response['data'];
      if (data is Map<String, dynamic>) {
        return data;
      }
      // Some endpoints may already return the payload at root
      return response;
    } catch (e) {
      debugPrint('Error in getForumStatistics: $e');
      rethrow;
    }
  }

  /// Mark messages as read
  Future<void> markMessagesAsRead({
    required int disasterReportId,
    required List<int> messageIds,
  }) async {
    try {
      await ApiService.markForumMessagesAsRead(
        disasterReportId: disasterReportId,
        messageIds: messageIds,
      );
    } catch (e) {
      debugPrint('Error in markMessagesAsRead: $e');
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
      final response = await ApiService.postForumMessage(
        disasterReportId: disasterReportId,
        message: message,
        parentMessageId: parentMessageId,
        messageType: messageType,
      );

      final newMessage = ForumMessageModel.fromJson(response['data']);
      return newMessage;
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
      final response = await ApiService.updateForumMessage(
        disasterReportId: disasterReportId,
        messageId: messageId,
        message: message,
      );

      return ForumMessageModel.fromJson(response['data']);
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
      await ApiService.deleteForumMessage(
        disasterReportId: disasterReportId,
        messageId: messageId,
      );
    } catch (e) {
      debugPrint('Error in deleteMessage: $e');
      rethrow;
    }
  }

  /// Like a message
  Future<void> likeMessage({
    required int disasterReportId,
    required int messageId,
  }) async {
    try {
      await ApiService.likeForumMessage(
        disasterReportId: disasterReportId,
        messageId: messageId,
      );
    } catch (e) {
      debugPrint('Error in likeMessage: $e');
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
