import 'package:flutter/material.dart';
import 'package:ricknmorty/AppView.dart';
import 'package:ricknmorty/Services/ApiServices.dart';
import 'package:ricknmorty/Views/CharacterCard.dart';
import 'package:ricknmorty/model/characterModel.dart';

class Episodedetail extends StatelessWidget {
  final Episodes episodes;

  const Episodedetail({super.key, required this.episodes});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(episodes.episode),

      body: ListView.builder(
        itemCount: episodes.characters.length,
        itemBuilder: (context, index) {
          final chUrl = episodes.characters[index];
          return FutureBuilder<Character>(
            future: Apiservices().getCharactersUrl(chUrl),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return ListTile(title: Text("Yükleniyor..."));
              } else if (snapshot.hasError) {
                return ListTile(title: Text("Hata: ${snapshot.error}"));
              } else if (snapshot.hasData) {
                final ch = snapshot.data!;
                return CharactersCard(character: ch);
              } else {
                return ListTile(title: Text("Veri yok"));
              }
            },
          );
        },
      ),
    );
  }
}
