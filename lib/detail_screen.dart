import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    return Scaffold(
      appBar: AppBar(title: Text(args['name'])),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Product: ${args['name']}', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 16),
            Text('Price: UGX ${args['price']}', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}