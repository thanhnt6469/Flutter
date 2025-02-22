import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(XylophoneApp());

class XylophoneApp extends StatelessWidget {
  final AudioPlayer player = AudioPlayer();

  XylophoneApp({super.key});

  void playSound(int no) async {
    await player.play(AssetSource('note$no.wav'));
  }

  Expanded drawButton({required int no, required MaterialColor color}) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color,
        ),
        onPressed: () => playSound(no),
        child: const SizedBox.shrink(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              drawButton(no: 1, color: Colors.red),
              drawButton(no: 2, color: Colors.orange),
              drawButton(no: 3, color: Colors.yellow),
              drawButton(no: 4, color: Colors.green),
              drawButton(no: 5, color: Colors.teal),
              drawButton(no: 6, color: Colors.blue),
              drawButton(no: 7, color: Colors.purple),
            ],
          ),
        ),
      ),
    );
  }
}
