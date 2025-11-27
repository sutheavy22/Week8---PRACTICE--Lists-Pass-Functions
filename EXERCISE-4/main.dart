import 'package:flutter/material.dart';
import 'data/jokes.dart';
import 'ui/favorite_card.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FavoriteJokesPage(),
  ),
);

class FavoriteJokesPage extends StatefulWidget {
  const FavoriteJokesPage({super.key});

  @override
  State<FavoriteJokesPage> createState() => _FavoriteJokesPageState();
}

class _FavoriteJokesPageState extends State<FavoriteJokesPage> {
  int? favoriteIndex; // Store ONLY 1 best joke

  void setFavorite(int index) {
    setState(() {
      favoriteIndex = index; // update favorite joke
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: ListView.builder(
        itemCount: jokes.length,
        itemBuilder: (context, index) {
          return FavoriteCard(
            joke: jokes[index],
            isFavorite: favoriteIndex == index,
            onFavoriteClick: () => setFavorite(index),
          );
        },
      ),
    );
  }
}
