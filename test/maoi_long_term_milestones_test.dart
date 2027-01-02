import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('MAOI locales reject known translation artifacts', () {
    final indonesian =
        jsonDecode(File('lib/l10n/app_id.arb').readAsStringSync())
            as Map<String, dynamic>;
    final polish =
        jsonDecode(File('lib/l10n/app_pl.arb').readAsStringSync())
            as Map<String, dynamic>;
    final urdu =
        jsonDecode(File('lib/l10n/app_ur.arb').readAsStringSync())
            as Map<String, dynamic>;
    final korean =
        jsonDecode(File('lib/l10n/app_ko.arb').readAsStringSync())
            as Map<String, dynamic>;
    final thai =
        jsonDecode(File('lib/l10n/app_th.arb').readAsStringSync())
            as Map<String, dynamic>;

    String maoiText(Map<String, dynamic> arb) => arb.entries
        .where((entry) => entry.key.startsWith('maoi'))
        .map((entry) => entry.value)
        .whereType<String>()
        .join(String.fromCharCode(10));

    expect(
      maoiText(indonesian),
      isNot(contains('Informasi referensi pemulihan dalam bahasa Indonesia')),
    );
    expect(maoiText(polish), isNot(contains('Brain-Chemical')));
    expect(
      maoiText(urdu),
      isNot(contains('research on MAOI withdrawal reactions')),
    );
    expect(maoiText(korean), isNot(contains('효소 회수')));
    expect(maoiText(thai), isNot(contains('other ใดๆ')));
  });
}
