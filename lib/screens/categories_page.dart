import 'package:flutter/material.dart';
import 'category_pages/hommes_page.dart';
import 'category_pages/femmes_page.dart';
import 'category_pages/enfants_page.dart';
import 'category_pages/chaussures_page.dart';
import 'category_pages/accessoires_page.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {
        'title': 'Hommes',
        'image': 'assets/homme.jpeg',
        'page': const HommesPage(),
      },
      {
        'title': 'Femmes',
        'image': 'assets/femme.jpg',
        'page': const FemmesPage(),
      },
      {
        'title': 'Enfants',
        'image': 'assets/enfants.jpeg',
        'page': const EnfantsPage(),
      },
      {
        'title': 'Chaussures',
        'image': 'assets/chaussures.jpg',
        'page': const ChaussuresPage(),
      },
      {
        'title': 'Accessoires',
        'image': 'assets/accesoire.jpeg',
        'page': const AccessoiresPage(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Catégories',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 3 / 4,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => category['page']),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(category['image'], height: 80),
                  const SizedBox(height: 10),
                  Text(
                    category['title'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
