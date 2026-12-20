import 'package:flutter_test/flutter_test.dart';
import 'package:torque/domain/domain.dart';

void main() {
  group('expectedCheckDigit', () {
    test('the published example, whose digit is X (remainder 10)', () {
      expect(expectedCheckDigit('1M8GDM9AXKP042788'), 'X');
    });

    test('all ones sums to 89, which is 1 mod 11', () {
      expect(expectedCheckDigit('11111111111111111'), '1');
    });

    test(
      'is case-insensitive',
      () => expect(expectedCheckDigit('1m8gdm9axkp042788'), 'X'),
    );

    test('nothing for a wrong length or a character with no value', () {
      expect(expectedCheckDigit('1M8GDM9AXKP04278'), isNull);
      expect(expectedCheckDigit('1M8GDM9AXKP0427888'), isNull);
      expect(expectedCheckDigit('1M8GDM9AXKP04278I'), isNull);
      expect(expectedCheckDigit('1M8GDM9AXKP04278-'), isNull);
    });

    test(
      'the remainder comes out as every digit 0 to 9 across real-shaped VINs',
      () {
        // Vary position 17 (weight 2): the sum moves by 2 per step, so the
        // remainders cycle through every value and X appears.
        final seen = {
          for (var d = 0; d < 10; d++) expectedCheckDigit('1M8GDM9A0KP04278$d'),
        };
        expect(seen.length, 10);
        expect(seen.every((c) => c != null), isTrue);
      },
    );
  });

  group('checkVinDigit', () {
    test('valid', () {
      expect(checkVinDigit('1M8GDM9AXKP042788'), VinCheck.valid);
      expect(checkVinDigit('11111111111111111'), VinCheck.valid);
    });

    test('a single wrong character anywhere is caught', () {
      const good = '1M8GDM9AXKP042788';
      for (var i = 0; i < 17; i++) {
        if (i == 8) {
          continue; // changing the check digit itself is covered below
        }
        // Swap in a different character of the same kind.
        final c = good[i];
        final other = RegExp(r'\d').hasMatch(c)
            ? (c == '1' ? '2' : '1')
            : (c == 'K' ? 'L' : 'K');
        final bad = good.replaceRange(i, i + 1, other);
        // Weighted sums can only collide if the value difference is a multiple
        // of 11, which no single swap of these characters reaches... except
        // where the position's weight is 0 (position 9 only).
        expect(
          checkVinDigit(bad),
          VinCheck.invalid,
          reason: 'position ${i + 1}: $bad',
        );
      }
    });

    test('a wrong check digit is caught', () {
      expect(checkVinDigit('1M8GDM9A1KP042788'), VinCheck.invalid);
      expect(checkVinDigit('1M8GDM9A0KP042788'), VinCheck.invalid);
    });

    test('North American only: first character 1 to 5', () {
      // A VIN with a deliberately wrong 9th character, for each first character.
      String withWrongDigit(String first) {
        final probe = '${first}M8GDM9A0KP042788';
        final right = expectedCheckDigit(probe)!;
        final wrong = right == '0' ? '1' : '0';
        return '${first}M8GDM9A${wrong}KP042788';
      }

      for (final first in ['1', '2', '3', '4', '5']) {
        expect(
          checkVinDigit(withWrongDigit(first)),
          VinCheck.invalid,
          reason: first,
        );
      }
      for (final first in ['J', 'W', 'S', 'K', '6', '9', 'Z']) {
        expect(
          checkVinDigit(withWrongDigit(first)),
          VinCheck.notApplicable,
          reason: first,
        );
      }
    });

    test('a Japanese VIN with a "wrong" digit is not flagged', () {
      expect(checkVinDigit('JM1NDAM75L0100001'), VinCheck.notApplicable);
    });

    test('bad shape is not applicable (the shape check reports that)', () {
      expect(checkVinDigit('1M8GDM9AXKP04278'), VinCheck.notApplicable);
      expect(checkVinDigit(''), VinCheck.notApplicable);
    });
  });

  group('verifyVin', () {
    test('a warning, never a block', () {
      final f = verifyVin('1M8GDM9A1KP042788');
      expect(f.single.code, FindingCode.vinCheckDigit);
      expect(f.blocked, isFalse);
    });

    test('nothing for a good, foreign or malformed VIN', () {
      expect(verifyVin('1M8GDM9AXKP042788'), isEmpty);
      expect(verifyVin('JM1NDAM75L0100001'), isEmpty);
      expect(verifyVin('short'), isEmpty);
    });
  });
}
