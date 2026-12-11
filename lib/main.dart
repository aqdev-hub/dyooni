import 'dart:async' show StreamSubscription, unawaited;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/l10n/generated/app_localizations.dart';
import 'core/routes/app_router.dart';
import 'core/session/user_data_scope.dart';
import 'core/theme/app_theme.dart';
import 'data/models/general_settings.dart';
import 'firebase_options.dart';
import 'logic/onboarding/onboarding_provider.dart';
import 'logic/reminders/reminders_provider.dart';
import 'logic/settings/general_settings_provider.dart';
import 'logic/settings/locale_provider.dart';
import 'logic/settings/theme_mode_provider.dart';
import 'view/screens/app_lock/app_lock_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // REQUIRED before this compiles: run `flutterfire configure` in the project root to generate
  // `lib/firebase_options.dart` for your Firebase project. See README "خطوات ربط Firebase" —
  // this is step 1, before `flutter pub get`.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseFirestore.instance.settings = const Settings(persistenceEnabled: true);

  final prefs = await SharedPreferences.getInstance();
  // Make the on-device data match whoever is signed in BEFORE anything reads it.
  await UserDataScope.switchTo(prefs, FirebaseAuth.instance.currentUser?.uid);

  runApp(SessionRoot(prefs: prefs));
}

/// Owns the Riverpod scope and RESTARTS it whenever a different person signs in or out, so no
/// in-memory state (accounts, settings, lock state, router …) of the previous person can survive
/// into the next session. Together with [UserDataScope] (the on-device copy) this is what keeps
/// two accounts on the same phone completely separate.
class SessionRoot extends StatefulWidget {
  const SessionRoot({required this.prefs, super.key});
  final SharedPreferences prefs;

  @override
  State<SessionRoot> createState() => _SessionRootState();
}

class _SessionRootState extends State<SessionRoot> {
  StreamSubscription<User?>? _subscription;
  String? _uid = FirebaseAuth.instance.currentUser?.uid;
  int _session = 0;
  Future<void> _queue = Future.value();

  @override
  void initState() {
    super.initState();
    _subscription = FirebaseAuth.instance.authStateChanges().listen((user) {
      // Chained so two quick changes can never interleave their data moves.
      _queue = _queue.then((_) => _onUser(user?.uid));
    });
  }

  Future<void> _onUser(String? uid) async {
    if (uid == _uid) return;
    _uid = uid;
    try {
      // The previous person's payment reminders must stop firing on this phone; the next
      // person's are scheduled again when their Home screen loads (RemindersController.syncAll).
      await FlutterLocalNotificationsPlugin().cancelAll();
    } catch (_) {}
    await UserDataScope.switchTo(widget.prefs, uid);
    if (mounted) setState(() => _session++);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      key: ValueKey(_session),
      overrides: [sharedPreferencesProvider.overrideWithValue(widget.prefs)],
      child: const App(),
    );
  }
}

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> with WidgetsBindingObserver {
  /// `false` = مقفل، `true` = فُتح بنجاح خلال هذه الجلسة. تبدأ `false` عمدًا، وهذا وحده ما يجعل
  /// القفل يظهر عند بدء تشغيل التطبيق (Cold start) دون أي منطق تنقّل إضافي — انظر [_isLocked].
  bool _unlockedThisSession = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_initReminders());
  }

  Future<void> _initReminders() async {
    try {
      await ref.read(reminderNotificationServiceProvider).initialize(
            onTap: (id) => ref.read(pendingNotificationAccountProvider.notifier).state = id,
          );
    } catch (_) {
      // Notifications are an enhancement; a failure here must never block app start.
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // إعادة القفل عند تصغير التطبيق (paused) إن كانت أي حماية مفعّلة — الخروج من التطبيق أو
    // تصغيره ثم العودة إليه يجب أن يعيد طلب المصادقة، لا مرة واحدة فقط عند أول تشغيل.
    if (state == AppLifecycleState.paused) {
      final settings = ref.read(generalSettingsProvider).value;
      if (settings != null && (settings.passwordEnabled || settings.biometricEnabled)) {
        setState(() => _unlockedThisSession = false);
      }
    }
  }

  bool _isLocked(AsyncValue<GeneralSettings> settingsAsync) {
    final settings = settingsAsync.value;
    if (settings == null) return false; // لم تُحمَّل الإعدادات بعد — لا تحجب المستخدم بشاشة قفل
    final lockEnabled = settings.passwordEnabled || settings.biometricEnabled;
    return lockEnabled && !_unlockedThisSession;
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);
    final settingsAsync = ref.watch(generalSettingsProvider);

    return MaterialApp.router(
      title: 'ديوني',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();
        if (_isLocked(settingsAsync)) {
          return AppLockScreen(onUnlocked: () => setState(() => _unlockedThisSession = true));
        }
        return child;
      },
    );
  }
}
