import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ricknmorty/Services/ApiServices.dart';
import 'package:ricknmorty/logic/Episodes_State.dart';

class EpisodesCubit extends Cubit<EpisodesState> {
  bool isFinished = false;

  Apiservices api;

  EpisodesCubit(this.api) : super(EpisodesInitial());

  Future<void> getEpisodes(int page) async {
    emit(EpisodesLoading());
    try {
      final result = await api.getAllEpisodes(page);

      emit(
        EpisodesLoaded(
          result.episodes,
          page,
          result.info.next == null,
          result.info.count,
        ),
      );
    } catch (e) {
      emit(EpisodesError("Hata:$e"));
    }
  }

  void getNextPage() async {
    if (isFinished) {
      return;
    }
    isFinished = true;
    final currentState = state;

    if (currentState is EpisodesLoaded && currentState.hasReachedEnd) {
      print("has reach end");
      return;
    }

    if (currentState is EpisodesLoaded && !currentState.hasReachedEnd) {
      final nextPage = currentState.currentPage + 1;
      print(nextPage);

      try {
        final result = await api.getAllEpisodes(nextPage);

        emit(
          EpisodesLoaded(
            [...currentState.episodes, ...result.episodes],
            nextPage,
            result.info.next == null,
            result.info.count,
          ),
        );
      } catch (e) {
        emit(EpisodesError("Hata: $e"));
      }
    }
    isFinished = false;
  }
}
