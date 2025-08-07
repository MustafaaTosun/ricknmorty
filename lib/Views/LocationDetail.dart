import 'package:flutter/material.dart';
import 'package:ricknmorty/AppView.dart';
import 'package:ricknmorty/Services/ApiServices.dart';
import 'package:ricknmorty/Views/CharacterCard.dart';
import 'package:ricknmorty/model/characterModel.dart';

class Locationdetail extends StatelessWidget {
  final Location locations;

  const Locationdetail({super.key, required this.locations});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(locations.name),

      body: ListView.builder(
        itemCount: locations.residents.length,
        itemBuilder: (context, index) {
          final chUrl = locations.residents[index];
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
