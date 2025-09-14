import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import '../config.dart';

class CallService {
  // This is a simplified CallService that wraps Agora initialization.
  // You must add AGORA_APP_ID in lib/config.dart before use.

  Future<void> initialize() async {
    await AgoraRtcEngine.create(AGORA_APP_ID);
    await AgoraRtcEngine.enableVideo();
  }

  Future<int> joinChannel(String token, String channelName, int uid) async {
    return await AgoraRtcEngine.joinChannel(token, channelName, null, uid);
  }

  Future<void> leaveChannel() async {
    await AgoraRtcEngine.leaveChannel();
  }
}
