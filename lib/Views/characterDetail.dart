import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:ricknmorty/AppView.dart';
import 'package:ricknmorty/Services/ApiServices.dart';
import 'package:ricknmorty/model/characterModel.dart';

class Characterdetail extends StatelessWidget {
  final Character character;
  const Characterdetail({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar("Karakter Detayı"),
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
        child: Center(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50, bottom: 40),
                child: CircleAvatar(
                  radius: 100,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: CircleAvatar(
                    radius: 98,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 95,
                      backgroundImage: NetworkImage(character.image),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  alignment: Alignment.bottomCenter,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(50),
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        child: Text(
                          character.name,
                          style: TextStyle(fontSize: 25),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 39),
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          runSpacing: 18,
                          spacing: 18,

                          children: [
                            details(character.status),
                            details(character.origin.name),
                            details(character.gender),
                            details(character.species),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 15,
                          right: 200,
                          bottom: 10,
                        ),
                        child: Text(
                          "Oynadığı Bölümler(${character.episode.length})",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          scrollDirection: Axis.vertical,

                          separatorBuilder: (_, __) => Divider(height: 10),
                          itemCount: character.episode.length,
                          itemBuilder: (context, index) {
                            final url = character.episode[index];

                            return FutureBuilder<Episodes>(
                              future: Apiservices().getEpisode(url),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return ListTile(title: Text("Yükleniyor..."));
                                } else if (snapshot.hasError) {
                                  return ListTile(
                                    title: Text("Hata: ${snapshot.error}"),
                                  );
                                } else if (snapshot.hasData) {
                                  final episode = snapshot.data!;
                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Colors.blue.shade100,
                                    ),
                                    child: ListTile(
                                      leading: Icon(Icons.face),
                                      title: Text(episode.name),
                                      subtitle: Text(episode.episode),
                                    ),
                                  );
                                } else {
                                  return ListTile(title: Text("Veri yok"));
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container details(String bilgi) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(15)),
        color: const Color.fromARGB(255, 164, 189, 232),
      ),
      child: Text(bilgi),
    );
  }
}
