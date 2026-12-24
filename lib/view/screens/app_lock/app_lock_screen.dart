import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shell_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../logic/auth/auth_provider.dart';
import '../../../logic/settings/general_settings_provider.dart';
import '../../widgets/shared/app_logo.dart';
import '../../widgets/shared/app_snackbar.dart';

/// شاشة قفل حقيقية — تُعرض فوق كل شيء عبر `MaterialApp.router`'s `builder:` (انظر main.dart)
/// كلما كانت الحماية بكلمة مرور و/أو بالبصمة مفعّلة ولم يفتح المستخدم التطبيق بعد لهذه الجلسة.
///
/// الفتح بكلمة المرور فوري بمجرد تطابقها (بلا زر تأكيد)، والفتح بالبصمة يُحاوَل تلقائيًا عند
/// ظهور الشاشة إن كانت مفعّلة. كل نص هنا يمر عبر core/l10n، وكل لون يأتي من AppShellColors/
/// AppColors الموجودين أصلًا في المشروع — لا نصوص ولا ألوان مكتوبة مباشرة.
class AppLockScreen extends ConsumerStatefulWidget {
  const AppLockScreen({required this.onUnlocked, super.key});
  final VoidCallback onUnlocked;

  @override
  ConsumerState<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends ConsumerState<AppLockScreen> with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  bool _biometricTried = false;
  bool _biometricFailed = false;

  // A wrong try is only ever counted when the person presses the button / keyboard "done" —
  // typing never counts as a miss (a CORRECT entry unlocks at once, a wrong one just waits).
  // Five misses pause entry for 30 s.
  int _failedAttempts = 0;
  DateTime? _blockedUntil;

  // «نسيت كلمة المرور؟» is an inline panel, not a dialog: this screen is built ABOVE the app's
  // Navigator (MaterialApp.router builder), where showDialog has no Navigator to use.
  bool _resetting = false;
  bool _resetBusy = false;
  final _accountPasswordController = TextEditingController();

  // A short horizontal shake + a red line tell the person a full-length entry was wrong.
  late final AnimationController _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
  bool _showWrong = false;

  // Bumped after every miss so the text field is rebuilt with a brand-new keyboard connection.
  // Clearing only the controller left some keyboards holding the old wrong entry in their own
  // buffer, which they re-sent on the next key — the "stuck on the failed password" bug.
  int _fieldGeneration = 0;

  bool get _isBlocked {
    final b = _blockedUntil;
    return b != null && DateTime.now().isBefore(b);
  }

  // The text last examined, so one entry is never checked twice (the listener also fires for
  // cursor moves). Reset whenever the field is emptied.
  String _lastChecked = '';
  Timer? _poll;

  /// Listening to the controller (not only `onChanged`) means EVERY change of the typed text —
  /// however the keyboard delivers it — reaches the check. The check itself runs after the
  /// current input event finishes, so unlocking never happens in the middle of the keyboard's
  /// own callback.
  void _onControllerChanged() {
    final value = _controller.text;
    if (value.isEmpty) {
      _lastChecked = '';
      return;
    }
    if (value == _lastChecked) return;
    _lastChecked = value;
    scheduleMicrotask(() {
      if (mounted && _controller.text == value) _onPasswordChanged(value);
    });
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onControllerChanged);
    // Safety net: if a keyboard ever changes the text without notifying (seen on some devices),
    // this 150 ms check still catches it. It only compares two short strings.
    _poll = Timer.periodic(const Duration(milliseconds: 150), (_) => _onControllerChanged());
    WidgetsBinding.instance.addPostFrameCallback((_) => _tryBiometric());
  }

  Future<void> _tryBiometric() async {
    if (_biometricTried) return;
    final settings = ref.read(generalSettingsProvider).value;
    if (settings == null || !settings.biometricEnabled) return;
    _biometricTried = true;
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref.read(biometricAuthServiceProvider).authenticate(reason: l10n.appLockBiometricReason);
    if (ok) {
      widget.onUnlocked();
    } else if (mounted) {
      setState(() => _biometricFailed = true);
    }
  }

  void _clearField() {
    _lastChecked = '';
    _controller.value = const TextEditingValue(text: '', selection: TextSelection.collapsed(offset: 0));
    _fieldGeneration++;
  }

  /// Counts a miss; five misses pause entry for 30 s. Shared by typing and the button so neither
  /// path can be used to guess without limit.
  void _registerMiss(AppLocalizations l10n) {
    HapticFeedback.heavyImpact();
    _failedAttempts++;
    if (_failedAttempts >= 5) {
      _failedAttempts = 0;
      _blockedUntil = DateTime.now().add(const Duration(seconds: 30));
      AppSnackBar.showError(context, l10n.appLockTooManyAttempts);
    }
    _clearField();
    unawaited(_shake.forward(from: 0));
    setState(() => _showWrong = true);
  }

  /// Runs for every change of the typed text, but ONLY to recognise the correct password:
  ///  * the typed text equals the password → unlocked at once, no button;
  ///  * anything else → nothing happens (no check, no limit on length): a wrong entry is judged
  ///    only when the person presses the button / "done", see [_attemptLogin].
  void _onPasswordChanged(String value) {
    if (_showWrong && value.isNotEmpty) setState(() => _showWrong = false);
    if (value.isEmpty || _isBlocked) return;
    if (ref.read(generalSettingsProvider.notifier).verifyPassword(value)) widget.onUnlocked();
  }

  void _attemptLogin() {
    final l10n = AppLocalizations.of(context)!;
    if (_isBlocked) {
      AppSnackBar.showError(context, l10n.appLockTooManyAttempts);
      return;
    }
    final text = _controller.text;
    if (text.isEmpty) return;
    if (ref.read(generalSettingsProvider.notifier).verifyPassword(text)) {
      widget.onUnlocked();
      return;
    }
    _registerMiss(l10n);
  }

  /// Proves the person owns the signed-in Dyooni account (see AuthRepository.reauthenticate) and
  /// only then removes the local lock password. The lock is a local convenience lock, so the
  /// account is the right proof of ownership — never a bypass without one.
  Future<void> _resetLock() async {
    final l10n = AppLocalizations.of(context)!;
    final profile = ref.read(authProfileProvider);
    if (profile == null) {
      AppSnackBar.showError(context, l10n.appLockResetFailed);
      return;
    }
    setState(() => _resetBusy = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .reauthenticate(password: profile.usesPassword ? _accountPasswordController.text : null);
      await ref.read(generalSettingsProvider.notifier).disablePassword();
      if (!mounted) return;
      AppSnackBar.showSuccess(context, l10n.appLockResetDone);
      widget.onUnlocked();
    } catch (e) {
      if (!mounted) return;
      // ignore: avoid_dynamic_calls
      final code = (e as dynamic).code as String?;
      if (code != 'cancelled') AppSnackBar.showError(context, l10n.appLockResetFailed);
    } finally {
      if (mounted) setState(() => _resetBusy = false);
    }
  }

  Widget _resetPanel(AppLocalizations l10n, AppShellColors shell) {
    final usesPassword = ref.watch(authProfileProvider)?.usesPassword ?? true;
    return SizedBox(
      width: 280,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.appLockResetTitle,
            style: AppTextStyles.title(context).copyWith(color: shell.textPrimary, fontSize: 16),
          ),
          const SizedBox(height: 10),
          Text(
            usesPassword ? l10n.appLockResetBodyPassword : l10n.appLockResetBodySocial,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySecondary(context).copyWith(color: shell.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 14),
          if (usesPassword)
            TextField(
              controller: _accountPasswordController,
              obscureText: true,
              autofocus: true,
              textAlign: TextAlign.center,
              style: TextStyle(color: shell.textPrimary),
              decoration: InputDecoration(
                hintText: l10n.appLockResetPasswordHint,
                hintStyle: TextStyle(color: shell.textSecondary),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: shell.accent)),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: shell.accent, width: 2)),
              ),
              onSubmitted: (_) {
                if (!_resetBusy) unawaited(_resetLock());
              },
            ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _resetBusy ? null : () => unawaited(_resetLock()),
            style: ElevatedButton.styleFrom(
              backgroundColor: shell.accent,
              foregroundColor: shell.headerBottom,
              minimumSize: const Size.fromHeight(46),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: _resetBusy
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l10n.appLockResetConfirm, style: AppTextStyles.button(context).copyWith(color: shell.headerBottom, fontWeight: FontWeight.w700)),
          ),
          TextButton(
            onPressed: _resetBusy ? null : () => setState(() => _resetting = false),
            child: Text(l10n.cancel, style: TextStyle(color: shell.textSecondary)),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _poll?.cancel();
    _controller.dispose();
    _shake.dispose();
    _accountPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final shell = context.shellColors;
    final settings = ref.watch(generalSettingsProvider).value;
    final passwordEnabled = settings?.passwordEnabled ?? false;
    final biometricEnabled = settings?.biometricEnabled ?? false;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.backgroundTop,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 380),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularAppLogo(size: 150),
                      const SizedBox(height: 22),
                      Text(
                        l10n.appName,
                        style: AppTextStyles.headline(context).copyWith(color: AppColors.gold, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.lock_rounded, color: AppColors.textPrimary, size: 18),
                          const SizedBox(width: 6),
                          Text(
                            l10n.appLockTitle,
                            style: AppTextStyles.title(context).copyWith(color: AppColors.textPrimary, fontSize: 16),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),
                      // The form sits on a card so it reads clearly in both light and dark mode.
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(22, 24, 22, 14),
                        decoration: BoxDecoration(
                          color: shell.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: AppColors.gold.withValues(alpha: 0.55), width: 1.2),
                          boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 24, offset: Offset(0, 10))],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                  if (_resetting)
                    _resetPanel(l10n, shell)
                  else if (passwordEnabled) ...[
                    Text(
                      biometricEnabled ? l10n.appLockEnterPasswordOrBiometric : l10n.appLockEnterPasswordOnly,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodySecondary(context).copyWith(color: shell.textSecondary),
                    ),
                    const SizedBox(height: 14),
                    AnimatedBuilder(
                      animation: _shake,
                      builder: (_, child) => Transform.translate(
                        offset: Offset(math.sin(_shake.value * math.pi * 6) * 10 * (1 - _shake.value), 0),
                        child: child,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: TextField(
                          key: ValueKey(_fieldGeneration),
                          controller: _controller,
                          obscureText: true,
                          autofocus: !biometricEnabled || _fieldGeneration > 0,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          textAlign: TextAlign.center,
                          // Never let the keyboard suggest / autofill an earlier (wrong) entry.
                          enableSuggestions: false,
                          autocorrect: false,
                          enableIMEPersonalizedLearning: false,
                          autofillHints: null,
                          // Generous cap only (no relation to the real password length).
                          inputFormatters: [LengthLimitingTextInputFormatter(64)],
                          style: AppTextStyles.title(context).copyWith(color: shell.textPrimary, letterSpacing: 8),
                          decoration: InputDecoration(
                            counterText: '',
                            filled: true,
                            fillColor: shell.background,
                            contentPadding: const EdgeInsets.symmetric(vertical: 14),
                            prefixIcon: Icon(Icons.lock_outline_rounded, color: shell.accent),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(color: _showWrong ? AppColors.error : shell.border)),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(color: _showWrong ? AppColors.error : shell.border)),
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(color: _showWrong ? AppColors.error : shell.accent, width: 2)),
                          ),
                          onChanged: (_) => _onControllerChanged(),
                          onSubmitted: (_) => _attemptLogin(),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 22,
                      child: _showWrong
                          ? Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                l10n.appLockWrongPasswordMessage,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodySecondary(context).copyWith(color: AppColors.error, fontSize: 12),
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _attemptLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: shell.accent,
                          foregroundColor: shell.headerBottom,
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text(
                          l10n.appLockLoginButton,
                          style: AppTextStyles.button(context).copyWith(color: shell.headerBottom, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _resetting = true),
                      child: Text(l10n.appLockForgot, style: TextStyle(color: shell.accent, fontWeight: FontWeight.w600)),
                    ),
                  ],
                  if (biometricEnabled && !_resetting) ...[
                    const SizedBox(height: 24),
                    InkWell(
                      onTap: () {
                        setState(() => _biometricFailed = false);
                        _biometricTried = false;
                        _tryBiometric();
                      },
                      borderRadius: BorderRadius.circular(40),
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: shell.surface,
                          border: Border.all(color: shell.accent, width: 1.4),
                        ),
                        child: Icon(Icons.fingerprint_rounded, color: shell.accent, size: 38),
                      ),
                    ),
                    if (_biometricFailed) ...[
                      const SizedBox(height: 8),
                      Text(
                        l10n.appLockBiometricFailed,
                        style: AppTextStyles.bodySecondary(context).copyWith(color: AppColors.error, fontSize: 12),
                      ),
                    ],
                  ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
