import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:ricknmorty/model/characterModel.dart';

class Apiservices {
  Apiservices();
  final String url = "https://rickandmortyapi.com/api/character";

  final dio = Dio(BaseOptions(baseUrl: 'https://rickandmortyapi.com/api'));
  final dio2 = Dio();

  Future<CharacterModel> getCharacters(int page) async {
    try {
      final response = await dio.get("/character/?page=$page");
      return CharacterModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Character> getCharactersUrl(String url) async {
    try {
      final response = await dio.get(url);
      return Character.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<CharacterModel> filterByName(String name) async {
    try {
      final response = await dio.get("/character/?name=$name");
      return CharacterModel.fromJson(response.data);
    } catch (e) {
      rethrow; // başka bir hata varsa fırla
    }
  }

  Future<Character> getCharacterById(int id) async {
    try {
      final response = await dio.get("/character/$id");
      return Character.fromJson(response.data);
    } catch (e) {
      rethrow; // başka bir hata varsa fırla
    }
  }

  Future<EpisodesModel> getAllEpisodes(int page) async {
    try {
      final response = await dio.get("/episode?page=$page");
      return EpisodesModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<LocationModel> getAllLocation(int page) async {
    try {
      final response = await dio.get("/location?page=$page");
      return LocationModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Episodes> getEpisode(String url) async {
    try {
      final response = await dio.get(url);
      return Episodes.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
