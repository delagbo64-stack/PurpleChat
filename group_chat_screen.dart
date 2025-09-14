import 'package:flutter/material.dart';
import 'chat_screen.dart';

class GroupChatScreen extends StatelessWidget {
  final String groupId;
  GroupChatScreen({required this.groupId});

  @override
  Widget build(BuildContext context) {
    return ChatScreen(chatId: 'group_\$groupId', title: 'Group: \$groupId');
  }
}
