part of 'surah_detail_bloc.dart';

abstract class SurahDetailEvent extends Equatable {
  const SurahDetailEvent();

  @override
  List<Object?> get props => [];
}

class SurahDetailLoadRequested extends SurahDetailEvent {
  final int surahNumber;
  
  const SurahDetailLoadRequested(this.surahNumber);

  @override
  List<Object?> get props => [surahNumber];
}

class SurahDetailTranslationToggled extends SurahDetailEvent {
  const SurahDetailTranslationToggled();
}
