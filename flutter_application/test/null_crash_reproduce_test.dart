import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application/null_crash.dart';

void main() {
  test('reproduce null crash', () {
    expect(() => capitalizeName(null), throwsA(isA<NoSuchMethodError>()));
  });
}
