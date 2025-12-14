import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, String?>> fetchDailyBibleVerse() async {
  final url =
      Uri.parse('https://beta.ourmanna.com/api/v1/get?format=json&order=daily');

  final response = await http.get(url);
  if (response.statusCode == 200) {
    final jsonResponse = json.decode(response.body);
    final verseData = jsonResponse['verse'] ?? {};
    final reference =
        verseData['details']['reference'] ?? 'Reference not available';
    final text = verseData['details']['text'] ?? 'Verse not available';
    return {
      'reference': reference,
      'text': text,
    };
  } else {
    throw Exception('Failed to load Bible verse');
  }
}
