import 'dart:convert';
import 'package:http/http.dart' as http;
import 'ai_coach.dart';

/// Optional online adapter. It is intentionally not called in LOCAL mode.
/// Do not put a production API key in a distributable APK.
class GeminiCoach implements AiCoach {
  GeminiCoach({required this.apiKey});
  final String apiKey;

  @override
  Future<String> giveFeedback({
    required String exercise,
    required Map<String, Object?> measurements,
    String? transcript,
  }) async {
    if (apiKey.isEmpty) throw Exception('Gemini API key is not configured.');
    final prompt = '''
You are a supportive English and healthy voice practice coach.
Give concise, practical feedback. Do not diagnose medical conditions.
Do not recommend forcing a deeper pitch or speaking through pain.
Exercise: $exercise
Measurements: ${jsonEncode(measurements)}
Transcript: ${transcript ?? 'Not provided'}
Explain what can and cannot be inferred from these measurements.
''';
    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey',
    );
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {'parts': [{'text': prompt}]}
        ],
      }),
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Gemini request failed (${response.statusCode}).');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data['candidates']?[0]?['content']?['parts']?[0]?['text']?.toString()
        ?? 'No feedback was returned.';
  }
}
