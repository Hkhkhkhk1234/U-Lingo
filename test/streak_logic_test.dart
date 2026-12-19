// CR-01: the streak must follow calendar days, not 24-hour periods.
// The dates are sample data. 14 December 2026 is a Monday.

import 'package:flutter_test/flutter_test.dart';
import 'package:ulingo/screens/dashboard_screen.dart';

void main() {
  group('calculateStreak', () {
    test('Mon 23:00 to Tue 08:00 increases the streak by 1', () {
      final result = calculateStreak(
        5,
        DateTime(2026, 12, 14, 23),
        DateTime(2026, 12, 15, 8),
      );
      expect(result, 6);
    });

    test('Mon 08:00 to Wed 07:00 resets the streak to 1', () {
      final result = calculateStreak(
        5,
        DateTime(2026, 12, 14, 8),
        DateTime(2026, 12, 16, 7),
      );
      expect(result, 1);
    });

    test('Tue 08:00 to Tue 22:00 leaves the streak unchanged', () {
      final result = calculateStreak(
        5,
        DateTime(2026, 12, 15, 8),
        DateTime(2026, 12, 15, 22),
      );
      expect(result, 5);
    });
  });
}
