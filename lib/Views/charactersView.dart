import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ricknmorty/AppView.dart';
import 'package:ricknmorty/Views/CharacterCard.dart';
import 'package:ricknmorty/logic/Character_cubit.dart';
import 'package:ricknmorty/logic/Favourites_cubit.dart';
import 'package:ricknmorty/logic/character_state.dart';
import 'package:ricknmorty/router.dart';

class CharactersView extends StatefulWidget {
  const CharactersView({super.key});

  @override
  State<CharactersView> createState() => _CharactersViewState();
}

class _CharactersViewState extends State<CharactersView> {
  final _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<CharacterCubit>().getCharacters(1);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<CharacterCubit>().getNextPage();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log(context.read<FavouritesCubit>().state.toString());

    return Scaffold(
      appBar: appBar("Rick and Morty"),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: Column(
            children: [
              SizedBox(height: 12),
              _searchInput(context),
              SizedBox(height: 9),

              BlocBuilder<CharacterCubit, CharacterState>(
                builder: (context, state) {
                  if (state is CharacterLoading) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (state is CharacterLoaded) {
                    final characters = state.characters;

                    return Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        itemCount: characters.length + 1,
                        itemBuilder: (context, index) {
                          if (index < characters.length) {
                            return CharactersCard(character: characters[index]);
                          }
                          return state.hasReachedEnd
                              ? const SizedBox()
                              : const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                          ;
                        },
                      ),
                    );
                  } else {}

                  if (state is CharacterError) {
                    return Center(child: Text(state.message));
                  }

                  return Container();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  TextField _searchInput(BuildContext context) {
    return TextField(
      controller: _searchController,

      decoration: InputDecoration(
        prefixIcon: IconButton(
          onPressed: () => context.read<CharacterCubit>().filterByName(
            _searchController.text,
          ),
          icon: Icon(
            Icons.search,
            color: Theme.of(context).colorScheme.tertiary,
          ),
        ),
        suffixIcon: IconButton(onPressed: () {}, icon: Icon(Icons.add)),

        hintText: "Karakterleri Ara",
        border: OutlineInputBorder(),
      ),
    );
  }
}
