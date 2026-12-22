import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dyooni/core/session/user_data_scope.dart';

void main() {
  Future<SharedPreferences> prefsWith(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    return SharedPreferences.getInstance();
  }

  test('data from before the feature is inherited by the first person who signs in', () async {
    final prefs = await prefsWith({'accounts': ['a'], 'general_settings': 'x'});
    expect(await UserDataScope.switchTo(prefs, 'A'), isFalse);
    expect(prefs.getStringList('accounts'), ['a']);
    expect(prefs.getString('data_owner_uid'), 'A');
  });

  test('guest data (no account yet) becomes the data of the first account that signs in', () async {
    final prefs = await prefsWith({'onboarding_seen': true});
    expect(await UserDataScope.switchTo(prefs, null), isFalse); // guest start: nothing moves
    await prefs.setStringList('accounts', ['guest']); // the guest adds data
    await UserDataScope.switchTo(prefs, 'A'); // signs up
    expect(prefs.getStringList('accounts'), ['guest']);

    await UserDataScope.switchTo(prefs, null); // signs out: the phone shows an empty guest space
    expect(prefs.getStringList('accounts'), isNull);
  });

  test('a different account starts empty and the first account gets everything back', () async {
    final prefs = await prefsWith({'accounts': ['a'], 'general_settings': 'x', 'draft_add_account': 'd', 'onboarding_seen': true});
    await UserDataScope.switchTo(prefs, 'A');

    expect(await UserDataScope.switchTo(prefs, null), isTrue); // sign out
    expect(prefs.getStringList('accounts'), isNull);
    expect(prefs.getString('general_settings'), isNull);

    expect(await UserDataScope.switchTo(prefs, 'B'), isTrue); // owner '' -> B, nothing to restore
    expect(prefs.getStringList('accounts'), isNull);
    expect(prefs.getString('general_settings'), isNull);
    await prefs.setStringList('accounts', ['b']);

    expect(await UserDataScope.switchTo(prefs, 'A'), isTrue); // B -> A directly
    expect(prefs.getStringList('accounts'), ['a']);
    expect(prefs.getString('general_settings'), 'x');
    expect(prefs.getString('draft_add_account'), 'd');

    await UserDataScope.switchTo(prefs, 'B');
    expect(prefs.getStringList('accounts'), ['b']);
  });

  test('device-level keys are shared by everyone', () async {
    final prefs = await prefsWith({'onboarding_seen': true, 'accounts': ['a']});
    await UserDataScope.switchTo(prefs, 'A');
    await UserDataScope.switchTo(prefs, 'B');
    expect(prefs.getBool('onboarding_seen'), isTrue);
  });

  test('same person again changes nothing', () async {
    final prefs = await prefsWith({'accounts': ['a']});
    await UserDataScope.switchTo(prefs, 'A');
    expect(await UserDataScope.switchTo(prefs, 'A'), isFalse);
    expect(prefs.getStringList('accounts'), ['a']);
  });

  test('all value types survive a round trip', () async {
    final prefs = await prefsWith({'s': 'str', 'b': true, 'i': 3, 'd': 1.5, 'l': ['x', 'y']});
    await UserDataScope.switchTo(prefs, 'A');
    await UserDataScope.switchTo(prefs, 'B');
    expect(prefs.getKeys().where((k) => !k.startsWith('u_') && k != 'data_owner_uid'), isEmpty);
    await UserDataScope.switchTo(prefs, 'A');
    expect(prefs.getString('s'), 'str');
    expect(prefs.getBool('b'), isTrue);
    expect(prefs.getInt('i'), 3);
    expect(prefs.getDouble('d'), 1.5);
    expect(prefs.getStringList('l'), ['x', 'y']);
  });
}
