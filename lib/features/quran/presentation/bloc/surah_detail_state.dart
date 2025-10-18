part of 'surah_detail_bloc.dart';

enum SurahDetailStatus { initial, loading, success, failure }

class SurahDetailState extends Equatable {
  final SurahDetailStatus status;
  final SurahWithAyahs? arabicSurah;
  final SurahWithAyahs? englishSurah;
  final int? surahNumber;
  final bool showTranslation;
  final String? errorMessage;

  const SurahDetailState({
    required this.status,
    required this.arabicSurah,
    required this.englishSurah,
    required this.surahNumber,
    required this.showTranslation,
    required this.errorMessage,
  });

  const SurahDetailState.initial()
      : status = SurahDetailStatus.initial,
        arabicSurah = null,
        englishSurah = null,
        surahNumber = null,
        showTranslation = false,
        errorMessage = null;

  SurahDetailState copyWith({
    SurahDetailStatus? status,
    SurahWithAyahs? arabicSurah,
    SurahWithAyahs? englishSurah,
    int? surahNumber,
    bool? showTranslation,
    String? errorMessage,
  }) {
    return SurahDetailState(
      status: status ?? this.status,
      arabicSurah: arabicSurah ?? this.arabicSurah,
      englishSurah: englishSurah ?? this.englishSurah,
      surahNumber: surahNumber ?? this.surahNumber,
      showTranslation: showTranslation ?? this.showTranslation,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status, 
    arabicSurah, 
    englishSurah, 
    surahNumber, 
    showTranslation, 
    errorMessage
  ];
}
