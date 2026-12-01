import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

class Profile {
  const Profile(
    this.width,
    this.height,
    this.scale,
    this.label, {
    this.statusBar = true,
    this.existingInset = false,
  });
  final int width, height;
  final double scale;
  final String label;
  final bool statusBar, existingInset;
  int get appHeight => height - (statusBar && !existingInset ? 24 : 0);
  int get pixelWidth => (width * scale).round();
  int get pixelHeight => (height * scale).round();
}

const appName = "Quitter";
const profiles = {
  "phoneScreenshots": Profile(
    450,
    800,
    2.4,
    "Phone",
    statusBar: true,
    existingInset: false,
  ),
  "sevenInchScreenshots": Profile(
    1440,
    810,
    1.3333333333333333,
    "7-inch tablet",
    statusBar: true,
    existingInset: false,
  ),
  "tenInchScreenshots": Profile(
    1280,
    800,
    2,
    "10-inch tablet",
    statusBar: true,
    existingInset: false,
  ),
  "desktop": Profile(
    1600,
    881,
    1,
    "Desktop",
    statusBar: false,
    existingInset: false,
  ),
};
const List<String> storeProfiles = [
  "phoneScreenshots",
  "sevenInchScreenshots",
  "tenInchScreenshots",
];
const List<String> storeFiles = [
  "1_en-US.png",
  "2_en-US.png",
  "3_en-US.png",
  "4_en-US.png",
  "5_en-US.png",
  "6_en-US.png",
  "7_en-US.png",
  "8_en-US.png",
];
const List<String> fullFiles = [
  "full-home.png",
  "full-home-actions.png",
  "full-custom-icon-scroll.png",
  "full-home-search.png",
  "full-home-search-empty.png",
  "full-add-journey.png",
  "full-add-journey-search.png",
  "full-add-journey-empty.png",
  "full-custom-create.png",
  "full-custom-edit.png",
  "full-custom-delete-confirmation.png",
  "full-custom-date-picker.png",
  "full-custom-journey.png",
  "full-preset-edit.png",
  "full-stats.png",
  "full-money-saved-settings.png",
  "full-time-saved-settings.png",
  "full-journal-filled.png",
  "full-settings.png",
  "full-settings-security.png",
  "full-settings-notifications.png",
  "full-settings-system.png",
  "full-settings-search-empty.png",
  "full-settings-language-dialog.png",
  "full-settings-notification-dialog.png",
  "full-settings-pin-dialog.png",
  "full-settings-delete-confirmation.png",
  "full-milestone-reference.png",
  "full-about.png",
  "full-whats-new.png",
  "full-enjoying-app.png",
  "full-pin-lock.png",
  "full-smoking-date-picker.png",
  "full-preset-adderall.png",
  "full-preset-alcohol.png",
  "full-preset-benzodiazepine.png",
  "full-preset-cocaine.png",
  "full-preset-gabapentinoids.png",
  "full-preset-ghb.png",
  "full-preset-inhalants.png",
  "full-preset-ketamine.png",
  "full-preset-kratom.png",
  "full-preset-maoi.png",
  "full-preset-marijuana.png",
  "full-preset-mdma.png",
  "full-preset-meth.png",
  "full-preset-nicotine-pouches.png",
  "full-preset-nitrous-oxide.png",
  "full-preset-opioid.png",
  "full-preset-pornography.png",
  "full-preset-smokeless-tobacco.png",
  "full-preset-smoking.png",
  "full-preset-snri.png",
  "full-preset-social-media.png",
  "full-preset-ssri.png",
  "full-preset-steroids.png",
  "full-preset-synthetic-cannabinoids.png",
  "full-preset-tca.png",
  "full-preset-vaping.png",
  "full-journey-smoking.png",
  "full-journey-vaping.png",
  "full-journey-alcohol.png",
  "full-journey-marijuana.png",
  "full-preset-heroin.png",
  "full-preset-fentanyl.png",
  "full-home-empty.png",
  "full-stats-empty.png",
];
const List<String> storeNames = [
  "home",
  "alcohol",
  "smoking",
  "custom-edit-store",
  "home-actions",
  "marijuana",
  "settings",
  "journal",
];
const Map<String, String> locales = {
  "en": "en-US",
  "ar": "ar",
  "de": "de-DE",
  "es": "es-ES",
  "fa": "fa",
  "fr": "fr-FR",
  "id": "id",
  "ja": "ja-JP",
  "ko": "ko-KR",
  "pl": "pl-PL",
  "pt": "pt-PT",
  "pt-BR": "pt-BR",
  "ru": "ru-RU",
  "th": "th",
  "ur": "ur",
  "zh": "zh-CN",
  "zh-Hant": "zh-TW",
};
const Map<String, String> themes = {
  "dark": "Dark",
  "light": "Light",
  "amoled": "Black (AMOLED)",
};
const Map<String, Map<String, String>> sceneGroups = {};
const localized = true;
const catalogue = false;
const cameraSupported = false;
Set<String> expectedNames(
  String theme,
  String profile,
  String locale,
  List<String> states,
  bool camera,
) {
  if (camera) return {for (var i = 1; i <= 4; i++) '${i}_en-US.png'};
  if (theme == 'store')
    return localized
        ? {for (var i = 1; i <= 8; i++) '${i}_${locales[locale]}.png'}
        : storeFiles.toSet();
  if (catalogue)
    return {
      for (final group in sceneGroups.values)
        for (final scene in group.keys)
          if (scene != 'full-screen-board' || profile == 'phoneScreenshots')
            '$scene.png',
    };
  if (states.isNotEmpty) return {for (final state in states) 'full-$state.png'};
  return fullFiles.toSet();
}

Directory captureDirectory(Directory root, String theme, String profile) =>
    Directory(
      p.join(
        root.path,
        theme == 'store' || catalogue
            ? ''
            : localized || theme != 'dark'
            ? p.join('full', theme)
            : 'full',
        profile,
      ),
    );
void validatePng(List<int> bytes, Profile profile) {
  if (bytes.length < 26 ||
      bytes.length > 8 * 1024 * 1024 ||
      !const [
        137,
        80,
        78,
        71,
        13,
        10,
        26,
        10,
      ].asMap().entries.every((e) => bytes[e.key] == e.value)) {
    throw FormatException('Invalid PNG or file size');
  }
  final header = ByteData.sublistView(Uint8List.fromList(bytes.sublist(0, 26)));
  if (header.getUint32(16) != profile.pixelWidth ||
      header.getUint32(20) != profile.pixelHeight ||
      bytes[24] != 8 ||
      bytes[25] != 2) {
    throw FormatException(
      'Invalid screenshot dimensions or RGB format: ${header.getUint32(16)}x${header.getUint32(20)}',
    );
  }
}

List<int> finishScreenshot(List<int> bytes, Profile profile) {
  final app = img.decodePng(Uint8List.fromList(bytes));
  if (app == null) throw const FormatException('Invalid browser PNG');
  final offset = profile.pixelHeight - app.height;
  final barHeight = profile.existingInset
      ? (24 * profile.scale).round()
      : offset;
  if (app.width != profile.pixelWidth ||
      (offset -
                  (profile.statusBar && !profile.existingInset
                      ? 24 * profile.scale
                      : 0))
              .abs() >
          1) {
    throw StateError(
      'Wrong browser viewport: ${app.width}x${app.height}, expected ${profile.pixelWidth}x${(profile.appHeight * profile.scale).round()}',
    );
  }
  final result = img.Image(
    width: profile.pixelWidth,
    height: profile.pixelHeight,
    numChannels: 3,
  );
  img.compositeImage(result, app, dstY: offset);
  if (profile.statusBar) {
    final pixel = app.getPixel(0, profile.existingInset ? barHeight - 1 : 0);
    final bg = img.ColorRgb8(pixel.r.toInt(), pixel.g.toInt(), pixel.b.toInt());
    final fg = pixel.r * .299 + pixel.g * .587 + pixel.b * .114 > 150
        ? img.ColorRgb8(32, 33, 36)
        : img.ColorRgb8(241, 243, 244);
    // Draw at 2x logical resolution and scale to the actual device pixels.
    final bar = img.Image(width: profile.width * 2, height: 48, numChannels: 3);
    img.fill(bar, color: bg);
    img.drawString(bar, '9:41', font: img.arial24, x: 32, y: 10, color: fg);
    final right = bar.width - 32;
    img.drawString(
      bar,
      '100%',
      font: img.arial24,
      x: right - 62,
      y: 10,
      color: fg,
    );
    final battery = right - 88;
    img.fillRect(
      bar,
      x1: battery + 6,
      y1: 8,
      x2: battery + 13,
      y2: 11,
      color: fg,
    );
    img.fillRect(
      bar,
      x1: battery + 2,
      y1: 12,
      x2: battery + 17,
      y2: 36,
      color: fg,
      radius: 3,
    );
    img.fillPolygon(
      bar,
      vertices: [
        img.Point(battery - 36, 36),
        img.Point(battery - 10, 10),
        img.Point(battery - 10, 36),
      ],
      color: fg,
    );
    img.fillPolygon(
      bar,
      vertices: [
        img.Point(battery - 76, 17),
        img.Point(battery - 68, 11),
        img.Point(battery - 52, 11),
        img.Point(battery - 44, 17),
        img.Point(battery - 60, 36),
      ],
      color: fg,
    );
    img.compositeImage(
      result,
      img.copyResize(
        bar,
        width: result.width,
        height: barHeight,
        interpolation: img.Interpolation.average,
      ),
    );
  }
  final encoded = img.encodePng(result);
  validatePng(encoded, profile);
  return encoded;
}

String titleFor(String file) {
  final text = file
      .replaceFirst(RegExp(r'^\d\d-'), '')
      .replaceFirst('.png', '')
      .replaceAll('-', ' ');
  return const HtmlEscape().convert(text[0].toUpperCase() + text.substring(1));
}

void buildGallery(Directory captures, Directory destination) {
  destination.parent.createSync(recursive: true);
  final staged = destination.parent.createTempSync('.gallery-');
  try {
    final sections = StringBuffer();
    final rootMarkdown = StringBuffer(
      '# $appName screenshot gallery\n\nGenerated from sample data.\n\n',
    );
    for (final entry in profiles.entries) {
      final name = entry.key, profile = entry.value;
      sections.write('<section id="$name">');
      for (final theme in themes.keys) {
        final relative = localized
            ? '$theme/$name'
            : theme == 'dark'
            ? name
            : '$theme/$name';
        final dir = Directory(p.join(staged.path, relative))
          ..createSync(recursive: true);
        final markdown = StringBuffer(
          '# ${profile.label} · ${themes[theme]}\n\n[All screenshots](${relative.contains('/') ? '../../' : '../'})\n\n',
        );
        final files = <(File, String, String?, String?)>[];
        if (catalogue) {
          for (final group in sceneGroups.entries) {
            final themeGroup = {
              'dark': 'Dark theme',
              'light': 'Light theme',
              'amoled': 'Pure Black (AMOLED)',
            }[theme];
            if (group.key != themeGroup &&
                (theme != 'dark' ||
                    [
                      'Dark theme',
                      'Light theme',
                      'Pure Black (AMOLED)',
                    ].contains(group.key)))
              continue;
            for (final item in group.value.entries) {
              if (item.key == 'full-screen-board' && name != 'phoneScreenshots')
                continue;
              files.add((
                File(p.join(captures.path, name, '${item.key}.png')),
                '${item.key}.png',
                item.value,
                group.key,
              ));
            }
          }
        } else {
          if (theme == 'dark' && !localized) {
            for (var i = 0; i < storeNames.length; i++) {
              files.add((
                File(
                  p.join(
                    captureDirectory(captures, 'store', name).path,
                    '${i + 1}_en-US.png',
                  ),
                ),
                '${(i + 1).toString().padLeft(2, '0')}-${storeNames[i]}.png',
                null,
                null,
              ));
            }
          }
          for (final shot in (fullFiles.toList()..sort())) {
            files.add((
              File(p.join(captureDirectory(captures, theme, name).path, shot)),
              shot.replaceFirst('full-', ''),
              null,
              null,
            ));
          }
        }
        rootMarkdown.writeln(
          '- [${profile.label} · ${themes[theme]} — ${files.length} screenshots]($relative/)',
        );
        sections.write(
          '<div id="$theme-$name" data-panel="$theme"${theme == 'dark' ? '' : ' hidden'}><h2>${profile.label} · ${files.length} screenshots</h2><div class="screens $name">',
        );
        String? lastGroup;
        for (final (source, file, label, group) in files) {
          if (group != null && group != lastGroup) {
            sections.write(
              '</div><h3>${const HtmlEscape().convert(group)}</h3><div class="screens $name">',
            );
            lastGroup = group;
          }
          validatePng(source.readAsBytesSync(), profile);
          source.copySync(p.join(dir.path, file));
          final title = label == null
              ? titleFor(file)
              : const HtmlEscape().convert(label);
          final path = '$relative/$file';
          sections.write(
            '<a href="$path"><img loading="lazy" src="$path" width="${profile.pixelWidth}" height="${profile.pixelHeight}" alt="$title"><span>$title</span></a>',
          );
          markdown.writeln(
            '### $title\n\n<a href="$file"><img src="$file" alt="$title" width="${name == 'phoneScreenshots' ? 260 : 480}"/></a>\n',
          );
        }
        if (appName == 'Flex' || appName == 'FitBook')
          File(
            p.join(dir.path, 'README.md'),
          ).writeAsStringSync(markdown.toString());
        sections.write('</div></div>');
      }
      if (localized) {
        final dir = Directory(p.join(staged.path, name))
          ..createSync(recursive: true);
        sections.write(
          '<div id="store-$name" data-panel="store" hidden><h2>${profile.label} · 8 store screenshots</h2><div class="screens $name">',
        );
        for (var i = 0; i < storeNames.length; i++) {
          final source = File(
            p.join(captures.path, name, '${i + 1}_en-US.png'),
          );
          final file =
              '${(i + 1).toString().padLeft(2, '0')}-${storeNames[i]}.png';
          validatePng(source.readAsBytesSync(), profile);
          source.copySync(p.join(dir.path, file));
          sections.write(
            '<a href="$name/$file"><img src="$name/$file" width="${profile.pixelWidth}" height="${profile.pixelHeight}"><span>${titleFor(file)}</span></a>',
          );
        }
        sections.write('</div></div>');
        for (final shot in fullFiles) {
          final file = shot.replaceFirst('full-', '');
          File(
            p.join(staged.path, 'dark', name, file),
          ).copySync(p.join(dir.path, file));
        }
        for (final shot in ['home', 'settings'])
          for (final theme in ['dark', 'light']) {
            File(
              p.join(staged.path, theme, name, '$shot.png'),
            ).copySync(p.join(dir.path, '$shot-$theme.png'));
          }
      }
      sections.write('</section>');
    }
    final buttons = {...themes, if (localized) 'store': 'Store previews'}
        .entries
        .map(
          (e) =>
              '<button type="button" data-choice="${e.key}" aria-pressed="${e.key == 'dark'}">${e.value}</button>',
        )
        .join(' ');
    final links = profiles.entries
        .map((e) => '<a href="#${e.key}">${e.value.label}</a>')
        .join(' ');
    final template = File('tool/screenshot_gallery.html').readAsStringSync();
    File(p.join(staged.path, 'index.html')).writeAsStringSync(
      template
          .replaceFirst('<!--BUTTONS-->', buttons)
          .replaceFirst('<!--LINKS-->', links)
          .replaceFirst('<!--SECTIONS-->', sections.toString()),
    );
    if (appName == 'Flex' || appName == 'FitBook')
      File(
        p.join(staged.path, 'README.md'),
      ).writeAsStringSync(rootMarkdown.toString());
    if (destination.existsSync()) destination.deleteSync(recursive: true);
    staged.renameSync(destination.path);
  } finally {
    if (staged.existsSync()) staged.deleteSync(recursive: true);
  }
}
