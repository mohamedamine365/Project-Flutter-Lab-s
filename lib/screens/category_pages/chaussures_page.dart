import 'package:flutter/material.dart';

class ChaussuresPage extends StatelessWidget {
  const ChaussuresPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> produits = [
      {
        'nom': 'Baskets sport',
        'prix': '110 TND',
        'image': '',
      },
      {
        'nom': 'Chaussures en cuir',
        'prix': '150 TND',
        'image': '',
      },
      {
        'nom': 'Sandales été',
        'prix': '70 TND',
        'image': '',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chaussures'),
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
