import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ricknmorty/AppView.dart';
import 'package:ricknmorty/logic/Episodes_Cubit.dart';
import 'package:ricknmorty/logic/Episodes_State.dart';
import 'package:ricknmorty/model/characterModel.dart';
import 'package:ricknmorty/router.dart';

class EpisodesView extends StatefulWidget {
  const EpisodesView({super.key});

  @override
  State<EpisodesView> createState() => _EpisodesViewState();
}

class _EpisodesViewState extends State<EpisodesView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<EpisodesCubit>().getEpisodes(1);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<EpisodesCubit>().getNextPage();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar("Bölümler"),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            alignment: Alignment.topCenter,

            image: AssetImage("assets/bg-image.png"),
            fit: BoxFit.fitWidth,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 74),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 25),
                  alignment: Alignment.bottomCenter,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: BlocBuilder<EpisodesCubit, EpisodesState>(
                    builder: (context, state) {
                      if (state is EpisodesLoading) {
                        return Center(child: CircularProgressIndicator());
                      }

                      if (state is EpisodesLoaded) {
                        final episodes = state.episodes;

                        return ListView.builder(
                          controller: _scrollController,
                          itemCount: episodes.length + 1,
                          itemBuilder: (context, index) {
                            if (index < episodes.length) {
                              return GestureDetector(
                                onTap: () {
                                  print(episodes[index]);
                                  context.push(
                                    "${AppRoutes.episodes}/${AppRoutes.episodeDetail}",
                                    extra: episodes[index],
                                  );
                                },

                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: (episodeCard(episodes, index)),
                                ),
                              );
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
                        );
                      } else {}

                      if (state is EpisodesError) {
                        return Center(child: Text(state.e));
                      }

                      return Container();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container episodeCard(List<Episodes> episodes, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.all(Radius.circular(25)),
      ),
      child: ListTile(
        trailing: Icon(Icons.arrow_forward_ios, size: 19),
        title: Text(episodes[index].name),
        subtitle: Text(episodes[index].episode),
      ),
    );
  }
}
