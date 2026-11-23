import 'package:flutter/material.dart';

enum Product {
  dart(
    title: "Dart",
    description: "The Best object langauge",
    image: "assets/ex3/dart.png",
  ),
  flutter(
    title: "Flutter",
    description: "The best mobile widget library",
    image: "assets/ex3/flutter.png",
  ),
  firebase(
    title: "Firebase",
    description: "The best cloud database",
    image: "assets/ex3/firebase.png",
  );

  final String title;
  final String description;
  final String image;
  const Product({
    required this.title,
    required this.description,
    required this.image,
  });
}

class Exercise3v extends StatelessWidget {
  const Exercise3v({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard ({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Padding(padding: const EdgeInsets.all(12),
        child: Column(
          
        ),),
      ),

    );
  }
}
