import 'package:iqra_app/features/quran/data/models/surah_model.dart';
import 'package:iqra_app/features/quran/data/models/ayah_model.dart';
import 'package:iqra_app/features/quran/data/services/quran_api_service.dart';

class QuranRepository {
  final QuranApiService api;

  QuranRepository({required this.api});

  Future<List<Surah>> getSurahs() async {
    return await api.getAllSurahs();
  }

  Future<SurahWithAyahs> getSurahWithAyahs(int surahNumber) async {
    return await api.getSurahWithAyahs(surahNumber);
  }

  Future<SurahWithAyahs> getSurahWithTranslation(int surahNumber) async {
    return await api.getSurahWithTranslation(surahNumber);
  }
}
