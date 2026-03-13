import 'package:flutter/material.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          productTile(context, 'Ugali', 5000),
          productTile(context, 'Rice', 8000),
          productTile(context, 'Matooke', 15000),
        ],
      ),
    );
  }

  Widget productTile(BuildContext context, String name, double price) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(name),
        subtitle: Text('UGX ${price.toStringAsFixed(0)}'),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () {
          Navigator.pushNamed(
            context,
            '/detail',
            arguments: {'name': name, 'price': price},
          );
        },
      ),
    );
  }
}