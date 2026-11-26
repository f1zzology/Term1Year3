import 'package:flutter/material.dart';
import 'package:week8/EXERCISE-4/joke.dart';

const List<Joke> jokes = [
  Joke(
    title: 'Why do programmers prefer dark mode?',
    description: 'Because light attracts bugs.',
  ),
  Joke(
    title: 'How many programmers does it take to change a light bulb?',
    description: "None, it's a hardware problem.",
  ),
  Joke(
    title: 'Why did the developer break up with the internet?',
    description: 'There was no connection.',
  ),
  Joke(
    title: 'Why do Java developers wear glasses?',
    description: "Because they don't C#.",
  ),
  Joke(
    title: 'What is a database administrator\'s favorite music genre?',
    description: 'SQL.',
  ),
  Joke(
    title: 'Why did the function break up with the loop?',
    description: 'It was tired of running around in circles.',
  ),
  Joke(
    title: "Why don't scientists trust atoms?",
    description: 'Because they make up everything.',
  ),
  Joke(title: 'What do you call a fake noodle?', description: 'An impasta.'),
  Joke(
    title: 'Why did the bicycle fall over?',
    description: 'Because it was two tired.',
  ),
  Joke(
    title: 'What do you call a sleeping dinosaur?',
    description: 'A dino-snore.',
  ),
  Joke(
    title: "Why can't your nose be 12 inches long?",
    description: 'Because then it would be a foot.',
  ),
  Joke(
    title: 'What did the ocean say to the beach?',
    description: 'Nothing, it just waved.',
  ),
  Joke(
    title: 'Why did the math book look sad?',
    description: 'Because it had too many problems.',
  ),
  Joke(
    title: 'What do you call a factory that makes okay products?',
    description: 'A satisfactory.',
  ),
  Joke(
    title: 'Why do cows wear bells?',
    description: "Because their horns don't work.",
  ),
  Joke(
    title: "What goes up and down but doesn't move?",
    description: 'Stairs.',
  ),
  Joke(
    title: 'Why did the tomato turn red?',
    description: 'Because it saw the salad dressing.',
  ),
  Joke(
    title: 'What do you call a belt made of watches?',
    description: 'A waist of time.',
  ),
  Joke(
    title: 'Why did the SQL query go to the bar?',
    description: 'To join two tables.',
  ),
  Joke(
    title: 'Why was the JavaScript developer sad?',
    description: "Because he didn't know how to null his feelings.",
  ),
];
Color appColor = Colors.green[300] as Color;

class Ex4 extends StatefulWidget {
  const Ex4({super.key});

  @override
  State<Ex4> createState() => _Ex4State();
}

class _Ex4State extends State<Ex4> {
  int? _favoriteIndex;
  void onFavoriteClick(int index) {
    setState(() {
      if (_favoriteIndex == index) {
        _favoriteIndex = null;
      } else {
        _favoriteIndex = index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: ListView.builder(
        itemCount: jokes.length,
        itemBuilder: (context, i) => FavoriteCard(
          joke : jokes[i],
          isFavorite: _favoriteIndex == i,
          onFavoriteTap: () => onFavoriteClick(i),
        ),
      ),
    );
  }
}

void main() => runApp(const MaterialApp(home: Ex4()));

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({super.key, required this.joke, required this.isFavorite, required this.onFavoriteTap});
  final Joke joke;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title,
                  style: TextStyle(
                    color: appColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10.0),
                 Text(joke.description),
              ],
            ),
          ),
          IconButton(
            onPressed: onFavoriteTap,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
