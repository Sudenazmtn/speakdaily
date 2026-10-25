import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/utils/validators/auth_validators.dart';

void main() {
  test('email validator', () {
    expect(AuthValidators.email(''), isNotNull);
    expect(AuthValidators.email('sude@'), isNotNull);
    expect(AuthValidators.email('sude@mail'), isNotNull);
    expect(AuthValidators.email(' sude@mail.com '), isNull);
  });

  test('password needs at least the minimum length', () {
    expect(AuthValidators.password(''), isNotNull);
    expect(AuthValidators.password('short'), isNotNull);
    expect(AuthValidators.password('longenough'), isNull);
    expect(AuthValidators.loginPassword('x'), isNull);
  });

  test('confirm password compares against the live value', () {
    var original = 'secret123';
    final validator = AuthValidators.confirmPassword(() => original);
    expect(validator('secret123'), isNull);
    original = 'changed123';
    expect(validator('secret123'), isNotNull);
  });

  test('display name is required and bounded', () {
    expect(AuthValidators.displayName('  '), isNotNull);
    expect(AuthValidators.displayName('a' * 41), isNotNull);
    expect(AuthValidators.displayName('Sudenaz'), isNull);
  });

  test('AppUserModel helpers', () {
    const member = AppUserModel(
      uid: '1',
      isGuest: false,
      email: 'sude@mail.com',
      displayName: 'sudenaz metin',
    );
    expect(member.firstName, 'sudenaz');
    expect(member.initial, 'S');
    const guest = AppUserModel(uid: '2', isGuest: true);
    expect(guest.firstName, isNull);
    expect(guest.initial, isEmpty);
  });
}
