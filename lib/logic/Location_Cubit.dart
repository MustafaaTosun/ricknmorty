import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ricknmorty/Services/ApiServices.dart';
import 'package:ricknmorty/logic/Location_State..dart';

class LocationCubit extends Cubit<LocationState> {
  bool isFinished = false;

  Apiservices api;

  LocationCubit(this.api) : super(LocationInitial());

  Future<void> getLocation(int page) async {
    emit(LocationLoading());
    try {
      final result = await api.getAllLocation(page);

      emit(
        LocationLoaded(
          result.locaitons,
          page,
          result.info.next == null,
          result.info.count,
        ),
      );
    } catch (e) {
      emit(LocationError("Hata:$e"));
    }
  }

  void getNextPage() async {
    if (isFinished) {
      return;
    }
    isFinished = true;
    final currentState = state;

    if (currentState is LocationLoaded && currentState.hasReachedEnd) {
      print("has reach end");
      return;
    }

    if (currentState is LocationLoaded && !currentState.hasReachedEnd) {
      final nextPage = currentState.currentPage + 1;
      print(nextPage);

      try {
        final result = await api.getAllLocation(nextPage);

        emit(
          LocationLoaded(
            [...currentState.locations, ...result.locaitons],
            nextPage,
            result.info.next == null,
            result.info.count,
          ),
        );
      } catch (e) {
        emit(LocationError("Hata: $e"));
      }
    }
    isFinished = false;
  }
}
