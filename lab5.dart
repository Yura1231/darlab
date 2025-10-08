import 'dart:async';


class Meeting {
  DateTime _date;
  String _topic;
  int _participants;

  Meeting(this._date, this._topic, this._participants);

  DateTime get date => _date;
  String get topic => _topic;
  int get participants => _participants;

  set date(DateTime value) => _date = value;
  set topic(String value) => _topic = value;
  set participants(int value) {
    if (value >= 0) {
      _participants = value;
    } else {
      throw ArgumentError("Кількість учасників не може бути від’ємною");
    }
  }

  @override
  String toString() =>
      "Засідання: $_topic, Дата: ${_date.toLocal()}, Учасників: $_participants";
}


class Conference<T extends Meeting> {
  String _name;
  String _location;
  final Map<String, T> _meetings = {};

  Conference(this._name, this._location);

  String get name => _name;
  String get location => _location;

  set name(String value) => _name = value;
  set location(String value) => _location = value;

  
  void addMeeting<TM extends T>(TM meeting) {
    _meetings[meeting.topic] = meeting;
  }

  
  TM? getMeeting<TM extends T>(String topic) {
    return _meetings[topic] as TM?;
  }

  
  List<R> mapMeetings<R>(R Function(T) converter) {
    return _meetings.values.map(converter).toList();
  }

  
  Future<T?> findMeetingAsync(String topic) {
    return Future(() {
      print("Пошук засідання '$topic'...");
      final meeting = _meetings[topic];
      if (meeting == null) {
        throw Exception("Засідання з темою '$topic' не знайдено!");
      }
      return meeting;
    });
  }

  
  Future<List<T>> getAllMeetingsAsync() {
    print("Отримання списку всіх засідань...");
    return Future.value(_meetings.values.toList());
  }

  
  double averageParticipants() {
    if (_meetings.isEmpty) return 0;
    int total = _meetings.values.fold(0, (sum, m) => sum + m.participants);
    return total / _meetings.length;
  }

  
  T? maxParticipantsMeeting() {
    if (_meetings.isEmpty) return null;
    return _meetings.values
        .reduce((a, b) => a.participants > b.participants ? a : b);
  }

  int nameLength() => _name.length;

  @override
  String toString() => "Конференція: $_name, Місце: $_location";
}


Future<void> processConferenceData(Conference<Meeting> conf) async {
  print("\n=== Асинхронна обробка даних конференції ===\n");

  try {
    
    var found = await conf.findMeetingAsync("Кібербезпека");
    print("Знайдено засідання: $found");

    
    var all = await conf.getAllMeetingsAsync();
    print("Усі засідання:");
    for (var m in all) {
      print("  • ${m.topic} (${m.participants} учасників)");
    }

    
    var topics = conf.mapMeetings<String>((m) => m.topic.toUpperCase());
    print("Тематики у верхньому регістрі: $topics");

  } catch (e) {
    print("Помилка при обробці: $e");
  } finally {
    print("Обробку завершено.\n");
  }
}


void main() async {
  Conference<Meeting> conf = Conference("IT Future 2025", "Львів");

  conf.addMeeting(Meeting(DateTime(2025, 5, 12), "Штучний інтелект", 120));
  conf.addMeeting(Meeting(DateTime(2025, 6, 20), "Кібербезпека", 80));
  conf.addMeeting(Meeting(DateTime(2025, 7, 15), "Хмарні технології", 150));

  print(conf);
  print("Середня кількість учасників: ${conf.averageParticipants()}");
  print("Засідання з найбільшою кількістю учасників: "
      "${conf.maxParticipantsMeeting()}");
  print("Довжина назви конференції: ${conf.nameLength()} символів");

  
  await processConferenceData(conf);
}
