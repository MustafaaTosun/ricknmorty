import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ricknmorty/AppView.dart';
import 'package:ricknmorty/Views/CharacterCard.dart';
import 'package:ricknmorty/logic/Character_cubit.dart';
import 'package:ricknmorty/logic/Favourites_cubit.dart';

class FavouritesView extends StatelessWidget {
  const FavouritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final favouriteIds = context.watch<FavouritesCubit>().state;
    final characterState = context.watch<CharacterCubit>().state;

    final favouriteCharacters = context.read<FavouritesCubit>();

    return Scaffold(
      appBar: appBar("Favoriler"),
      body: FutureBuilder(
        future: favouriteCharacters.getChar(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Hata: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Favoriniz bulunmuyor"));
          } else {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    const SizedBox(height: 9),
                    Expanded(
                      child: ListView.builder(
                        itemCount: snapshot.data?.length,
                        itemBuilder: (context, index) {
                          return CharactersCard(
                            character: snapshot.data![index],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
