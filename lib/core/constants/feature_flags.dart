/// Switches for features that are finished in the code but must stay hidden until something
/// OUTSIDE the app is ready.
abstract class FeatureFlags {
  /// Sign-in with Facebook. Keep `false` until the app is published ("Live") on Meta for
  /// Developers (needs Meta's business verification): before that Facebook rejects every
  /// person except the app's own developers/testers with «التطبيق غير نشط», and a visible
  /// button that fails is a reason for app stores to reject the app. To enable: set `true`,
  /// rebuild and release — nothing else changes.
  static const facebookLoginEnabled = false;
}
