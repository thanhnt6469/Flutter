import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // This is the theme of your application.
      title: 'Dice Game',
      home: DicePage(),
    );
  }
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  _DicePageState createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {

  int leftDiceNumber = Random().nextInt(6) + 1;
  int rightDiceNumber = Random().nextInt(6) + 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Dice'),
        backgroundColor: Colors.white60,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          leftDiceNumber = Random().nextInt(6) + 1;
                          rightDiceNumber = Random().nextInt(6) + 1;
                        });
                      },
                        child: Image.asset('images/dice-$leftDiceNumber.png'),
                    )
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          leftDiceNumber = Random().nextInt(6) + 1;
                          rightDiceNumber = Random().nextInt(6) + 1;
                        });
                      },
                      child: Image.asset('images/dice-$rightDiceNumber.png'),
                    )
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}