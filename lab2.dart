
abstract class DomashnyaTvaryna {
  String name;
  int age;

  DomashnyaTvaryna(this.name, this.age);

  
  void eat();
  void sound();

  
  void info() {
    print("Я домашня тварина. Мене звати $name, мені $age років.");
  }
}


class Sobaka extends DomashnyaTvaryna {
  String poroda;

  Sobaka(String name, int age, this.poroda) : super(name, age);

  @override
  void eat() {
    print("$name їсть кістку.");
  }

  @override
  void sound() {
    print("$name гавкає: Гав-Гав!");
  }

  void guardHouse() {
    print("$name охороняє будинок.");
  }

  @override
  void info() {
    super.info();
    print("Я собака породи $poroda.");
  }
}


class Kishka extends DomashnyaTvaryna {
  String color;

  Kishka(String name, int age, this.color) : super(name, age);

  @override
  void eat() {
    print("$name їсть рибку.");
  }

  @override
  void sound() {
    print("$name нявкає: Мяу-Мяу!");
  }

  void climbTree() {
    print("$name лазить по дереву.");
  }

  @override
  void info() {
    super.info();
    print("Я кішка $color кольору.");
  }
}


class Papuga extends DomashnyaTvaryna {
  bool canTalk;

  Papuga(String name, int age, this.canTalk) : super(name, age);

  @override
  void eat() {
    print("$name їсть зернятка.");
  }

  @override
  void sound() {
    if (canTalk) {
      print("$name каже: Привіт!");
    } else {
      print("$name цвірінькає.");
    }
  }

  void fly() {
    print("$name літає по кімнаті.");
  }

  @override
  void info() {
    super.info();
    print("Я папуга. Вмію говорити? ${canTalk ? "Так" : "Ні"}");
  }
}


void main() {
  var sobaka = Sobaka("Рекс", 3, "Німецька вівчарка");
  var kishka = Kishka("Мурка", 2, "чорного");
  var papuga = Papuga("Кеша", 1, true);

  sobaka.info();
  sobaka.eat();
  sobaka.sound();
  sobaka.guardHouse();

  print("------");

  kishka.info();
  kishka.eat();
  kishka.sound();
  kishka.climbTree();

  print("------");

  papuga.info();
  papuga.eat();
  papuga.sound();
  papuga.fly();
}
