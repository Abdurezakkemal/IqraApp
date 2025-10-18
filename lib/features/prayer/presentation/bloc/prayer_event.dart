part of 'prayer_bloc.dart';

abstract class PrayerEvent extends Equatable {
  const PrayerEvent();

  @override
  List<Object> get props => [];
}

class FetchPrayerTimes extends PrayerEvent {
  const FetchPrayerTimes();

  @override
  List<Object> get props => [];
}
