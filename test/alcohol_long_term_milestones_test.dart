import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Alcohol translations reject known machine artifacts', () {
    const forbiddenByLocale = <String, List<String>>{
      'ar': ['إزالة الإهانة'],
      'de': ['Brain Volume Recovery', 'Continue Recovery'],
      'id': [
        'Informasi referensi pemulihan dalam bahasa Indonesia.',
        'Sumber: sumber kesehatan publik dan penelitian terkait.',
      ],
      'ko': ['모욕 제거', '리프팅 효과'],
      'pl': [
        'drawall',
        'regrinth',
        'ożywienie gospodarcze',
        'Staying abstynent',
      ],
      'th': ['การเลิกบุหรี่', 'เงียบขรึม'],
      'ur': ['Exsety', 'نظامِ‌شمسی', 'ایمرجنسی سسٹم', 'مئی بیگین'],
    };

    for (final entry in forbiddenByLocale.entries) {
      final arb =
          jsonDecode(File('lib/l10n/app_${entry.key}.arb').readAsStringSync())
              as Map<String, dynamic>;
      final alcoholText = arb.entries
          .where((entry) => entry.key.startsWith('alcohol'))
          .map((entry) => entry.value)
          .whereType<String>()
          .join('\n');

      for (final forbidden in entry.value) {
        expect(
          alcoholText,
          isNot(contains(forbidden)),
          reason: '${entry.key} must not regress to "$forbidden"',
        );
      }
    }
  });
}
