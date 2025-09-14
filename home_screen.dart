import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import 'chat_screen.dart';
import 'purplebot_screen.dart';
import 'group_chat_screen.dart';

class HomeScreen extends StatelessWidget {
  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    return Scaffold(
      appBar: AppBar(
        title: Text('PurpleChat'),
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () => _auth.signOut().then((_) => Navigator.pushReplacementNamed(context, '/')),
          )
        ],
      ),
      body: Column(
        children: [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.chat_bubble)),
            title: Text('PurpleBot (AI)'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PurpleBotScreen())),
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.group)),
            title: Text('Sample Group Chat'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GroupChatScreen(groupId: 'demo-group'))),
          ),
          Expanded(child: Center(child: Text('Chats list goes here (implement as needed)'))),
        ],
      ),
    );
  }
}
