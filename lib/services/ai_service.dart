import 'dart:convert';
import 'package:http/http.dart' as http;

// Simple OpenAI integration placeholder. Add your API key in secrets.dart
import '../secrets.dart';

class AIService {
  final String _base = 'https://api.openai.com/v1/chat/completions';

  Future<String> sendMessage(String message) async {
    final body = {
      'model': 'gpt-4o-mini', // replace if needed
      'messages': [{'role': 'user', 'content': message}],
      'max_tokens': 600,
    };
    final res = await http.post(Uri.parse(_base), headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer \$OPENAI_API_KEY'
    }, body: jsonEncode(body));

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      try {
        return data['choices'][0]['message']['content'] as String;
      } catch (e) {
        return 'No content in response';
      }
    } else {
      return 'Error: \${res.statusCode} - \${res.body}';
    }
  }
}
