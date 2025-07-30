// package:astacala_rescue_mobile/screens/forum/forum_screen.dart

import 'package:astacala_rescue_mobile/cubits/forum/forum_cubit.dart';
import 'package:astacala_rescue_mobile/models/disaster_report_card_model.dart';
import 'package:astacala_rescue_mobile/models/forum_message_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForumScreen extends StatefulWidget {
  final DisasterReportCardModel report;

  const ForumScreen({super.key, required this.report});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  ForumMessageModel? _replyingTo;
  bool _isEmergencyMode = false;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _postMessage() async {
    if (_messageController.text.trim().isEmpty) {
      return;
    }

    final priorityLevel = _isEmergencyMode ? 'emergency' : 'normal';
    final messageType = _isEmergencyMode ? 'emergency' : 'text';

    try {
      await context.read<ForumCubit>().postMessage(
            message: _messageController.text.trim(),
            parentMessageId: _replyingTo?.id,
            messageType: messageType,
            priorityLevel: priorityLevel,
          );

      _messageController.clear();
      _replyingTo = null;
      _isEmergencyMode = false;
      FocusScope.of(context).unfocus();
    } catch (e) {
      // Show error to user
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengirim pesan: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }

    // Scroll to bottom after posting
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _replyToMessage(ForumMessageModel message) {
    setState(() {
      _replyingTo = message;
    });
    FocusScope.of(context).requestFocus();
  }

  void _cancelReply() {
    setState(() {
      _replyingTo = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.report.title),
        actions: [
          BlocBuilder<ForumCubit, ForumState>(
            builder: (context, state) {
              if (state is ForumLoaded && state.statistics != null) {
                final unreadCount =
                    state.statistics!['unread_messages'] as int? ?? 0;
                if (unreadCount > 0) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: Chip(
                      label: Text('$unreadCount baru'),
                      backgroundColor: Colors.red.shade100,
                      labelStyle: TextStyle(
                        color: Colors.red.shade800,
                        fontSize: 12,
                      ),
                    ),
                  );
                }
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Statistics bar
          _buildStatisticsBar(),

          // Messages list
          Expanded(
            child: BlocBuilder<ForumCubit, ForumState>(
              builder: (context, state) {
                if (state is ForumLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ForumError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          state.message,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () =>
                              context.read<ForumCubit>().loadMessages(),
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  );
                } else if (state is ForumLoaded) {
                  if (state.messages.isEmpty) {
                    return const Center(
                      child: Text(
                        'Belum ada pesan.\nMulai diskusi tentang bencana ini.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () =>
                        context.read<ForumCubit>().refreshMessages(),
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(8.0),
                      itemCount: state.messages.length,
                      itemBuilder: (context, index) {
                        return _MessageWidget(
                          message: state.messages[index],
                          onReply: _replyToMessage,
                          onEdit: (message, newText) {
                            context.read<ForumCubit>().updateMessage(
                                  messageId: message.id!,
                                  message: newText,
                                );
                          },
                          onDelete: (message) {
                            context
                                .read<ForumCubit>()
                                .deleteMessage(message.id!);
                          },
                        );
                      },
                    ),
                  );
                }

                return const SizedBox();
              },
            ),
          ),

          // Reply indicator
          if (_replyingTo != null) _buildReplyIndicator(),

          // Input field
          _buildMessageInputField(),
        ],
      ),
    );
  }

  Widget _buildStatisticsBar() {
    return BlocBuilder<ForumCubit, ForumState>(
      builder: (context, state) {
        if (state is ForumLoaded && state.statistics != null) {
          final stats = state.statistics!;
          final totalMessages = stats['total_messages'] as int? ?? 0;
          final activeUsers = stats['active_users'] as int? ?? 0;
          final emergencyMessages = stats['emergency_messages'] as int? ?? 0;

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.grey.shade100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                  icon: Icons.message,
                  label: 'Pesan',
                  value: totalMessages.toString(),
                ),
                _StatItem(
                  icon: Icons.people,
                  label: 'Aktif',
                  value: activeUsers.toString(),
                ),
                if (emergencyMessages > 0)
                  _StatItem(
                    icon: Icons.emergency,
                    label: 'Darurat',
                    value: emergencyMessages.toString(),
                    color: Colors.red,
                  ),
              ],
            ),
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildReplyIndicator() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Colors.blue.shade50,
      child: Row(
        children: [
          Icon(Icons.reply, color: Colors.blue.shade600),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Membalas ${_replyingTo!.userName}: ${_replyingTo!.message}',
              style: TextStyle(
                color: Colors.blue.shade600,
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            onPressed: _cancelReply,
            icon: const Icon(Icons.close),
            iconSize: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildMessageInputField() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -1),
            blurRadius: 4,
            color: Colors.black.withValues(alpha: 0.1),
          ),
        ],
      ),
      child: Row(
        children: [
          // Emergency mode toggle
          IconButton(
            onPressed: () {
              setState(() {
                _isEmergencyMode = !_isEmergencyMode;
              });
            },
            icon: Icon(
              Icons.emergency,
              color: _isEmergencyMode ? Colors.red : Colors.grey,
            ),
            tooltip: 'Mode Darurat',
          ),

          // Text input
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: _isEmergencyMode
                    ? 'Pesan darurat...'
                    : _replyingTo != null
                        ? 'Tulis balasan...'
                        : 'Tulis pesan...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: _isEmergencyMode
                      ? const BorderSide(color: Colors.red)
                      : BorderSide.none,
                ),
                filled: true,
                fillColor: _isEmergencyMode
                    ? Colors.red.shade50
                    : Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
              maxLines: null,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _postMessage(),
            ),
          ),

          const SizedBox(width: 8),

          // Send button
          BlocBuilder<ForumCubit, ForumState>(
            builder: (context, state) {
              final isPosting = state is ForumMessagePosting;
              final isLoading = state is ForumLoading;
              final canSend = !isPosting && !isLoading;
              
              return IconButton(
                onPressed: canSend ? _postMessage : null,
                icon: isPosting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(
                        Icons.send,
                        color: canSend
                            ? (_isEmergencyMode ? Colors.red : null)
                            : Colors.grey,
                      ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? color;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color ?? Colors.grey.shade600),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color ?? Colors.grey.shade800,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: color ?? Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}

// Enhanced message widget with interactive capabilities
class _MessageWidget extends StatefulWidget {
  final ForumMessageModel message;
  final Function(ForumMessageModel)? onReply;
  final Function(ForumMessageModel, String)? onEdit;
  final Function(ForumMessageModel)? onDelete;

  const _MessageWidget({
    required this.message,
    this.onReply,
    this.onEdit,
    this.onDelete,
  });

  @override
  State<_MessageWidget> createState() => _MessageWidgetState();
}

class _MessageWidgetState extends State<_MessageWidget> {
  bool _isEditing = false;
  late TextEditingController _editController;

  @override
  void initState() {
    super.initState();
    _editController = TextEditingController(text: widget.message.message);
  }

  @override
  void dispose() {
    _editController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
      if (_isEditing) {
        _editController.text = widget.message.message;
      }
    });
  }

  void _saveEdit() {
    if (widget.onEdit != null && _editController.text.trim().isNotEmpty) {
      widget.onEdit!(widget.message, _editController.text.trim());
      _toggleEdit();
    }
  }

  void _cancelEdit() {
    _editController.text = widget.message.message;
    _toggleEdit();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      elevation: widget.message.isHighPriority ? 4 : 1,
      color: widget.message.isEmergency
          ? Colors.red.shade50
          : widget.message.priorityLevel == 'high'
              ? Colors.orange.shade50
              : null,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Priority indicator
            if (widget.message.isHighPriority)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color:
                      widget.message.isEmergency ? Colors.red : Colors.orange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.message.isEmergency
                          ? Icons.emergency
                          : Icons.priority_high,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      widget.message.isEmergency
                          ? 'DARURAT'
                          : 'PRIORITAS TINGGI',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // User avatar
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey.shade300,
                  backgroundImage: widget.message.userImageUrl.isNotEmpty
                      ? NetworkImage(widget.message.userImageUrl)
                      : null,
                  child: widget.message.userImageUrl.isEmpty
                      ? Text(
                          widget.message.userName.isNotEmpty
                              ? widget.message.userName[0].toUpperCase()
                              : 'U',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        )
                      : null,
                ),
                const SizedBox(width: 12),

                // Message content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // User name and timestamp
                      Row(
                        children: [
                          Text(
                            widget.message.userName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          if (widget.message.isEdited) ...[
                            const SizedBox(width: 8),
                            Text(
                              '(diedit)',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ],
                      ),
                      Text(
                        widget.message.timestamp,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Message text (editable or display)
                      if (_isEditing)
                        Column(
                          children: [
                            TextField(
                              controller: _editController,
                              maxLines: null,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'Edit pesan...',
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: _cancelEdit,
                                  child: const Text('Batal'),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton(
                                  onPressed: _saveEdit,
                                  child: const Text('Simpan'),
                                ),
                              ],
                            ),
                          ],
                        )
                      else
                        Text(
                          widget.message.message,
                          style: const TextStyle(fontSize: 14),
                        ),
                    ],
                  ),
                ),
              ],
            ),

            // Action buttons
            if (!_isEditing)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    // Reply button
                    if (widget.onReply != null)
                      TextButton.icon(
                        onPressed: () => widget.onReply!(widget.message),
                        icon: const Icon(Icons.reply, size: 16),
                        label: const Text('Balas'),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.blue,
                          textStyle: const TextStyle(fontSize: 12),
                        ),
                      ),

                    const Spacer(),

                    // Edit button (only for own messages)
                    if (widget.onEdit != null)
                      IconButton(
                        onPressed: _toggleEdit,
                        icon: const Icon(Icons.edit, size: 16),
                        color: Colors.grey.shade600,
                        tooltip: 'Edit',
                      ),

                    // Delete button (only for own messages)
                    if (widget.onDelete != null)
                      IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Hapus Pesan'),
                              content: const Text(
                                  'Apakah Anda yakin ingin menghapus pesan ini?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Batal'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    widget.onDelete!(widget.message);
                                  },
                                  child: const Text('Hapus'),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Icons.delete, size: 16),
                        color: Colors.red.shade400,
                        tooltip: 'Hapus',
                      ),
                  ],
                ),
              ),

            // Display replies if any
            if (widget.message.replies.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 32.0, top: 12.0),
                child: Column(
                  children: widget.message.replies
                      .map((reply) => _MessageWidget(
                            message: reply,
                            onReply: widget.onReply,
                            onEdit: widget.onEdit,
                            onDelete: widget.onDelete,
                          ))
                      .toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
