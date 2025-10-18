import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iqra_app/features/prayer/data/models/prayer_model.dart';
import 'package:iqra_app/features/prayer/data/repositories/prayer_repository.dart';

part 'prayer_event.dart';
part 'prayer_state.dart';

class PrayerBloc extends Bloc<PrayerEvent, PrayerState> {
  final PrayerRepository repository;

  PrayerBloc({required this.repository}) : super(PrayerInitial()) {
    on<FetchPrayerTimes>(_onFetchPrayerTimes);
  }

  Future<void> _onFetchPrayerTimes(FetchPrayerTimes event, Emitter<PrayerState> emit) async {
    emit(PrayerLoading());
    try {
      final prayerData = await repository.getPrayerTimesByLocation();
      emit(PrayerLoaded(prayerData: prayerData));
    } catch (e) {
      emit(PrayerError(message: e.toString()));
    }
  }
}
