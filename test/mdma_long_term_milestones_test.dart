import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('MDMA translations reject known machine-translation artifacts', () {
    const forbiddenByLocale = <String, List<String>>{
      'ar': [
        'الامتناع عن ممارسة الجنس',
        'الامتناع عن التدخين',
        'سنة واحدة مجانية',
        'الكوميديا',
      ],
      'de': [
        'Heißhunger',
        'Rücknahme',
        'Wiederfindungssignal',
        'Wo ein Monat sitzt',
      ],
      'id': [
        'Informasi referensi pemulihan dalam bahasa Indonesia',
        'Komedo',
        'Gratis Satu Tahun',
      ],
      'pl': [
        'The Midweek Blues',
        'Trzy miesiące Off MDMA',
        'Hydraulika',
        'nastroje i energii',
      ],
      'pt': ['desmaio'],
      'pt_BR': [
        'desmaio',
        'folga no MDMA',
        'desconto em MDMA',
        'Um ano grátis',
      ],
      'ru': ['одноразового снижения дозы'],
      'th': ['เลิกบุหรี่', 'ความอยากอาหาร', 'ส่วนลด MDMA', 'ฟรีหนึ่งปี'],
      'ur': ['آذربائیجان', 'مریخ', 'Hydration', 'دو رنگ'],
    };

    for (final entry in forbiddenByLocale.entries) {
      final arb =
          jsonDecode(File('lib/l10n/app_${entry.key}.arb').readAsStringSync())
              as Map<String, dynamic>;
      final mdmaText = arb.entries
          .where(
            (item) =>
                item.key.startsWith('mdmaMilestone') ||
                item.key.startsWith('mdmaReferenceDay'),
          )
          .map((item) => item.value)
          .whereType<String>()
          .join('\n');

      for (final fragment in entry.value) {
        expect(
          mdmaText,
          isNot(contains(fragment)),
          reason: '${entry.key} must not contain machine artifact "$fragment"',
        );
      }
    }
  });
}
