import 'package:shared_preferences/shared_preferences.dart';

/// Keeps every signed-in person's on-device data (accounts, transactions, categories, currencies,
/// reminders, settings, drafts …) strictly separate.
///
/// WHY THIS EXISTS: all of that data used to live in plain SharedPreferences keys shared by every
/// sign-in on the device. After signing out and signing in with a DIFFERENT Google account, the
/// new account therefore opened with the previous account's data and settings — and the
/// repositories even uploaded that leftover data into the new account's cloud space. (This was
/// never a Firestore-rules problem: the rules correctly isolate each uid in the cloud. The leak
/// was the local copy.)
///
/// HOW: the plain keys always hold the data of the CURRENT owner only. When the signed-in person
/// changes, the previous owner's keys are moved to a private stash (`u_<uid>__<key>`) and the new
/// person's stash — if they have used this device before — is moved back. A brand-new account
/// therefore starts completely empty, and returning to an old account gives its data back
/// untouched. Nothing is ever deleted by switching.
///
/// Only DEVICE-level keys (see [_deviceKeys]) are shared by everyone. Any key added in the future
/// is per-person automatically: the safe default for data.
class UserDataScope {
  const UserDataScope._();

  static const _ownerKey = 'data_owner_uid';
  static const _stashPrefix = 'u_';
  static const _stashSeparator = '__';

  /// Never moved: facts about the DEVICE, not about a person.
  static const _deviceKeys = {
    _ownerKey,
    'onboarding_seen',
    'update_last_check_ms',
    'update_dismissed_build',
  };

  static bool _isStashKey(String key) => key.startsWith(_stashPrefix) && key.contains(_stashSeparator);

  static String _stashKey(String uid, String key) => '$_stashPrefix$uid$_stashSeparator$key';

  /// Makes the plain keys hold [uid]'s data (`null` = nobody signed in). Returns `true` when the
  /// visible data changed, i.e. when everything in memory built from the old data must be rebuilt.
  static Future<bool> switchTo(SharedPreferences prefs, String? uid) async {
    final owner = prefs.getString(_ownerKey); // null = data from before this feature existed
    final target = uid ?? '';
    if (owner == target) return false;

    // Data saved before this feature existed has no owner: whoever signs in first on this
    // device inherits it (it is the person who has been using the app). While signed out it is
    // simply left alone.
    if (owner == null) {
      if (uid == null) return false;
      await prefs.setString(_ownerKey, uid);
      return false;
    }

    // 1) Put the previous owner's data away.
    if (owner.isNotEmpty) {
      for (final key in prefs.getKeys().toList()) {
        if (_deviceKeys.contains(key) || _isStashKey(key)) continue;
        final value = prefs.get(key);
        if (value != null) await _write(prefs, _stashKey(owner, key), value);
        await prefs.remove(key);
      }
    }

    // 2) Bring the new owner's data back, if they used this device before.
    if (uid != null) {
      final prefix = _stashKey(uid, '');
      for (final stashed in prefs.getKeys().where((k) => k.startsWith(prefix)).toList()) {
        final value = prefs.get(stashed);
        if (value != null) await _write(prefs, stashed.substring(prefix.length), value);
        await prefs.remove(stashed);
      }
    }

    await prefs.setString(_ownerKey, target);
    return true;
  }

  static Future<void> _write(SharedPreferences prefs, String key, Object value) async {
    if (value is String) {
      await prefs.setString(key, value);
    } else if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else if (value is List) {
      await prefs.setStringList(key, value.cast<String>());
    }
  }
}
