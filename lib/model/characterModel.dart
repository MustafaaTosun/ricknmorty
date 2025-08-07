import 'package:flutter/foundation.dart';

class CharacterModel {
  final Info info;
  final List<Character> characters;

  CharacterModel(this.info, this.characters);

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      Info.fromJson(json["info"]),
      (json["results"] as List).map((e) => Character.fromJson(e)).toList(),
    );
  }
}

class EpisodesModel {
  final Info info;
  final List<Episodes> episodes;
  EpisodesModel(this.info, this.episodes);

  factory EpisodesModel.fromJson(Map<String, dynamic> json) {
    return EpisodesModel(
      Info.fromJson(json["info"]),
      (json["results"] as List).map((e) => Episodes.fromJson(e)).toList(),
    );
  }
}

class LocationModel {
  final Info info;
  final List<Location> locaitons;
  LocationModel(this.info, this.locaitons);

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      Info.fromJson(json["info"]),
      (json["results"] as List).map((e) => Location.fromJson(e)).toList(),
    );
  }
}

class Info {
  int count;
  int pages;
  String? next;
  String? prev;

  Info(this.count, this.pages, this.next, this.prev);

  factory Info.fromJson(Map<String, dynamic> json) {
    return Info(json["count"], json["pages"], json["next"], json["prev"]);
  }
}

class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String gender;
  final LocationInfo origin;
  final LocationInfo location;
  final String image;
  final List<String> episode;
  final String url;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
    required this.episode,
    required this.url,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      species: json['species'],
      gender: json['gender'],
      origin: LocationInfo.fromJson(json['origin']),
      location: LocationInfo.fromJson(json['location']),
      image: json['image'],
      episode: List<String>.from(json['episode']),
      url: json['url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'species': species,
      'gender': gender,
      'origin': origin.toJson(),
      'location': location.toJson(),
      'image': image,
      'episode': episode,
      'url': url,
    };
  }
}

class LocationInfo {
  final String name;
  final String url;
  LocationInfo({required this.name, required this.url});

  factory LocationInfo.fromJson(Map<String, dynamic> json) {
    return LocationInfo(name: json['name'], url: json['url']);
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'url': url};
  }
}

class Location {
  final String name;
  final String type;
  final List<dynamic> residents;
  Location({required this.name, required this.type, required this.residents});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      name: json['name'],
      type: json['type'],
      residents: json["residents"],
    );
  }
}

class Episodes {
  String name;
  String episode;
  List<dynamic> characters;
  Episodes({
    required this.name,
    required this.episode,
    required this.characters,
  });

  factory Episodes.fromJson(Map<String, dynamic> json) {
    return Episodes(
      name: json['name'],
      episode: json['episode'],
      characters: json['characters'],
    );
  }
}
