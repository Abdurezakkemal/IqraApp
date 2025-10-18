import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iqra_app/features/quran/data/models/surah_model.dart';
import 'package:iqra_app/features/quran/data/repositories/quran_repository.dart';

part 'quran_event.dart';
part 'quran_state.dart';

class QuranBloc extends Bloc<QuranEvent, QuranState> {
  final QuranRepository repository;

  QuranBloc({required this.repository}) : super(const QuranState.initial()) {
    on<QuranLoadRequested>(_onLoad);
    on<QuranSearchChanged>(_onSearch);
  }

  Future<void> _onLoad(QuranLoadRequested event, Emitter<QuranState> emit) async {
    emit(state.copyWith(status: QuranStatus.loading, errorMessage: null));
    try {
      final surahs = await repository.getSurahs();
      emit(state.copyWith(
        status: QuranStatus.success,
        surahs: surahs,
        filtered: surahs,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: QuranStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  void _onSearch(QuranSearchChanged event, Emitter<QuranState> emit) {
    final q = event.query.trim().toLowerCase();
    if (q.isEmpty) {
      emit(state.copyWith(filtered: state.surahs, query: ''));
      return;
    }
    final filtered = state.surahs.where((s) {
      return s.englishName.toLowerCase().contains(q) ||
             s.englishNameTranslation.toLowerCase().contains(q) ||
             s.name.contains(event.query) ||
             s.number.toString() == q;
    }).toList();
    emit(state.copyWith(filtered: filtered, query: event.query));
  }
}
