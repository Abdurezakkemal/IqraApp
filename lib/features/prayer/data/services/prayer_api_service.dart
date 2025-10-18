import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prayer_model.dart';

class PrayerApiService {
  static const String baseUrl = 'http://api.aladhan.com/v1';

  Future<PrayerData> getPrayerTimesByCoordinates(double latitude, double longitude) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/timings?latitude=$latitude&longitude=$longitude&method=2'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return PrayerData.fromJson(data['data']);
      } else {
        throw Exception('Failed to load prayer times');
      }
    } catch (e) {
      throw Exception('Error fetching prayer times: $e');
    }
  }

  // Keep the old method for backward compatibility (fallback)
  Future<PrayerData> getPrayerTimes(String city, String country) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/timingsByCity?city=$city&country=$country&method=2'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return PrayerData.fromJson(data['data']);
      } else {
        throw Exception('Failed to load prayer times');
      }
    } catch (e) {
      throw Exception('Error fetching prayer times: $e');
    }
  }
}
