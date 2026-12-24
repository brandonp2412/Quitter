import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:quitter/addiction_provider.dart';
import 'package:quitter/confetti_widget.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:quitter/milestone_reference_page.dart';
import 'package:quitter/quit_milestone.dart';
import 'package:quitter/settings_provider.dart';
import 'package:quitter/timeline_tile.dart';
import 'package:quitter/utils.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class QuitMilestonesPage extends StatefulWidget {
  final String title;
  final String storageKey;
  final List<QuitMilestone> milestones;
  final String headerStarted;
  final String headerNotStarted;
  final String subtitleStarted;
  final String subtitleNotStarted;
  final String? infoBoxMessage;
  final String? shareTitle;
  final bool initialStarted;
  final List<int> customDaysAchieved;
  final String? quitDateOverride;
  final Function(DateTime)? onQuitDateChanged;
  final Function(int days)? onResetPressed;

  const QuitMilestonesPage({
    super.key,
    required this.title,
    required this.storageKey,
    required this.milestones,
    required this.headerStarted,
    required this.headerNotStarted,
    required this.subtitleStarted,
    required this.subtitleNotStarted,
    this.infoBoxMessage,
    this.shareTitle,
    required this.initialStarted,
    this.customDaysAchieved = const [],
    this.quitDateOverride,
    this.onQuitDateChanged,
    this.onResetPressed,
  });

  @override
  State<QuitMilestonesPage> createState() => _QuitMilestonesPageState();
}

class _QuitMilestonesPageState extends State<QuitMilestonesPage> {
  bool showConfetti = false;
  bool started = false;
  final ScrollController _scroll = ScrollController();
  final controller = TextEditingController();
  DateTime quitDate = DateTime.now();
  int? _targetIndex;
  final _targetTileKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    final addictions = context.read<AddictionProvider>();
    var quitOn =
        widget.quitDateOverride ?? addictions.getAddiction(widget.storageKey);

    final parsedQuitDate = quitOn == null ? null : DateTime.tryParse(quitOn);
    if (parsedQuitDate != null) quitDate = parsedQuitDate;
    started = widget.initialStarted;

    if (started) {
      final currentDayFromQuitOn = daysCeil(quitDate.toIso8601String());
      final nextIndex = widget.milestones.indexWhere(
        (m) => currentDayFromQuitOn < m.day,
      );
      _targetIndex = switch (nextIndex <= 0) {
        true => (nextIndex == -1 ? widget.milestones.length - 1 : 0),
        false => nextIndex - 1,
      };
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final target = _targetTileKey.currentContext?.findRenderObject();
        if (!mounted || target == null || !_scroll.hasClients) return;

        final desktop = MediaQuery.sizeOf(context).width >= 1000;
        if (!desktop) {
          Scrollable.ensureVisible(
            _targetTileKey.currentContext!,
            alignment: 0.1,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
          );
          return;
        }

        final position = _scroll.position;
        final destination = RenderAbstractViewport.of(target)
            .getOffsetToReveal(target, 0.1)
            .offset
            .clamp(position.minScrollExtent, position.maxScrollExtent);
        final distance = (destination - position.pixels).abs();
        if (distance < 1) return;

        final durationMs = (600 + distance / position.viewportDimension * 180)
            .round()
            .clamp(650, 1400);
        _scroll.animateTo(
          destination,
          duration: Duration(milliseconds: durationMs),
          curve: Curves.easeInOutSine,
        );
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateQuitDate(quitDate);
  }

  @override
  void didUpdateWidget(covariant QuitMilestonesPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.quitDateOverride == oldWidget.quitDateOverride) return;

    final updatedDate = DateTime.tryParse(widget.quitDateOverride ?? '');
    if (updatedDate == null || updatedDate == quitDate) return;

    quitDate = updatedDate;
    started = widget.initialStarted;
    _updateQuitDate(quitDate);
  }

  @override
  void dispose() {
    controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _updateQuitDate(DateTime quitDate) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final days = daysCeil(quitDate.toIso8601String());
    controller.text = l10n.alcoholPageQuitDateDisplay(quitDate, days);
  }

  void _handleStartPressed() async {
    final addictions = context.read<AddictionProvider>();
    if (!context.mounted) return;
    final settingsProvider = context.read<SettingsProvider>();
    if (settingsProvider.remindersEnabled &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS)) {
      final permission = await Permission.notification.request();
      if (permission.isDenied && context.mounted) {
        await settingsProvider.setNotificationSchedule(
          days: 0,
          at: settingsProvider.notifyAt,
        );
      }
    }

    if (!mounted) return;
    setState(() {
      showConfetti = true;
      started = true;
    });

    if (widget.onQuitDateChanged != null) {
      await widget.onQuitDateChanged!(quitDate);
    } else {
      await addictions.setAddiction(
        widget.storageKey,
        quitDate.toIso8601String(),
      );
    }

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        setState(() {
          showConfetti = false;
        });
      }
    });
  }

  void onShare(int day) {
    final l10n = AppLocalizations.of(context)!;
    final shareTitle = widget.shareTitle?.trim();
    final title = shareTitle == null || shareTitle.isEmpty
        ? widget.title
        : shareTitle;

    SharePlus.instance.share(
      ShareParams(text: l10n.quitMilestonesShareMessage(day, title)),
    );
  }

  void pickDate() async {
    final now = DateTime.now();
    final initialDate = quitDate.isAfter(now) ? now : quitDate;
    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(0),
      lastDate: now,
    );
    if (!mounted || date == null) return;

    if (widget.onQuitDateChanged != null) {
      await widget.onQuitDateChanged!(date);
    } else {
      final addictions = context.read<AddictionProvider>();
      await addictions.setAddiction(widget.storageKey, date.toIso8601String());
    }

    if (!mounted) return;
    setState(() {
      quitDate = date;
      started = true;
    });
    _updateQuitDate(quitDate);
  }

  void _openMilestoneBenefits(QuitMilestone milestone) {
    if (milestone.referenceContent != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MilestoneReferencePage(milestone: milestone),
        ),
      );
    } else {
      launchUrl(Uri.parse(milestone.link));
    }
  }

  void _showClearMilestoneBottomSheet(QuitMilestone milestone) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        final l10n = AppLocalizations.of(context)!;
        return SafeArea(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withAlpha((255 * 0.1).round()),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.clear_all,
                    size: 32,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.quitMilestonesClearTitle(milestone.day),
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.quitMilestonesClearMessage(milestone.day),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withAlpha((255 * 0.7).round()),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(l10n.cancel),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          Navigator.pop(context);
                          final allDaysAchieved =
                              widget.customDaysAchieved.isNotEmpty
                              ? widget.customDaysAchieved
                              : context.read<AddictionProvider>().getDays(
                                  widget.storageKey,
                                );

                          final List<int> daysToClear = [];
                          for (int achievedDay in allDaysAchieved) {
                            int closestMilestoneDay = 0;
                            for (QuitMilestone m in widget.milestones) {
                              if (m.day <= achievedDay) {
                                closestMilestoneDay = m.day;
                              } else {
                                break;
                              }
                            }
                            if (closestMilestoneDay == milestone.day) {
                              daysToClear.add(achievedDay);
                            }
                          }

                          context.read<AddictionProvider>().clearMilestoneDays(
                            widget.storageKey,
                            daysToClear,
                          );
                        },
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(l10n.quitMilestonesClear),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final settings = context.watch<SettingsProvider>();
    final addictions = context.watch<AddictionProvider>();
    final days = daysCeil(quitDate.toIso8601String());
    final l10n = AppLocalizations.of(context)!;

    Widget? fab;
    if (started == false) {
      fab = FloatingActionButton.extended(
        key: const ValueKey('start_fab'),
        onPressed: _handleStartPressed,
        label: Text(l10n.quitStartButton),
        icon: const Icon(Icons.rocket_launch),
      );
    } else {
      fab = FloatingActionButton.extended(
        onPressed: () async {
          if (widget.onResetPressed != null) {
            await widget.onResetPressed!(days);
          } else {
            await addictions.resetAddiction(widget.storageKey, days);
          }

          if (!context.mounted) return;
          final quit = quitDate;
          setState(() {
            quitDate = DateTime.now();
          });

          _updateQuitDate(quitDate);

          final settings = context.read<SettingsProvider>();
          if (settings.notifyRelapse == false) return;

          final message = getRelapseEncouragementMessage(context);
          toast(
            message,
            action: SnackBarAction(
              label: l10n.undo,
              onPressed: () async {
                await addictions.setAddiction(
                  widget.storageKey,
                  quit.toIso8601String(),
                );
                await addictions.popDays(widget.storageKey);

                if (!mounted) return;
                setState(() {
                  quitDate = quit;
                });
                _updateQuitDate(quitDate);
              },
            ),
          );
        },
        label: Text(l10n.quitResetButton),
        icon: const Icon(Icons.restart_alt),
      );
    }

    if (settings.showReset == false) fab = null;

    final listBottomPadding = fab != null ? 72.0 : 16.0;

    final desktop = MediaQuery.sizeOf(context).width >= 1000;
    final header = Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 8),
          Text(
            started ? widget.headerStarted : widget.headerNotStarted,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            started ? widget.subtitleStarted : widget.subtitleNotStarted,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          TextFormField(
            readOnly: true,
            controller: controller,
            decoration: InputDecoration(
              labelText: l10n.quitMilestonesQuitDate,
              border: const OutlineInputBorder(),
              suffixIcon: Icon(
                days > 7 ? Icons.calendar_month : Icons.calendar_today,
              ),
            ),
            onTap: pickDate,
          ),
          if (widget.infoBoxMessage != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.appBarTheme.titleTextStyle?.color?.withAlpha(
                  (255 * 0.1).round(),
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.health_and_safety,
                    size: 16,
                    color: theme.appBarTheme.titleTextStyle?.color,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.infoBoxMessage!,
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.appBarTheme.titleTextStyle?.color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
    final timeline = SingleChildScrollView(
      controller: _scroll,
      padding: EdgeInsets.only(
        left: 16.0,
        right: 16.0,
        top: 16.0,
        bottom: desktop ? 16 : listBottomPadding,
      ),
      child: Column(
        children: widget.milestones.asMap().entries.map((entry) {
          final index = entry.key;
          final milestone = entry.value;
          final isCompleted = days >= milestone.day;
          final isNext =
              !isCompleted &&
              (index == 0 || days >= widget.milestones[index - 1].day);

          final allDaysAchieved = widget.customDaysAchieved.isNotEmpty
              ? widget.customDaysAchieved
              : addictions.getDays(widget.storageKey);

          final List<int> milestoneDaysToMark = [];
          for (int achievedDay in allDaysAchieved) {
            int closestMilestoneDay = 0;
            for (QuitMilestone m in widget.milestones) {
              if (m.day <= achievedDay) {
                closestMilestoneDay = m.day;
              } else {
                break;
              }
            }
            if (closestMilestoneDay > 0) {
              milestoneDaysToMark.add(closestMilestoneDay);
            }
          }

          return InkWell(
            borderRadius: BorderRadius.circular(12),
            key: index == _targetIndex ? _targetTileKey : null,
            onTap: () => _openMilestoneBenefits(milestone),
            onLongPress: () => _showClearMilestoneBottomSheet(milestone),
            child: TimelineTile(
              milestone: milestone,
              isCompleted: isCompleted,
              isNext: isNext,
              isLast: index == widget.milestones.length - 1,
              daysAchieved: milestoneDaysToMark,
            ),
          );
        }).toList(),
      ),
    );

    return ConfettiWidget(
      active: showConfetti,
      child: Scaffold(
        backgroundColor: desktop
            ? colorScheme.surfaceContainerLowest
            : colorScheme.surface,
        appBar: AppBar(
          title: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(widget.title, maxLines: 1),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () => onShare(days),
            ),
          ],
        ),
        body: SafeArea(
          child: desktop
              ? Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1280),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 340,
                            child: SingleChildScrollView(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 24,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.surfaceContainerLow,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Column(
                                  children: [
                                    if (started) ...[
                                      Icon(
                                        Icons.track_changes,
                                        size: 40,
                                        color: colorScheme.primary,
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        '$days',
                                        style: theme.textTheme.displayMedium
                                            ?.copyWith(
                                              color: colorScheme.primary,
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                      Text(
                                        l10n.statsDayUnit(days),
                                        style: theme.textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 24),
                                    ],
                                    header,
                                    if (fab != null)
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                          24,
                                          24,
                                          24,
                                          0,
                                        ),
                                        child: SizedBox(
                                          width: double.infinity,
                                          child: fab,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: Material(
                              color: colorScheme.surface,
                              borderRadius: BorderRadius.circular(24),
                              clipBehavior: Clip.antiAlias,
                              child: Scrollbar(
                                controller: _scroll,
                                child: timeline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : Column(
                  children: [
                    header,
                    Expanded(child: timeline),
                  ],
                ),
        ),
        floatingActionButton: desktop
            ? null
            : AnimatedSwitcher(
                duration: const Duration(milliseconds: 150),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: fab,
              ),
      ),
    );
  }
}
