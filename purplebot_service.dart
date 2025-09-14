import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';

class PurpleBotService {
  // Simple wrapper to call OpenAI's Chat Completion API (placeholder).
  // IMPORTANT: For production, route requests through a server to protect your API key.

  Future<String> getResponse(String prompt) async {
    final url = Uri.parse('https://api.openai.com/v1/chat/completions');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer \$OPENAI_API_KEY',
    };
    final body = jsonEncode({
      "model": "gpt-4o-mini", // change to your preferred model
      "messages": [
        {"role": "system", "content": "You are PurpleBot, a helpful assistant inside PurpleChat."},
        {"role": "user", "content": prompt}
      ],
      "max_tokens": 300
    });

    final res = await http.post(url, headers: headers, body: body);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final content = data['choices']?[0]?['message']?['content'] ?? '';
      return content;
    } else {
      throw Exception('PurpleBot API error: \${res.statusCode} - \${res.body}');
    }
  }
}
