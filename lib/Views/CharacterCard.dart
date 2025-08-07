import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ricknmorty/logic/Favourites_cubit.dart';
import 'package:ricknmorty/model/characterModel.dart';
import 'package:ricknmorty/router.dart';

class CharactersCard extends StatelessWidget {
  final Character character;

  const CharactersCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(
          "${AppRoutes.characters}/${AppRoutes.charactersDetail}",
          extra: character,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              height: 101,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(character.image),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 17,
                      vertical: 6,
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          character.name,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "Köken:",
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 10,
                          ),
                        ),
                        Text(
                          character.origin.name,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 7),
                        Text(
                          "Durum",
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 10,
                          ),
                        ),
                        Text(
                          "${character.status}-${character.species}",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            IconButton(
              icon:
                  context.watch<FavouritesCubit>().isFavourite(
                    character.id.toString(),
                  )
                  ? Icon(Icons.bookmark)
                  : Icon(Icons.bookmark_border_outlined),
              onPressed: () async {
                print(context.read<FavouritesCubit>().state);
                if (context.read<FavouritesCubit>().isFavourite(
                  character.id.toString(),
                )) {
                  await context.read<FavouritesCubit>().removeFavourite(
                    character.id.toString(),
                  );
                } else {
                  await context.read<FavouritesCubit>().addFavourite(
                    character.id.toString(),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
