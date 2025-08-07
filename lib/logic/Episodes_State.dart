import 'package:ricknmorty/model/characterModel.dart';

class EpisodesState {}

class EpisodesLoading extends EpisodesState {}

class EpisodesInitial extends EpisodesState {}

class EpisodesLoaded extends EpisodesState {
  final List<Episodes> episodes;
  final int currentPage;
  final bool hasReachedEnd;
  final int totalepisode;
  EpisodesLoaded(
    this.episodes,
    this.currentPage,
    this.hasReachedEnd,
    this.totalepisode,
  );
}

class EpisodesError extends EpisodesState {
  final String e;
  EpisodesError(this.e);
}
