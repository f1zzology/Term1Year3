import 'package:flutter/material.dart';

class Ex2Screen extends StatelessWidget {
  const Ex2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Favorite card"),
      ),
      body: Column(
        children: [
          FavoriteCard(title: "title", description: "description"),
          FavoriteCard(title: "title", description: "description"),
          FavoriteCard(title: "title", description: "description"),
        ],
      ),
    );
  }
}

class FavoriteCard extends StatefulWidget {
  final String title;
  final String description;

  const FavoriteCard({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
  bool isFavorite = false;
  void _handleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:  [
                      Text(widget.title, style: TextStyle(color: Colors.blue)),
                      SizedBox(height: 15),
                      Text(widget.description),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: _handleFavorite,
                  icon: Icon(
                    Icons.favorite,
                    color: isFavorite ? Colors.red : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
