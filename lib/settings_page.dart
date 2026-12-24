import 'package:quitter/addiction_icon.dart';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:quitter/preset_icons.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/locale_utils.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart'
    show Consumer, ReadContext, WatchContext;
import 'package:quitter/about_page.dart';
import 'package:quitter/addiction_provider.dart';
import 'package:quitter/app_scheme.dart';
import 'package:quitter/color_scheme_type.dart';
import 'package:quitter/color_picker.dart';
import 'package:quitter/enjoying_page.dart';
import 'package:quitter/empty_state.dart';
import 'package:quitter/settings_provider.dart';

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:quitter/tasks.dart';
import 'package:quitter/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quitter/whats_new.dart';
import 'package:quitter/app_theme_mode.dart';
import 'package:url_launcher/url_launcher_string.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final TextEditingController _searchController = TextEditingController();
  final _pinTimeoutController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    final settings = context.read<SettingsProvider>();
    _pinTimeoutController.text = settings.pinTimeout.toString();
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    _pinTimeoutController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final desktop = MediaQuery.sizeOf(context).width >= 1000;

    return Scaffold(
      appBar: desktop ? null : AppBar(title: Text(l10n.tabSettings)),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: desktop ? 1440 : 880),
          child: Consumer<SettingsProvider>(
            builder: (context, settings, child) {
              final sections = _buildFilteredSettingsSections(
                context,
                settings,
              );
              final hasResults = sections.any((section) => section.isNotEmpty);

              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      desktop ? 32 : 16,
                      desktop ? 32 : 16,
                      desktop ? 24 : 16,
                      12,
                    ),
                    child: SearchBar(
                      leading: desktop
                          ? IconButton(
                              tooltip: MaterialLocalizations.of(
                                context,
                              ).backButtonTooltip,
                              onPressed: () => Navigator.of(context).maybePop(),
                              icon: const Icon(Icons.arrow_back),
                            )
                          : const Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Icon(Icons.search),
                            ),
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      hintText: l10n.settingsSearchHint,
                      trailing: [
                        if (_searchQuery.isNotEmpty)
                          IconButton(
                            tooltip: l10n.clearSearch,
                            onPressed: _searchController.clear,
                            icon: const Icon(Icons.close),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: switch (!hasResults && _searchQuery.isNotEmpty) {
                      true => AppEmptyState(
                        icon: Icons.search_off_rounded,
                        title: l10n.noSearchResults,
                        actionLabel: l10n.clearSearch,
                        actionIcon: Icons.close_rounded,
                        onAction: _searchController.clear,
                      ),
                      false =>
                        desktop
                            ? _desktopSettingsSections(sections)
                            : ListView(
                                padding: const EdgeInsets.all(16),
                                children: [
                                  for (final section in sections)
                                    if (section.isNotEmpty) ...[
                                      ...section,
                                      const SizedBox(height: 24),
                                    ],
                                ],
                              ),
                    },
                  ),
                  SizedBox(height: MediaQuery.of(context).padding.bottom),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _desktopSettingsSections(List<List<Widget>> sections) {
    Widget sectionCard(List<Widget> items) => Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: items,
        ),
      ),
    );

    Widget column(List<int> indices) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final index in indices)
          if (sections[index].isNotEmpty) ...[
            sectionCard(sections[index]),
            const SizedBox(height: 20),
          ],
      ],
    );

    if (_searchQuery.isNotEmpty) {
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: column([0, 1, 2, 3]),
          ),
        ),
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(32, 12, 32, 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: column([0, 3])),
          const SizedBox(width: 20),
          Expanded(child: column([1, 2])),
        ],
      ),
    );
  }

  Future<void> _exportData(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> data = {};
    for (String key in prefs.getKeys()) {
      data[key] = prefs.get(key);
    }

    final json = jsonEncode(data);
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    final path = await FilePicker.saveFile(
      dialogTitle: l10n.settingsExportSaveDialog,
      fileName: 'quitter-$timestamp.json',
      bytes: Uint8List.fromList(utf8.encode(json)),
    );

    if (path == null) return;

    if (defaultTargetPlatform == TargetPlatform.linux) {
      final file = File(path.toFilePath());
      await file.writeAsString(json);
    }

    if (!context.mounted) return;
    toast(l10n.dataExported);
  }

  Map<String, Object> _validateImportData(Object? decoded) {
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Expected a JSON object');
    }

    final result = <String, Object>{};
    for (final entry in decoded.entries) {
      final value = entry.value;
      if (value is bool || value is int || value is double || value is String) {
        result[entry.key] = value as Object;
      } else if (value is List && value.every((item) => item is String)) {
        result[entry.key] = value.cast<String>();
      } else {
        throw FormatException('Unsupported value for ${entry.key}');
      }
    }
    return result;
  }

  Future<void> _importData(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await FilePicker.pickFiles();
    if (result.isEmpty) return;

    try {
      final pickResult = result.first;
      final bytes = await pickResult.readAsBytes();
      final contents = utf8.decode(bytes);

      final data = _validateImportData(jsonDecode(contents));

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      for (final entry in data.entries) {
        final key = entry.key;
        final value = entry.value;
        if (value is bool) {
          await prefs.setBool(key, value);
        } else if (value is int) {
          await prefs.setInt(key, value);
        } else if (value is double) {
          await prefs.setDouble(key, value);
        } else if (value is String) {
          await prefs.setString(key, value);
        } else if (value is List<String>) {
          await prefs.setStringList(key, value);
        }
      }

      if (!context.mounted) return;
      toast(l10n.dataImported);

      final addictions = context.read<AddictionProvider>();
      final settings = context.read<SettingsProvider>();
      await Future.wait([
        addictions.loadAddictions(),
        settings.loadPreferences(),
      ]);
      if (!context.mounted || defaultTargetPlatform == TargetPlatform.linux)
        return;

      if (!settings.remindersEnabled) return;
      if (!addictions.hasActivePresetJourney && addictions.entries.isEmpty)
        return;

      await Permission.notification.request();
    } catch (_) {
      if (!context.mounted) return;
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.dataImportFailed),
          content: Text(l10n.dataImportFailedMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.ok),
            ),
          ],
        ),
      );
    }
  }

  List<Widget> _buildSecuritySectionItems(
    BuildContext context,
    SettingsProvider settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return [
      _sectionHeader(l10n.settingsSectionSecurity, context),
      SwitchListTile(
        secondary: const Icon(Icons.lock),
        title: Text(l10n.settingsPinLock),
        subtitle: Text(l10n.settingsPinLockSubtitle),
        value: settings.isPinEnabled,
        onChanged: (value) async {
          if (!value) {
            final confirmed = await _showVerifyPinDialog(context);
            if (confirmed) {
              await settings.setPinEnabled(false, null);
            }
            return;
          }

          final pin = await _showSetPinDialog(context);
          if (pin == null) return;
          await settings.setPinEnabled(true, pin);
        },
      ),
      ListTile(
        leading: Icon(Icons.timer_outlined),
        title: TextField(
          controller: _pinTimeoutController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: l10n.settingsPinTimeout,
            hintText: l10n.settingsPinTimeoutHint,
          ),
          onChanged: (value) {
            final timeout = int.tryParse(value);
            if (timeout != null) settings.setPinTimeout(timeout);
          },
        ),
      ),
    ];
  }

  Future<String?> _showSetPinDialog(BuildContext context) async {
    final controller = TextEditingController();
    final confirmController = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return AlertDialog(
          title: Text(l10n.pinDialogSetTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                obscureText: true,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: l10n.pinDialogEnterPIN,
                  counterText: '',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: confirmController,
                obscureText: true,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: l10n.pinDialogConfirmPIN,
                  counterText: '',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () {
                if (controller.text == confirmController.text &&
                    controller.text.isNotEmpty) {
                  Navigator.pop(context, controller.text);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.pinDialogPINsDoNotMatch)),
                  );
                }
              },
              child: Text(l10n.pinDialogSet),
            ),
          ],
        );
      },
    );
    controller.dispose();
    confirmController.dispose();
    return result;
  }

  Future<bool> _showVerifyPinDialog(BuildContext context) async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return AlertDialog(
          title: Text(l10n.pinDialogEnterPIN),
          content: TextField(
            controller: controller,
            obscureText: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            maxLength: 6,
            decoration: InputDecoration(
              labelText: l10n.pinDialogPIN,
              counterText: '',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: Text(l10n.pinDialogOK),
            ),
          ],
        );
      },
    );

    controller.dispose();
    if (result == null || !context.mounted) return false;

    final settings = context.read<SettingsProvider>();
    return await settings.verifyPin(result);
  }

  List<Widget> _buildAppearanceSectionItems(
    BuildContext context,
    SettingsProvider settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return [
      _sectionHeader(l10n.settingsSectionAppearance, context),
      Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 8),
        child: SegmentedButton<AppThemeMode>(
          segments: [
            ButtonSegment(
              value: AppThemeMode.system,
              label: Text(l10n.themeSystem),
              icon: const Icon(Icons.brightness_auto),
            ),
            ButtonSegment(
              value: AppThemeMode.dark,
              label: Text(l10n.themeDark),
              icon: const Icon(Icons.dark_mode),
            ),
            ButtonSegment(
              value: AppThemeMode.light,
              label: Text(l10n.themeLight),
              icon: const Icon(Icons.light_mode),
            ),
          ],
          selected: {
            settings.themeMode == AppThemeMode.pureBlack
                ? AppThemeMode.dark
                : settings.themeMode,
          },
          onSelectionChanged: (selection) {
            settings.themeMode = selection.first;
          },
        ),
      ),
      SwitchListTile(
        secondary: const Icon(Icons.contrast),
        title: Text(l10n.themePureBlack),
        value: settings.themeMode == AppThemeMode.pureBlack,
        onChanged: (value) {
          settings.themeMode = value
              ? AppThemeMode.pureBlack
              : AppThemeMode.dark;
        },
      ),
      _ColorSchemePicker(settings: settings),
      ListTile(
        leading: const Icon(Icons.language),
        title: Text(l10n.settingsLocale),
        subtitle: Text(_localeDisplayName(l10n, settings.locale)),
        onTap: () => _showLocaleDialog(context, settings),
      ),
      SwitchListTile(
        secondary: const Icon(Icons.restart_alt),
        title: Text(l10n.settingsResetButtons),
        subtitle: Text(l10n.settingsResetButtonsSubtitle),
        value: settings.showReset,
        onChanged: (value) => settings.showReset = value,
      ),
      SwitchListTile(
        secondary: const Icon(Icons.menu_book),
        title: Text(l10n.settingsShowJournal),
        subtitle: Text(l10n.settingsShowJournalSubtitle),
        value: settings.showJournal,
        onChanged: (value) => settings.showJournal = value,
      ),
      if (defaultTargetPlatform == TargetPlatform.android) ...[
        SwitchListTile(
          secondary: const Icon(Icons.swipe),
          title: Text(l10n.settingsSwipeBetweenTabs),
          subtitle: Text(l10n.settingsSwipeBetweenTabsSubtitle),
          value: settings.swipeTabs,
          onChanged: (value) => settings.swipeTabs = value,
        ),
      ],
      SwitchListTile(
        secondary: const Icon(Icons.calendar_today),
        title: Text(l10n.settingsWeekStartsMonday),
        subtitle: Text(l10n.settingsWeekStartsMondaySubtitle),
        value: settings.weekStartsMonday,
        onChanged: (value) => settings.weekStartsMonday = value,
      ),
    ];
  }

  List<Widget> _buildNotificationsSectionItems(
    BuildContext context,
    SettingsProvider settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final addictions = context.watch<AddictionProvider>();

    _ToggleItem presetToggle(String key, IconData icon, String title) =>
        _ToggleItem(
          icon: icon,
          title: title,
          subtitle: l10n.settingsNotifyCustomEntry(title),
          value: settings.getPresetNotify(key),
          onChanged: (value) => settings.setPresetNotify(key, value),
          notifyPrefsKey: key,
          notifyDisplayName: title,
        );

    final allItems = [
      if (addictions.quitAdderall != null)
        _ToggleItem(
          icon: Icons.lightbulb_outline,
          title: l10n.addictionAdderall,
          subtitle: l10n.settingsNotifyAdderall,
          value: settings.notifyAdderall,
          onChanged: (value) => settings.notifyAdderall = value,
          notifyPrefsKey: 'adderall',
          notifyDisplayName: l10n.addictionAdderall,
        ),
      if (addictions.quitSsri != null)
        _ToggleItem(
          icon: Icons.psychology,
          title: l10n.addictionSsri,
          subtitle: l10n.settingsNotifySsri,
          value: settings.notifySsri,
          onChanged: (value) => settings.notifySsri = value,
          notifyPrefsKey: 'ssri',
          notifyDisplayName: l10n.addictionSsri,
        ),
      if (addictions.quitSnri != null)
        _ToggleItem(
          icon: Icons.psychology_alt,
          title: l10n.addictionSnri,
          subtitle: l10n.settingsNotifySnri,
          value: settings.notifySnri,
          onChanged: (value) => settings.notifySnri = value,
          notifyPrefsKey: 'snri',
          notifyDisplayName: l10n.addictionSnri,
        ),
      if (addictions.quitTca != null)
        _ToggleItem(
          icon: PresetIcons.tca,
          title: l10n.addictionTca,
          subtitle: l10n.settingsNotifyTca,
          value: settings.notifyTca,
          onChanged: (value) => settings.notifyTca = value,
          notifyPrefsKey: 'tca',
          notifyDisplayName: l10n.addictionTca,
        ),
      if (addictions.quitMaoi != null)
        _ToggleItem(
          icon: PresetIcons.maoi,
          title: l10n.addictionMaoi,
          subtitle: l10n.settingsNotifyMaoi,
          value: settings.notifyMaoi,
          onChanged: (value) => settings.notifyMaoi = value,
          notifyPrefsKey: 'maoi',
          notifyDisplayName: l10n.addictionMaoi,
        ),
      if (addictions.quitNitrousOxide != null)
        presetToggle(
          'nitrous_oxide',
          PresetIcons.balloon,
          l10n.addictionNitrousOxide,
        ),
      if (addictions.quitKratom != null)
        presetToggle('kratom', PresetIcons.leaf, l10n.addictionKratom),
      if (addictions.quitGabapentinoids != null)
        presetToggle(
          'gabapentinoids',
          PresetIcons.gabapentin,
          l10n.addictionGabapentinoid,
        ),
      if (addictions.quitGhb != null)
        presetToggle('ghb', PresetIcons.bottle, l10n.addictionGhb),
      if (addictions.quitKetamine != null)
        presetToggle('ketamine', Icons.vaccines, l10n.addictionKetamine),
      if (addictions.quitInhalants != null)
        presetToggle('inhalants', PresetIcons.spray, l10n.addictionInhalants),
      if (addictions.quitSyntheticCannabinoids != null)
        presetToggle(
          'synthetic_cannabinoids',
          PresetIcons.flask,
          l10n.addictionSyntheticCannabinoids,
        ),
      if (addictions.quitMdma != null)
        presetToggle('mdma', Icons.favorite, l10n.addictionMdma),
      if (addictions.quitSteroids != null)
        presetToggle('steroids', Icons.fitness_center, l10n.addictionSteroids),
      if (addictions.quitAlcohol != null)
        _ToggleItem(
          icon: Icons.local_bar,
          title: l10n.addictionAlcohol,
          subtitle: l10n.settingsNotifyAlcohol,
          value: settings.notifyAlcohol,
          onChanged: (value) => settings.notifyAlcohol = value,
          notifyPrefsKey: 'alcohol',
          notifyDisplayName: l10n.addictionAlcohol,
        ),
      if (addictions.quitBenzos != null)
        _ToggleItem(
          icon: Icons.bedtime,
          title: l10n.addictionBenzos,
          subtitle: l10n.settingsNotifyBenzos,
          value: settings.notifyBenzos,
          onChanged: (value) => settings.notifyBenzos = value,
          notifyPrefsKey: 'benzos',
          notifyDisplayName: l10n.addictionBenzos,
        ),
      if (addictions.quitCocaine != null)
        _ToggleItem(
          icon: Icons.bolt,
          title: l10n.addictionCocaine,
          subtitle: l10n.settingsNotifyCocaine,
          value: settings.notifyCocaine,
          onChanged: (value) => settings.notifyCocaine = value,
          notifyPrefsKey: 'cocaine',
          notifyDisplayName: l10n.addictionCocaine,
        ),
      if (addictions.quitMarijuana != null)
        _ToggleItem(
          icon: PresetIcons.cannabis,
          title: l10n.addictionMarijuana,
          subtitle: l10n.settingsNotifyMarijuana,
          value: settings.notifyMarijuana,
          onChanged: (value) => settings.notifyMarijuana = value,
          notifyPrefsKey: 'marijuana',
          notifyDisplayName: l10n.addictionMarijuana,
        ),
      if (addictions.quitMeth != null)
        _ToggleItem(
          icon: PresetIcons.meth,
          title: l10n.addictionMeth,
          subtitle: l10n.settingsNotifyMeth,
          value: settings.notifyMeth,
          onChanged: (value) => settings.notifyMeth = value,
          notifyPrefsKey: 'meth',
          notifyDisplayName: l10n.addictionMeth,
        ),
      if (addictions.quitPouches != null)
        _ToggleItem(
          icon: PresetIcons.package,
          title: l10n.addictionNicotinePouches,
          subtitle: l10n.settingsNotifyNicotinePouches,
          value: settings.notifyPouches,
          onChanged: (value) => settings.notifyPouches = value,
          notifyPrefsKey: 'nicotine_pouches',
          notifyDisplayName: l10n.addictionNicotinePouches,
        ),
      if (addictions.quitOpioids != null)
        _ToggleItem(
          icon: PresetIcons.opioids,
          title: l10n.addictionOpioids,
          subtitle: l10n.settingsNotifyOpioids,
          value: settings.notifyOpioids,
          onChanged: (value) => settings.notifyOpioids = value,
          notifyPrefsKey: 'opioids',
          notifyDisplayName: l10n.addictionOpioids,
        ),
      if (addictions.quitHeroin != null)
        presetToggle('heroin', PresetIcons.opioids, l10n.addictionHeroin),
      if (addictions.quitFentanyl != null)
        presetToggle('fentanyl', PresetIcons.opioids, l10n.addictionFentanyl),
      if (addictions.quitPornography != null)
        _ToggleItem(
          icon: Icons.block,
          title: l10n.addictionAdultContent,
          subtitle: l10n.settingsNotifyAdultContent,
          value: settings.notifyPornography,
          onChanged: (value) => settings.notifyPornography = value,
          notifyPrefsKey: 'pornography',
          notifyDisplayName: l10n.addictionAdultContent,
        ),
      if (addictions.quitSmoking != null)
        _ToggleItem(
          icon: PresetIcons.smoking,
          title: l10n.addictionSmoking,
          subtitle: l10n.settingsNotifySmoking,
          value: settings.notifySmoking,
          onChanged: (value) => settings.notifySmoking = value,
          notifyPrefsKey: 'smoking',
          notifyDisplayName: l10n.addictionSmoking,
        ),
      if (addictions.quitSmokelessTobacco != null)
        presetToggle(
          'smokeless_tobacco',
          PresetIcons.package,
          l10n.addictionSmokelessTobacco,
        ),
      if (addictions.quitSocialMedia != null)
        _ToggleItem(
          icon: PresetIcons.social,
          title: l10n.addictionSocialMedia,
          subtitle: l10n.settingsNotifySocialMedia,
          value: settings.notifySocialMedia,
          onChanged: (value) => settings.notifySocialMedia = value,
          notifyPrefsKey: 'social_media',
          notifyDisplayName: l10n.addictionSocialMedia,
        ),
      if (addictions.quitVaping != null)
        _ToggleItem(
          icon: Icons.air,
          title: l10n.addictionVaping,
          subtitle: l10n.settingsNotifyVaping,
          value: settings.notifyVaping,
          onChanged: (value) => settings.notifyVaping = value,
          notifyPrefsKey: 'vaping',
          notifyDisplayName: l10n.addictionVaping,
        ),
      for (final entry in addictions.entries)
        _ToggleItem(
          icon: entry.icon ?? Icons.star_outline,
          title: entry.title,
          subtitle: l10n.settingsNotifyCustomEntry(entry.title),
          value: settings.getEntryNotify(entry.id),
          onChanged: (value) => settings.setEntryNotify(entry.id, value),
          notifyDisplayName: entry.title,
          notifyQuitDate: entry.quitDate.toIso8601String(),
        ),
      _ToggleItem(
        icon: Icons.reset_tv,
        title: l10n.settingsResetMessages,
        subtitle: l10n.settingsResetMessagesSubtitle,
        value: settings.notifyRelapse,
        onChanged: (value) => settings.notifyRelapse = value,
      ),
    ];

    return [
      _sectionHeader(l10n.settingsSectionNotifications, context),
      ListTile(
        leading: const Icon(Icons.schedule),
        title: Text(l10n.settingsNotificationFrequency),
        subtitle: Text(
          _notificationScheduleLabel(
            context,
            settings.notifyEvery,
            settings.notifyAt,
            settings.notifyOnMilestones,
          ),
        ),
        onTap: () => _showNotificationFrequencyDialog(context, settings),
      ),
      ..._buildToggleList(allItems),
    ];
  }

  void _deleteEverything(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return AlertDialog(
          title: Text(l10n.settingsDeleteEverything),
          content: Text(l10n.deleteEverythingDialogMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.cancel),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () async {
                Navigator.of(context).pop();
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();
                if (!context.mounted) return;
                await Future.wait([
                  context.read<AddictionProvider>().loadAddictions(),
                  context.read<SettingsProvider>().loadPreferences(),
                ]);
              },
              child: Text(l10n.deleteEverythingConfirm),
            ),
          ],
        );
      },
    );
  }

  List<Widget> _buildSystemSectionItems(
    BuildContext context,
    SettingsProvider settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return [
      _sectionHeader(l10n.settingsSectionSystem, context),
      ListTile(
        title: Text(l10n.settingsAbout),
        leading: const Icon(Icons.info_outline),
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => const AboutPage())),
      ),
      ListTile(
        title: Text(l10n.settingsWhatsNew),
        leading: const Icon(Icons.change_circle_outlined),
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => const WhatsNew())),
      ),
      ListTile(
        title: Text(l10n.settingsEnjoyingApp),
        leading: const Icon(Icons.favorite_outline),
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => const EnjoyingPage())),
      ),
      ListTile(
        title: Text(l10n.settingsReportBug),
        leading: const Icon(Icons.bug_report),
        onTap: () async {
          final info = await PackageInfo.fromPlatform();
          launchUrlString(
            "https://github.com/brandonp2412/Quitter/issues/new?body=App version: ${info.version}",
          );
        },
      ),
      ListTile(
        title: Text(l10n.settingsExportData),
        leading: const Icon(Icons.upload_file),
        onTap: () => _exportData(context),
      ),
      ListTile(
        title: Text(l10n.settingsImportData),
        leading: const Icon(Icons.file_download),
        onTap: () => _importData(context),
      ),
      ListTile(
        title: Text(l10n.settingsDeleteEverything),
        leading: const Icon(Icons.delete),
        onTap: () => _deleteEverything(context),
      ),
    ];
  }

  List<List<Widget>> _buildFilteredSettingsSections(
    BuildContext context,
    SettingsProvider settings,
  ) {
    final sections = [
      _buildAppearanceSectionItems(context, settings),
      _buildSecuritySectionItems(context, settings),
      _buildNotificationsSectionItems(context, settings),
      _buildSystemSectionItems(context, settings),
    ];

    if (_searchQuery.trim().isEmpty) return sections;

    return [
      for (final section in sections)
        [
          if (_matchesSearch(section.first, _searchQuery))
            ...section
          else ...[
            if (section
                .skip(1)
                .any((item) => _matchesSearch(item, _searchQuery)))
              section.first,
            ...section
                .skip(1)
                .where((item) => _matchesSearch(item, _searchQuery)),
          ],
        ],
    ];
  }

  bool _matchesSearch(Widget item, String query) {
    final queryTokens = _searchTokens(query);
    if (queryTokens.isEmpty) return true;

    final searchableText = _searchableText(item).join(' ');
    final searchableTokens = _searchTokens(searchableText);
    if (searchableTokens.isEmpty) return false;

    final normalizedQuery = _normalizeSearchText(query);
    final normalizedText = _normalizeSearchText(searchableText);
    if (normalizedText.contains(normalizedQuery)) return true;

    return queryTokens.every((queryToken) {
      final alternatives = _searchAlternatives(queryToken);
      return alternatives.any(
        (alternative) => searchableTokens.any(
          (candidate) => _fuzzyTokenMatches(alternative, candidate),
        ),
      );
    });
  }

  Iterable<String> _searchableText(Widget item) sync* {
    if (item is Text) {
      if (item.data case final text?) yield text;
      return;
    }

    if (item is TextField) {
      final decoration = item.decoration;
      if (decoration?.labelText case final label?) yield label;
      if (decoration?.hintText case final hint?) yield hint;
      return;
    }

    if (item is ListTile) {
      if (item.title case final title?) yield* _searchableText(title);
      if (item.subtitle case final subtitle?) yield* _searchableText(subtitle);
      return;
    }

    if (item is SwitchListTile) {
      if (item.title case final title?) yield* _searchableText(title);
      if (item.subtitle case final subtitle?) yield* _searchableText(subtitle);
      return;
    }

    if (item is Padding) {
      if (item.child case final child?) yield* _searchableText(child);
      return;
    }

    if (item is SegmentedButton<AppThemeMode>) {
      final l10n = AppLocalizations.of(context)!;
      yield l10n.settingsSectionAppearance;
      for (final segment in item.segments) {
        if (segment.label case final label?) yield* _searchableText(label);
      }
      return;
    }

    if (item is _ColorSchemePicker) {
      final l10n = AppLocalizations.of(context)!;
      yield l10n.settingsColorScheme;
      yield l10n.settingsSectionAppearance;
      yield 'color colour palette accent theme';
    }
  }

  String _normalizeSearchText(String value) {
    return value.toLowerCase().replaceAll(RegExp(r'[\s_\-/]+'), ' ').trim();
  }

  List<String> _searchTokens(String value) {
    final normalized = _normalizeSearchText(value);
    if (normalized.isEmpty) return const [];
    return normalized.split(' ').where((token) => token.isNotEmpty).toList();
  }

  Iterable<String> _searchAlternatives(String token) sync* {
    yield token;

    const synonymGroups = [
      {
        'notification',
        'notifications',
        'notify',
        'reminder',
        'reminders',
        'alert',
        'alerts',
        'push',
      },
      {'theme', 'appearance', 'display', 'dark', 'light'},
      {'color', 'colour', 'palette', 'accent', 'scheme'},
      {'pin', 'password', 'passcode', 'lock', 'security'},
      {'journal', 'diary', 'notes'},
      {'swipe', 'gesture', 'navigation', 'tabs'},
      {'week', 'monday', 'calendar'},
      {'frequency', 'schedule', 'timing', 'interval'},
      {'language', 'locale', 'translation'},
      {'about', 'info', 'information', 'version'},
      {'update', 'updates', 'changelog', 'release', 'notes', 'new'},
      {'bug', 'issue', 'problem', 'feedback', 'report'},
      {'backup', 'export', 'import', 'restore', 'data'},
      {'delete', 'remove', 'erase', 'clear', 'wipe'},
      {'reset', 'restart', 'relapse'},
    ];

    for (final group in synonymGroups) {
      if (!group.contains(token)) continue;
      yield* group;
    }
  }

  bool _fuzzyTokenMatches(String query, String candidate) {
    if (query == candidate) return true;
    if (query.length >= 3 && candidate.startsWith(query)) return true;
    if (candidate.length >= 4 && query.startsWith(candidate)) return true;
    if (query.length < 4 || candidate.length < 4) return false;

    final maxDistance = query.length >= 8 ? 2 : 1;
    if ((query.length - candidate.length).abs() > maxDistance) return false;
    return _editDistance(query, candidate) <= maxDistance;
  }

  int _editDistance(String left, String right) {
    var previous = List<int>.generate(right.length + 1, (index) => index);

    for (var i = 0; i < left.length; i++) {
      final current = <int>[i + 1];
      for (var j = 0; j < right.length; j++) {
        final substitutionCost = left.codeUnitAt(i) == right.codeUnitAt(j)
            ? 0
            : 1;
        current.add(
          [
            current[j] + 1,
            previous[j + 1] + 1,
            previous[j] + substitutionCost,
          ].reduce((a, b) => a < b ? a : b),
        );
      }
      previous = current;
    }

    return previous.last;
  }

  Widget _sectionHeader(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
    );
  }

  String _localeDisplayName(AppLocalizations l10n, String locale) {
    return switch (locale) {
      'system' => l10n.settingsLocaleSystem,
      'en' => l10n.settingsLocaleEnglish,
      'ar' => l10n.settingsLocaleArabic,
      'de' => l10n.settingsLocaleGerman,
      'ja' => l10n.settingsLocaleJapanese,
      'fr' => l10n.settingsLocaleFrench,
      'ko' => l10n.settingsLocaleKorean,
      'ru' => l10n.settingsLocaleRussian,
      'es' => l10n.settingsLocaleSpanish,
      'pt' => 'Português (Portugal)',
      'pt-BR' => 'Português (Brasil)',
      'zh' => l10n.settingsLocaleSimplifiedChinese,
      'zh-Hant' => l10n.settingsLocaleTraditionalChinese,
      'id' => l10n.settingsLocaleIndonesian,
      'pl' => l10n.settingsLocalePolish,
      'th' => l10n.settingsLocaleThai,
      'ur' => l10n.settingsLocaleUrdu,
      'fa' => l10n.settingsLocalePersian,
      _ => l10n.settingsLocaleUnsupported,
    };
  }

  void _showLocaleDialog(BuildContext context, SettingsProvider settings) {
    final l10n = AppLocalizations.of(context)!;
    _showSelectionDialog<String>(
      context: context,
      title: l10n.settingsLocale,
      currentValue: settings.locale,
      options: [
        'system',
        for (final locale in AppLocalizations.supportedLocales)
          localePreferenceValue(locale),
      ],
      getDisplayName: (value) => _localeDisplayName(l10n, value),
      onChanged: settings.setLocale,
    );
  }

  void _showSelectionDialog<T>({
    required BuildContext context,
    required String title,
    required T currentValue,
    required List<T> options,
    required String Function(T) getDisplayName,
    required Future<void> Function(T) onChanged,
  }) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: RadioGroup<T>(
            groupValue: currentValue,
            onChanged: (value) async {
              if (value == null) return;
              await onChanged(value);
              if (context.mounted) Navigator.pop(context);
            },
            child: Column(
              children: options.map((option) {
                return RadioListTile<T>(
                  title: Text(getDisplayName(option)),
                  value: option,
                  selected: currentValue == option,
                );
              }).toList(),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
        ],
      ),
    );
  }

  String _notificationScheduleLabel(
    BuildContext context,
    int days,
    int at,
    bool onMilestones,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final time = getTimeString(context, at);
    return switch (true) {
      _ when onMilestones =>
        '${l10n.notificationFrequencyOnMilestones} · $time',
      _ =>
        days == 0
            ? l10n.notificationFrequencyDisabled
            : l10n.settingsNotificationFrequencySubtitle(days, time),
    };
  }

  Future<void> _showNotificationFrequencyDialog(
    BuildContext context,
    SettingsProvider settings,
  ) async {
    final everyCtrl = TextEditingController(
      text: settings.notifyEvery.toString(),
    );
    var selectedAt = settings.notifyAt;
    var onMilestones = settings.notifyOnMilestones;
    final atCtrl = TextEditingController(
      text: getTimeString(context, selectedAt),
    );

    try {
      await showDialog<void>(
        context: context,
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;
          return StatefulBuilder(
            builder: (context, setState) => AlertDialog(
              title: Text(l10n.settingsNotificationFrequency),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.notificationFrequencyOnMilestones),
                      value: onMilestones,
                      onChanged: (value) =>
                          setState(() => onMilestones = value),
                    ),
                    if (!onMilestones)
                      TextField(
                        controller: everyCtrl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onTap: () => selectAll(everyCtrl),
                        decoration: InputDecoration(
                          labelText: l10n.notificationFrequencyNotifyEvery,
                          suffixText: l10n.notificationFrequencyDays,
                          border: OutlineInputBorder(),
                        ),
                      ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: atCtrl,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: l10n.notificationFrequencyAt,
                        border: OutlineInputBorder(),
                      ),
                      autofocus: true,
                      onTap: () async {
                        final hours = selectedAt ~/ 60;
                        final minutes = selectedAt % 60;
                        final result = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay(hour: hours, minute: minutes),
                        );

                        if (result != null && context.mounted) {
                          selectedAt = result.hour * 60 + result.minute;
                          atCtrl.text = getTimeString(context, selectedAt);
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.cancel),
                ),
                TextButton(
                  onPressed: () async {
                    final days = onMilestones
                        ? settings.notifyEvery
                        : int.tryParse(everyCtrl.text);
                    if (days != null && days >= 0) {
                      final notificationPreviewBody =
                          _notificationScheduleLabel(
                            context,
                            days,
                            selectedAt,
                            onMilestones,
                          );
                      if (onMilestones &&
                          defaultTargetPlatform == TargetPlatform.android) {
                        await Permission.notification.request();
                      }
                      await settings.setNotificationSchedule(
                        days: days,
                        at: selectedAt,
                        onMilestones: onMilestones,
                      );
                      if (onMilestones || days > 0) {
                        await testNotification(
                          title: l10n.notificationTestTitle,
                          body: notificationPreviewBody,
                        );
                      }
                      if (context.mounted) Navigator.pop(context);
                    }
                  },
                  child: Text(l10n.notificationFrequencySave),
                ),
              ],
            ),
          );
        },
      );
    } finally {
      everyCtrl.dispose();
      atCtrl.dispose();
    }
  }

  List<Widget> _buildToggleList(List<_ToggleItem> items) {
    final List<Widget> widgets = [];

    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      widgets.add(
        SwitchListTile(
          key: item.notifyPrefsKey == null
              ? null
              : ValueKey('notify_${item.notifyPrefsKey}'),
          secondary: AddictionIcon(item.icon),
          title: Text(item.title),
          subtitle: Text(item.subtitle),
          value: item.value,
          onChanged: (value) {
            item.onChanged(value);
            if (value && item.notifyDisplayName != null) {
              if (item.notifyPrefsKey != null) {
                testAddictionNotification(
                  item.notifyPrefsKey!,
                  item.notifyDisplayName!,
                );
              } else if (item.notifyQuitDate != null) {
                testCustomEntryNotification(
                  item.notifyDisplayName!,
                  item.notifyQuitDate!,
                );
              }
            }
          },
        ),
      );
    }

    return widgets;
  }
}

class _ColorSchemePicker extends StatelessWidget {
  static const _seedColors = {
    ColorSchemeType.blue: Color(0xFF1976D2),
    ColorSchemeType.green: Color(0xFF2E8B57),
    ColorSchemeType.red: Color(0xFFD32F2F),
    ColorSchemeType.purple: Color(0xFF7B1FA2),
    ColorSchemeType.orange: Color(0xFFF57C00),
  };

  final SettingsProvider settings;

  const _ColorSchemePicker({required this.settings});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.palette),
              const SizedBox(width: 16),
              Text(
                l10n.settingsColorScheme,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: ColorSchemeType.values.map((type) {
              final isSelected = settings.colorSchemeType == type;
              final isDynamic = type == ColorSchemeType.dynamic;
              final isCustom = type == ColorSchemeType.custom;
              final showSpectrum = isDynamic || (isCustom && !isSelected);
              final seedColor = isCustom
                  ? settings.customColor
                  : _seedColors[type];
              return GestureDetector(
                key: isCustom ? const Key('customThemeColor') : null,
                onTap: () async {
                  if (isCustom) {
                    final picked = await showCustomColorPickerDialog(
                      context,
                      settings.customColor,
                    );
                    if (picked != null) settings.customColor = picked;
                  } else {
                    settings.colorSchemeType = type;
                  }
                },
                child: Tooltip(
                  message: AppScheme.getName(type, l10n),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: showSpectrum ? null : seedColor,
                      gradient: showSpectrum
                          ? const SweepGradient(
                              colors: [
                                Color(0xFFD32F2F),
                                Color(0xFFF57C00),
                                Color(0xFF388E3C),
                                Color(0xFF1976D2),
                                Color(0xFF7B1FA2),
                                Color(0xFFD32F2F),
                              ],
                            )
                          : null,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? Theme.of(context).colorScheme.onSurface
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: switch (isSelected) {
                      true => const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 20,
                      ),
                      false =>
                        isCustom
                            ? const Icon(
                                Icons.colorize_outlined,
                                color: Colors.white,
                                size: 20,
                              )
                            : null,
                    },
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _ToggleItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final void Function(bool) onChanged;

  /// When set, enabling this toggle fires a preview notification using the real
  /// days-clean count stored under [notifyPrefsKey] in SharedPreferences.
  final String? notifyPrefsKey;

  /// Display name used in the preview notification title.
  final String? notifyDisplayName;

  /// When set (for custom entries), fires a preview notification using this
  /// quit date ISO string directly instead of loading from SharedPreferences.
  final String? notifyQuitDate;

  const _ToggleItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.notifyPrefsKey,
    this.notifyDisplayName,
    this.notifyQuitDate,
  });
}
