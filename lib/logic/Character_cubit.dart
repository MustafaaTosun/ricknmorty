import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ricknmorty/Services/ApiServices.dart';
import 'package:ricknmorty/model/characterModel.dart';
import 'character_state.dart';

class CharacterCubit extends Cubit<CharacterState> {
  bool isFinished = false;
  bool isSearching = false;
  final Apiservices api;

  CharacterCubit(this.api) : super(CharacterInitial());

  Future<void> getCharacters(int page) async {
    emit(CharacterLoading());
    try {
      final result = await api.getCharacters(page);

      emit(
        CharacterLoaded(
          result.characters,
          1,
          result.info.next == null,
          result.info.count,
        ),
      );
    } catch (e) {
      emit(CharacterError('Bir hata oluştu: $e'));
    }
  }

  Future<void> getNextPage() async {
    if (isFinished) {
      return;
    }
    isFinished = true;
    final currentState = state;
    if (currentState is CharacterLoaded &&
        currentState.currentpage == currentState.totelPage) {
      return;
    }

    if (currentState is CharacterLoaded && !currentState.hasReachedEnd) {
      final nextPage = currentState.currentpage + 1;

      try {
        final result = await api.getCharacters(nextPage);

        emit(
          CharacterLoaded(
            [...currentState.characters, ...result.characters],
            nextPage,
            result.info.next == null,
            currentState.totelPage,
          ),
        );
      } catch (e) {
        emit(CharacterError("bir hata oluştu $e"));
      }
    }
    isFinished = false;
  }

  Future<void> filterByName(String name) async {
    isSearching = true;
    emit(CharacterLoading());

    try {
      final result = await api.filterByName(name);

      print(result.characters);
      emit(
        CharacterLoaded(
          result.characters,
          1,
          result.info.next == null,
          result.info.count,
        ),
      );
    } catch (e) {
      emit(CharacterError("bir hata oluştu $e"));
    }
    isSearching = false;
  }
}
