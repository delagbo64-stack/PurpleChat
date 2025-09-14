import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';

class VoiceRecorder extends StatefulWidget {
  final Function(File file) onRecorded;
  VoiceRecorder({required this.onRecorded});

  @override
  _VoiceRecorderState createState() => _VoiceRecorderState();
}

class _VoiceRecorderState extends State<VoiceRecorder> {
  final recorder = FlutterSoundRecorder();
  bool recording = false;
  String? filePath;

  @override
  void initState() {
    super.initState();
    openRecorder();
  }

  Future<void> openRecorder() async {
    await recorder.openRecorder();
  }

  @override
  void dispose() {
    recorder.closeRecorder();
    super.dispose();
  }

  Future<void> start() async {
    final dir = await getTemporaryDirectory();
    filePath = '\${dir.path}/rec_\${DateTime.now().millisecondsSinceEpoch}.aac';
    await recorder.startRecorder(toFile: filePath, codec: Codec.aacADTS);
    setState(() => recording = true);
  }

  Future<void> stop() async {
    await recorder.stopRecorder();
    setState(() => recording = false);
    if (filePath != null) widget.onRecorded(File(filePath!));
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      child: Text(recording ? 'Stop & Send' : 'Record Voice'),
      onPressed: recording ? stop : start,
    );
  }
}
