import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fruit Quiz App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Fruit Quiz App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final String question = 'What is the color of an apple?';

  final List<String> options2 = ['pineapple', 'banana', 'pomegranate', 'mango'];
   final String correctAnswer2 = 'mango';

  final String question2 = 'Who is the king of all fruits?';

  final String question3 = 'Which one is mango?';

  final List<String> options3 = ['🥭', '🍎', '🍫', '🍇'];
   final String correctAnswer3 = '🥭';

  
  
  final List<String> options = ['Red', 'Green', 'Blue', 'Black'];
  final String correctAnswer = 'Red';

  void _answer(String selected) {
    final bool isCorrect = selected == correctAnswer;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isCorrect ? 'Correct!' : 'Incorrect')),
    );
  }



  void _answer3(String selected) {
    final bool isCorrect = selected == correctAnswer3;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isCorrect ? 'Correct!' : 'Incorrect')),
    );
  }



  void _answer2(String selected) {
    final bool isCorrect = selected == correctAnswer2;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isCorrect ? 'Correct!' : 'Incorrect')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              question,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            for (final opt in options)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 20.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _answer(opt),
                    child: Text(opt),
                  ),
                ),
              ),

            // second question UI
            const SizedBox(height: 40),
            Text(
              question2,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            for (final opt in options2)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 20.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _answer2(opt),
                    child: Text(opt),
                  ),
                ),
              ),

            // third question UI
            const SizedBox(height: 40),
            Text(
              question3,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            for (final opt in options3)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 20.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _answer3(opt),
                    child: Text(opt),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
