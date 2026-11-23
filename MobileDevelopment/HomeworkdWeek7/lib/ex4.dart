
import 'package:flutter/material.dart';

class Ex4Screen extends StatelessWidget {
  const Ex4Screen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.lightGreen,
        title: const Text("Score Bar"),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 280,
            padding: const EdgeInsets.all(10),
            color: Colors.lightGreen,
            child: const Column(
              children: [
                ScoreCard(title: "Flutter"),
                SizedBox(height: 16),
                ScoreCard(title: "Dart"),
                SizedBox(height: 16),
                ScoreCard(title: "React"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ScoreCard extends StatefulWidget {
  final String title;

  const ScoreCard({
    super.key,
    required this.title,
  });

  @override
  State<ScoreCard> createState() => _ScoreCardState();
}

class _ScoreCardState extends State<ScoreCard> {
  int score = 5;

  void _increase() {

    if (score < 10) {
      setState(() {
        score++;
      });
    }
  }

  void _decrease() {
    if (score > 1) {
      setState(() {
        score--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            "My score in ${widget.title}",
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: _decrease,
                icon: const Icon(Icons.remove),
              ),
              Text("$score / 10"),
              IconButton(
                onPressed: _increase,
                icon: const Icon(Icons.add),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Progress bar
          SizedBox(
            height: 28,
            child: Stack(
              children: [
                // Background
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),

                // Green progress
                FractionallySizedBox(
                  widthFactor: score / 10,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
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
