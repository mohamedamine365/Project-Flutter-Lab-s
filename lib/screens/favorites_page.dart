import 'package:flutter/material.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vos Favoris ❤️"),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: const Center(
        child: Text("Aucun article favori pour le moment."),
      ),
    );
  }
}
