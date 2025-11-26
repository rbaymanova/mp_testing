import 'package:flutter_test/flutter_test.dart';
import 'package:mp_testing/calculator.dart';

void main() {
  group('Calculator.add', () {
    final calculator = Calculator();

    test('adds two positive numbers', () {
      final a = 2, b = 3;
      final result = calculator.add(a, b);
      expect(result, 5);
    });

    test('adds positive and negative number', () {
      final a = 5, b = -3;
      final result = calculator.add(a, b);
      expect(result, 2);
    });

    test('adds negatives', () {
      final a = -4, b = -6;
      final result = calculator.add(a, b);
      expect(result, -10);
    });

    test('adds zero and number', () {
      final a = 0, b = 7;
      final result = calculator.add(a, b);
      expect(result, 7);
    });

    test('adds number and zero', () {
      final a = -8, b = 0;
      final result = calculator.add(a, b);
      expect(result, -8);
    });
  });
}
