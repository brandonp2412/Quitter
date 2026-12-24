import 'package:material_ui/material_ui.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:quitter/addiction_provider.dart';
import 'package:quitter/color_picker.dart';
import 'package:quitter/icon_picker.dart';
import 'package:quitter/weekly_spend_field.dart';

class EditPresetPage extends StatefulWidget {
  final String presetKey;
  final String title;
  final IconData icon;
  final Color color;
  final IconData? defaultIcon;
  final Color? defaultColor;

  const EditPresetPage({
    super.key,
    required this.presetKey,
    required this.title,
    required this.icon,
    required this.color,
    this.defaultIcon,
    this.defaultColor,
  });

  @override
  State<EditPresetPage> createState() => _EditPresetPageState();
}

class _EditPresetPageState extends State<EditPresetPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _weeklySpendController;
  late Color _selectedColor;
  late IconData _selectedIcon;
  bool _resetIcon = false;
  bool _resetColor = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.title);
    _weeklySpendController = TextEditingController(
      text: WeeklySpendField.format(
        context.read<AddictionProvider>().weeklySpendFor(widget.presetKey),
      ),
    );
    _selectedColor = widget.color;
    _selectedIcon = widget.icon;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _weeklySpendController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final addictions = context.read<AddictionProvider>();
    await Future.wait([
      addictions.setCustomName(widget.presetKey, _titleController.text.trim()),
      addictions.setCustomColor(
        widget.presetKey,
        _resetColor ? null : _selectedColor,
      ),
      addictions.setCustomIcon(
        widget.presetKey,
        _resetIcon ? null : _selectedIcon,
      ),
      addictions.setWeeklySpend(
        widget.presetKey,
        WeeklySpendField.parse(_weeklySpendController.text),
      ),
    ]);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.editEntryEditTitle)),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ((MediaQuery.sizeOf(context).width - 760) / 2).clamp(
              16.0,
              double.infinity,
            ),
          ),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.only(bottom: 96),
              children: [
                const SizedBox(height: 8),
                TextFormField(
                  textCapitalization: TextCapitalization.sentences,
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: l10n.editEntryTitle,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.editEntryTitleError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                WeeklySpendField(controller: _weeklySpendController),
                const SizedBox(height: 20),
                FocusableActionDetector(
                  child: Builder(
                    builder: (context) {
                      final bool hasFocus = Focus.of(context).hasFocus;
                      return InputDecorator(
                        decoration: InputDecoration(
                          labelText: l10n.editEntryColor,
                          border: const OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(context).colorScheme.primary,
                              width: 2,
                            ),
                          ),
                        ),
                        isFocused: hasFocus,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: ColorPickerWidget(
                            selectedColor: _selectedColor,
                            onColorSelected: (color) {
                              Focus.of(context).requestFocus();
                              setState(() {
                                _selectedColor = color;
                                _resetColor = false;
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => setState(() {
                      _selectedColor = widget.defaultColor ?? widget.color;
                      _resetColor = true;
                    }),
                    icon: const Icon(Icons.restore),
                    label: Text(l10n.quitResetButton),
                  ),
                ),
                const SizedBox(height: 20),
                FocusableActionDetector(
                  child: Builder(
                    builder: (context) {
                      final bool hasFocus = Focus.of(context).hasFocus;
                      return InputDecorator(
                        decoration: InputDecoration(
                          labelText: l10n.editEntryIcon,
                          border: const OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Theme.of(context).colorScheme.primary,
                              width: 2,
                            ),
                          ),
                        ),
                        isFocused: hasFocus,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: IconPickerWidget(
                            selectedIcon: _selectedIcon,
                            iconColor: _selectedColor,
                            onIconSelected: (icon) {
                              Focus.of(context).requestFocus();
                              setState(() {
                                _selectedIcon = icon;
                                _resetIcon = false;
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => setState(() {
                      _selectedIcon = widget.defaultIcon ?? widget.icon;
                      _resetIcon = true;
                    }),
                    icon: const Icon(Icons.restore),
                    label: Text(l10n.quitResetButton),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _save,
        label: Text(l10n.editEntrySave),
        icon: const Icon(Icons.save),
      ),
    );
  }
}
