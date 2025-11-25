import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application/calculator.dart';

void main() {
  group('Calculator.add - unit tests', () {
    final calc = Calculator();

    test('positive numbers', () {
      final a = 2, b = 3;
      final result = calc.add(a, b);
      expect(result, 5);
    });

    test('zeros', () {
      final a = 0, b = 0;
      final result = calc.add(a, b);
      expect(result, 0);
    });

    test('negative numbers', () {
      final a = -4, b = -6;
      final result = calc.add(a, b);
      expect(result, -10);
    });

    test('mixed positive and negative', () {
      final a = -3, b = 7;
      final result = calc.add(a, b);
      expect(result, 4);
    });

    test('large numbers', () {
      final a = 1000000, b = 2000000;
      final result = calc.add(a, b);
      expect(result, 3000000);
    });
  });
}
