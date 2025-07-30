// package:astacala_rescue_mobile/models/forum_message_model.dart

class ForumMessageModel {
  final int? id;
  final int disasterReportId;
  final int userId;
  final int? parentMessageId;
  final String userName;
  final String userImageUrl;
  final String timestamp;
  final String message;
  final String messageType;
  final String priorityLevel;
  final bool isRead;
  final DateTime? editedAt;
  final DateTime createdAt;
  final List<ForumMessageModel> replies;

  ForumMessageModel({
    this.id,
    required this.disasterReportId,
    required this.userId,
    this.parentMessageId,
    required this.userName,
    required this.userImageUrl,
    required this.timestamp,
    required this.message,
    this.messageType = 'text',
    this.priorityLevel = 'normal',
    this.isRead = false,
    this.editedAt,
    required this.createdAt,
    this.replies = const [],
  });

  factory ForumMessageModel.fromJson(Map<String, dynamic> json) {
    return ForumMessageModel(
      id: json['id'],
      disasterReportId: json['disaster_report_id'],
      userId: json['user_id'],
      parentMessageId: json['parent_message_id'],
      userName: json['user']?['name'] ?? 'Unknown User',
      userImageUrl: json['user']?['avatar_url'] ?? '',
      timestamp: _formatTimestamp(json['created_at']),
      message: json['message'] ?? '',
      messageType: json['message_type'] ?? 'text',
      priorityLevel: json['priority_level'] ?? 'normal',
      isRead: json['is_read'] ?? false,
      editedAt:
          json['edited_at'] != null ? DateTime.parse(json['edited_at']) : null,
      createdAt: DateTime.parse(json['created_at']),
      replies: (json['replies'] as List<dynamic>?)
              ?.map((reply) => ForumMessageModel.fromJson(reply))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'disaster_report_id': disasterReportId,
      'user_id': userId,
      'parent_message_id': parentMessageId,
      'message': message,
      'message_type': messageType,
      'priority_level': priorityLevel,
      'is_read': isRead,
      'edited_at': editedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  static String _formatTimestamp(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inMinutes < 1) {
        return 'Baru saja';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes} menit yang lalu';
      } else if (difference.inHours < 24) {
        return '${difference.inHours} jam yang lalu';
      } else {
        return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')} WIB';
      }
    } catch (e) {
      return timestamp;
    }
  }

  bool get isEmergency => priorityLevel == 'emergency';
  bool get isHighPriority =>
      priorityLevel == 'high' || priorityLevel == 'emergency';
  bool get isEdited => editedAt != null;

  ForumMessageModel copyWith({
    int? id,
    int? disasterReportId,
    int? userId,
    int? parentMessageId,
    String? userName,
    String? userImageUrl,
    String? timestamp,
    String? message,
    String? messageType,
    String? priorityLevel,
    bool? isRead,
    DateTime? editedAt,
    DateTime? createdAt,
    List<ForumMessageModel>? replies,
  }) {
    return ForumMessageModel(
      id: id ?? this.id,
      disasterReportId: disasterReportId ?? this.disasterReportId,
      userId: userId ?? this.userId,
      parentMessageId: parentMessageId ?? this.parentMessageId,
      userName: userName ?? this.userName,
      userImageUrl: userImageUrl ?? this.userImageUrl,
      timestamp: timestamp ?? this.timestamp,
      message: message ?? this.message,
      messageType: messageType ?? this.messageType,
      priorityLevel: priorityLevel ?? this.priorityLevel,
      isRead: isRead ?? this.isRead,
      editedAt: editedAt ?? this.editedAt,
      createdAt: createdAt ?? this.createdAt,
      replies: replies ?? this.replies,
    );
  }
}
