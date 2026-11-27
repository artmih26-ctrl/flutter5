import 'package:flutter/material.dart';

import 'product_detail_page.dart';

void main() {
  runApp(const MainApp());
}

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Список товаров')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 6,
        itemBuilder: (context, index) {
          final title = 'Товар ${index + 1}';
          final description = 'Описание товара ${index + 1}';
          final imageUrl = 'https://picsum.photos/seed/item$index/600/400';

          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (_, error, stackTrace) => const SizedBox(
                    width: 60,
                    height: 60,
                    child: Icon(Icons.image_not_supported_outlined),
                  ),
                ),
              ),
              title: Text(title),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => ProductDetailPage(
                      title: title,
                      description: description,
                      imageUrl: imageUrl,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Каталог товаров',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ProductListPage(),
    );
  }
}
