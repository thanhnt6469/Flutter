import 'package:flutter/material.dart';

void main() => runApp(Destini());

class Story {
  String storyTitle;
  String choice1;
  String choice2;
  int nextStory1;
  int nextStory2;

  Story({
    required this.storyTitle,
    required this.choice1,
    required this.choice2,
    required this.nextStory1,
    required this.nextStory2,
  });
}

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = [
    Story(
      storyTitle:
          'Xe của bạn bị xẹp lốp trên một con đường vắng. Bạn quyết định đi nhờ xe. Một chiếc xe tải màu gỉ sét dừng lại bên cạnh bạn. Một người đàn ông với đôi mắt vô hồn mở cửa xe và hỏi: "Cần đi nhờ không?"',
      choice1: 'Đồng ý đi nhờ. Cảm ơn vì sự giúp đỡ!',
      choice2:
          'Khoan đã, tốt hơn là tôi nên hỏi anh ta trước xem anh ta có phải là kẻ giết người không.',
      nextStory1: 2,
      nextStory2: 1,
    ),
    Story(
      storyTitle:
          'Anh ta chậm rãi gật đầu, không tỏ ra khó chịu với câu hỏi của bạn.',
      choice1: 'Dù sao thì cũng đi nhờ thôi.',
      choice2: 'Tôi sẽ gọi điện cho vợ tôi trước.',
      nextStory1: 2,
      nextStory2: 3,
    ),
    Story(
      storyTitle:
          'Khi bạn bắt đầu lái xe, người lạ bắt đầu nói về mối quan hệ của anh ta với mẹ mình. Anh ta ngày càng tức giận hơn với mỗi phút trôi qua. Anh ta yêu cầu bạn mở hộp găng tay vì anh ta cần một cái gì đó bên trong. Bên trong hộp găng tay là một con dao đẫm máu.',
      choice1: 'Tôi yêu mẹ tôi cũng nhiều như anh yêu mẹ anh. Đưa dao đây!',
      choice2: 'Anh thật là một người kỳ lạ. Tôi sẽ xuống xe.',
      nextStory1: 5,
      nextStory2: 4,
    ),
    Story(
      storyTitle:
          'Bạn đúng là có trực giác tốt! Bạn vừa tránh được một tình huống nguy hiểm. Sau khi chờ đợi một thời gian, một chiếc taxi tới và bạn về nhà an toàn.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    Story(
      storyTitle:
          'Bạn vội vàng mở cửa xe và chạy vào rừng. Đằng sau, bạn nghe thấy tiếng hét và tiếng bước chân. Bạn đã chạy đủ nhanh để thoát thân.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    Story(
      storyTitle:
          'Bạn đã kết bạn với kẻ giết người. Hóa ra hai người có nhiều điểm chung. Cùng nhau, hai người bắt đầu một cuộc hành trình khác thường...',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
  ];

  String getStory() {
    return _storyData[_storyNumber].storyTitle;
  }

  String getChoice1() {
    return _storyData[_storyNumber].choice1;
  }

  String getChoice2() {
    return _storyData[_storyNumber].choice2;
  }

  void nextStory(int choiceNumber) {
    if (choiceNumber == 1) {
      _storyNumber = _storyData[_storyNumber].nextStory1;
    } else {
      _storyNumber = _storyData[_storyNumber].nextStory2;
    }
  }

  bool buttonShouldBeVisible() {
    return _storyNumber < 3;
  }

  void restart() {
    _storyNumber = 0;
  }
}

class Destini extends StatelessWidget {
  const Destini({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData.dark(), home: StoryPage());
  }
}

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});

  @override
  _StoryPageState createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  StoryBrain storyBrain = StoryBrain();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        padding: EdgeInsets.symmetric(vertical: 50.0, horizontal: 15.0),
        constraints: BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(
                flex: 12,
                child: Center(
                  child: Text(
                    storyBrain.getStory(),
                    style: TextStyle(fontSize: 25.0, color: Colors.white),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      storyBrain.nextStory(1);
                    });
                  },
                  style: TextButton.styleFrom(backgroundColor: Colors.red),
                  child: Text(
                    storyBrain.getChoice1(),
                    style: TextStyle(fontSize: 20.0, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              Expanded(
                flex: 2,
                child: Visibility(
                  visible: storyBrain.buttonShouldBeVisible(),
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        storyBrain.nextStory(2);
                      });
                    },
                    style: TextButton.styleFrom(backgroundColor: Colors.blue),
                    child: Text(
                      storyBrain.getChoice2(),
                      style: TextStyle(fontSize: 20.0, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}