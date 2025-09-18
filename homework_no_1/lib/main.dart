void main() {
  print("Problem No.1: Integer to Long-Form English Number Converter");
  testNumberToWords();

  print("Problem No.2: Nested Data Structure Summation");

  var testData = [
    1,
    [2, 3, 4],
    {'a': 5, 'b': ["ab", 7]},
    (first: 8, second: "c"),
    {'c': (first: 10, second: ["xy", 12])},
    "z",
    13.5,
    [14, {'d': 15, 'e': (first: "p", second: 17)}]
  ];

  print('Processing nested data structure...');
  int result = sumNested(testData);
  print('Total sum: $result');

  // Additional test cases
  print('\nTesting individual cases:');
  print('Integer 5: ${sumNested(5)}');
  print('List [1, 2, 3]: ${sumNested([1, 2, 3])}');
  print('String "ab": ${sumNested("ab")}');
  print('Map {\'a\': 4, \'b\': [\"xy\", 6.9]}: ${sumNested({'a': 4, 'b': ["xy", 6.9]})}');
  print('Record (first: 7, second: ("z", 9)): ${sumNested((first: 7, second: ("z", 9)))}');
  print('String "abcdefghijklmnopqrstuvwxyz": ${sumNested("abcdefghijklmnopqrstuvwxyz")}');

  // Edge cases
  print('\nTesting edge cases:');
  print('Empty list []: ${sumNested([])}');
  print('Empty map {}: ${sumNested({})}');
  print('Empty string "": ${sumNested("")}');
  print('Negative number -5: ${sumNested(-5)}');
}

// PROBLEM NO.1: INTEGER TO LONG-FORM ENGLISH NUMBER CONVERTER

String numberToWords(int number) {
  if (number == 0) return "zero";

  List<String> result = [];

  int millions = number ~/ 1000000;
  if (millions > 0) {
    result.add(convertHundreds(millions));
    result.add("million");
  }

  int thousands = (number % 1000000) ~/ 1000;
  if (thousands > 0) {
    result.add(convertHundreds(thousands));
    result.add("thousand");
  }

  int hundreds = number % 1000;
  if (hundreds > 0) {
    result.add(convertHundreds(hundreds));
  }

  return result.join(" ");
}

String convertHundreds(int number) {
  List<String> units = ["", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine"];
  List<String> teens = ["ten", "eleven", "twelve", "thirteen", "fourteen", "fifteen",
    "sixteen", "seventeen", "eighteen", "nineteen"];
  List<String> tens = ["", "", "twenty", "thirty", "forty", "fifty", "sixty", "seventy", "eighty", "ninety"];

  List<String> result = [];

  int hundredsDigit = number ~/ 100;
  if (hundredsDigit > 0) {
    result.add(units[hundredsDigit]);
    result.add("hundred");
  }

  int remainder = number % 100;
  if (remainder >= 10 && remainder < 20) {
    result.add(teens[remainder - 10]);
  } else {
    int tensDigit = remainder ~/ 10;
    int unitsDigit = remainder % 10;

    if (tensDigit > 0) {
      result.add(tens[tensDigit]);
    }

    if (unitsDigit > 0) {
      result.add(units[unitsDigit]);
    }
  }

  return result.join(" ");
}

void testNumberToWords() {
  Map<int, String> testCases = {
    0: "zero",
    6: "six",
    42: "forty two",
    123: "one hundred twenty three",
    900: "nine hundred",
    8379: "eight thousand three hundred seventy nine",
    1234567: "one million two hundred thirty four thousand five hundred sixty seven",
    1000000: "one million",
    999999999: "nine hundred ninety nine million nine hundred ninety nine thousand nine hundred ninety nine",
    11: "eleven"
  };

  testCases.forEach((input, expected) {
    String result = numberToWords(input);
    bool passed = result == expected;
    print("Input number: $input");
    print("Expected English form: $expected");
    print("Output: $result");
    print("Status: ${passed ? 'PASS' : 'FAIL'}");
    print("---");
  });
}

// PROBLEM 2: NESTED DATA STRUCTURE SUMMATION

int sumNested(dynamic obj) {
  return switch (obj) {
    int n => n,

    double d => d.floor(),

    String s => sumAscii(s),

    List<dynamic> list => sumSpecialList(list),

    Map<dynamic, dynamic> map => map.values.fold(0, (sum, value) => sum + sumNested(value)),

    Record record => sumPair(record),

    _ => 0,
  };
}

int sumPair(Record p) {
  if (p case (int x, int y)) {
    return x + y;
  } else if (p case (int x, String y)) {
    return x + sumAscii(y);
  } else if (p case (String x, int y)) {
    return sumAscii(x) + y;
  } else if (p case (String x, String y)) {
    return sumAscii(x) + sumAscii(y);
  } else if (p case (var x, List<dynamic> y)) {
    return sumNested(x) + sumSpecialList(y);
  } else if (p case (List<dynamic> x, var y)) {
    return sumSpecialList(x) + sumNested(y);
  } else if (p case (var x, Map<dynamic, dynamic> y)) {
    return sumNested(x) + sumNested(y);
  } else if (p case (Map<dynamic, dynamic> x, var y)) {
    return sumNested(x) + sumNested(y);
  }

  return switch (p) {
    (first: var x, second: var y) => sumNested(x) + sumNested(y),
    (first: var x, second: var y, :var rest) => sumNested(x) + sumNested(y) + sumNested(rest),
    _ => 0,
  };
}

int sumAscii(String s) {
  if (s.isEmpty) return 0;

  int sum = 0;
  for (int i = 0; i < s.length; i++) {
    int rune = s.codeUnitAt(i);
    switch (rune) {
      case >= 0 && <= 127:
        sum += rune;
      default:
        break;
    }
  }
  return sum;
}

int sumSpecialList(List<dynamic> list) {
  if (list.isEmpty) return 0;

  return switch (list) {
    [] => 0,
    [int head] => head,
    [double head] => head.floor(),
    [String head] => sumAscii(head),
    [Record head] => sumPair(head),
    [Map<dynamic, dynamic> head] => sumNested(head),
    [List<dynamic> head] => sumSpecialList(head),

    [int head, ...var tail] => head + sumSpecialList(tail),
    [double head, ...var tail] => head.floor() + sumSpecialList(tail),
    [String head, ...var tail] => sumAscii(head) + sumSpecialList(tail),
    [Record head, ...var tail] => sumPair(head) + sumSpecialList(tail),
    [Map<dynamic, dynamic> head, ...var tail] => sumNested(head) + sumSpecialList(tail),
    [List<dynamic> head, ...var tail] => sumSpecialList(head) + sumSpecialList(tail),

    [var head, ...var tail] => sumNested(head) + sumSpecialList(tail),

    _ => list.fold(0, (sum, element) => sum + sumNested(element)),
  };
}

int sumNestedPositiveOnly(dynamic obj) {
  return switch (obj) {
    int n when n > 0 => n,
    double d when d > 0 => d.floor(),
    String s => sumAsciiLowercase(s),
    List<dynamic> list => list.fold(0, (sum, element) => sum + sumNestedPositiveOnly(element)),
    Map<dynamic, dynamic> map => map.values.fold(0, (sum, value) => sum + sumNestedPositiveOnly(value)),
    Record record => sumPairPositiveOnly(record),
    _ => 0,
  };
}

int sumPairPositiveOnly(Record p) {
  return switch (p) {
    (first: var x, second: var y) => sumNestedPositiveOnly(x) + sumNestedPositiveOnly(y),
    (var x, var y) => sumNestedPositiveOnly(x) + sumNestedPositiveOnly(y),
    _ => 0,
  };
}

int sumAsciiLowercase(String s) {
  if (s.isEmpty) return 0;

  int sum = 0;
  for (int i = 0; i < s.length; i++) {
    int rune = s.codeUnitAt(i);
    switch (rune) {
      case >= 97 && <= 122: // lowercase a-z
        sum += rune;
      default:
        break;
    }
  }
  return sum;
}

