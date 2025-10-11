void main() {
  print('--- Task 1: Favorite Movies ---');
  task1();

  print('\n--- Task 2: String Manipulations ---');
  task2();

  print('\n--- Task 3: Map Iteration ---');
  task3();

  print('\n--- Task 4: Number Classification ---');
  task4();

  print('\n--- Task 5: Personalized Greeting ---');
  task5();

  print('\n--- Task 6: Division with Error Handling ---');
  task6();

  print('\n--- Task 7: Current Date and Time ---');
  task7();

  print('\n--- Task 8: Person Class ---');
  task8();

  print('\n--- Task 9: Life Stage Classification ---');
  task9();

  print('\n--- Task 10: Filter Even Numbers ---');
  task10();
}

// Task 1: Movie list with release years
void task1() {
  var moviesWithYears = {
    'Ocean`s 11': 2001,
    'You`ve got mail': 1998,
    'Pride & Prejudice': 2005
  };

  print('\nFavorite movies with Release Years:');
  moviesWithYears.forEach((movie, year) {
    print('$movie ($year)');
  });
}

// Task 2: String manipulations
void task2() {
  String original = 'You know, when a person is very, very sad, they like sunsets.';

  print('Original string: "$original"');

  String concatenated = original + ' And were you very, very sad on the day you watched fourty-four sunsets?';
  print('Concatenated: "$concatenated"');

  String substring = original.substring(0, 10);
  print('Substring (0-10): "$substring"');

  String uppercase = original.toUpperCase();
  print('Uppercase: "$uppercase"');

  String lowercase = original.toLowerCase();
  print('Lowercase: "$lowercase"');

  String replaced = original.replaceAll('sunsets', 'dusk');
  print('Replaced: "$replaced"');
}

// Task 3: Map iteration
void task3() {
  Map<String, dynamic> paintingInfo = {
    'title': 'Irises',
    'artist': 'Vincent van Gogh',
    'year': 1889,
    'medium': 'Oil on canvas',
    'dimensions': '71 cm × 93 cm',
    'location': 'J. Paul Getty Museum, Los Angeles',
    'style': 'Post-Impressionism',
    'isOnDisplay': true
  };

  print('Student Information:');
  paintingInfo.forEach((key, value) {
    print('$key: $value');
  });
}

// Task 4: Number classification function
String classifyNumber(int num) {
  if (num > 0) {
    return 'positive';
  } else if (num < 0) {
    return 'negative';
  } else {
    return 'zero';
  }
}

void task4() {
  List<int> testNumbers = [16, -5, 0, 44, -100];

  for (int num in testNumbers) {
    String result = classifyNumber(num);
    print('$num is $result');
  }
}

// Task 5: User greeting
void task5() {
  String name = 'Elen';
  int age = 21;

  print('Name: $name');
  print('Age: $age');

  String message;
  if (age < 13) {
    message = 'What a piece of work is man!'; // From "Hamlet". Meaning: You’re just beginning to discover the world.
  } else if (age < 20) {
    message = 'To thine own self be true.'; // From "Hamlet". Meaning: The youth of promise and self-discovery.
  } else if (age < 60) {
    message = 'The readiness is all.'; // From "Hamlet". Meaning: Life’s stage is yours to command.
  } else {
    message = 'Though this be madness, yet there is method in`t.'; // From "Hamlet". Meaning: Wisdom tempered by experience.
  }


  print('\nOh Dear, $name! $message');
}

// Task 6: Division with error handling
double? safeDivision(double a, double b) {
  try {
    if (b == 0) {
      throw Exception('Division by zero is not allowed');
    }
    return a / b;
  } catch (e) {
    print('Error: $e');
    return null;
  }
}

void task6() {
  // Test cases
  print('Dividing 10 by 2:');
  var result1 = safeDivision(10, 2);
  if (result1 != null) print('Result: $result1');

  print('\nDividing 15 by 3:');
  var result2 = safeDivision(15, 3);
  if (result2 != null) print('Result: $result2');

  print('\nDividing 8 by 0:');
  var result3 = safeDivision(8, 0);
  if (result3 != null) print('Result: $result3');
}

// Task 7: Current date and time
void task7() {
  DateTime now = DateTime.now();

  String formattedDate = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  String formattedTime = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';

  print('DateTime: $formattedDate $formattedTime');
}

// Task 8: Person class
class Person {
  String name;
  int age;
  String hobby;
  String job;
  String color;

  Person(this.name, this.age, this.hobby, this.job, this.color);

  void displayInfo() {
    print('Name: $name');
    print('Age: $age');
    print('Hobby: $hobby');
    print('Job: $job');
    print('Favorite color: $color');
  }
}

void task8() {
  Person person = Person('Elen Arakelyan', 21, 'Painting', 'Solution Architect', 'Green');
  person.displayInfo();
}


// Task 9: Extended Person class with life stage function
class ExtendedPerson extends Person {
  ExtendedPerson(String name, int age, String hobby, String job, String color)
      : super(name, age, hobby, job, color);

  String getLifeStage() {
    if (age < 13) {
      return 'Child';
    } else if (age < 20) {
      return 'Teenager';
    } else if (age < 65) {
      return 'Adult';
    } else {
      return 'Senior';
    }
  }
}

String determineLifeStage(int age) {
  if (age < 13) {
    return 'Child';
  } else if (age < 20) {
    return 'Teenager';
  } else if (age < 65) {
    return 'Adult';
  } else {
    return 'Senior';
  }
}

void task9() {
  List<Map<String, dynamic>> people = [
    {'name': 'Emma', 'age': 8},
    {'name': 'Michael', 'age': 15},
    {'name': 'Sarah', 'age': 30},
    {'name': 'Robert', 'age': 68},
  ];

  for (var person in people) {
    String name = person['name'];
    int age = person['age'];
    print('$name (Age $age): ${determineLifeStage(age)}');
  }
}

// Task 10: Lambda function to filter even numbers
void task10() {
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
  print('Original list: $numbers');

  var evenNumbers = numbers.where((num) => num % 2 == 0).toList();
  print('Even numbers: $evenNumbers');
}