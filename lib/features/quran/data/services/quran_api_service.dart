import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/surah_model.dart';
import '../models/ayah_model.dart';

class QuranApiService {
  static const String baseUrl = 'https://api.alquran.cloud/v1';

  // Get all Surahs list
  Future<List<Surah>> getAllSurahs() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/surah'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> surahsJson = data['data'];
        
        return surahsJson.map((json) => Surah.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load surahs');
      }
    } catch (e) {
      throw Exception('Error fetching surahs: $e');
    }
  }

  // Get specific Surah by number
  Future<Surah> getSurah(int surahNumber) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/surah/$surahNumber'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Surah.fromJson(data['data']);
      } else {
        throw Exception('Failed to load surah');
      }
    } catch (e) {
      throw Exception('Error fetching surah: $e');
    }
  }

  // Get Surah with Ayahs (verses)
  Future<SurahWithAyahs> getSurahWithAyahs(int surahNumber, {String edition = 'ar.alafasy'}) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/surah/$surahNumber/$edition'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return SurahWithAyahs.fromJson(data['data']);
      } else {
        throw Exception('Failed to load surah with ayahs');
      }
    } catch (e) {
      throw Exception('Error fetching surah with ayahs: $e');
    }
  }

  // Get Surah with English translation
  Future<SurahWithAyahs> getSurahWithTranslation(int surahNumber) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/surah/$surahNumber/en.sahih'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return SurahWithAyahs.fromJson(data['data']);
      } else {
        throw Exception('Failed to load surah with translation');
      }
    } catch (e) {
      throw Exception('Error fetching surah with translation: $e');
    }
  }
}
