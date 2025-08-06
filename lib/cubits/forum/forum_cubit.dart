// package:astacala_rescue_mobile/cubits/forum/forum_cubit.dart

import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:astacala_rescue_mobile/models/forum_message_model.dart';
import 'package:astacala_rescue_mobile/services/forum_service.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

// States
abstract class ForumState extends Equatable {
  const ForumState();

  @override
  List<Object?> get props => [];
}

class ForumInitial extends ForumState {}

class ForumLoading extends ForumState {}

class ForumLoaded extends ForumState {
  final List<ForumMessageModel> messages;
  final Map<String, dynamic>? statistics;
  final bool isRefreshing;

  const ForumLoaded({
    required this.messages,
    this.statistics,
    this.isRefreshing = false,
  });

  @override
  List<Object?> get props => [messages, statistics, isRefreshing];

  ForumLoaded copyWith({
    List<ForumMessageModel>? messages,
    Map<String, dynamic>? statistics,
    bool? isRefreshing,
  }) {
    return ForumLoaded(
      messages: messages ?? this.messages,
      statistics: statistics ?? this.statistics,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

class ForumError extends ForumState {
  final String message;

  const ForumError({required this.message});

  @override
  List<Object> get props => [message];
}

class ForumMessagePosting extends ForumState {
  final List<ForumMessageModel> messages;

  const ForumMessagePosting({required this.messages});

  @override
  List<Object> get props => [messages];
}

class ForumMessagePosted extends ForumState {
  final List<ForumMessageModel> messages;
  final ForumMessageModel newMessage;

  const ForumMessagePosted({
    required this.messages,
    required this.newMessage,
  });

  @override
  List<Object> get props => [messages, newMessage];
}

// Cubit
class ForumCubit extends Cubit<ForumState> {
  final ForumService _forumService;
  final int disasterReportId;
  Timer? _pollTimer;
  DateTime _lastCheckTime = DateTime.now();

  ForumCubit({
    required ForumService forumService,
    required this.disasterReportId,
  })  : _forumService = forumService,
        super(ForumInitial());

  /// Load forum messages
  Future<void> loadMessages() async {
    emit(ForumLoading());

    try {
      final messages = await _forumService.getForumMessages(disasterReportId);
      final statistics =
          await _forumService.getForumStatistics(disasterReportId);

      _lastCheckTime = DateTime.now();
      emit(ForumLoaded(messages: messages, statistics: statistics));

      // Start polling for new messages
      _startPolling();
    } catch (e) {
      emit(ForumError(message: 'Gagal memuat pesan forum: ${e.toString()}'));
    }
  }

  /// Refresh messages
  Future<void> refreshMessages() async {
    if (state is ForumLoaded) {
      final currentState = state as ForumLoaded;
      emit(currentState.copyWith(isRefreshing: true));

      try {
        final messages = await _forumService.getForumMessages(disasterReportId);
        final statistics =
            await _forumService.getForumStatistics(disasterReportId);

        _lastCheckTime = DateTime.now();
        emit(ForumLoaded(messages: messages, statistics: statistics));
      } catch (e) {
        emit(ForumError(message: 'Gagal memperbarui pesan: ${e.toString()}'));
      }
    } else {
      await loadMessages();
    }
  }

  /// Post a new message
  Future<void> postMessage({
    required String message,
    int? parentMessageId,
    String messageType = 'text',
    String priorityLevel = 'normal',
  }) async {
    // If state is loading, wait for it to complete or handle gracefully
    if (state is ForumLoading) {
      debugPrint('ForumCubit: State is loading, waiting for completion');
      // Wait for the loading to complete
      await Future.delayed(const Duration(milliseconds: 100));

      // Check again after waiting
      if (state is ForumLoading) {
        debugPrint(
            'ForumCubit: Still loading, proceeding with empty message list');
        // Create a temporary loaded state with empty messages to allow posting
        final tempMessages = <ForumMessageModel>[];
        emit(ForumMessagePosting(messages: tempMessages));

        try {
          await _forumService.postMessage(
            disasterReportId: disasterReportId,
            message: message,
            parentMessageId: parentMessageId,
            messageType: messageType,
            priorityLevel: priorityLevel,
          );

          // Load all messages after posting to get the updated list
          await loadMessages();
          return;
        } catch (e) {
          debugPrint('ForumCubit: Error posting during loading state: $e');
          emit(ForumError(message: 'Gagal mengirim pesan: ${e.toString()}'));
          return;
        }
      }
    }

    if (state is ForumLoaded) {
      final currentState = state as ForumLoaded;
      emit(ForumMessagePosting(messages: currentState.messages));

      try {
        final newMessage = await _forumService.postMessage(
          disasterReportId: disasterReportId,
          message: message,
          parentMessageId: parentMessageId,
          messageType: messageType,
          priorityLevel: priorityLevel,
        );

        // Add the new message to the list
        final updatedMessages = [...currentState.messages];

        if (parentMessageId != null) {
          // This is a reply - find the parent and add to its replies
          _addReplyToParent(updatedMessages, newMessage, parentMessageId);
        } else {
          // This is a top-level message
          updatedMessages.add(newMessage);
        }

        // Update statistics
        final statistics =
            await _forumService.getForumStatistics(disasterReportId);

        emit(ForumMessagePosted(
          messages: updatedMessages,
          newMessage: newMessage,
        ));

        // Transition back to loaded state
        emit(ForumLoaded(messages: updatedMessages, statistics: statistics));
      } catch (e) {
        debugPrint('ForumCubit: Error posting message: $e');
        emit(ForumError(message: 'Gagal mengirim pesan: ${e.toString()}'));
        // Return to previous state
        emit(currentState);
      }
    } else {
      debugPrint('ForumCubit: Invalid state for posting: ${state.runtimeType}');
      emit(const ForumError(message: 'Forum belum siap. Silakan coba lagi.'));
    }
  }

  /// Update a message
  Future<void> updateMessage({
    required int messageId,
    required String message,
  }) async {
    if (state is ForumLoaded) {
      final currentState = state as ForumLoaded;

      try {
        final updatedMessage = await _forumService.updateMessage(
          disasterReportId: disasterReportId,
          messageId: messageId,
          message: message,
        );

        // Update the message in the list
        final updatedMessages =
            _updateMessageInList(currentState.messages, updatedMessage);

        emit(ForumLoaded(
          messages: updatedMessages,
          statistics: currentState.statistics,
        ));
      } catch (e) {
        emit(ForumError(message: 'Gagal memperbarui pesan: ${e.toString()}'));
        emit(currentState);
      }
    }
  }

  /// Delete a message
  Future<void> deleteMessage(int messageId) async {
    if (state is ForumLoaded) {
      final currentState = state as ForumLoaded;

      try {
        await _forumService.deleteMessage(
          disasterReportId: disasterReportId,
          messageId: messageId,
        );

        // Remove the message from the list
        final updatedMessages =
            _removeMessageFromList(currentState.messages, messageId);

        // Update statistics
        final statistics =
            await _forumService.getForumStatistics(disasterReportId);

        emit(ForumLoaded(
          messages: updatedMessages,
          statistics: statistics,
        ));
      } catch (e) {
        emit(ForumError(message: 'Gagal menghapus pesan: ${e.toString()}'));
        emit(currentState);
      }
    }
  }

  /// Mark messages as read
  Future<void> markMessagesAsRead(List<int> messageIds) async {
    try {
      await _forumService.markMessagesAsRead(
        disasterReportId: disasterReportId,
        messageIds: messageIds,
      );

      // Update local state to mark messages as read
      if (state is ForumLoaded) {
        final currentState = state as ForumLoaded;
        final updatedMessages =
            _markMessagesAsRead(currentState.messages, messageIds);

        emit(ForumLoaded(
          messages: updatedMessages,
          statistics: currentState.statistics,
        ));
      }
    } catch (e) {
      debugPrint('Failed to mark messages as read: $e');
    }
  }

  /// Start polling for new messages
  void _startPolling() {
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      _pollForNewMessages();
    });
  }

  /// Poll for new messages
  Future<void> _pollForNewMessages() async {
    if (state is ForumLoaded) {
      try {
        final newMessages = await _forumService.pollForNewMessages(
          disasterReportId: disasterReportId,
          lastCheckTime: _lastCheckTime,
        );

        if (newMessages.isNotEmpty) {
          final currentState = state as ForumLoaded;
          final updatedMessages = [...currentState.messages, ...newMessages];

          // Update statistics
          final statistics =
              await _forumService.getForumStatistics(disasterReportId);

          _lastCheckTime = DateTime.now();
          emit(ForumLoaded(messages: updatedMessages, statistics: statistics));
        }
      } catch (e) {
        debugPrint('Polling error: $e');
      }
    }
  }

  /// Helper methods
  void _addReplyToParent(
      List<ForumMessageModel> messages, ForumMessageModel reply, int parentId) {
    for (int i = 0; i < messages.length; i++) {
      if (messages[i].id == parentId) {
        final updatedReplies = [...messages[i].replies, reply];
        messages[i] = messages[i].copyWith(replies: updatedReplies);
        return;
      }
      // Check nested replies recursively
      _addReplyToParent(messages[i].replies, reply, parentId);
    }
  }

  List<ForumMessageModel> _updateMessageInList(
      List<ForumMessageModel> messages, ForumMessageModel updatedMessage) {
    return messages.map((message) {
      if (message.id == updatedMessage.id) {
        return updatedMessage;
      } else if (message.replies.isNotEmpty) {
        return message.copyWith(
            replies: _updateMessageInList(message.replies, updatedMessage));
      }
      return message;
    }).toList();
  }

  List<ForumMessageModel> _removeMessageFromList(
      List<ForumMessageModel> messages, int messageId) {
    return messages.where((message) => message.id != messageId).map((message) {
      if (message.replies.isNotEmpty) {
        return message.copyWith(
            replies: _removeMessageFromList(message.replies, messageId));
      }
      return message;
    }).toList();
  }

  List<ForumMessageModel> _markMessagesAsRead(
      List<ForumMessageModel> messages, List<int> messageIds) {
    return messages.map((message) {
      if (messageIds.contains(message.id)) {
        final updatedMessage = message.copyWith(isRead: true);
        if (message.replies.isNotEmpty) {
          return updatedMessage.copyWith(
              replies: _markMessagesAsRead(message.replies, messageIds));
        }
        return updatedMessage;
      } else if (message.replies.isNotEmpty) {
        return message.copyWith(
            replies: _markMessagesAsRead(message.replies, messageIds));
      }
      return message;
    }).toList();
  }

  @override
  Future<void> close() {
    _pollTimer?.cancel();
    return super.close();
  }
}
