import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/locale_utils.dart';
import 'package:quitter/settings_page.dart';
import 'package:quitter/app_theme_mode.dart';
import 'package:quitter/color_scheme_type.dart';
import 'package:quitter/app_scheme.dart';
import 'package:quitter/settings_provider.dart';
import 'package:quitter/addiction_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SettingsProvider settingsProvider;
  late AddictionProvider addictionProvider;

  final allAddictions = {
    'alcohol': DateTime.now().toIso8601String(),
    'vaping': DateTime.now().toIso8601String(),
    'smoking': DateTime.now().toIso8601String(),
    'marijuana': DateTime.now().toIso8601String(),
    'nicotine_pouches': DateTime.now().toIso8601String(),
    'opioids': DateTime.now().toIso8601String(),
    'social_media': DateTime.now().toIso8601String(),
    'pornography': DateTime.now().toIso8601String(),
    'cocaine': DateTime.now().toIso8601String(),
    'benzos': DateTime.now().toIso8601String(),
    'meth': DateTime.now().toIso8601String(),
    'adderall': DateTime.now().toIso8601String(),
  };

  setUp(() async {
    SharedPreferences.setMockInitialValues(allAddictions);
    settingsProvider = SettingsProvider();
    await settingsProvider.loadPreferences();
    addictionProvider = AddictionProvider();
    await addictionProvider.loadAddictions();
  });

  Widget createTestWidget() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsProvider>.value(value: settingsProvider),
        ChangeNotifierProvider<AddictionProvider>.value(
          value: addictionProvider,
        ),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) => MaterialApp(
          locale: settings.locale == 'system'
              ? null
              : localeFromPreference(settings.locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SettingsPage(),
        ),
      ),
    );
  }

  group('SettingsPage', () {
    testWidgets('settings lists every section', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('Appearance'), findsOneWidget);
      expect(find.text('System'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Pure black'), findsOneWidget);

      await tester.pumpAndSettle();
      final items = [
        ('Alcohol', -50.0),
        ('Vaping', -50.0),
        ('Smoking', -50.0),
        ('Marijuana', -50.0),
        ('Nicotine pouches', -50.0),
        ('Opioids', -50.0),
        ('About', -300.0),
        ("What's new", -300.0),
        ('Enjoying the app?', -300.0),
        ('Report a bug', -300.0),
        ('Export data', -300.0),
        ('Import data', -300.0),
      ];
      for (final (item, step) in items) {
        await tester.dragUntilVisible(
          find.text(item),
          find.byType(ListView),
          Offset(0, step),
        );
        expect(find.text(item), findsOneWidget);
      }
    });

    testWidgets('custom palette colour updates and persists the app theme', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      final customSwatch = find.byKey(const Key('customThemeColor'));
      await tester.ensureVisible(customSwatch);
      await tester.tap(customSwatch);
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('hexColorField')), '#2244CC');
      await tester.tap(find.byKey(const Key('applyCustomColor')));
      await tester.pumpAndSettle();

      expect(settingsProvider.colorSchemeType, ColorSchemeType.custom);
      expect(settingsProvider.customColor.toARGB32(), 0xFF2244CC);

      final reloaded = SettingsProvider();
      await reloaded.loadPreferences();
      expect(reloaded.colorSchemeType, ColorSchemeType.custom);
      expect(reloaded.customColor.toARGB32(), 0xFF2244CC);

      final expected = ColorScheme.fromSeed(
        seedColor: const Color(0xFF2244CC),
        brightness: Brightness.dark,
      );
      expect(
        AppScheme.getColorScheme(
          reloaded.colorSchemeType,
          Brightness.dark,
          null,
          reloaded.customColor,
        ).primary,
        expected.primary,
      );
    });

    testWidgets(
      'language picker lists every supported locale and applies now',
      (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());

        expect(find.text('Language'), findsOneWidget);
        expect(find.text('System default'), findsOneWidget);

        await tester.tap(find.text('Language'));
        await tester.pumpAndSettle();

        final dialog = find.byType(AlertDialog);
        expect(
          find.descendant(of: dialog, matching: find.text('System default')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('English')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('Arabic')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('German')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('Spanish')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('French')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('Persian')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('Japanese')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('Korean')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('Thai')),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('Simplified Chinese'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('Traditional Chinese'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('Português (Portugal)'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('Português (Brasil)'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('Russian')),
          findsOneWidget,
        );
        expect(AppLocalizations.supportedLocales.map(localePreferenceValue), [
          'ar',
          'de',
          'en',
          'es',
          'fa',
          'fr',
          'id',
          'ja',
          'ko',
          'pl',
          'pt',
          'pt-BR',
          'ru',
          'th',
          'ur',
          'zh',
          'zh-Hant',
        ]);

        await tester.tap(find.text('Arabic'));
        await tester.pumpAndSettle();

        expect(settingsProvider.locale, 'ar');
        expect(find.text('لغة'), findsOneWidget);
        expect(find.text('العربية'), findsOneWidget);
      },
    );

    testWidgets('language picker can restore and persist system default', (
      WidgetTester tester,
    ) async {
      await settingsProvider.setLocale('ja');
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('言語'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('システムのデフォルト'));
      await tester.pumpAndSettle();

      expect(settingsProvider.locale, 'system');
      expect(find.text('Language'), findsOneWidget);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('locale'), 'system');

      final reloaded = SettingsProvider();
      await reloaded.loadPreferences();
      expect(reloaded.locale, 'system');
    });

    test('persists the language override across provider reloads', () async {
      await settingsProvider.setLocale('zh');

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('locale'), 'zh');

      final reloaded = SettingsProvider();
      await reloaded.loadPreferences();

      expect(reloaded.locale, 'zh');
    });

    testWidgets('selecting light theme updates settings', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      await tester.tap(find.text('Light'));
      await tester.pumpAndSettle();

      expect(settingsProvider.themeMode, AppThemeMode.light);
    });

    testWidgets('toggling reset buttons switch works', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      final initialValue = settingsProvider.showReset;

      final resetSwitch = find.ancestor(
        of: find.text('Reset buttons'),
        matching: find.byType(SwitchListTile),
      );

      await tester.tap(resetSwitch);
      await tester.pump();

      expect(settingsProvider.showReset, !initialValue);
    });

    testWidgets('toggling show journal switch works', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      final initialValue = settingsProvider.showJournal;

      final journalSwitch = find.ancestor(
        of: find.text('Show journal'),
        matching: find.byType(SwitchListTile),
      );

      await tester.ensureVisible(journalSwitch);
      await tester.pumpAndSettle();
      await tester.tap(journalSwitch);
      await tester.pump();

      expect(settingsProvider.showJournal, !initialValue);
    });

    testWidgets('toggling swipe between tabs switch works', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      final initialValue = settingsProvider.swipeTabs;

      final swipeTabsSwitch = find.ancestor(
        of: find.text('Swipe between tabs'),
        matching: find.byType(SwitchListTile),
      );

      await tester.dragUntilVisible(
        swipeTabsSwitch,
        find.byType(ListView),
        const Offset(0, -500),
      );
      await tester.pumpAndSettle();

      await tester.tap(swipeTabsSwitch);
      await tester.pumpAndSettle();

      expect(settingsProvider.swipeTabs, !initialValue);
    });

    final notifyCases = <(String, bool Function(SettingsProvider))>[
      ('Notify alcohol quitting progress', (s) => s.notifyAlcohol),
      ('Notify vaping quitting progress', (s) => s.notifyVaping),
      ('Notify smoking quitting progress', (s) => s.notifySmoking),
      ('Notify marijuana quitting progress', (s) => s.notifyMarijuana),
      ('Notify nicotine pouches quitting progress', (s) => s.notifyPouches),
      ('Notify opioids quitting progress', (s) => s.notifyOpioids),
      ('Notify social media quitting progress', (s) => s.notifySocialMedia),
      ('Notify adult content quitting progress', (s) => s.notifyPornography),
      ('Show positive reinforcement after relapses', (s) => s.notifyRelapse),
    ];

    for (final (label, getter) in notifyCases) {
      testWidgets('toggling "$label" switch works', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(createTestWidget());

        final initialValue = getter(settingsProvider);

        final notifySwitch = find.ancestor(
          of: find.text(label),
          matching: find.byType(SwitchListTile),
        );

        await tester.dragUntilVisible(
          notifySwitch,
          find.byType(ListView),
          const Offset(0, -500),
        );
        await tester.pumpAndSettle();

        await tester.tap(notifySwitch);
        await tester.pumpAndSettle();

        expect(getter(settingsProvider), !initialValue);
      });
    }

    testWidgets('milestone mode hides the day interval and keeps the time', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.enterText(find.byType(TextField).first, 'notifications');
      await tester.pump();
      await tester.tap(find.text('Notification frequency'));
      await tester.pumpAndSettle();

      final l10n = AppLocalizations.of(
        tester.element(find.byType(AlertDialog)),
      )!;
      expect(find.text(l10n.notificationFrequencyNotifyEvery), findsOneWidget);
      await tester.tap(find.text('On milestones'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.notificationFrequencyNotifyEvery), findsNothing);
      expect(find.text(l10n.notificationFrequencyAt), findsOneWidget);

      await tester.tap(find.text('On milestones'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.notificationFrequencyNotifyEvery), findsOneWidget);
    });

    testWidgets('settings search matches typos, synonyms and custom controls', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      final cases = [
        (
          query: 'notifcations',
          expected: ['Notification frequency'],
          absent: ['Color scheme'],
        ),
        (
          query: 'backup',
          expected: ['Export data', 'Import data'],
          absent: ['About'],
        ),
        (
          query: 'colour',
          expected: ['Color scheme'],
          absent: ['Notification frequency'],
        ),
      ];

      for (final searchCase in cases) {
        await tester.enterText(find.byType(TextField).first, searchCase.query);
        await tester.pump();

        for (final text in searchCase.expected) {
          expect(find.text(text), findsOneWidget, reason: searchCase.query);
        }
        for (final text in searchCase.absent) {
          expect(find.text(text), findsNothing, reason: searchCase.query);
        }
      }
    });
  });
}
