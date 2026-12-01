import 'dart:io';
import 'package:path/path.dart' as p;
import 'screenshot_support.dart';

void main(List<String> args) {
  for (final entry in locales.entries) {
    for (final name in storeProfiles) {
      final source = Directory(p.join(args[0], entry.key, name));
      final expected = expectedNames('store', name, entry.key, [], false);
      final files = source
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.png'))
          .toList();
      if (files.length != expected.length ||
          !files.every((f) => expected.contains(p.basename(f.path))))
        throw StateError(
          'Incomplete localized screenshots: ${entry.key}/$name',
        );
      final target = Directory(p.join(args[1], entry.value, 'images', name))
        ..createSync(recursive: true);
      for (final file in files) {
        validatePng(file.readAsBytesSync(), profiles[name]!);
        file.copySync(p.join(target.path, p.basename(file.path)));
      }
    }
  }
}
