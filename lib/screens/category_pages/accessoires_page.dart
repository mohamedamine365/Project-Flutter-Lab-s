import 'package:flutter/material.dart';

class AccessoiresPage extends StatelessWidget {
  const AccessoiresPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> produits = [
      {
        'nom': 'Montre élégante',
        'prix': '130 TND',
        'image': '',
      },
      {
        'nom': 'Sac à main',
        'prix': '99 TND',
        'image': '',
      },
      {
        'nom': 'Casquette tendance',
        'prix': '40 TND',
        'image': 'assets/casquette_tendance.jpg',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Accessoires'),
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
