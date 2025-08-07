import 'package:ricknmorty/model/characterModel.dart';

class LocationState {}

class LocationLoading extends LocationState {}

class LocationInitial extends LocationState {}

class LocationLoaded extends LocationState {
  final List<Location> locations;
  final int currentPage;
  final bool hasReachedEnd;
  final int totalepisode;
  LocationLoaded(
    this.locations,
    this.currentPage,
    this.hasReachedEnd,
    this.totalepisode,
  );
}

class LocationError extends LocationState {
  final String e;
  LocationError(this.e);
}
