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

class Conference {
  String _name;
  String _location;
  Map<String, Meeting> _meetings = {};

  
  Conference(this._name, this._location);

 
  String get name => _name;
  String get location => _location;

  
  set name(String value) => _name = value;
  set location(String value) => _location = value;

  
  void addMeeting(Meeting meeting) {
    _meetings[meeting.topic] = meeting;
  }

  
  double averageParticipants() {
    if (_meetings.isEmpty) return 0;
    int total = _meetings.values.fold(0, (sum, m) => sum + m.participants);
    return total / _meetings.length;
  }

 
  Meeting? maxParticipantsMeeting() {
    if (_meetings.isEmpty) return null;
    return _meetings.values
        .reduce((a, b) => a.participants > b.participants ? a : b);
  }

 
  int nameLength() => _name.length;

  @override
  String toString() => "Конференція: $_name, Місце: $_location";
}

void main() {

  Conference conf = Conference("IT Future 2025", "Львів");


  conf.addMeeting(Meeting(DateTime(2025, 5, 12), "Штучний інтелект", 120));
  conf.addMeeting(Meeting(DateTime(2025, 6, 20), "Кібербезпека", 80));
  conf.addMeeting(Meeting(DateTime(2025, 7, 15), "Хмарні технології", 150));

  print(conf);
  print("Середня кількість учасників: ${conf.averageParticipants()}");
  print("Засідання з найбільшою кількістю учасників: "
      "${conf.maxParticipantsMeeting()}");
  print("Довжина назви конференції: ${conf.nameLength()} символів");
}
