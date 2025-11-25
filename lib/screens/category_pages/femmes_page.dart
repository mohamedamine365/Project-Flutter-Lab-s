import 'package:flutter/material.dart';

class FemmesPage extends StatelessWidget {
  const FemmesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> produits = [
      {
        'nom': 'Robe élégante',
        'prix': '95 TND',
        'image': '',
      },
      {
        'nom': 'Blouse fleurie',
        'prix': '65 TND',
        'image': '',
      },
      {
        'nom': 'Pantalon chic',
        'prix': '79 TND',
        'image': '',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mode Femme'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: produits.length,
        itemBuilder: (context, index) {
          final produit = produits[index];
          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            child: ListTile(
              leading: Image.network(produit['image'], width: 60, height: 60),
              title: Text(produit['nom']),
              subtitle: Text('Prix : ${produit['prix']}'),
              trailing: IconButton(
                icon: const Icon(Icons.shopping_cart_outlined,
                    color: Colors.deepPurple),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${produit['nom']} ajouté au panier')),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
