import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shell_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../shared/app_popup.dart';

/// The popup that explains why an account is worth having (backup, cloud storage, restoring data
/// on a new phone) and offers to sign in. Used in two places:
///  * Home shows it on every launch while nobody is signed in (see HomeScreen);
///  * a feature that truly needs an account (profile, Drive backup) shows it with [body] set to
///    "this feature needs an account" instead of tapping into an empty screen.
///
/// Signing in opens the login screen ON TOP of the app (push), so "back" returns to the app and
/// the person can keep using it without an account.
Future<void> showGuestSignInPrompt(BuildContext context, {String? body}) {
  final l10n = AppLocalizations.of(context)!;
  return showAppPopup<void>(
    context: context,
    builder: (dialogContext) {
      final shell = dialogContext.shellColors;
      return AppPopup(
        title: l10n.guestReminderTitle,
        icon: Icons.cloud_upload_outlined,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.guestReminderLater, style: TextStyle(color: shell.textSecondary)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.push('/login');
            },
            child: Text(l10n.guestReminderSignIn, style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700)),
          ),
        ],
        child: Text(
          body ?? l10n.guestReminderBody,
          style: AppTextStyles.body(dialogContext).copyWith(color: shell.textSecondary),
        ),
      );
    },
  );
}
