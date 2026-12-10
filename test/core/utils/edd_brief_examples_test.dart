import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/models/dating_result.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

/// The examples from the EDD brief, run against the existing core code.
/// These only read core; they don't change it.
void main() {
  final now = DateTime.utc(2026, 12, 10);
  final lmp = DateTime.utc(2026, 1, 10);

  DatingResult lmpEdd({
    DateTime? lastPeriod,
    bool regular = true,
    int? length,
  }) => eddFromLastPeriod(
    lastPeriod: lastPeriod ?? lmp,
    cyclesRegular: regular,
    cycleLengthDays: length,
    now: now,
  );

  group('LMP + cycle adjustment', () {
    test('a 28-day cycle adds 280 days', () {
      expect(lmpEdd(length: 28).edd, DateTime.utc(2026, 10, 17));
    });

    test('the default cycle length is 28 days', () {
      expect(lmpEdd().edd, DateTime.utc(2026, 10, 17));
    });

    test('a 30-day cycle adds 282 days', () {
      expect(lmpEdd(length: 30).edd, DateTime.utc(2026, 10, 19));
    });

    test('a 26-day cycle adds 278 days', () {
      expect(lmpEdd(length: 26).edd, DateTime.utc(2026, 10, 15));
    });

    test('the ends of the supported range adjust the date', () {
      expect(lmpEdd(length: 21).edd, DateTime.utc(2026, 10, 10));
      expect(lmpEdd(length: 35).edd, DateTime.utc(2026, 10, 24));
      expect(lmpEdd(length: 21).confidence, DatingConfidence.good);
    });

    test('lengths outside 21-35 are not used and the date is low confidence',
        () {
      for (final length in [20, 36, 40]) {
        final result = lmpEdd(length: length);

        expect(result.edd, DateTime.utc(2026, 10, 17));
        expect(result.confidence, DatingConfidence.low);
        expect(result.note, isNotNull);
      }
    });

    test('irregular cycles ignore the length and are low confidence', () {
      final result = lmpEdd(regular: false, length: 30);

      expect(result.edd, DateTime.utc(2026, 10, 17));
      expect(result.confidence, DatingConfidence.low);
      expect(result.method, DatingMethod.lastMenstrualPeriod);
    });

    test('returns a UTC calendar date, not a timestamp', () {
      final edd = lmpEdd(length: 30).edd;

      expect(edd, isA<DateTime>());
      expect(edd.isUtc, isTrue);
      expect(edd.hour, 0);
    });
  });

  group('invalid LMP dates', () {
    test('rejects a future LMP', () {
      expect(
        () => lmpEdd(lastPeriod: DateTime.utc(2026, 12, 11)),
        throwsArgumentError,
      );
    });

    test('accepts today', () {
      expect(() => lmpEdd(lastPeriod: now), returnsNormally);
    });

    test('rejects an LMP more than 300 days ago, accepts exactly 300', () {
      expect(
        () => lmpEdd(lastPeriod: DateTime.utc(2026, 2, 12)),
        throwsArgumentError,
      );
      expect(
        () => lmpEdd(lastPeriod: DateTime.utc(2026, 2, 13)),
        returnsNormally,
      );
    });
  });

  group('month and year boundaries', () {
    test('across a year end', () {
      expect(
        lmpEdd(lastPeriod: DateTime.utc(2026, 3, 31), length: 28).edd,
        DateTime.utc(2027, 1, 5),
      );
      expect(
        lmpEdd(lastPeriod: DateTime.utc(2026, 3, 31), length: 30).edd,
        DateTime.utc(2027, 1, 7),
      );
    });

    test('across a leap day', () {
      final result = eddFromLastPeriod(
        lastPeriod: DateTime.utc(2027, 5, 26),
        now: DateTime.utc(2027, 6, 1),
      );

      expect(result.edd, DateTime.utc(2028, 3, 1));
    });

    test('time of day on the input does not move the result', () {
      final result = lmpEdd(lastPeriod: DateTime(2026, 1, 10, 23, 59));

      expect(result.edd, DateTime.utc(2026, 10, 17));
    });
  });

  group('gestational age from the EDD', () {
    final edd = DateTime.utc(2027, 7, 1);

    test('10 weeks, 4 days is 74 completed days', () {
      final age = gestationalAge(edd, now: DateTime.utc(2026, 12, 7));

      expect(age.weeks, 10);
      expect(age.days, 4);
      expect(age.totalDays, 74);
    });

    test('exactly 40 weeks on the due date', () {
      final age = gestationalAge(edd, now: edd);

      expect(age.weeks, 40);
      expect(age.days, 0);
    });

    test('keeps counting after the due date', () {
      final age = gestationalAge(edd, now: DateTime.utc(2027, 7, 4));

      expect(age.weeks, 40);
      expect(age.days, 3);
      expect(isPastDueDate(edd, now: DateTime.utc(2027, 7, 4)), isTrue);
    });

    test('trimester switches at 14w0d and 28w0d', () {
      expect(trimester(edd, now: DateTime.utc(2026, 12, 30)), 1); // 13w6d
      expect(trimester(edd, now: DateTime.utc(2026, 12, 31)), 2); // 14w0d
      expect(trimester(edd, now: DateTime.utc(2027, 4, 7)), 2); // 27w6d
      expect(trimester(edd, now: DateTime.utc(2027, 4, 8)), 3); // 28w0d
    });
  });

  group('other methods', () {
    test('conception date adds 266 days', () {
      final result = eddFromConception(DateTime.utc(2026, 11, 1), now: now);

      expect(result.edd, DateTime.utc(2027, 7, 25));
    });

    test('IVF day-5 transfer adds 261 days', () {
      final result = eddFromIvfTransfer(
        transferDate: DateTime.utc(2026, 11, 1),
        embryoAgeDays: 5,
        now: now,
      );

      expect(result.edd, DateTime.utc(2027, 7, 20));
    });

    test('ultrasound at 8w0d counts forward to 40 weeks', () {
      final result = eddFromUltrasound(
        scanDate: DateTime.utc(2026, 11, 1),
        gestationalWeeks: 8,
        now: now,
      );

      expect(result.edd, DateTime.utc(2027, 6, 13));
    });
  });
}
