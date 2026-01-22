import 'dart:convert';
import 'package:http/http.dart' as http;

class PodcastService {
  static const String _baseUrl = 'https://api.jollypodcast.net/api/podcasts';

  // Fetch podcasts from API
  static Future<List<Map<String, dynamic>>> fetchPodcasts() async {
    final response = await http.get(
      Uri.parse(_baseUrl),
      headers: {
        'accept': 'application/json',
        // Add token later if required
        // 'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // Assuming API returns: { "data": [ { "title": ..., "thumbnail": ... }, ... ] }
      return List<Map<String, dynamic>>.from(data['data']);
    } else {
      throw Exception('Failed to fetch podcasts');
    }
  }
}
