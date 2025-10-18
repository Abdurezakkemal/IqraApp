import 'package:iqra_app/features/prayer/data/models/prayer_model.dart';
import 'package:iqra_app/features/prayer/data/services/prayer_api_service.dart';
import 'package:iqra_app/core/services/location_service.dart';

class PrayerRepository {
  final PrayerApiService api;
  final LocationService locationService;

  PrayerRepository({required this.api, required this.locationService});

  Future<PrayerData> getPrayerTimesByLocation() async {
    try {
      final position = await locationService.getCurrentLocation();
      return await api.getPrayerTimesByCoordinates(position.latitude, position.longitude);
    } catch (e) {
      // Fallback to Addis Ababa, Ethiopia if location fails
      return await api.getPrayerTimes('Addis Ababa', 'Ethiopia');
    }
  }

  Future<PrayerData> getPrayerTimesByCity(String city, String country) async {
    return await api.getPrayerTimes(city, country);
  }
}
