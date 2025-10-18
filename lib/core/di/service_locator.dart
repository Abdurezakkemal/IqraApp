import 'package:get_it/get_it.dart';
import '../../features/auth/data/auth_service.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/quran/data/services/quran_api_service.dart';
import '../../features/quran/data/repositories/quran_repository.dart';
import '../../features/quran/presentation/bloc/quran_bloc.dart';
import '../../features/quran/presentation/bloc/surah_detail_bloc.dart';
import '../../features/prayer/data/services/prayer_api_service.dart';
import '../../features/prayer/data/repositories/prayer_repository.dart';
import '../../features/prayer/presentation/bloc/prayer_bloc.dart';
import '../../features/notification/data/datasources/notification_local_data_source.dart';
import '../../features/notification/data/repositories/notification_repository_impl.dart';
import '../../features/notification/domain/repositories/notification_repository.dart';
import '../../features/notification/domain/usecases/get_notifications.dart';
import '../../features/notification/presentation/bloc/notification_bloc.dart';
import '../../core/services/location_service.dart';

final GetIt sl = GetIt.instance;

void setupServiceLocator() {
  // Register AuthService as a lazy singleton
  sl.registerLazySingleton<AuthService>(() => AuthService());

  // Register AuthBloc as a factory
  sl.registerFactory<AuthBloc>(() => AuthBloc(authService: sl<AuthService>()));

  // Quran: API service, repository, and BLoCs
  sl.registerLazySingleton<QuranApiService>(() => QuranApiService());
  sl.registerLazySingleton<QuranRepository>(() => QuranRepository(api: sl<QuranApiService>()));
  sl.registerFactory<QuranBloc>(() => QuranBloc(repository: sl<QuranRepository>()));
  sl.registerFactory<SurahDetailBloc>(() => SurahDetailBloc(repository: sl<QuranRepository>()));

  // Prayer: API service, repository, and BLoC
  sl.registerLazySingleton<PrayerApiService>(() => PrayerApiService());
  sl.registerLazySingleton<LocationService>(() => LocationService());
  sl.registerLazySingleton<PrayerRepository>(() => PrayerRepository(
    api: sl<PrayerApiService>(),
    locationService: sl<LocationService>(),
  ));
  sl.registerFactory<PrayerBloc>(() => PrayerBloc(repository: sl<PrayerRepository>()));

  // Notification: data source, repository, use case, and BLoC
  sl.registerLazySingleton<NotificationLocalDataSource>(() => NotificationLocalDataSourceImpl());
  sl.registerLazySingleton<NotificationRepository>(() => NotificationRepositoryImpl(
    localDataSource: sl<NotificationLocalDataSource>(),
  ));
  sl.registerLazySingleton<GetNotifications>(() => GetNotifications(sl<NotificationRepository>()));
  sl.registerFactory<NotificationBloc>(() => NotificationBloc(
    getNotifications: sl<GetNotifications>(),
    repository: sl<NotificationRepository>(),
  ));
}
