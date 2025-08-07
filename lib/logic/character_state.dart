import 'package:ricknmorty/model/characterModel.dart';

abstract class CharacterState {}

class CharacterInitial extends CharacterState {}

class CharacterLoading extends CharacterState {}

class CharacterLoaded extends CharacterState {
  final List<Character> characters;
  final int currentpage;
  final bool hasReachedEnd;
  final int totelPage;

  CharacterLoaded(
    this.characters,
    this.currentpage,
    this.hasReachedEnd,
    this.totelPage,
  );
}

class CharacterError extends CharacterState {
  final String message;

  CharacterError(this.message);
}
