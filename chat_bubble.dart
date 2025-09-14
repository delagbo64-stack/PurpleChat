import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  final String? imageUrl;
  final String? audioUrl;

  ChatBubble({required this.text, this.isMe=false, this.imageUrl, this.audioUrl});

  @override
  Widget build(BuildContext context) {
    final radius = Radius.circular(12);
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe ? Colors.deepPurpleAccent : Colors.purple[50],
          borderRadius: BorderRadius.only(
            topLeft: radius,
            topRight: radius,
            bottomLeft: isMe ? radius : Radius.circular(0),
            bottomRight: isMe ? Radius.circular(0) : radius,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imageUrl != null) ...[
              Image.network(imageUrl!),
              SizedBox(height: 8),
            ],
            if (audioUrl != null) ...[
              Text('[Voice message] - tap to play'),
              SizedBox(height: 8),
            ],
            Text(text, style: TextStyle(color: isMe ? Colors.white : Colors.black87)),
          ],
        ),
      ),
    );
  }
}
