import 'package:celia_flutter/utils/spoken_name.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses the first word of a display name', () {
    expect(spokenFirstName('Ada Lovelace'), 'Ada');
    expect(spokenFirstName('  Ada  '), 'Ada');
  });

  test('does not speak an email address as a name', () {
    expect(spokenFirstName(null), isNull);
    expect(spokenFirstName(''), isNull);
    expect(spokenFirstName('ada@example.com'), isNull);
  });
}
