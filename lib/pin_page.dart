import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:quitter/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:quitter/settings_provider.dart';

class PinPage extends StatefulWidget {
  const PinPage({super.key});

  @override
  State<PinPage> createState() => _PinPageState();
}

class _PinPageState extends State<PinPage> {
  String _pin = '';
  bool _isError = false;
  bool _isVerifying = false;
  Timer? _countdownTimer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final settings = context.read<SettingsProvider>();
    if (settings.isPinLockoutActive && _countdownTimer == null) {
      _startCountdownTimer(settings);
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startCountdownTimer(SettingsProvider settings) {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) async {
      if (!settings.isPinLockoutActive) {
        await settings.clearExpiredPinLockout();
        _countdownTimer?.cancel();
        _countdownTimer = null;
        if (mounted) setState(() => _isError = false);
      } else if (mounted) {
        setState(() {});
      }
    });
  }

  void _onNumberTap(String number) {
    if (_pin.length >= 6) return;
    setState(() {
      _pin += number;
      _isError = false;
    });
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;

    setState(() {
      _pin = _pin.substring(0, _pin.length - 1);
      _isError = false;
    });
  }

  Future<void> _onSubmit() async {
    if (_pin.isEmpty) return;

    setState(() {
      _isVerifying = true;
    });

    final settings = context.read<SettingsProvider>();
    final isValid = await settings.unlock(_pin);

    if (!mounted) return;

    if (isValid) {
      setState(() => _isVerifying = false);
      return;
    }

    setState(() {
      _isError = true;
      _pin = '';
      _isVerifying = false;
    });

    if (settings.isPinLockoutActive) {
      _startCountdownTimer(settings);
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final isLockedOut = settings.isPinLockoutActive;
    final secondsRemaining = settings.pinLockoutSecondsRemaining;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ((MediaQuery.sizeOf(context).width - 400) / 2).clamp(
              24.0,
              double.infinity,
            ),
            vertical: 16,
          ),
          child: Center(
            child: ListView(
              shrinkWrap: true,
              children: [
                Icon(
                  Icons.lock_outline,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 32),
                Center(
                  child: Text(
                    AppLocalizations.of(context)!.pinPageEnterPIN,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: (_isError || isLockedOut)
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.primary,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _pin.isEmpty ? ' ' : '•' * _pin.length,
                      style: TextStyle(
                        fontSize: 32,
                        letterSpacing: 8,
                        color: (_isError || isLockedOut)
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: switch ((_isError || isLockedOut)) {
                    true => Center(
                      child: Text(
                        isLockedOut
                            ? AppLocalizations.of(
                                context,
                              )!.pinPageTooManyAttempts(secondsRemaining)
                            : AppLocalizations.of(context)!.pinPageIncorrectPIN,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    false => null,
                  },
                ),
                const SizedBox(height: 16),
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  mainAxisExtent: 56,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    ...[1, 2, 3, 4, 5, 6, 7, 8, 9].map(
                      (number) => _NumberButton(
                        number: number.toString(),
                        onTap: !isLockedOut && !_isVerifying
                            ? () => _onNumberTap(number.toString())
                            : null,
                      ),
                    ),
                    _IconButton(
                      icon: Icons.backspace_outlined,
                      onTap: !isLockedOut && !_isVerifying
                          ? _onBackspace
                          : null,
                    ),
                    _NumberButton(
                      number: '0',
                      onTap: !isLockedOut && !_isVerifying
                          ? () => _onNumberTap('0')
                          : null,
                    ),
                    _IconButton(
                      icon: _isVerifying ? Icons.hourglass_empty : Icons.check,
                      tooltip: MaterialLocalizations.of(context).okButtonLabel,
                      onTap: !isLockedOut && !_isVerifying && _pin.isNotEmpty
                          ? _onSubmit
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NumberButton extends StatelessWidget {
  final String number;
  final VoidCallback? onTap;

  const _NumberButton({required this.number, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.secondary,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Text(
            number,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final String? tooltip;
  final VoidCallback? onTap;

  const _IconButton({required this.icon, this.tooltip, this.onTap});

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: Theme.of(context).colorScheme.secondary,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Icon(
            icon,
            size: 28,
            color: Theme.of(context).colorScheme.onSecondary,
          ),
        ),
      ),
    );

    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}
