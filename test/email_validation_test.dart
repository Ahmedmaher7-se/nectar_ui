import 'package:flutter_test/flutter_test.dart';
import 'package:nectar_ui/core/functions/email_validation.dart';

void main() {
  test('accepts a valid email address', () {
    expect(validateEmail('student@example.com'), isTrue);
  });

  test('rejects an invalid email address', () {
    expect(validateEmail('not-an-email'), isFalse);
  });
}
