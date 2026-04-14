import 'package:flutter/material.dart';
import '../model/product_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CachedNetworkImage(
              imageUrl: product.image,
              height: 200,
              placeholder: (context, url) =>
                  const CircularProgressIndicator(),
            ),
            const SizedBox(height: 20),
            Text(product.title,
                style: const TextStyle(fontSize: 20)),
            Text("₹ ${product.price}"),
            const SizedBox(height: 10),
            Text(product.description),
          ],
        ),
      ),
    );
  }
}