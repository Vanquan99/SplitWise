import 'package:flutter_test/flutter_test.dart';
import 'package:split_wise/core/utils/validators.dart';

void main() {
  group('Validators', () {
    group('amount', () {
      test('should return null for valid amount', () {
        expect(Validators.amount('100'), null);
        expect(Validators.amount('1000'), null);
        expect(Validators.amount('0.5'), null);
      });

      test('should return error for empty amount', () {
        expect(Validators.amount(''), isNotNull);
        expect(Validators.amount(null), isNotNull);
        expect(Validators.amount('   '), isNotNull);
      });

      test('should return error for negative or zero amount', () {
        expect(Validators.amount('0'), isNotNull);
        expect(Validators.amount('-100'), isNotNull);
      });

      test('should return error for invalid amount format', () {
        expect(Validators.amount('abc'), isNotNull);
        expect(Validators.amount('12.34.56'), isNotNull);
        expect(Validators.amount('100đ'), isNotNull);
      });

      test('should return error for too large amount', () {
        expect(Validators.amount('9999999999999'), isNotNull);
      });
    });

    group('required', () {
      test('should return null for non-empty value', () {
        expect(Validators.required('test'), null);
        expect(Validators.required('123'), null);
      });

      test('should return error for empty value', () {
        expect(Validators.required(''), isNotNull);
        expect(Validators.required(null), isNotNull);
        expect(Validators.required('   '), isNotNull);
      });

      test('should include field name in error message', () {
        final error = Validators.required('', fieldName: 'Tên');
        expect(error, contains('Tên'));
      });
    });

    group('groupName', () {
      test('should return null for valid group name', () {
        expect(Validators.groupName('Team A'), null);
        expect(Validators.groupName('My Group 123'), null);
        expect(Validators.groupName('abc'), null);
      });

      test('should return error for empty name', () {
        expect(Validators.groupName(''), isNotNull);
        expect(Validators.groupName(null), isNotNull);
        expect(Validators.groupName('   '), isNotNull);
      });

      test('should return error for too short name', () {
        expect(Validators.groupName('ab'), isNotNull);
        expect(Validators.groupName('a'), isNotNull);
      });

      test('should return error for too long name', () {
        final longName = 'a' * 51;
        expect(Validators.groupName(longName), isNotNull);
      });
    });

    group('memberCount', () {
      test('should return null for valid member count', () {
        expect(Validators.memberCount('2'), null);
        expect(Validators.memberCount('10'), null);
        expect(Validators.memberCount('100'), null);
      });

      test('should return error for less than 2 members', () {
        expect(Validators.memberCount('1'), isNotNull);
        expect(Validators.memberCount('0'), isNotNull);
      });

      test('should return error for more than 100 members', () {
        expect(Validators.memberCount('101'), isNotNull);
        expect(Validators.memberCount('1000'), isNotNull);
      });

      test('should return error for invalid format', () {
        expect(Validators.memberCount('abc'), isNotNull);
        expect(Validators.memberCount('2.5'), isNotNull);
      });
    });

    group('note', () {
      test('should return null for empty note (optional)', () {
        expect(Validators.note(''), null);
        expect(Validators.note(null), null);
      });

      test('should return null for valid note', () {
        expect(Validators.note('This is a note'), null);
        expect(Validators.note('Short'), null);
      });

      test('should return error for too long note', () {
        final longNote = 'a' * 201;
        expect(Validators.note(longNote), isNotNull);
      });

      test('should respect custom max length', () {
        final note50 = 'a' * 50;
        final note51 = 'a' * 51;

        expect(Validators.note(note50, maxLength: 50), null);
        expect(Validators.note(note51, maxLength: 50), isNotNull);
      });
    });

    group('email', () {
      test('should return null for valid email', () {
        expect(Validators.email('test@example.com'), null);
        expect(Validators.email('user.name@domain.co.uk'), null);
        expect(Validators.email('user+tag@example.com'), null);
      });

      test('should return error for invalid email', () {
        expect(Validators.email('invalid'), isNotNull);
        expect(Validators.email('test@'), isNotNull);
        expect(Validators.email('@example.com'), isNotNull);
        expect(Validators.email('test@domain'), isNotNull);
        expect(Validators.email('test space@example.com'), isNotNull);
      });

      test('should return error for empty email', () {
        expect(Validators.email(''), isNotNull);
        expect(Validators.email(null), isNotNull);
      });
    });

    group('phoneNumber', () {
      test('should return null for valid Vietnamese phone', () {
        expect(Validators.phoneNumber('0901234567'), null);
        expect(Validators.phoneNumber('+84901234567'), null);
        expect(Validators.phoneNumber('0123456789'), null);
      });

      test('should return error for invalid phone', () {
        expect(Validators.phoneNumber('123'), isNotNull);
        expect(Validators.phoneNumber('09012345'), isNotNull);
        expect(Validators.phoneNumber('abc1234567'), isNotNull);
      });

      test('should handle phone with spaces or dashes', () {
        expect(Validators.phoneNumber('090 123 4567'), null);
        expect(Validators.phoneNumber('090-123-4567'), null);
      });
    });

    group('combine', () {
      test('should pass all validators', () {
        final validator = Validators.combine([
          Validators.required,
          (value) => Validators.amount(value),
        ]);

        expect(validator('100'), null);
      });

      test('should return first error', () {
        final validator = Validators.combine([
          Validators.required,
          (value) => Validators.amount(value),
        ]);

        expect(validator(''), isNotNull);
        expect(validator('abc'), isNotNull);
      });
    });
  });
}
