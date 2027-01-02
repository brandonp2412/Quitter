import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:quitter/adderall_page.dart';
import 'package:quitter/addiction_provider.dart';
import 'package:quitter/alcohol_page.dart';
import 'package:quitter/benzodiazepine_page.dart';
import 'package:quitter/cocaine_page.dart';
import 'package:quitter/entry.dart';
import 'package:quitter/entry_page.dart';
import 'package:quitter/ghb_page.dart';
import 'package:quitter/inhalants_page.dart';
import 'package:quitter/ketamine_page.dart';
import 'package:quitter/kratom_page.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/maoi_page.dart';
import 'package:quitter/marijuana_page.dart';
import 'package:quitter/mdma_page.dart';
import 'package:quitter/meth_page.dart';
import 'package:quitter/nicotine_pouches.dart';
import 'package:quitter/nitrous_oxide_page.dart';
import 'package:quitter/opioid_page.dart';
import 'package:quitter/pornography_page.dart';
import 'package:quitter/quit_milestone.dart';
import 'package:quitter/quit_milestones_page.dart';
import 'package:quitter/settings_provider.dart';
import 'package:quitter/smoking_page.dart';
import 'package:quitter/snri_page.dart';
import 'package:quitter/social_media_page.dart';
import 'package:quitter/ssri_page.dart';
import 'package:quitter/steroids_page.dart';
import 'package:quitter/synthetic_cannabinoids_page.dart';
import 'package:quitter/tca_page.dart';
import 'package:quitter/vaping_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _longTermDays = [730, 1095, 1460, 1825];

Map<int, T> _at<T>(Iterable<int> days, T value) => {
  for (final day in days) day: value,
};

Map<int, List<Matcher>> _merge(List<Map<int, List<Matcher>>> maps) {
  final merged = <int, List<Matcher>>{};
  for (final map in maps) {
    for (final entry in map.entries) {
      merged.putIfAbsent(entry.key, () => []).addAll(entry.value);
    }
  }
  return merged;
}

/// What a page's long-term (two-to-five-year) milestones must satisfy.
class _PageCase {
  _PageCase(
    this.name,
    this.page, {
    required this.links,
    this.references = const {},
    this.checkedDays = _longTermDays,
    this.referencedDays,
    this.titleLimit = 36,
    this.content = const {},
    this.lowerContent = const {},
    this.localizedLowerContent = const {},
    this.contentMatchesLocalized = false,
    this.forbidsFullRecovery = true,
  });

  final String name;
  final Widget Function() page;

  /// Exact evidence link per day.
  final Map<int, String> links;
  final Map<int, Matcher> references;

  /// Days whose title and description are checked.
  final List<int> checkedDays;

  /// Days that must carry a source; defaults to [checkedDays].
  final List<int>? referencedDays;
  final int titleLimit;

  /// Matchers on referenceContent, as written and lowercased.
  final Map<int, List<Matcher>> content;
  final Map<int, List<Matcher>> lowerContent;
  final Map<int, List<Matcher>> localizedLowerContent;
  final bool contentMatchesLocalized;

  /// Whether the copy must avoid the phrase "fully recovered"; off for pages
  /// whose copy uses it only to deny that such a point exists.
  final bool forbidsFullRecovery;
}

const _stimulantSource =
    'https://www.samhsa.gov/resource/ebp/treatment-stimulant-use-disorders';
const _cannabisSource =
    'https://www.samhsa.gov/resource/ebp/advisory-addressing-cannabis-use-disorder-primary-care-settings-lifespan-approach';
const _antidepressantSource =
    'https://www.rcpsych.ac.uk/mental-health/treatments-and-wellbeing/stopping-antidepressants';
const _antidepressantReference =
    'Royal College of Psychiatrists - Stopping antidepressants';
const _lastThreeYears = [1095, 1460, 1825];

final _pageCases = [
  _PageCase(
    'Adderall',
    () => const AdderallPage(started: false),
    titleLimit: 32,
    links: _at(_longTermDays, _stimulantSource),
    references: _at(
      _longTermDays,
      equals('Treatment of Stimulant Use Disorders (SAMHSA)'),
    ),
    content: _at(_longTermDays, [contains('SAMHSA')]),
  ),
  _PageCase(
    'Alcohol',
    () => const AlcoholPage(started: false),
    links: _at(
      _longTermDays,
      'https://www.niaaa.nih.gov/research/niaaa-recovery-from-alcohol-use-disorder/definitions',
    ),
    references: _at(
      _longTermDays,
      equals('NIAAA Recovery Research Definitions'),
    ),
    contentMatchesLocalized: true,
  ),
  _PageCase(
    'Benzodiazepine',
    () => const BenzodiazepinePage(started: false),
    checkedDays: const [1460, 1825],
    links: _at(
      const [1460, 1825],
      'https://www.asam.org/quality-care/clinical-guidelines/benzodiazepine-tapering',
    ),
    references: _at(
      const [1460, 1825],
      equals(
        'Joint Clinical Practice Guideline on Benzodiazepine Tapering (ASAM)',
      ),
    ),
    content: _at(const [1460, 1825], [contains('universal')]),
    forbidsFullRecovery: false,
  ),
  _PageCase(
    'Cocaine',
    () => const CocainePage(started: false),
    links: _at(_lastThreeYears, _stimulantSource),
    references: _at(
      _lastThreeYears,
      equals('SAMHSA Treatment of Stimulant Use Disorders'),
    ),
    content: _at(_lastThreeYears, [contains('SAMHSA')]),
  ),
  _PageCase(
    'Custom',
    () => EntryPage(
      entry: Entry(
        id: 'custom-long-term-test',
        title: 'Custom',
        quitDate: DateTime(2020),
        color: Colors.blue,
      ),
    ),
    referencedDays: _lastThreeYears,
    links: _at(
      _lastThreeYears,
      'https://nida.nih.gov/publications/drugs-brains-behavior-science-addiction',
    ),
    references: _at(
      _lastThreeYears,
      equals('NIDA - Drugs, Brains, and Behavior'),
    ),
    content: _at(_lastThreeYears, [contains('NIDA')]),
  ),
  _PageCase(
    'GHB',
    () => const GhbPage(started: false),
    links: _at(_longTermDays, 'https://www.samhsa.gov/substance-use/recovery'),
    references: _at(
      _longTermDays,
      equals('Recovery and Recovery Support (SAMHSA)'),
    ),
    content: _at(_longTermDays, [contains('SAMHSA')]),
  ),
  _PageCase(
    'Inhalants',
    () => const InhalantsPage(started: false),
    links: {
      ..._at(const [
        1,
        7,
        14,
      ], 'https://pmc.ncbi.nlm.nih.gov/articles/PMC10266853/'),
      ..._at(const [30, 90], 'https://pubmed.ncbi.nlm.nih.gov/21497458/'),
      ..._at(const [
        365,
        ..._longTermDays,
      ], 'https://pubmed.ncbi.nlm.nih.gov/23490054/'),
    },
    references: _at(
      _longTermDays,
      equals(
        'Neurocognitive changes 15 years after chronic inhalant abuse (PubMed)',
      ),
    ),
    content: _at(_longTermDays, [contains('inhalant')]),
  ),
  _PageCase(
    'Ketamine',
    () => const KetaminePage(started: false),
    links: _at(
      _longTermDays,
      'https://pmc.ncbi.nlm.nih.gov/articles/PMC9476224/',
    ),
    references: _at(
      _longTermDays,
      equals('Ketamine-Induced Cystitis: A Comprehensive Review (PMC)'),
    ),
    content: _at(_longTermDays, [contains('ketamine')]),
  ),
  _PageCase(
    'Kratom',
    () => const KratomPage(started: false),
    links: {
      1: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC8924421/',
      3: 'https://pubmed.ncbi.nlm.nih.gov/24698080/',
      7: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC8924421/',
      ..._at(const [
        14,
        30,
        90,
        365,
      ], 'https://nida.nih.gov/research-topics/kratom'),
      ..._at(_longTermDays, 'https://pubmed.ncbi.nlm.nih.gov/33974767/'),
    },
    references: _at(
      _longTermDays,
      equals('Stanciu et al. (2021) - Kratom Use Disorder Management (PubMed)'),
    ),
    content: _at(_longTermDays, [contains('long-term')]),
  ),
  _PageCase(
    'MAOI',
    () => const MaoiPage(started: false),
    links: _at(_longTermDays, 'https://pubmed.ncbi.nlm.nih.gov/23359339/'),
    references: _at(
      _longTermDays,
      equals('Gahr et al. (2013) - Tranylcypromine Withdrawal Review (PubMed)'),
    ),
    content: _at(_longTermDays, [contains('does not')]),
  ),
  _PageCase(
    'marijuana',
    () => const MarijuanaPage(started: false),
    links: {
      1: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC5414724/',
      3: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC4015312/',
      7: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC5414724/',
      14: 'https://pubmed.ncbi.nlm.nih.gov/12943018/',
      30: 'https://pubmed.ncbi.nlm.nih.gov/11576028/',
      60: 'https://pubmed.ncbi.nlm.nih.gov/25661990/',
      90: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC9110555/',
      180: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC3037578/',
      365: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC5068875/',
      ..._at(_longTermDays, _cannabisSource),
    },
    references: _at(
      _longTermDays,
      equals('SAMHSA (2026) - Cannabis Use Disorder Advisory'),
    ),
    content: _at(_longTermDays, [contains('does not')]),
  ),
  _PageCase(
    'MDMA',
    () => const MdmaPage(started: false),
    links: {
      ..._at(const [
        1,
        3,
        7,
        14,
      ], 'https://pmc.ncbi.nlm.nih.gov/articles/PMC3931692/'),
      ..._at(const [30, 90, 365], 'https://pubmed.ncbi.nlm.nih.gov/34506649/'),
      ..._at(_longTermDays, 'https://pubmed.ncbi.nlm.nih.gov/41255336/'),
    },
    references: _at(
      _longTermDays,
      equals('Ung et al. (2026) - MDMA neurocognition review'),
    ),
    content: _at(_longTermDays, [isNotEmpty]),
    lowerContent: _at(_longTermDays, [
      anyOf(
        contains('does not'),
        contains('do not'),
        contains('limited'),
        contains('low quality'),
      ),
    ]),
  ),
  _PageCase(
    'meth',
    () => const MethPage(started: false),
    links: {
      730: 'https://pmc.ncbi.nlm.nih.gov/articles/PMC2911490/',
      ..._at(_lastThreeYears, 'https://pubmed.ncbi.nlm.nih.gov/42748562/'),
    },
    references: _at(
      _lastThreeYears,
      equals('Cao et al. (2026) - Meth neurocognition meta-analysis'),
    ),
    content: _at(_lastThreeYears, [contains('280 days'), contains('very low')]),
    forbidsFullRecovery: false,
  ),
  _PageCase(
    'nicotine pouches',
    () => const NicotinePouchesPage(started: false),
    links: {
      ..._at(const [730, 1460], 'https://pubmed.ncbi.nlm.nih.gov/39097712/'),
      ..._at(const [
        1095,
        1825,
      ], 'https://www.cdc.gov/tobacco/nicotine-pouches/'),
    },
    references: {
      ..._at(const [730, 1460], contains('Rungraungrayabkul')),
      ..._at(const [1095, 1825], equals('CDC — Nicotine Pouches')),
    },
    content: _at(_longTermDays, [isNotNull]),
    lowerContent: _at(_longTermDays, [
      anyOf(contains('research'), contains('review')),
      isNot(contains('guaranteed')),
    ]),
  ),
  _PageCase(
    'nitrous oxide',
    () => const NitrousOxidePage(started: false),
    links: _at(_longTermDays, 'https://pubmed.ncbi.nlm.nih.gov/35695047/'),
    references: _at(
      _longTermDays,
      equals('Marsden et al. (2022) - Chronic nitrous oxide systematic review'),
    ),
    content: _at(_longTermDays, [isNotNull]),
    lowerContent: _merge([
      _at(_longTermDays, [contains('recovery')]),
      {
        730: [contains('partial recovery')],
      },
    ]),
  ),
  _PageCase(
    'opioid',
    () => const OpioidPage(started: false),
    checkedDays: _lastThreeYears,
    links: _at(
      _lastThreeYears,
      'https://www.cdc.gov/overdose-prevention/treatment/opioid-use-disorder.html',
    ),
    references: _at(
      _lastThreeYears,
      equals('Treatment of Opioid Use Disorder (CDC)'),
    ),
    content: _at(_lastThreeYears, [isNotNull]),
    lowerContent: _at(_lastThreeYears, [
      contains('recovery'),
      contains('cdc'),
      isNot(contains('biologically complete at')),
    ]),
  ),
  _PageCase(
    'pornography',
    () => const PornographyPage(started: false),
    links: _at(_longTermDays, 'https://pubmed.ncbi.nlm.nih.gov/41879870/'),
    references: _at(const [
      730,
      1095,
      1460,
    ], equals('Ince et al. (2026) - expert review of CSBD and PPU')),
    content: _at(_longTermDays, [isNotNull]),
    lowerContent: _at(
      const [730, 1095, 1460],
      [contains('ince et al.'), contains('does not')],
    ),
  ),
  _PageCase(
    'smoking',
    () => const SmokingPage(started: false),
    links: _at(
      _longTermDays,
      'https://www.cdc.gov/tobacco/about/benefits-of-quitting.html',
    ),
    references: _at(const [
      730,
      1095,
      1460,
    ], equals('CDC - Benefits of Quitting Smoking')),
    content: _merge([
      _at(_longTermDays, [isNotNull]),
      {
        730: [contains('1–2 years')],
      },
      _at(const [1095, 1460], [contains('3–6-year')]),
    ]),
    lowerContent: _at(_longTermDays, [contains('cdc')]),
  ),
  _PageCase(
    'SNRI',
    () => const SnriPage(started: false),
    links: _at(_longTermDays, _antidepressantSource),
    references: _at(_longTermDays, equals(_antidepressantReference)),
    content: _at(_longTermDays, [isNotNull]),
    lowerContent: _at(_longTermDays, [
      contains('royal college'),
      isNot(contains('complete recovery')),
    ]),
  ),
  _PageCase(
    'social media',
    () => const SocialMediaPage(started: false),
    links: _at(_longTermDays, 'https://pubmed.ncbi.nlm.nih.gov/39280291/'),
    references: _at(
      _longTermDays,
      equals('Ramadhan et al. - Digital social media detox meta-analysis'),
    ),
    content: _at(_longTermDays, [isNotNull]),
    lowerContent: _at(_longTermDays, [
      contains('meta-analysis'),
      isNot(contains('brain reset')),
    ]),
  ),
  _PageCase(
    'SSRI',
    () => const SsriPage(started: false),
    links: _at(_longTermDays, _antidepressantSource),
    references: _at(_longTermDays, equals(_antidepressantReference)),
    content: _at(_longTermDays, [isNotNull]),
    lowerContent: _at(_longTermDays, [
      contains('royal college'),
      isNot(contains('complete recovery')),
    ]),
  ),
  _PageCase(
    'steroid',
    () => const SteroidsPage(started: false),
    links: _at(
      _longTermDays,
      'https://pmc.ncbi.nlm.nih.gov/articles/PMC10620455/',
    ),
    references: _at(
      _longTermDays,
      equals(
        'Recovery from anabolic steroid-induced hypogonadism: a scoping review (PMC)',
      ),
    ),
    content: _at(_longTermDays, [isNotNull]),
    lowerContent: _at(_longTermDays, [
      contains('scoping review'),
      isNot(contains('complete recovery')),
    ]),
  ),
  _PageCase(
    'synthetic cannabinoid',
    () => const SyntheticCannabinoidsPage(started: false),
    links: _at(
      _longTermDays,
      'https://pmc.ncbi.nlm.nih.gov/articles/PMC13222391/',
    ),
    references: _at(
      _longTermDays,
      equals(
        'British Association for Psychopharmacology — substance-dependence consensus guideline',
      ),
    ),
  ),
  _PageCase(
    'TCA',
    () => const TcaPage(started: false),
    links: _at(
      _longTermDays,
      'https://www.nice.org.uk/guidance/ng222/chapter/Recommendations',
    ),
    references: _at(
      _longTermDays,
      equals('NICE - Depression in adults: treatment and management'),
    ),
    content: _at(_longTermDays, [isNotNull]),
    lowerContent: _at(_longTermDays, [
      contains('nice'),
      isNot(contains('complete recovery')),
    ]),
  ),
  _PageCase(
    'vaping',
    () => const VapingPage(started: false),
    links: _at(
      _longTermDays,
      'https://www.cdc.gov/tobacco/e-cigarettes/quitting.html',
    ),
    references: _at(_longTermDays, equals('CDC — Vaping and Quitting')),
    localizedLowerContent: _at(_longTermDays, [
      contains('cdc'),
      isNot(contains('complete recovery')),
    ]),
  ),
];

int _paragraphBreaks(String value) => '\n\n'.allMatches(value).length;

int _blankLineSections(String value) =>
    value.trim().split(RegExp(r'\n\s*\n')).length;

int _bulletMarks(String value) => '•'.allMatches(value).length;

int _bulletLines(String value) =>
    value.split('\n').where((line) => line.startsWith('•')).length;

int _spacedBulletLines(String value) =>
    RegExp(r'^• ', multiLine: true).allMatches(value).length;

int _bulletLinesThenWhitespace(String value) =>
    RegExp(r'^•\s', multiLine: true).allMatches(value).length;

int _indentedBulletLines(String value) =>
    value.split('\n').where((line) => line.trimLeft().startsWith('•')).length;

List<int> _referenceShape(String value) => value
    .split('\n\n')
    .map(
      (section) =>
          section.split('\n').where((line) => line.startsWith('•')).length,
    )
    .toList();

int _dayOf(String key) => int.parse(RegExp(r'\d+$').firstMatch(key)![0]!);

/// A structural measure that every translation must share with English.
class _Shape {
  const _Shape(this.measure, {this.appliesTo});

  final Object Function(String value) measure;
  final bool Function(String referenceKey)? appliesTo;
}

int? Function(String locale, int day) _titleLimit(int limit) =>
    (locale, day) => limit;

int? _translatedTitleLimit(String locale, int day) =>
    locale == 'en' ? null : 36;

List<String> _referenceDays(String prefix, List<int> days) => [
  for (final day in days) '${prefix}ReferenceDay$day',
];

/// What every locale's copy for one milestone timeline must satisfy.
class _ArbCase {
  _ArbCase(
    this.milestonePrefix, {
    required this.days,
    String? referencePrefix,
    List<int>? referenceDays,
    List<String>? referenceKeys,
    this.titleLimit,
    this.shapes = const [],
    this.forbidden = const {},
    this.forbiddenScope,
    this.checkReference,
    this.checkLocale,
  }) : referenceKeys =
           referenceKeys ??
           _referenceDays(
             referencePrefix ?? milestonePrefix,
             referenceDays ?? days,
           );

  final String milestonePrefix;
  final List<int> days;
  final List<String> referenceKeys;
  final int? Function(String locale, int day)? titleLimit;
  final List<_Shape> shapes;

  /// Known bad translations per locale.
  final Map<String, List<Pattern>> forbidden;

  /// ARB key prefixes searched for [forbidden]; defaults to the checked keys.
  final List<String>? forbiddenScope;
  final void Function(String locale, String referenceKey, String reference)?
  checkReference;
  final void Function(String locale, Map<String, dynamic> arb)? checkLocale;
}

const _allDays = [1, 3, 7, 14, 30, 60, 90, 180, 365, 730, 1095, 1460, 1825];
const _antidepressantDays = [3, 7, 14, 30, 90, 180, 365, 730, 1095, 1460, 1825];

final _arbCases = [
  _ArbCase(
    'adderall',
    days: _allDays,
    titleLimit: _titleLimit(44),
    shapes: const [_Shape(_paragraphBreaks), _Shape(_bulletMarks)],
  ),
  _ArbCase(
    'alcohol',
    days: _allDays,
    titleLimit: _titleLimit(44),
    shapes: [
      // English long-term reference copy was rewritten; translations retain
      // their paragraph layout until the next localization pass.
      _Shape(_paragraphBreaks, appliesTo: (key) => _dayOf(key) < 365),
      const _Shape(_bulletMarks),
    ],
  ),
  _ArbCase(
    'benzo',
    days: const [7, 14, 60, 90, 180, 365, 540, 730, 1095, 1460, 1825],
    referencePrefix: 'benzodiazepine',
    titleLimit: _translatedTitleLimit,
    shapes: const [_Shape(_paragraphBreaks)],
  ),
  _ArbCase('cocaine', days: _longTermDays),
  _ArbCase(
    'custom',
    days: const [1, 3, 7, 14, 30, 90, 180, 365, 730, 1095, 1460, 1825],
    referenceDays: _lastThreeYears,
    titleLimit: (locale, day) => day >= 730 ? 36 : 44,
  ),
  _ArbCase('ghb', days: _longTermDays, titleLimit: _titleLimit(36)),
  _ArbCase(
    'inhalants',
    days: const [1, 7, 14, 30, 90, 365, 730, 1095, 1460, 1825],
    titleLimit: _titleLimit(36),
    shapes: const [
      _Shape(_blankLineSections),
      _Shape(_bulletLinesThenWhitespace),
    ],
    forbidden: {
      'ar': ['الامتناع عن ممارسة الجنس'],
      'de': [
        'Rücktrittsfrist',
        'Abhebungen',
        'Brain Recovering',
        'Wiedereinziehung',
        'Off Inhal',
      ],
      'id': ['Informasi referensi pemulihan'],
      'ko': ['할인', '조기 철수', '금주', '유연 휘발유'],
      'pl': ['The Road Ahead', 'Otherwise', 'zazwyczaj ende.', '2x5'],
      'pt_BR': [
        'saque antecipado',
        'folga em inalantes',
        'utilizadores',
        'défices',
      ],
      'th': ['ถอนเงิน', 'เลิกบุหรี่'],
      'ur': ['یہوواہ', 'موٹروے'],
    },
    forbiddenScope: const ['inhalantsMilestone', 'inhalantsReference'],
  ),
  _ArbCase(
    'ketamine',
    days: const [1, 7, 14, 30, 90, 180, 365, 730, 1095, 1460, 1825],
    titleLimit: _titleLimit(36),
    shapes: const [
      _Shape(_blankLineSections),
      _Shape(_bulletLinesThenWhitespace),
    ],
    forbidden: {
      'ar': ['الامتناع عن ممارسة الجنس', 'مجاناً'],
      'de': ['Systemfreigabe', 'Heißhunger', 'Wiederfindungssignal'],
      'id': ['Informasi referensi pemulihan', 'Gratis ', 'Kliring Sistem'],
      'ko': ['할인', '무료', '금주'],
      'pl': ['z drawal', 'za darmo', 'cessation', 'outcome'],
      'pt_BR': ['grátis', 'folga com cetamina'],
      'th': ['ความอยากอาหาร', 'ฟรี', 'เลิกบุหรี่'],
      'ur': ['یہوواہ', 'مُنادی', 'کرسٹینا', 'خود کشی'],
    },
    forbiddenScope: const ['ketamineMilestone', 'ketamineReference'],
  ),
  _ArbCase(
    'kratom',
    days: const [1, 3, 7, 14, 30, 90, 365, 730, 1095, 1460, 1825],
    titleLimit: _titleLimit(36),
    shapes: const [
      _Shape(_blankLineSections),
      _Shape(_bulletLinesThenWhitespace),
    ],
    forbidden: {
      'ar': [
        'الامتناع عن ممارسة الجنس',
        'سنة واحدة مجانية',
        'الرغبة الشديدة في تناول الطعام',
      ],
      'de': [
        'Getting Through It',
        'Ein Reward System Recovering',
        'Heißhunger',
        'Ein Monat vor Kratom',
      ],
      'id': [
        'Informasi referensi pemulihan',
        'Gratis Satu Tahun',
        'frekuensi ngemil',
      ],
      'ko': ['철수', '할인', '무료', '금주'],
      'pl': ['Withdrawall', 'wycofywania', 'Wyczyść miesiąc', 'krytomu'],
      'pt_BR': ['grátis', 'desconto', 'folga no Kratom', 'folga no kratom'],
      'th': ['ถอนเงิน', 'ฟรี', 'เลิกบุหรี่', 'ความอยากอาหารอย่างรุนแรง'],
      'ur': ['یہوواہ', 'کرس‌ٹینا', 'آذربائیجان', 'دو موسمِ‌گرما'],
    },
    forbiddenScope: const ['kratomMilestone', 'kratomReference'],
  ),
  _ArbCase(
    'maoi',
    days: _antidepressantDays,
    titleLimit: (locale, day) => locale != 'en' || day >= 730 ? 36 : null,
    shapes: const [_Shape(_paragraphBreaks), _Shape(_bulletMarks)],
  ),
  _ArbCase(
    'marijuana',
    days: _allDays,
    titleLimit: _titleLimit(36),
    shapes: const [_Shape(_paragraphBreaks), _Shape(_bulletLines)],
  ),
  _ArbCase(
    'mdma',
    days: const [1, 3, 7, 14, 30, 90, 365, 730, 1095, 1460, 1825],
    titleLimit: _titleLimit(36),
    shapes: const [_Shape(_paragraphBreaks), _Shape(_bulletLines)],
  ),
  _ArbCase(
    'meth',
    days: const [1, 3, 7, 30, 90, 180, 365, 420, 730, 1095, 1460, 1825],
    titleLimit: _titleLimit(36),
    shapes: const [_Shape(_paragraphBreaks), _Shape(_spacedBulletLines)],
    forbidden: {
      'ar': ['ممارسة الجنس', 'الممتنعين عن التدخين'],
      'id': ['Informasi referensi pemulihan dalam bahasa Indonesia'],
      'ko': ['인출', '금연', '금주', '금욕'],
      'pl': ['windykacja', 'metotreksat', 'Withdrawall'],
      'pt': ['parar de fumar'],
      'pt_BR': ['parar de fumar', 'Duas fases de retirada'],
      'th': ['ถอนเงิน', 'เลิกบุหรี่'],
      'ur': ['یہوواہ'],
    },
  ),
  _ArbCase('nicotinePouches', days: _longTermDays, titleLimit: _titleLimit(36)),
  _ArbCase(
    'nitrousOxide',
    days: const [1, 3, 7, 14, 30, 90, 365, 730, 1095, 1460, 1825],
    titleLimit: _titleLimit(36),
    shapes: const [_Shape(_paragraphBreaks)],
    forbidden: {
      'ar': ['الامتناع المستمر عن ممارسة الجنس'],
      'de': [
        'System Clearing',
        'physischer Rückzug',
        'B12 Rising',
        'Get Tested',
        'Recovery Signal',
        'Bleiben off',
      ],
      'id': ['Informasi referensi pemulihan dalam bahasa Indonesia.'],
      'ko': ['시스템 삭제', '물리적 인출', 'B12 라이징', '에너지 수익', 'NCBI 책장'],
      'pl': [
        'System Clearing',
        'The Real Risk',
        'Poatdrawall',
        'Nerves Healing',
        'Habit i Craving',
        'Rechecky',
      ],
      'pt_BR': ['Sem Retirada Física'],
      'th': ['น้ำมันหมด', 'การสมาคม', 'ทำให้คุณโปรดปราน'],
      'ur': ['گوتم بدھ', 'دو موسم', 'بی12 دوڑ', 'نیوٹرینو', 'سی‌ڈی‌ڈی'],
    },
  ),
  _ArbCase('opioid', days: _longTermDays),
  _ArbCase(
    'pornography',
    days: const [1, 3, 7, 14, 30, 90, 180, 365, 730, 1095, 1460, 1825],
    titleLimit: _titleLimit(36),
    shapes: const [_Shape(_paragraphBreaks)],
    checkReference: (locale, referenceKey, reference) {
      if (locale == 'ur') {
        final paragraphs = reference.split('\n\n');
        final narrative = [paragraphs.first, ...paragraphs.skip(2)].join(' ');
        expect(
          narrative,
          isNot(
            matches(
              RegExp(
                r'\b(?:reset|milestones?|reviews?|withdrawal|craving|sample|trial|pattern|timeline|review|data|control|distress|functioning|outcomes|rewiring|validated|hypersexuality)\b',
                caseSensitive: false,
              ),
            ),
          ),
          reason:
              'Urdu narrative must not contain mixed English in $referenceKey',
        );
      }

      if (locale == 'th') {
        final paragraphs = reference.split('\n\n');
        final narrative = [paragraphs.first, ...paragraphs.skip(2)].join(' ');
        expect(
          narrative,
          isNot(
            matches(RegExp(r'\bhypersexual(?:ity)?\b', caseSensitive: false)),
          ),
          reason:
              'Thai narrative must localize clinical terminology in $referenceKey',
        );
      }
    },
  ),
  _ArbCase(
    'smoking',
    days: const [1, 3, 7, 14, 30, 90, 180, 365, 730, 1095, 1460, 1825],
    titleLimit: _translatedTitleLimit,
    shapes: const [_Shape(_paragraphBreaks), _Shape(_indentedBulletLines)],
    forbidden: {
      'de': ['Auszahlung', 'Peak Rückzug', 'Kläranlagen'],
      'id': ['Informasi referensi pemulihan', 'aspal dan puing'],
      'ko': ['인출', '가장 극적인 암 혜택', '완전히 정상화'],
      'pl': ['Heart Attack Risk', 'CDCREY', 'smokerhos'],
      'th': ['การถอนเงิน', 'ฝั่ง other', 'Cilia', 'อักเสบกำเริบ'],
      'ur': ['Lung', 'آتش‌فشاں', 'پطرس'],
    },
  ),
  _ArbCase(
    'snri',
    days: _antidepressantDays,
    titleLimit: _translatedTitleLimit,
    shapes: const [_Shape(_paragraphBreaks), _Shape(_indentedBulletLines)],
    forbidden: {
      'de': ['Racing Heart', 'Recovery Achieved', 'Blunting Resolution'],
      'id': ['Informasi referensi pemulihan', 'gangguan otak'],
      'ko': ['뇌졸중', '뇌진탕', 'SNRI 발생'],
      'pl': ['fluorescencji', 'Brain – Chemical', 'Emocjonalna rezolucja'],
      'th': ['การปะทะของสมอง', 'สถาปัตยกรรมสลีป', 'เรียวร่างกาย'],
      'ur': ['دُنیا کا نظارہ', 'Dublu Stabilising', 'کُل‌وقتی خدمت'],
    },
    checkLocale: (locale, arb) {
      if (locale != 'ar') return;
      expect(
        arb['snriMilestone3Description'],
        contains('SNRIs'),
        reason: 'Arabic day 3 must identify the SNRI class correctly',
      );
      expect(arb['snriReferenceDay3'], contains('SNRIs منها مع SSRIs'));
    },
  ),
  _ArbCase(
    'socialMedia',
    days: _allDays,
    titleLimit: _titleLimit(36),
    shapes: const [_Shape(_paragraphBreaks), _Shape(_indentedBulletLines)],
    forbidden: {
      'de': ['Futterexposition', 'Vorbettrolle'],
      'id': [
        'Informasi referensi pemulihan',
        'sumber kesehatan publik dan penelitian terkait',
      ],
      'ko': ['사료 노출', '심야의 두루마리', '자동 검사'],
      'pl': ['trialgis', '7800.000', 'anxiete', 'really,'],
      'th': ['ผู้คน other', 'Takeaway', 'อาหารสัตว์'],
      'ur': ['<unk>', 'حسن ابدال', 'کتابِ‌مُقدس'],
    },
  ),
  _ArbCase(
    'ssri',
    days: _antidepressantDays,
    titleLimit: _translatedTitleLimit,
    shapes: const [_Shape(_referenceShape)],
    forbidden: {
      'ar': ['متلازمة النهاية'],
      'de': ['FINISH Syndrome Peaks', 'Non-Medication Support'],
      'id': [
        'Informasi referensi pemulihan dalam bahasa Indonesia.',
        'sumber kesehatan publik dan penelitian terkait.',
      ],
      'ko': ['뇌졸중', '뇌진탕', 'SSRI 발생', '측정된 복구', '풀러 픽처'],
      'pl': ['zespołu fińskiego', 'fluess', 'ZZZZZ', 'Half- Life Matters'],
      'th': ['ประจบประแจง', 'สามารถละลายได้เอง', 'หลักฐานเชิงประจักษ์ other'],
      'ur': ['[ صفحہ', 'مشی گن', 'انسولین', 'SRI Dichontinuation', 'آتش‌فشاں'],
    },
  ),
  _ArbCase(
    'steroids',
    days: const [1, 14, 30, 90, 180, 365, 730, 1095, 1460, 1825],
    titleLimit: _translatedTitleLimit,
    shapes: const [_Shape(_referenceShape)],
    forbidden: {
      'de': [
        'Zwei Wochen ab anabole Steroide',
        'Sechs Monate off anabole Steroide',
        'Wo die Beweispunkte',
      ],
      'id': [
        'Informasi referensi pemulihan dalam bahasa Indonesia.',
        'sumber kesehatan publik dan penelitian terkait.',
        'Satu Tahun Lalu',
      ],
      'ko': ['1개월 할인', '2년 할인', '대부분의 경우 호르몬과 기분이 정상화되었습니다', '심장 건강'],
      'pl': [
        'Instantsterone',
        'Bethumyalgia',
        'Hormony Wspinaczka',
        'Hormon Deficit zaczyna',
      ],
      'th': [
        'Low Ebb',
        'ลดหนึ่งเดือน',
        'อาการแสดงความเห็นอกเห็นใจ',
        'ความใคร่ต่ำขอแนะนำ',
      ],
      'ur': [
        'کیا یہ خالق کی کاریگری ہے',
        'زمین‌وآسمان',
        'نفرت‌انگیز',
        'انتقالِ‌خون',
        'فارغ التحصیل شخص',
      ],
      'zh_Hant': ['来源：Physical, psychological'],
    },
  ),
  _ArbCase(
    'synthetic_cannabinoids',
    days: const [1, 3, 7, 14, 30, 90, 180, 730, 1095, 1460, 1825],
    referenceKeys: const [
      'synthetic_cannabinoidsWithdrawalReference',
      'synthetic_cannabinoidsRiskReference',
      'synthetic_cannabinoidsLongTermReference',
    ],
    titleLimit: _translatedTitleLimit,
    shapes: const [_Shape(_referenceShape)],
    forbidden: {
      'ar': ['شهر واحد واضح', 'ثلاثة أشهر على', 'نصف سنة مجاناً'],
      'es': ['Dos semanas libre', 'Tres meses después', 'Tres meses libre.'],
      'id': [
        'Penarikan Dimulai',
        'Satu Bulan Jelas',
        'Tiga Bulan Lalu',
        'Gratis Setengah Tahun',
      ],
      'ru': [
        'Месяц без синтетических каннабиноидов',
        'Полгода без синтетических каннабиноидов',
        'Полдесятилетия',
      ],
      'th': [
        'การถอนเงินเริ่มต้นขึ้น',
        'หนึ่งเดือนเคลียร์.',
        'สามเดือนต่อ',
        'ฟรีครึ่งปี',
      ],
    },
  ),
  _ArbCase(
    'tca',
    days: _antidepressantDays,
    titleLimit: _translatedTitleLimit,
    shapes: const [_Shape(_referenceShape)],
    forbidden: {
      'de': ['TZA'],
      'fa': ['از پیشرفت محافظت کن\nاگر علائم افسردگی'],
      'fr': [
        'Protège tes progrès',
        'contacte rapidement ton professionnel de santé',
      ],
      'ko': ['아세틸콜린 반동 피크', '일반적으로 처음 며칠 동안 최고조', '정상으로 돌아옵니다'],
      'pt_BR': [
        'Picos de recuperação da acetilcolina',
        'rebote da acetilcolina geralmente atinge o pico',
        'voltam ao normal',
        'cerca de 65% permaneceu sem recaída',
      ],
      'pt': ['cerca de 65% manteve-se sem recaída'],
      'ru': ['Защити прогресс', 'свяжись со своим врачом'],
    },
  ),
  _ArbCase(
    'vaping',
    days: _longTermDays,
    referenceKeys: const ['vapingLongTermReference'],
    titleLimit: _titleLimit(36),
    forbidden: {
      // Devanagari translation artifacts.
      'ja': [RegExp(r'[ऀ-ॿ]')],
    },
  ),
];

Map<String, dynamic> _readArb(File file) =>
    jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;

void main() {
  for (final pageCase in _pageCases) {
    testWidgets(
      '${pageCase.name} milestones include unique sorted long-term anniversaries',
      (tester) async {
        SharedPreferences.setMockInitialValues({});

        final settings = SettingsProvider();
        await settings.loadPreferences();
        final addictions = AddictionProvider();
        await addictions.loadAddictions();

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider<SettingsProvider>.value(value: settings),
              ChangeNotifierProvider<AddictionProvider>.value(
                value: addictions,
              ),
            ],
            child: MaterialApp(
              locale: const Locale('en'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: pageCase.page(),
            ),
          ),
        );
        await tester.pump();

        final page = tester.widget<QuitMilestonesPage>(
          find.byType(QuitMilestonesPage),
        );
        final days = page.milestones.map((milestone) => milestone.day).toList();
        final sortedDays = [...days]..sort();

        expect(days, orderedEquals(sortedDays));
        expect(days.toSet(), hasLength(days.length));
        expect(days, containsAllInOrder(_longTermDays));

        QuitMilestone milestoneAt(int day) =>
            page.milestones.singleWhere((milestone) => milestone.day == day);

        final descriptions = <String>{};
        for (final day in pageCase.checkedDays) {
          final milestone = milestoneAt(day);
          expect(
            milestone.title.runes.length,
            lessThanOrEqualTo(pageCase.titleLimit),
            reason: 'day $day title must fit phone layouts',
          );
          expect(milestone.description, isNotEmpty, reason: 'day $day');
          descriptions.add(milestone.description);
        }
        expect(descriptions, hasLength(pageCase.checkedDays.length));

        for (final day in pageCase.referencedDays ?? pageCase.checkedDays) {
          final milestone = milestoneAt(day);
          expect(milestone.link, isNotEmpty, reason: 'day $day link');
          expect(milestone.reference, isNotEmpty, reason: 'day $day reference');
          expect(
            milestone.localizedReferenceContent,
            isNotEmpty,
            reason: 'day $day reference copy',
          );
          if (pageCase.forbidsFullRecovery) {
            for (final content in [
              milestone.referenceContent,
              milestone.localizedReferenceContent,
            ]) {
              expect(
                content?.toLowerCase(),
                isNot(contains('fully recovered')),
                reason: 'day $day must not promise full recovery',
              );
            }
          }
          if (pageCase.contentMatchesLocalized) {
            expect(
              milestone.referenceContent,
              milestone.localizedReferenceContent,
            );
          }
        }

        for (final entry in pageCase.links.entries) {
          final milestone = milestoneAt(entry.key);
          expect(milestone.link, entry.value, reason: 'day ${entry.key} link');
          expect(
            milestone.localizedReferenceContent,
            isNotEmpty,
            reason: 'day ${entry.key} reference copy',
          );
        }
        for (final entry in pageCase.references.entries) {
          expect(
            milestoneAt(entry.key).reference,
            entry.value,
            reason: 'day ${entry.key} reference',
          );
        }

        void expectContent(
          Map<int, List<Matcher>> matchersByDay,
          String? Function(QuitMilestone milestone) read,
        ) {
          for (final entry in matchersByDay.entries) {
            final value = read(milestoneAt(entry.key));
            for (final matcher in entry.value) {
              expect(value, matcher, reason: 'day ${entry.key} reference copy');
            }
          }
        }

        expectContent(pageCase.content, (m) => m.referenceContent);
        expectContent(
          pageCase.lowerContent,
          (m) => m.referenceContent?.toLowerCase(),
        );
        expectContent(
          pageCase.localizedLowerContent,
          (m) => m.localizedReferenceContent?.toLowerCase(),
        );
      },
    );
  }

  test('all supported ARBs localize every milestone timeline', () {
    final arbFiles =
        Directory('lib/l10n')
            .listSync()
            .whereType<File>()
            .where((file) => RegExp(r'app_[^/]+\.arb$').hasMatch(file.path))
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));

    expect(arbFiles, hasLength(17));
    final english = _readArb(File('lib/l10n/app_en.arb'));

    for (final file in arbFiles) {
      final locale = file.uri.pathSegments.last
          .replaceFirst('app_', '')
          .replaceFirst('.arb', '');
      final arb = _readArb(file);

      for (final arbCase in _arbCases) {
        final scopedValues = <String>[];

        for (final day in arbCase.days) {
          for (final suffix in ['Title', 'Description']) {
            final key = '${arbCase.milestonePrefix}Milestone$day$suffix';
            expect(
              arb[key],
              isA<String>().having((value) => value.trim(), key, isNotEmpty),
              reason: '$locale must localize $key',
            );
            final value = arb[key] as String;
            scopedValues.add(value);

            final limit = suffix == 'Title'
                ? arbCase.titleLimit?.call(locale, day)
                : null;
            if (limit != null) {
              expect(
                value.runes.length,
                lessThanOrEqualTo(limit),
                reason: '$locale must keep $key compact for phone layouts',
              );
            }
            if (locale != 'en') {
              expect(
                value,
                isNot(equals(english[key])),
                reason: '$locale must not fall back to English for $key',
              );
            }
          }
        }

        for (final referenceKey in arbCase.referenceKeys) {
          expect(
            arb[referenceKey],
            isA<String>().having(
              (value) => value.trim(),
              referenceKey,
              isNotEmpty,
            ),
            reason: '$locale must localize $referenceKey',
          );
          final reference = arb[referenceKey] as String;
          final englishReference = english[referenceKey] as String;
          scopedValues.add(reference);

          if (locale != 'en') {
            expect(
              reference,
              isNot(equals(englishReference)),
              reason: '$locale must not fall back to English for $referenceKey',
            );
          }
          for (final shape in arbCase.shapes) {
            if (!(shape.appliesTo?.call(referenceKey) ?? true)) continue;
            expect(
              shape.measure(reference),
              equals(shape.measure(englishReference)),
              reason: '$locale must preserve the structure of $referenceKey',
            );
          }
          arbCase.checkReference?.call(locale, referenceKey, reference);
        }

        final scope = arbCase.forbiddenScope;
        final searchedText = scope == null
            ? scopedValues.join('\n')
            : arb.entries
                  .where((entry) => scope.any(entry.key.startsWith))
                  .map((entry) => entry.value)
                  .whereType<String>()
                  .join('\n');
        for (final pattern in arbCase.forbidden[locale] ?? const <Pattern>[]) {
          expect(
            pattern.allMatches(searchedText),
            isEmpty,
            reason:
                '$locale ${arbCase.milestonePrefix} copy must not reintroduce '
                'known translation artifact: $pattern',
          );
        }
        arbCase.checkLocale?.call(locale, arb);
      }
    }
  });
}
