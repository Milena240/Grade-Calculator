import 'dart:io';

void main() {
  print("__Task_1__");
  List<String> movies = ["Inception", "Interstellar", "The Queen's Gambit"];
  List<int> years = [2010, 2014, 2020];

  for (int i = 0; i < movies.length; i++) {
    print("${movies[i]} - ${years[i]}");
  }

  print("\n__Task_2__");
  String base = "Interesting";
  String concat = base + " text!";
  String sub = base.substring(0, 4);
  String upper = base.toUpperCase();
  print("Concatenated: $concat");
  print("Substring: $sub");
  print("Uppercase: $upper");

  print("\n__Task_3__");
    Map<String, String> moviesMap = {
    "2010": "Inception",
    "2014": "Interstellar",
    "2020": "The Queen's Gambit"
    };
    
    moviesMap.forEach((year, title) {
    print("$year: $title");
    });

  print("\n__Task_4__");
  print(checkNumberSign(10));
  print(checkNumberSign(-4));
  print(checkNumberSign(0));

  print("\n__Task_5__");
  stdout.write("Input your name: ");
  String? name = stdin.readLineSync();

  stdout.write("Input your age: ");
  int? age = int.tryParse(stdin.readLineSync() ?? '');

  if (name != null && age != null) {
    print("Hello, $name! ");
    if (age < 18) {
      print("Enjoy learning, dreaming big, and building your future!");
    } else {
      print("Keep pushing forward, chasing goals!");
    }
  } else {
    print("Invalid input!");
  }

  print("\n__Task_6__");
  divideNumbers(10, 2);
  divideNumbers(5, 0);

  print("\n__Task_7__");
  DateTime now = DateTime.now();
  print("Current date and time: ${now.toLocal()}");

  print("\n__Task_8__");
  Person p1 = Person("Milena", 20);
  p1.printInfo();

  print("\n__Task_9__");
  Student s1 = Student("Milena", 20);
  s1.printInfo();
  print("${s1.name} is ${s1.lifeStage()}.");

  print("\n__Task_10__");
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  var evens = numbers.where((n) => n % 2 == 0);
  print("Even numbers from (1 to 10): $evens");
}

String checkNumberSign(int n) {
  if (n > 0) return "$n is positive";
  if (n < 0) return "$n is negative";
  return "$n is zero";
}

void divideNumbers(num a, num b) {
  try {
    if (b == 0) throw Exception("Division by zero is not allowed.");
    print("Result: ${a / b}");
  } catch (e) {
    print("Error: $e");
  }
}


class Person {
  String name;
  int age;

  Person(this.name, this.age);

  void printInfo() {
    print("Name: $name, Age: $age");
  }
}


class Student extends Person {
  Student(String name, int age) : super(name, age);

  String lifeStage() {
    if (age < 13) return "a child";
    if (age < 20) return "a teenager";
    return "an adult";
  }
}

