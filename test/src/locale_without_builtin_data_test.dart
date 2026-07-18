import 'package:jiffy/jiffy.dart';
import 'package:test/test.dart';

// Issue #326: a valid Intl locale that Jiffy has no built-in ordinal or
// relative-time data for (for example `ro`) used to throw at construction,
// even when that data is never used. It should fall back, not throw.
void main() {
  tearDown(() async {
    await Jiffy.setLocale('en');
  });

  group('valid locale without built-in ordinal/relative data (ro)', () {
    test('constructing does not throw', () async {
      await Jiffy.setLocale('ro');
      expect(Jiffy.now, returnsNormally);
    });

    test('plain formatting does not throw', () async {
      await Jiffy.setLocale('ro');
      final s = Jiffy.parseFromDateTime(DateTime(2020, 1, 2))
          .format(pattern: 'yyyy-MM-dd');
      expect(s, '2020-01-02');
    });

    test('a `do` token yields no ordinal suffix', () async {
      await Jiffy.setLocale('ro');
      final s =
          Jiffy.parseFromDateTime(DateTime(2020, 1, 1)).format(pattern: 'do');
      expect(s, '1');
    });

    test('fromNow does not throw (English relative fallback)', () async {
      await Jiffy.setLocale('ro');
      expect(() => Jiffy.parse('2000-01-01').fromNow(), returnsNormally);
    });
  });
}
