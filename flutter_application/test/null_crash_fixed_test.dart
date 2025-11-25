import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application/null_crash_fixed.dart';

void main() {
  test('safe capitalization returns default for null', () {
    expect(capitalizeNameSafe(null), 'UNKNOWN');
  });

  test('nullable capitalization returns null', () {
    expect(capitalizeNameNullable(null), null);
    expect(capitalizeNameNullable('john'), 'JOHN');
  });
}
