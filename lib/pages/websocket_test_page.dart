import 'package:flutter/material.dart';
import 'package:astacala_rescue_mobile/core/services/websocket_service.dart';

class WebSocketTestPage extends StatefulWidget {
  const WebSocketTestPage({super.key});

  @override
  _WebSocketTestPageState createState() => _WebSocketTestPageState();
}

class _WebSocketTestPageState extends State<WebSocketTestPage> {
  final WebSocketService _webSocketService = WebSocketService();
  final List<String> _messages = [];
  bool _isConnected = false;

  @override
  void initState() {
    super.initState();
    _initializeWebSocket();
  }

  Future<void> _initializeWebSocket() async {
    try {
      // Listen to different event streams
      _webSocketService.systemNotificationStream.listen((event) {
        setState(() {
          _messages.add('📢 System: ${event['title']} - ${event['message']}');
        });
      });

      _webSocketService.reportVerifiedStream.listen((event) {
        setState(() {
          _messages.add('✅ Report Verified: ID ${event['report_id']}');
        });
      });

      _webSocketService.forumMessageStream.listen((event) {
        setState(() {
          _messages.add('💬 Forum: New message received');
        });
      });

      // Initialize WebSocket connection
      await _webSocketService.initialize();

      // Subscribe to channels
      await _webSocketService.subscribeToNotificationChannels();
      await _webSocketService.subscribeToUserChannel(1); // Test with user ID 1

      setState(() {
        _isConnected = _webSocketService.isConnected;
        _messages.add('🔗 WebSocket connected successfully');
      });
    } catch (e) {
      setState(() {
        _messages.add('❌ Error: $e');
      });
    }
  }

  @override
  void dispose() {
    _webSocketService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WebSocket Test'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: _isConnected ? Colors.green[100] : Colors.red[100],
            width: double.infinity,
            child: Text(
              _isConnected ? '🟢 Connected to WebSocket' : '🔴 Not Connected',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: _isConnected ? Colors.green[800] : Colors.red[800],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Connection Info: ${_webSocketService.getConnectionInfo()}',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ),
          Expanded(
            child: _messages.isEmpty
                ? const Center(
                    child: Text(
                      'Waiting for WebSocket events...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        child: ListTile(
                          title: Text(_messages[index]),
                          leading: const Icon(Icons.message, color: Colors.blue),
                          subtitle: Text(
                            DateTime.now().toString(),
                            style: const TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _messages.add('🔄 Checking connection status...');
            _isConnected = _webSocketService.isConnected;
          });
        },
        tooltip: 'Refresh Status',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
