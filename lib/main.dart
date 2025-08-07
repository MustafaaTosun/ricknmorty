import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ricknmorty/Services/ApiServices.dart';
import 'package:ricknmorty/app/themes.dart';
import 'package:ricknmorty/logic/Character_cubit.dart';
import 'package:ricknmorty/logic/Episodes_Cubit.dart';
import 'package:ricknmorty/logic/Favourites_cubit.dart';
import 'package:ricknmorty/logic/Location_Cubit.dart';
import 'package:ricknmorty/router.dart';

void main(List<String> args) {
  final Apiservices Apiservice = Apiservices();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CharacterCubit(Apiservice)..getCharacters(1),
        ),
        BlocProvider(create: (_) => FavouritesCubit(Apiservice)),
        BlocProvider(create: (_) => EpisodesCubit(Apiservice)..getEpisodes(1)),
        BlocProvider(create: (_) => LocationCubit(Apiservice)..getLocation(1)),
      ],
      child: const RicknMorty(),
    ),
  );
}

class RicknMorty extends StatelessWidget {
  const RicknMorty({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: Themes.themeData(),
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      title: "Rick and Morty",
    );
  }
}
