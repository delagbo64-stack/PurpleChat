import 'dart:io';
import 'package:flutter/material.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/voice_recorder.dart';
import '../services/firestore_service.dart';
import '../services/storage_service.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String title;
  ChatScreen({required this.chatId, this.title = 'Chat'});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _ctl = TextEditingController();
  final _fs = FirestoreService();
  final _storage = StorageService();

  void _sendText() {
    final text = _ctl.text.trim();
    if (text.isEmpty) return;
    _fs.sendMessage(widget.chatId, {
      'type': 'text',
      'text': text,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'senderId': 'local-user',
    });
    _ctl.clear();
  }

  void _onVoiceRecorded(File file) async {
    final url = await _storage.uploadFile(file, 'voices');
    _fs.sendMessage(widget.chatId, {
      'type': 'voice',
      'audioUrl': url,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'senderId': 'local-user',
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Expanded(child: Center(child: Text('Messages will stream here (implement UI to listen to Firestore)'))),
          Row(
            children: [
              Expanded(child: TextField(controller: _ctl, decoration: InputDecoration(hintText: 'Message...'))),
              IconButton(icon: Icon(Icons.send), onPressed: _sendText),
            ],
          ),
          VoiceRecorder(onRecorded: _onVoiceRecorded),
        ],
      ),
    );
  }
}
