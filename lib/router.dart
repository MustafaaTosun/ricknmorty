import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ricknmorty/AppView.dart';
import 'package:ricknmorty/Views/EpisodeDetail.dart';
import 'package:ricknmorty/Views/LocationDetail.dart';

import 'package:ricknmorty/Views/LocationsView.dart';
import 'package:ricknmorty/Views/characterDetail.dart';
import 'package:ricknmorty/Views/charactersView.dart';
import 'package:ricknmorty/Views/episodesView.dart';
import 'package:ricknmorty/Views/favouritesView.dart';

import 'package:ricknmorty/model/characterModel.dart';

class AppRoutes {
  static final characters = "/characters";
  static final episodes = "/episodes";
  static final locations = "/locations";
  static final favourites = "/favourites";
  static final charactersDetail = "characterDetail";
  static final episodeDetail = "episodeDetail";
  static final locationsDetail = "locationDetail";
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  initialLocation: AppRoutes.characters,
  navigatorKey: _rootNavigatorKey,

  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          Appview(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.characters,
              builder: (context, state) => CharactersView(),
              routes: [
                GoRoute(
                  path: AppRoutes.charactersDetail,

                  builder: (context, state) {
                    final character = state.extra as Character;
                    return Characterdetail(character: character);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.favourites,
              builder: (context, state) => FavouritesView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.locations,
              builder: (context, state) => LocationView(),
              routes: [
                GoRoute(
                  path: AppRoutes.locationsDetail,
                  builder: (context, state) {
                    final location = state.extra as Location;

                    return Locationdetail(locations: location);
                  },
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.episodes,
              builder: (context, state) => EpisodesView(),
              routes: [
                GoRoute(
                  path: AppRoutes.episodeDetail,
                  builder: (context, state) {
                    final episode = state.extra as Episodes;

                    return Episodedetail(episodes: episode);
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
