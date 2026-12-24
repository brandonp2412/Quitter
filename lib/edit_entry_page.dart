import 'package:material_ui/material_ui.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:quitter/addiction_provider.dart';
import 'package:quitter/entry.dart';
import 'package:quitter/utils.dart';
import 'package:uuid/uuid.dart';

import 'package:quitter/color_picker.dart';
import 'package:quitter/icon_picker.dart';
import 'package:quitter/weekly_spend_field.dart';

class EditEntryPage extends StatefulWidget {
  final Entry? entry;

  const EditEntryPage({super.key, this.entry});

  @override
  State<EditEntryPage> createState() => _EditEntryPageState();
}

class _EditEntryPageState extends State<EditEntryPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _quitDateController;
  late TextEditingController _weeklySpendController;
  late DateTime _quitDate;
  late Color _selectedColor;
  late IconData _selectedIcon;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.entry?.title ?? '');
    _quitDate = widget.entry?.quitDate ?? DateTime.now();
    _quitDateController = TextEditingController();
    _weeklySpendController = TextEditingController(
      text: WeeklySpendField.format(
        widget.entry == null
            ? null
            : context.read<AddictionProvider>().weeklySpendFor(
                widget.entry!.id,
              ),
      ),
    );
    _selectedIcon = widget.entry?.icon ?? Icons.star;

    _selectedColor = widget.entry?.color ?? Colors.blue;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateQuitDateText();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _quitDateController.dispose();
    _weeklySpendController.dispose();
    super.dispose();
  }

  Future<void> _presentDatePicker() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _quitDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (pickedDate == null || !mounted) return;
    setState(() {
      _quitDate = pickedDate;
      _updateQuitDateText();
    });
  }

  void _updateQuitDateText() {
    final days = daysCeil(_quitDate.toIso8601String());
    _quitDateController.text = AppLocalizations.of(
      context,
    )!.alcoholPageQuitDateDisplay(_quitDate, days);
  }

  Future<void> _saveEntry() async {
    if (!_formKey.currentState!.validate()) return;

    final addictions = context.read<AddictionProvider>();
    final title = _titleController.text.trim();
    final amount = WeeklySpendField.parse(_weeklySpendController.text);
    if (widget.entry == null) {
      final entry = Entry(
        id: const Uuid().v4(),
        title: title,
        quitDate: _quitDate,
        color: _selectedColor,
        icon: _selectedIcon,
      );
      await addictions.addEntry(entry);
      await addictions.setWeeklySpend(entry.id, amount);
    } else {
      await addictions.updateEntry(
        widget.entry!.copyWith(
          title: title,
          quitDate: _quitDate,
          color: _selectedColor,
          icon: _selectedIcon,
        ),
      );
      await addictions.setWeeklySpend(widget.entry!.id, amount);
    }
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  Future<void> _deleteEntry() async {
    final entry = widget.entry;
    if (entry == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(ctx)!.editEntryDeleteDialogTitle),
        content: Text(AppLocalizations.of(ctx)!.editEntryDeleteDialogMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx)!.cancel),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(AppLocalizations.of(ctx)!.deleteEverythingConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await context.read<AddictionProvider>().deleteEntry(entry.id);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.entry == null
              ? AppLocalizations.of(context)!.editEntryAddTitle
              : AppLocalizations.of(context)!.editEntryEditTitle,
        ),
        actions: [
          if (widget.entry != null)
            IconButton(icon: const Icon(Icons.delete), onPressed: _deleteEntry),
        ],
      ),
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
                SizedBox(height: 8),
                TextFormField(
                  textCapitalization: TextCapitalization.sentences,
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.editEntryTitle,
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppLocalizations.of(context)!.editEntryTitleError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  readOnly: true,
                  controller: _quitDateController,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(
                      context,
                    )!.quitMilestonesQuitDate,
                    border: const OutlineInputBorder(),
                    suffixIcon: const Icon(Icons.calendar_today),
                  ),
                  onTap: _presentDatePicker,
                ),
                const SizedBox(height: 20),
                WeeklySpendField(controller: _weeklySpendController),
                const SizedBox(height: 20),
                FocusableActionDetector(
                  onFocusChange: (hasFocus) {
                    setState(() {});
                  },
                  child: Builder(
                    builder: (context) {
                      final bool hasFocus = Focus.of(context).hasFocus;
                      return InputDecorator(
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(
                            context,
                          )!.editEntryColor,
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
                      _selectedColor = Colors.blue;
                    }),
                    icon: const Icon(Icons.restore),
                    label: Text(AppLocalizations.of(context)!.quitResetButton),
                  ),
                ),
                const SizedBox(height: 20),
                FocusableActionDetector(
                  onFocusChange: (hasFocus) {
                    setState(() {});
                  },
                  child: Builder(
                    builder: (context) {
                      final bool hasFocus = Focus.of(context).hasFocus;
                      return InputDecorator(
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(
                            context,
                          )!.editEntryIcon,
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
                      _selectedIcon = Icons.star;
                    }),
                    icon: const Icon(Icons.restore),
                    label: Text(AppLocalizations.of(context)!.quitResetButton),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _saveEntry,
        label: Text(AppLocalizations.of(context)!.editEntrySave),
        icon: const Icon(Icons.save),
      ),
    );
  }
}
