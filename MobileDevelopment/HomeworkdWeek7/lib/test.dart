import 'package:flutter/material.dart';

const int maxStars = 4;

class StarRating extends StatefulWidget {
  const StarRating({super.key, required this.title});
  final String title;

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  int _stars = 0;

  void _increase() {
    if (_stars < maxStars) {
      setState(() {
        _stars++;
      });
    }
  }

  void _decrease() {
    if (_stars > 0) {
      setState(() {
        _stars--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(child: Text(widget.title, style: TextStyle(fontSize: 18))),
          IconButton(onPressed: _decrease, icon: Icon(Icons.remove)),
          for (int i = 0; i < maxStars; i++)
            Icon(
              i < _stars ? Icons.star : Icons.star_border,
              color: i < _stars ? Colors.amber : Colors.grey,
            ),
          IconButton(onPressed: _increase, icon: Icon(Icons.add)),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          title: Text(
            "W8 - Stateful Widgets",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Column(
          children: [
            StarRating(title: "Food"),
            StarRating(title: "Service"),
            StarRating(title: "Price"),
          ],
        ),
      ),
    ),
  );
}
