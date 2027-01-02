import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('marijuana translations reject known machine artifacts', () {
    const forbiddenByLocale = <String, List<String>>{
      'ar': [
        'الامتناع عن ممارسة الجنس',
        'الامتناع عن التدخين',
        'الوجبات الجاهزة',
      ],
      'de': [
        'Warum Abhebungen passieren',
        'Was Peaks Early',
        'Was ist noch Settling',
        'Auszahlungs-Timeline',
        'Memory-Funktion',
      ],
      'id': ['Informasi referensi pemulihan dalam bahasa Indonesia'],
      'ko': ['대마초 철수', '인출 일정'],
      'pl': [
        'Marihuana Withdrawal',
        'Sharpens koncentracji',
        'Planowanie i podejmowanie decyzji - Recover',
      ],
      'pt': [
        'a partir daqui é tudo difícil',
        'Papa et al.',
        'Retornos de estabilidade de humor',
      ],
      'pt_BR': [
        'a partir daqui é tudo difícil',
        'Papa et al.',
        'Como realmente era o cronograma de retirada',
      ],
      'ru': ['Концентрация обостряет', 'отсюда все в гору'],
      'th': ['ถอนเงิน', 'เลิกบุหรี่', 'สมเด็จพระสันตะปาปา'],
      'ur': [
        'district district',
        'جنگ عظیم دوم',
        'ذیابیطس کی علامات',
        'پُراسرار ہتھیار',
        'Planning and Decing',
      ],
    };

    for (final entry in forbiddenByLocale.entries) {
      final arb =
          jsonDecode(File('lib/l10n/app_${entry.key}.arb').readAsStringSync())
              as Map<String, dynamic>;
      final marijuanaText = arb.entries
          .where(
            (entry) =>
                entry.key.startsWith('marijuanaMilestone') ||
                entry.key.startsWith('marijuanaReferenceDay'),
          )
          .map((entry) => entry.value)
          .whereType<String>()
          .join('\n');

      for (final fragment in entry.value) {
        expect(
          marijuanaText,
          isNot(contains(fragment)),
          reason: '${entry.key} must not contain machine artifact "$fragment"',
        );
      }
    }
  });
}
