import 'package:flutter_test/flutter_test.dart';
import 'package:spotify_app/common/helpers/format_duration.dart';

void main() {
  group('formatDuration', () {
    test('formats seconds as m:ss', () {
      expect(formatDuration(0), '0:00');
      expect(formatDuration(5), '0:05');
      expect(formatDuration(65), '1:05');
      expect(formatDuration(215), '3:35');
    });

    test('rounds fractional seconds', () {
      expect(formatDuration(59.6), '1:00');
    });
  });
}
