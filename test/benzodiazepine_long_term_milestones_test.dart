import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('benzodiazepine localization regressions stay repaired', () {
    Map<String, dynamic> arb(String locale) =>
        jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
            as Map<String, dynamic>;

    final arabic = arb('ar');
    expect(
      arabic['benzodiazepineReferenceDay180'],
      isNot(contains('الامتناع عن ممارسة الجنس')),
    );

    final german = arb('de');
    expect(
      german['benzoMilestone1095Description'],
      isNot(contains('Widerruf')),
    );
    expect(
      german['benzodiazepineReferenceDay1095'],
      allOf(
        isNot(contains('Wiederfindungssignal')),
        isNot(contains('Benzo-Recovery')),
      ),
    );

    final indonesian = arb('id');
    for (final day in [180, 365, 540, 730, 1095]) {
      final reference = indonesian['benzodiazepineReferenceDay$day'] as String;
      expect(
        reference,
        isNot(contains('Informasi referensi pemulihan')),
        reason: 'Indonesian day $day must contain the real evidence article',
      );
    }

    final korean = arb('ko');
    expect(
      korean['benzodiazepineReferenceDay730'],
      allOf(isNot(contains('오랜 탈퇴')), isNot(contains('벤조 전 농도'))),
    );
    expect(korean['benzodiazepineReferenceDay1095'], isNot(contains('회수 일정')));

    final polish = arb('pl');
    expect(
      polish['benzodiazepineReferenceDay730'],
      isNot(contains('po drawaniu')),
    );
    expect(
      polish['benzodiazepineReferenceDay1095'],
      isNot(contains('thinking, memory')),
    );

    final russian = arb('ru');
    expect(
      russian['benzoMilestone365Description'],
      isNot(contains('Лечение мозга')),
    );
    expect(
      russian['benzodiazepineReferenceDay1095'],
      isNot(contains('крайний срок')),
    );
    expect(
      russian['benzodiazepineReferenceDay180'],
      isNot(contains('Psychoological')),
    );

    final thai = arb('th');
    expect(
      thai['benzodiazepineReferenceDay180'],
      isNot(contains('กำไรที่วัดได้')),
    );

    final urdu = arb('ur');
    expect(
      urdu['benzodiazepineReferenceDay730'],
      isNot(contains('معافی مانگنے')),
    );
  });
}
