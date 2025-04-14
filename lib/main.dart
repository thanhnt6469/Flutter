import 'package:flutter/material.dart';

void main() => runApp(const Quizzler());

class Quizzler extends StatelessWidget {
  const Quizzler({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class Question {
  final String questionText;
  final bool answer;

  Question(this.questionText, this.answer);
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<Question> questionBank = [
    Question('Hà Nội là thủ đô của Việt Nam.', true),
    Question('Sông Cửu Long là sông dài nhất Việt Nam.', false),
    Question('Đà Nẵng nằm ở miền Trung Việt Nam.', true),
    Question('Đồng bằng sông Hồng nằm ở miền Nam Việt Nam.', false),
    Question('Việt Nam có đường biên giới với Campuchia.', true),
    Question('Cao nguyên Đắk Lắk nằm ở Tây Nguyên.', true),
    Question('Thành phố Hồ Chí Minh trước đây có tên là Sài Gòn.', true),
    Question('Vịnh Hạ Long nằm ở tỉnh Quảng Ninh.', true),
    Question('Việt Nam có 64 tỉnh thành.', false),
    Question('Bánh chưng là món ăn truyền thống trong dịp Tết Nguyên Đán.', true),
  ];

  int questionNumber = 0;
  List<Icon> scoreKeeper = [];

  void checkAnswer(bool userPickedAnswer) {
    bool correctAnswer = questionBank[questionNumber].answer;

    setState(() {
      if (correctAnswer == userPickedAnswer) {
        scoreKeeper.add(const Icon(Icons.check, color: Colors.green));
      } else {
        scoreKeeper.add(const Icon(Icons.close, color: Colors.red));
      }

      if (questionNumber < questionBank.length - 1) {
        questionNumber++;
      } else {
        // Reset quiz when all questions are answered
        questionNumber = 0;
        scoreKeeper = [];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                questionBank[questionNumber].questionText,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 25.0, color: Colors.white),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child: const Text('Đúng', style: TextStyle(fontSize: 20.0)),
              onPressed: () {
                checkAnswer(true);
              },
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Sai', style: TextStyle(fontSize: 20.0)),
              onPressed: () {
                checkAnswer(false);
              },
            ),
          ),
        ),
        Row(
          children: scoreKeeper,
        ),
      ],
    );
  }
}