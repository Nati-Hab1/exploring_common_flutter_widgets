import 'package:flutter/material.dart';

void main() => runApp(const CatalogApp());

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Catalog',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: CatalogScreen(),
    );
  }
}

class Product {
  final String name;
  final String price;
  final String imageUrl;
  final Color color;

  Product({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.color,
  });
}

class CatalogScreen extends StatelessWidget {
  CatalogScreen({super.key});

  final List<Product> products = [
    Product(
      name: 'Coffee Mug',
      price: '\$12.99',
      imageUrl:
          'https://t4.ftcdn.net/jpg/00/48/83/05/360_F_48830507_YW5UmQ46iDCsdRVNvRw3y2yvZF2DvUyK.jpg',
      color: Colors.brown,
    ),
    Product(
      name: 'Notebook',
      price: '\$5.99',
      imageUrl:
          'https://m.media-amazon.com/images/I/718vM+75UNL._AC_UF1000,1000_QL80_.jpg',
      color: Colors.blue,
    ),
    Product(
      name: 'Pen Set',
      price: '\$8.49',
      imageUrl:
          'https://m.media-amazon.com/images/I/717ZI4s3ihL._AC_UF894,1000_QL80_.jpg',
      color: Colors.green,
    ),
    Product(
      name: 'Backpack',
      price: '\$49.99',
      imageUrl:
          'https://safaribags.com/cdn/shop/files/3_4bde5165-92cd-4305-b571-dea21fe6568e.jpg?v=1707731843',
      color: Colors.red,
    ),
    Product(
      name: 'Headphones',
      price: '\$89.99',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTndMcJW71HLgi9ntgoterJiJJjLxbtOVVpyA&s',
      color: Colors.grey,
    ),
    Product(
      name: 'Smart Watch',
      price: '\$119.99',
      imageUrl:
          'https://m.media-amazon.com/images/I/61pIzNaNRWL.jpg',
      color: Colors.black,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catalog')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];

            return Card(
              color: product.color.withOpacity(0.1),
              child: InkWell(
                onTap: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    SnackBar(
                      content: Text(
                        'You selected ${product.name}',
                      ),
                    ),
                  );
                },
                child: Column(
                  children: [
                    Expanded(
                      child: Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        loadingBuilder:
                            (context, child, progress) {
                              if (progress == null)
                                return child;
                              return const Center(
                                child:
                                    CircularProgressIndicator(),
                              );
                            },
                        errorBuilder:
                            (context, error, stackTrace) {
                              return const Icon(
                                Icons.broken_image,
                                size: 50,
                              );
                            },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(product.price),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
