import 'package:flutter/material.dart';
import '../services/purplebot_service.dart';
import '../widgets/chat_bubble.dart';

class PurpleBotScreen extends StatefulWidget {
  @override
  State<PurpleBotScreen> createState() => _PurpleBotScreenState();
}

class _PurpleBotScreenState extends State<PurpleBotScreen> {
  final _ctl = TextEditingController();
  final _bot = PurpleBotService();
  List<Map<String,String>> msgs = [];

  void _send() async {
    final txt = _ctl.text.trim();
    if (txt.isEmpty) return;
    setState((){ msgs.insert(0, {'from':'user','text':txt}); _ctl.clear(); });
    try {
      final res = await _bot.getResponse(txt);
      setState((){ msgs.insert(0, {'from':'bot','text':res}); });
    } catch (e) {
      setState((){ msgs.insert(0, {'from':'bot','text':'Error from PurpleBot: \$e'}); });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PurpleBot')),
      body: Column(
        children: [
          Expanded(child: ListView.builder(
            reverse: true,
            itemCount: msgs.length,
            itemBuilder: (_,i){
              final m = msgs[i];
              return ChatBubble(text: m['text'] ?? '', isMe: m['from']=='user');
            },
          )),
          Row(
            children: [
              Expanded(child: TextField(controller: _ctl, decoration: InputDecoration(hintText: 'Ask PurpleBot...'))),
              IconButton(icon: Icon(Icons.send), onPressed: _send)
            ],
          )
        ],
      ),
    );
  }
}
