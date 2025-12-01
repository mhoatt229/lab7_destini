import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = [
    // 0
    Story(
        storyTitle:
        'Xe của bạn bị nổ lốp giữa đường vắng. Bạn thấy một chiếc xe bán tải cũ chạy tới.',
        choice1: 'Vẫy tay xin đi nhờ.',
        choice2: 'Hỏi xem ông ta có bộ đồ nghề sửa xe không.'),
    // 1
    Story(
        storyTitle: 'Ông ta gật đầu ra hiệu bạn lên xe.',
        choice1: 'Cảm ơn và leo lên xe.',
        choice2: 'Hỏi ông ta xem có phải kẻ giết người không.'),
    // 2
    Story(
        storyTitle:
        'Ông ta đưa cho bạn bộ đồ nghề nhưng lầm bầm chửi thề.',
        choice1: 'Mặc kệ ông ta, cứ sửa xe đã.',
        choice2: 'Thôi sợ quá, trả đồ rồi chạy bộ.'),
    // 3 - Kết thúc 1
    Story(
        storyTitle:
        'Ông ta cười lớn và chở bạn về nhà an toàn. Hóa ra ông ấy là người tốt.',
        choice1: 'Chơi lại',
        choice2: ''),
    // 4 - Kết thúc 2
    Story(
        storyTitle:
        'Bạn sửa xong xe và lái đi. Nhưng bạn nhận ra mình quên ví ở chỗ ông ta.',
        choice1: 'Chơi lại',
        choice2: ''),
    // 5 - Kết thúc 3
    Story(
        storyTitle:
        'Ông ta nổi điên và... (Bad Ending).',
        choice1: 'Chơi lại',
        choice2: '')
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
    if (choiceNumber == 1 && _storyNumber == 0) {
      _storyNumber = 2;
    } else if (choiceNumber == 2 && _storyNumber == 0) {
      _storyNumber = 1;
    } else if (choiceNumber == 1 && _storyNumber == 1) {
      _storyNumber = 2;
    } else if (choiceNumber == 2 && _storyNumber == 1) {
      _storyNumber = 3; // End
    } else if (choiceNumber == 1 && _storyNumber == 2) {
      _storyNumber = 5; // End
    } else if (choiceNumber == 2 && _storyNumber == 2) {
      _storyNumber = 4; // End
    }
    else if (_storyNumber == 3 || _storyNumber == 4 || _storyNumber == 5) {
      restart();
    }
  }

  void restart() {
    _storyNumber = 0;
  }

  bool buttonShouldBeVisible() {
    if (_storyNumber == 0 || _storyNumber == 1 || _storyNumber == 2) {
      return true;
    } else {
      return false;
    }
  }
}