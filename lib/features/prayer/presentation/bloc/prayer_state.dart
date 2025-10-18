part of 'prayer_bloc.dart';

abstract class PrayerState extends Equatable {
  const PrayerState();

  @override
  List<Object> get props => [];
}

class PrayerInitial extends PrayerState {}

class PrayerLoading extends PrayerState {}

class PrayerLoaded extends PrayerState {
  final PrayerData prayerData;

  const PrayerLoaded({required this.prayerData});

  @override
  List<Object> get props => [prayerData];
}

class PrayerError extends PrayerState {
  final String message;

  const PrayerError({required this.message});

  @override
  List<Object> get props => [message];
}
