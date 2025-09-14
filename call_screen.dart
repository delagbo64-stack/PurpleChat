import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/call_service.dart';

class CallScreen extends StatefulWidget {
  final String channelId;
  CallScreen({required this.channelId});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  final CallService _callService = CallService();
  bool joined = false;

  @override
  void initState() {
    super.initState();
    _initCall();
  }

  Future<void> _initCall() async {
    await [Permission.camera, Permission.microphone].request();
    await _callService.initialize();
    // NOTE: obtain token from your server or use temporary token
    await _callService.joinChannel(null, widget.channelId, 0);
    setState(() => joined = true);
  }

  @override
  void dispose() {
    _callService.leaveChannel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Call: \${widget.channelId}')),
      body: Center(child: Text(joined ? 'In call (Agora video rendering views not configured here)' : 'Joining call...')),
    );
  }
}
