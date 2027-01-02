import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Adderall translations reject known fallback and machine artifacts', () {
    const forbiddenByLocale = <String, List<String>>{
      'ar': [
        'الامتناع عن ممارسة الجنس',
        'الامتناع عن التدخين',
        'الرغبة الشديدة في تناول الطعام',
      ],
      'de': [
        'Auszahlung beginnt',
        'Spitzenrücknahme',
        'Brain Chemistry Rebalancing',
        'Off Adderall',
      ],
      'id': [
        'Informasi referensi pemulihan dalam bahasa Indonesia.',
        'Sumber: sumber kesehatan publik dan penelitian terkait.',
      ],
      'ko': ['출금 시작', '최대 철수', '휴가 Adderall', '할인'],
      'pl': [
        'AdderallZ',
        'AdderallZZ',
        'Major Recovery Milestone',
        'temporary',
        'intensity',
      ],
      'pt_BR': ['de folga em Adderall'],
      'ru': ['Месячный перерыв на Аддерол', 'Годовой перерыв в Adderall'],
      'th': ['การถอนเงิน', 'ลดราคา', 'การเลิกบุหรี่'],
      'ur': ['دُنیا کا خاتمہ', 'ممتاز ریٹائرڈ', 'ابی‌سلوم'],
    };

    for (final entry in forbiddenByLocale.entries) {
      final arb =
          jsonDecode(File('lib/l10n/app_${entry.key}.arb').readAsStringSync())
              as Map<String, dynamic>;
      final adderallText = arb.entries
          .where((entry) => entry.key.startsWith('adderall'))
          .map((entry) => entry.value)
          .whereType<String>()
          .join('\n');

      for (final forbidden in entry.value) {
        expect(
          adderallText,
          isNot(contains(forbidden)),
          reason: '${entry.key} must not regress to "$forbidden"',
        );
      }
    }
  });
}
