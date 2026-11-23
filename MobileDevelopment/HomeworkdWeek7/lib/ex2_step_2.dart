
import 'package:flutter/material.dart';

class Ex2Part2 extends StatelessWidget {
  const Ex2Part2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Favorite card"),
      ),
      body: const Column(
        children: [
          FavoriteCard(
            title: "Flutter",
            description: "Learning Flutter",
            isFavorite: true,
          ),
          FavoriteCard(
            title: "Dart",
            description: "Learning Dart",
            isFavorite: false,
          ),
          FavoriteCard(
            title: "Firebase",
            description: "Learning Firebase",
          ),
        ],
      ),
    );
  }
}

class FavoriteCard extends StatelessWidget {
  final String title;
  final String description;
  final bool isFavorite;

  const FavoriteCard({
    super.key,
    required this.title,
    required this.description,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.blue),
                ),
                const SizedBox(height: 15),
                Text(description),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.favorite,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
