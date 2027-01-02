import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';

void main() {
  test(
    'opioid translations avoid known machine-translation artifacts',
    () async {
      final indonesian = await AppLocalizations.delegate.load(
        const Locale('id'),
      );
      final polish = await AppLocalizations.delegate.load(const Locale('pl'));
      final thai = await AppLocalizations.delegate.load(const Locale('th'));
      final urdu = await AppLocalizations.delegate.load(const Locale('ur'));
      final arabic = await AppLocalizations.delegate.load(const Locale('ar'));
      final korean = await AppLocalizations.delegate.load(const Locale('ko'));
      final brazilianPortuguese = await AppLocalizations.delegate.load(
        const Locale('pt', 'BR'),
      );

      expect(
        indonesian.opioidReferenceDay730,
        isNot(contains('Informasi referensi pemulihan dalam bahasa Indonesia')),
      );

      final polishCopy = [
        polish.opioidMilestone365Title,
        polish.opioidReferenceDay30,
        polish.opioidReferenceDay90,
        polish.opioidReferenceDay180,
        polish.opioidReferenceDay365,
        polish.opioidReferenceDay730,
      ].join('\n');
      expect(polishCopy, isNot(contains('Off Opioids')));
      expect(polishCopy, isNot(contains('Neural Plasticity Brain')));
      expect(polishCopy, isNot(contains('on PubMed')));

      final thaiCopy = [
        thai.opioidReferenceDay1,
        thai.opioidReferenceDay7,
        thai.opioidReferenceDay60,
        thai.opioidReferenceDay90,
        thai.opioidReferenceDay180,
        thai.opioidReferenceDay365,
        thai.opioidReferenceDay730,
      ].join('\n');
      expect(thaiCopy, isNot(contains('เลิกบุหรี่')));
      expect(thaiCopy, isNot(contains('ความอยากอาหาร')));

      final urduCopy = [
        urdu.opioidReferenceDay1,
        urdu.opioidReferenceDay180,
        urdu.opioidReferenceDay730,
      ].join('\n');
      expect(urduCopy, isNot(contains('access-date')));
      expect(urduCopy, isNot(contains('archive-date')));
      expect(urduCopy, isNot(contains('اوکاڑہ')));

      final arabicCopy = [
        arabic.opioidReferenceDay1,
        arabic.opioidReferenceDay60,
        arabic.opioidReferenceDay90,
        arabic.opioidReferenceDay180,
        arabic.opioidReferenceDay365,
      ].join('\n');
      expect(arabicCopy, isNot(contains('الامتناع عن ممارسة الجنس')));

      final koreanCopy = [
        korean.opioidReferenceDay1,
        korean.opioidReferenceDay30,
        korean.opioidReferenceDay90,
        korean.opioidReferenceDay180,
        korean.opioidReferenceDay365,
        korean.opioidReferenceDay730,
      ].join('\n');
      expect(koreanCopy, isNot(contains('금주')));

      expect(
        brazilianPortuguese.opioidReferenceDay365,
        isNot(contains('folga em opioides')),
      );
    },
  );
}
