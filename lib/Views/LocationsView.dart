import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ricknmorty/AppView.dart';
import 'package:ricknmorty/logic/Location_Cubit.dart';
import 'package:ricknmorty/logic/Location_State..dart';
import 'package:ricknmorty/model/characterModel.dart';
import 'package:ricknmorty/router.dart';

class LocationView extends StatefulWidget {
  const LocationView({super.key});

  @override
  State<LocationView> createState() => _LocationViewState();
}

class _LocationViewState extends State<LocationView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<LocationCubit>().getLocation(1);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<LocationCubit>().getNextPage();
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
                  child: BlocBuilder<LocationCubit, LocationState>(
                    builder: (context, state) {
                      if (state is LocationLoading) {
                        return Center(child: CircularProgressIndicator());
                      }

                      if (state is LocationLoaded) {
                        final Location = state.locations;

                        return ListView.builder(
                          controller: _scrollController,
                          itemCount: Location.length + 1,
                          itemBuilder: (context, index) {
                            if (index < Location.length) {
                              return GestureDetector(
                                onTap: () {
                                  print(Location[index]);
                                  context.push(
                                    "${AppRoutes.locations}/${AppRoutes.locationsDetail}",
                                    extra: Location[index],
                                  );
                                },

                                child: Padding(
                                  padding: const EdgeInsets.all(5.0),
                                  child: (episodeCard(Location, index)),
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

                      if (state is LocationError) {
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

  Container episodeCard(List<Location> Location, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.all(Radius.circular(25)),
      ),
      child: ListTile(
        trailing: Icon(Icons.arrow_forward_ios, size: 19),
        title: Text(Location[index].name),
        subtitle: Text(Location[index].type),
      ),
    );
  }
}
