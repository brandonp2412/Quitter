import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('custom locale copy avoids known machine-translation regressions', () {
    const forbiddenByLocale = {
      'ar': ['عقلك ينظف', 'يعاني العديد', 'الاعتدال على المدى الطويل'],
      'de': [
        'Recovery Achievement',
        'Entzugserscheinungen Peak',
        'Sie stehen vor dem Sturm',
        'Ihr Körper',
      ],
      'id': ['nafsu makan', 'Gejala Penarikan', 'belakangmu'],
      'ko': ['금주', '절주', '복구 마일스톤'],
      'pl': ['Milestone', 'trwałej naprawy', 'spłacaj'],
      'pt': ['Seu corpo', 'Sua mente', 'Realização de recuperação'],
      'pt_BR': [
        '!Os sintomas',
        '!Após',
        'Recuperação Antecipada',
        'Realização de recuperação',
      ],
      'th': ['ความอยากอาหาร', 'กำเริบของโรค', '!หลัง'],
      'ur': ['جِلد کا رنگ', 'اِس کا نتیجہ', 'اَے میرے بیٹے', 'سوبریٹی'],
    };

    for (final entry in forbiddenByLocale.entries) {
      final arb =
          jsonDecode(File('lib/l10n/app_${entry.key}.arb').readAsStringSync())
              as Map<String, dynamic>;
      final customCopy = arb.entries
          .where((item) => item.key.startsWith('customMilestone'))
          .map((item) => item.value)
          .whereType<String>()
          .join('\n');

      for (final forbidden in entry.value) {
        expect(
          customCopy,
          isNot(contains(forbidden)),
          reason:
              '${entry.key} must not contain known machine artifact: $forbidden',
        );
      }
    }
  });
}
