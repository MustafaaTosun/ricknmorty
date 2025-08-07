import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ricknmorty/Services/ApiServices.dart';
import 'package:ricknmorty/model/characterModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavouritesCubit extends Cubit<List<String>> {
  FavouritesCubit(this.api) : super([]) {
    _init();
  }

  Apiservices api;

  void _init() async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList('favourites') ?? [];
    emit(favList);
  }

  Future<void> loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList('favourites') ?? [];
    emit(favList);
  }

  void saveFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList("favourites", state);
  }

  Future<List<Character>> getChar() async {
    final List<Character> favouriteCharacters = [];
    for (String id in state) {
      try {
        final character = await api.getCharacterById(int.parse(id));
        favouriteCharacters.add(character);
      } catch (e) {
        rethrow;
      }
    }
    return favouriteCharacters;
  }

  Future<void> addFavourite(String item) async {
    final updatedList = List<String>.from(state)..add(item);
    emit(updatedList);

    saveFavourites();
  }

  Future<void> removeFavourite(String item) async {
    final updatedList = List<String>.from(state)..remove(item);
    emit(updatedList);

    saveFavourites();
  }

  Future<void> clearFavourites() async {
    emit([]);

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('favourites');
  }

  bool isFavourite(String item) {
    return state.contains(item);
  }
}
