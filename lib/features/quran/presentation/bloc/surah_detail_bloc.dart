import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iqra_app/features/quran/data/models/ayah_model.dart';
import 'package:iqra_app/features/quran/data/repositories/quran_repository.dart';

part 'surah_detail_event.dart';
part 'surah_detail_state.dart';

class SurahDetailBloc extends Bloc<SurahDetailEvent, SurahDetailState> {
  final QuranRepository repository;

  SurahDetailBloc({required this.repository}) : super(const SurahDetailState.initial()) {
    on<SurahDetailLoadRequested>(_onLoad);
    on<SurahDetailTranslationToggled>(_onTranslationToggle);
  }

  Future<void> _onLoad(SurahDetailLoadRequested event, Emitter<SurahDetailState> emit) async {
    emit(state.copyWith(status: SurahDetailStatus.loading, errorMessage: null));
    try {
      // Load both Arabic and English versions
      final arabicSurah = await repository.getSurahWithAyahs(event.surahNumber);
      final englishSurah = await repository.getSurahWithTranslation(event.surahNumber);
      
      emit(state.copyWith(
        status: SurahDetailStatus.success,
        arabicSurah: arabicSurah,
        englishSurah: englishSurah,
        surahNumber: event.surahNumber,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: SurahDetailStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  void _onTranslationToggle(SurahDetailTranslationToggled event, Emitter<SurahDetailState> emit) {
    emit(state.copyWith(showTranslation: !state.showTranslation));
  }
}
