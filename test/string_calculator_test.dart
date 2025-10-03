import 'package:flutter_test/flutter_test.dart';

import 'package:tdd_calculator/string_calculator.dart';

void main() {
  group('StringCalculator.add', () {
    test('returns 0 for empty string', () {
      final calculator = StringCalculator();
      expect(calculator.add(''), 0);
    });

    test('returns number for single value', () {
      final calculator = StringCalculator();
      expect(calculator.add('1'), 1);
      expect(calculator.add('42'), 42);
    });

    test('sums two comma-separated numbers', () {
      final calculator = StringCalculator();
      expect(calculator.add('1,5'), 6);
      expect(calculator.add('10,20'), 30);
    });

    test('sums any count of comma-separated numbers', () {
      final calculator = StringCalculator();
      expect(calculator.add('1,2,3,4,5'), 15);
      expect(calculator.add('7,8,9'), 24);
    });

    test('supports newlines as delimiters', () {
      final calculator = StringCalculator();
      expect(calculator.add('1\n2,3'), 6);
      expect(calculator.add('4\n5\n6'), 15);
    });

    test('supports custom delimiter syntax //;\\n', () {
      final calculator = StringCalculator();
      expect(calculator.add('//;\n1;2'), 3);
      expect(calculator.add('//|\n1|2|3'), 6);
    });

    test('throws on negative numbers with all in message', () {
      final calculator = StringCalculator();
      expect(
        () => calculator.add('1,-2,3,-4'),
        throwsA(predicate((e) =>
            e is ArgumentError && e.message == 'negative numbers not allowed -2,-4')),
      );
    });
  });
}

