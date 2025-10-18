part of 'quran_bloc.dart';

enum QuranStatus { initial, loading, success, failure }

class QuranState extends Equatable {
  final QuranStatus status;
  final List<Surah> surahs;
  final List<Surah> filtered;
  final String query;
  final String? errorMessage;

  const QuranState({
    required this.status,
    required this.surahs,
    required this.filtered,
    required this.query,
    required this.errorMessage,
  });

  const QuranState.initial()
      : status = QuranStatus.initial,
        surahs = const [],
        filtered = const [],
        query = '',
        errorMessage = null;

  QuranState copyWith({
    QuranStatus? status,
    List<Surah>? surahs,
    List<Surah>? filtered,
    String? query,
    String? errorMessage,
  }) {
    return QuranState(
      status: status ?? this.status,
      surahs: surahs ?? this.surahs,
      filtered: filtered ?? this.filtered,
      query: query ?? this.query,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, surahs, filtered, query, errorMessage];
}
