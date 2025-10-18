part of 'quran_bloc.dart';

abstract class QuranEvent extends Equatable {
  const QuranEvent();

  @override
  List<Object?> get props => [];
}

class QuranLoadRequested extends QuranEvent {
  const QuranLoadRequested();
}

class QuranSearchChanged extends QuranEvent {
  final String query;
  const QuranSearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}
