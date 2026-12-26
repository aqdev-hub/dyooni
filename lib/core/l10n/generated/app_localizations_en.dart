// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Duyoni';

  @override
  String get onboardingWelcomeTitle => 'Welcome to';

  @override
  String get onboardingWelcomeSubtitlePrefix =>
      'A smart app that helps you manage and track your debts easily and securely';

  @override
  String get onboardingTitle2 => 'Record your debts easily';

  @override
  String get onboardingBody2 =>
      'Add your debts and their details in seconds, right from the app';

  @override
  String get onboardingTitle3 => 'A smart assistant that understands you';

  @override
  String get onboardingBody3 =>
      'AI that helps you and double-checks the details before saving';

  @override
  String get onboardingTitle4 => 'Always safe and trusted';

  @override
  String get onboardingBody4 =>
      'Your data is protected and synced automatically across all your devices';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingPrevious => 'Previous';

  @override
  String get onboardingStart => 'Get Started';

  @override
  String get loginWelcomeTitle => '👋 Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue tracking your debts';

  @override
  String get loginIdentifierLabel => 'Email or phone number';

  @override
  String get passwordLabel => 'Password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get guestReminderTitle => 'Protect your data with an account';

  @override
  String get guestReminderBody => 'You are using Dyooni without an account, so your data stays on this device only. Sign in or create an account to get backups, cloud storage and a way to restore your data if you lose or change your phone.';

  @override
  String get guestReminderSignIn => 'Sign in / Create account';

  @override
  String get guestReminderLater => 'Later';

  @override
  String get guestFeatureNeedsAccount => 'This feature needs you to sign in first.';

  @override
  String get loginButton => 'Sign In';

  @override
  String get orLoginWith => 'Or sign in with';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get createAccount => 'Create a new account';

  @override
  String get signupTitle => 'Create your account';

  @override
  String get signupSubtitle =>
      'Start your journey managing debts easily and securely';

  @override
  String get lastNameLabel => 'Last name';

  @override
  String get firstNameLabel => 'First name';

  @override
  String get emailLabel => 'Email';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get agreeToTermsPrefix => 'I agree to the ';

  @override
  String get termsAndConditions => 'Terms & Conditions';

  @override
  String get and => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get signupButton => 'Create Account';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get loginSuccessMessage => 'Signed in successfully';

  @override
  String get signupSuccessMessage => 'Account created successfully';

  @override
  String get forgotPasswordEmailSentMessage =>
      'A reset link has been sent to your email';

  @override
  String get forgotPasswordDialogTitle => 'Reset Password';

  @override
  String get forgotPasswordDialogBody =>
      'Enter your email and we\'ll send you a password reset link';

  @override
  String get sendResetLink => 'Send Link';

  @override
  String get cancel => 'Cancel';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get networkUnreachable =>
      'Couldn\'t connect to the internet, please try again';

  @override
  String get unexpectedError => 'An unexpected error occurred';

  @override
  String get invalidEmail => 'Enter a valid email address';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get passwordsDontMatch => 'Passwords don\'t match';

  @override
  String get mustAcceptTerms => 'You must accept the Terms & Conditions';

  @override
  String get invalidCredentials => 'Incorrect email or password';

  @override
  String get emailAlreadyInUse => 'This email is already in use';

  @override
  String get tooManyRequests => 'Too many attempts, please try again later';

  @override
  String get userDisabled => 'This account has been disabled, contact support';

  @override
  String get userNotFound => 'No account found with this email';

  @override
  String get homeSearchHint => 'Search for an account...';

  @override
  String get homeTabClients => 'Clients';

  @override
  String get homeTabSuppliers => 'Suppliers';

  @override
  String get homeTabGeneral => 'General';

  @override
  String get homeAccountsCount => 'Accounts';

  @override
  String get homeTotalBalance => 'Total balance';

  @override
  String get homeTotalCredit => 'Total credit';

  @override
  String get homeTotalDebit => 'Total debit';

  @override
  String get homeSortNewest => 'Sort: Newest';

  @override
  String get homeAddAccount => 'Add account';

  @override
  String get homeEmptyAccounts =>
      'No accounts yet — tap \"Add account\" to start';

  @override
  String homeTransactionsCount(int count) {
    return '$count entries';
  }

  @override
  String get comingSoonMessage => 'This feature is still under development';

  @override
  String get drawerAdsRemoval => 'Perks & remove ads';

  @override
  String get drawerContactUs => 'Contact us';

  @override
  String get drawerFreePoints => 'Get free points';

  @override
  String get drawerPersonalData => 'Personal data';

  @override
  String get drawerSettings => 'Settings';

  @override
  String get drawerAutoBalanceAlerts => 'Automatic balance alerts';

  @override
  String get drawerCategories => 'Categories';

  @override
  String get categoriesScreenTitle => 'Manage categories';

  @override
  String get categoryAddTitle => 'Add category';

  @override
  String get categoryEditTitle => 'Edit category';

  @override
  String get categoryNameLabel => 'Category name';

  @override
  String get categoryNameRequired => 'Enter a category name';

  @override
  String get categoryNameDuplicate => 'This category already exists';

  @override
  String get categoryDeleteInUse => 'A category that has accounts cannot be deleted';

  @override
  String get categoryDeleteProtected => 'This category is built in and cannot be deleted';

  @override
  String get categoryDeleteLastOne => 'At least one category must remain for accounts';

  @override
  String get categoryDeleteConfirmBody => 'Delete this category?';

  @override
  String get categoryKeepOneVisible => 'At least one tab must stay visible';

  @override
  String get drawerCurrencies => 'Currencies';

  @override
  String get currenciesScreenTitle => 'Manage currencies';

  @override
  String get currencyAddTitle => 'Add currency';

  @override
  String get currencyEditTitle => 'Edit currency';

  @override
  String get currencyNameLabel => 'Currency name';

  @override
  String get currencyNameRequired => 'Enter a currency name';

  @override
  String get currencyNameDuplicate => 'This currency already exists';

  @override
  String get currencyDeleteInUse => 'A currency with recorded transactions cannot be deleted';

  @override
  String get currencyDeleteProtected => 'This is the default currency and cannot be deleted';

  @override
  String get currencyDeleteConfirmBody => 'Delete this currency?';

  @override
  String get currencySwitchTooltip => 'Change currency';

  @override
  String get currencyNoTransactionsHere => 'No transactions in this currency';

  @override
  String get homeEmptyAccountsInCurrency => 'No accounts in this currency';

  @override
  String get drawerLocalBackup => 'Backup & restore from device';

  @override
  String get drawerGoogleBackup => 'Backup/restore from Google';

  @override
  String get drawerGoogleDriveSync => 'Sync data to Google Drive';

  @override
  String get drawerSendDatabase => 'Export all data';

  @override
  String get drawerShareApp => 'Share app';

  @override
  String get drawerRateApp => 'Rate app';

  @override
  String get drawerPrivacyPolicy => 'Privacy policy';

  @override
  String get drawerSupport => 'Support';

  @override
  String get drawerLogout => 'Log out';

  @override
  String get logoutConfirmTitle => 'Confirm log out';

  @override
  String get logoutConfirmBody => 'Are you sure you want to log out?';

  @override
  String get addAccountTitle => 'Add new account';

  @override
  String get accountNameLabel => 'Account name';

  @override
  String get amountLabel => 'Amount';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get dateLabel => 'Date';

  @override
  String get detailsLabel => 'Details';

  @override
  String get directionCredit => 'Credit';

  @override
  String get directionDebit => 'Debit';

  @override
  String get saveButton => 'Save';

  @override
  String get invalidAmount => 'Enter a valid amount greater than zero';

  @override
  String get accountSavedSuccessMessage => 'Account saved successfully';

  @override
  String get currencyLocal => 'Local';

  @override
  String get currencyYER => 'Yemeni Rial';

  @override
  String get currencyUSD => 'US Dollar';

  @override
  String get currencySAR => 'Saudi Riyal';

  @override
  String get currencyAED => 'UAE Dirham';

  @override
  String get currencyEGP => 'Egyptian Pound';

  @override
  String get currencyKWD => 'Kuwaiti Dinar';

  @override
  String get categoryLabel => 'Category';

  @override
  String get categoryClient => 'Client';

  @override
  String get categorySupplier => 'Supplier';

  @override
  String get deleteAccountConfirmTitle => 'Delete account';

  @override
  String get deleteAccountConfirmBody =>
      'Are you sure you want to delete this account? This can\'t be undone';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get accountDeletedSuccessMessage => 'Account deleted successfully';

  @override
  String get addTransactionTitle => 'Add entry';

  @override
  String get transactionSavedSuccessMessage => 'Entry saved successfully';

  @override
  String get noTransactionsYet => 'No entries yet';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsGeneralSummary => 'General summary';

  @override
  String get reportsAccountsBreakdown => 'Accounts breakdown';

  @override
  String get reportsFilterAll => 'All';

  @override
  String get reportsEmpty => 'No data to show in the report';

  @override
  String get reportsOpenTooltip => 'Reports';

  @override
  String get reportBalanceHeader => 'Balance';

  @override
  String get reportEntriesHeader => 'Entries';

  @override
  String get reportStatusHeader => 'Status';

  @override
  String get exportFailedMessage => 'Export failed, please try again';

  @override
  String get switchToLightMode => 'Switch to light mode';

  @override
  String get switchToDarkMode => 'Switch to dark mode';

  @override
  String get saveAndExit => 'Save & exit';

  @override
  String get saveAndAddAnother => 'Save & add another';

  @override
  String get voiceRecordingTitle => 'Recording in progress';

  @override
  String get personalDataLogoLabel => 'Logo';

  @override
  String get personalDataChangeLogo => 'Change logo';

  @override
  String get personalDataDeleteLogo => 'Delete logo';

  @override
  String get nameArLabel => 'Name (Arabic)';

  @override
  String get nameEnLabel => 'Name (English)';

  @override
  String get addressArLabel => 'Address (Arabic)';

  @override
  String get addressEnLabel => 'Address (English)';

  @override
  String get personalDataAddSignature => 'Add signature';

  @override
  String get personalDataChooseStamp => 'Choose stamp';

  @override
  String get personalDataSavedMessage => 'Data saved successfully';

  @override
  String get signatureScreenTitle => 'Signature';

  @override
  String get signaturePromptLabel => 'Please sign here';

  @override
  String get signatureRetryLabel => 'Retry';

  @override
  String get signatureEmptyMessage => 'Please draw your signature first';

  @override
  String get voiceStartListening => 'Tap to start recording';

  @override
  String get voiceListening => 'Listening…';

  @override
  String get voiceProcessing => 'Understanding your words…';

  @override
  String get voiceConfirmTitle => 'Confirm details';

  @override
  String get voiceConfirmQuestion => 'Are these details correct?';

  @override
  String get voiceConfirm => 'Yes, save';

  @override
  String get voiceEdit => 'Edit';

  @override
  String get voiceRetry => 'Try again';

  @override
  String get voiceSaved => 'Entry saved successfully';

  @override
  String get voiceNeedAccount =>
      'I could not match an account name. Choose an account or try again.';

  @override
  String get voiceNeedAmount =>
      'I could not recognize a valid amount. Say the amount and try again.';

  @override
  String get voiceNeedDirection =>
      'I couldn\'t tell if this is credit or debit. Choose one.';

  @override
  String get voiceNeedFullAccountName =>
      'The account name needs at least two words (first and last name). Please say the account name clearly.';

  @override
  String get voiceCurrencyUnsupported =>
      'This currency isn\'t supported yet. Please say a supported currency (e.g. Yemeni Rial, Saudi, US Dollar, Dirham, Pound, or Dinar) and try again.';

  @override
  String get voiceNoSpeechCaptured =>
      'I didn\'t capture any speech. Speak clearly near the microphone and try again.';

  @override
  String get voiceTranscriptLabel => 'Heard';

  @override
  String get voiceBluetoothConnecting => 'Connecting to Bluetooth headset…';

  @override
  String get voiceBluetoothConnected => 'Bluetooth headset connected';

  @override
  String get voiceBluetoothWaitingWakeWord => 'Waiting for “Dyooni”';

  @override
  String get voiceBluetoothWakeWordDetected => '“Dyooni” detected';

  @override
  String get voiceBluetoothListeningCommand => 'Listening for your command…';

  @override
  String get voiceBluetoothDisconnected =>
      'Bluetooth connection was interrupted';

  @override
  String get voiceBtActivatingTitle => 'Activating Bluetooth mode…';

  @override
  String get voiceBtSearchingSubtitle => 'Looking for an available Bluetooth headset to connect to';

  @override
  String get voiceBtPairingHint => 'Make sure the headset is near the phone and in pairing mode if it is not already connected.';

  @override
  String get voiceBtStepInit => 'Setup';

  @override
  String get voiceBtStepConnect => 'Connect';

  @override
  String get voiceBtStepSearching => 'Searching';

  @override
  String get voiceBtConnectedTitle => 'Headset connected';

  @override
  String get voiceBtConnectedSubtitle => 'Connected successfully. Continuous listening is on.';

  @override
  String get voiceBtConnectedBadge => 'Connected';

  @override
  String get voiceBtWakeWaiting => 'Waiting for the wake word';

  @override
  String get voiceBtWakeHeard => 'Wake word heard';

  @override
  String get voiceBtWakeWaitingHint => 'The wake word is listened for through the headset, in the background, until you say it.';

  @override
  String get voiceBtReadyNow => 'Go ahead, I am ready. Speak now.';

  @override
  String get voiceBtStop => 'Stop Bluetooth mode';

  @override
  String get voiceBtStopTip => 'You can stop Bluetooth mode at any time with the button above.';

  @override
  String get voiceBtDeviceUnknown => 'Bluetooth headset';

  @override
  String get voiceBtOffTitle => 'Bluetooth is off';

  @override
  String get voiceBtOffBody => 'Turn Bluetooth on in the phone settings, then come back and try again.';

  @override
  String get voiceBtNotFoundTitle => 'No headset found';

  @override
  String get voiceBtNotFoundBody => 'Make sure the headset is on, close to the phone and paired with it, then try again.';

  @override
  String get voiceBtDroppedTitle => 'The headset disconnected';

  @override
  String get voiceBtDroppedBody => 'It may have moved out of range or switched off. It will reconnect by itself as soon as it is back, or you can retry now.';

  @override
  String get voiceBtOpenSettings => 'Open Bluetooth settings';

  @override
  String get voiceBluetoothRetry => 'Retry';

  @override
  String get voiceNoSpeechPermission =>
      'Microphone or speech recognition is unavailable.';

  @override
  String get voiceNetworkError =>
      'A network error interrupted speech recognition.';

  @override
  String get voiceRecognitionError =>
      'Couldn\'t process the audio, please try speaking again.';

  @override
  String get voiceAudioUnavailable =>
      'The recording file is unavailable on this device';

  @override
  String get voiceDirectionLabel => 'Type';

  @override
  String get voiceAccountLabel => 'Account';

  @override
  String get voiceAccountWillBeCreated =>
      'A new account will be created with this name';

  @override
  String voiceRecordingDuration(int seconds) {
    return 'Recording: ${seconds}s';
  }

  @override
  String get voiceUseAppLanguage => 'Recognition language: English';

  @override
  String get voiceConfirmationListening => 'Listening for your confirmation…';

  @override
  String get voiceConfirmationHint =>
      'Say “yes” to save or “edit” to repeat the command';

  @override
  String get voiceConfirmationNotUnderstood =>
      'I did not understand the confirmation. Say “yes” or “edit”.';

  @override
  String get voiceContinueSpeakingHint => 'Keep talking';

  @override
  String get voiceIdleSubtitle => 'Speak, and we\'ll turn your words into text';

  @override
  String get voiceInfoTitle => 'About voice recording';

  @override
  String get voiceInfoBody =>
      'Tap the mic for a quick voice-recorded entry. Long-press to enable Bluetooth headset mode, where the app listens for the wake word \"Dyooni\" before recording a command.';

  @override
  String get voiceLanguageArabic => 'Arabic';

  @override
  String get voiceLanguageEnglish => 'English';

  @override
  String get voicePauseAction => 'Pause';

  @override
  String get voicePausedHint => 'You can continue recording';

  @override
  String get voicePausedTitle => 'Paused';

  @override
  String get voicePreparing => 'Getting ready…';

  @override
  String get voiceRecordAnother => 'Record another entry';

  @override
  String get voiceRecordingResumedTitle => 'Recording again';

  @override
  String get voiceRecordingTimerIdleLabel => 'Recording timer';

  @override
  String get voiceResumeAction => 'Resume';

  @override
  String get voiceSavingHint => 'Saving your data now';

  @override
  String get reportsSheetTitle => 'Reports';

  @override
  String get reportTypeTotalAmounts => 'Total amounts';

  @override
  String get reportTypeAllAmountsDetails => 'All amounts details';

  @override
  String get reportTypeMonthlyTotals => 'Monthly totals';

  @override
  String get reportTypeCategoryAndCurrencyTotals =>
      'Category and currency totals';

  @override
  String get reportTypeMonthlyDetailsCurrentCategory =>
      'Monthly details for current category';

  @override
  String get reportTypeStatement => 'Account statement';

  @override
  String get reportTypeMonthlyStatement => 'Monthly account statement';

  @override
  String get reportTypeStatementAllCurrencies => 'Full account statement - all currencies';

  @override
  String get reportShowSortOptions => 'Show sort options';

  @override
  String get reportSetDateRange => 'Set date range';

  @override
  String get reportSortSheetTitle => 'Report sort order';

  @override
  String get reportSortDateAsc => 'Ascending by date';

  @override
  String get reportSortDateDesc => 'Descending by date';

  @override
  String get reportSortBalanceAsc => 'Ascending by balance';

  @override
  String get reportSortBalanceDesc => 'Descending by balance';

  @override
  String get reportSortNameAsc => 'Ascending by account name';

  @override
  String get reportSortNameDesc => 'Descending by account name';

  @override
  String get reportShareFormatTitle => 'Share file type';

  @override
  String get reportShareFormatExcel => 'Excel';

  @override
  String get reportShareFormatPdf => 'PDF';

  @override
  String get reportFeatureNotReadyMessage =>
      'This report type is still under development';

  @override
  String get voiceScreenTitle => 'Voice recording';

  @override
  String get voiceShortPressHint => 'Speak now, clearly';

  @override
  String get voiceLongPressHint => 'Long press for Bluetooth headset mode';

  @override
  String get imageOptionsTitle => 'Image options';

  @override
  String get imageSourceCamera => 'Camera';

  @override
  String get imageSourceGallery => 'Gallery';

  @override
  String get confirm => 'Confirm';

  @override
  String get calculatorTitle => 'Calculator';

  @override
  String get calculatorApply => 'Use result';

  @override
  String get editTransactionTitle => 'Edit entry';

  @override
  String get transactionUpdatedSuccessMessage => 'Entry updated successfully';

  @override
  String get transactionDeletedSuccessMessage => 'Entry deleted successfully';

  @override
  String get deleteTransactionConfirmTitle => 'Delete entry';

  @override
  String get deleteTransactionConfirmBody =>
      'Are you sure you want to delete this entry? This can\'t be undone';

  @override
  String get shareAction => 'Share';

  @override
  String get transferAction => 'Transfer';

  @override
  String get selectOne => 'Select';

  @override
  String get selectAllAction => 'Select all';

  @override
  String selectedCountLabel(int count) {
    return '$count selected';
  }

  @override
  String get deleteSelectedAccountsConfirmBody =>
      'Are you sure you want to delete the selected accounts? This can\'t be undone';

  @override
  String get deleteSelectedTransactionsConfirmBody =>
      'Are you sure you want to delete the selected entries? This can\'t be undone';

  @override
  String get editAccountTitle => 'Edit account';

  @override
  String get accountUpdatedSuccessMessage => 'Account updated successfully';

  @override
  String get transactionSearchHint => 'Search by amount, date, or details';

  @override
  String get callAction => 'Call';

  @override
  String get callFailedMessage => 'Couldn\'t open the phone app';

  @override
  String get contactPickFailedMessage => 'Couldn\'t open contacts';

  @override
  String get accountNameMustBeTwoWords =>
      'Enter at least a first and last name';

  @override
  String get attachmentRotateAction => 'Rotate';

  @override
  String get attachmentPresentLabel => '(has attachment)';

  @override
  String get navHome => 'Home';

  @override
  String get navVoice => 'Voice';

  @override
  String get searchNoResults => 'No entries match your search';

  @override
  String get accountNameAlreadyExists =>
      'This name is already used by another account';

  @override
  String get accountNameFullHint => 'Full account name (first and last name)';

  @override
  String get contactPermissionDeniedMessage =>
      'Couldn\'t access contacts — check the app\'s permissions';

  @override
  String get localBackupScreenTitle => 'Local Backup';

  @override
  String get localBackupExplanation =>
      'Creates a password-encrypted backup containing every account, entry, and personal-data field, saved automatically inside a \"Dyooni\" folder in your device\'s Downloads. Note: voice-recording audio files themselves are not included — only the text linked to that entry.';

  @override
  String get localBackupNeverLabel => 'No backup yet';

  @override
  String localBackupLastLabel(String date) {
    return 'Last backup: $date';
  }

  @override
  String get localBackupCreateButton => 'Create backup now';

  @override
  String get localBackupSetPasswordTitle => 'Backup password';

  @override
  String get localBackupSetPasswordHint =>
      'This password encrypts the file — keep it safe, you won\'t be able to restore your data without it';

  @override
  String get localBackupPasswordLabel => 'Password';

  @override
  String get localBackupConfirmPasswordLabel => 'Confirm password';

  @override
  String get localBackupPasswordTooShort =>
      'Password must be at least 5 letters and/or digits';

  @override
  String get localBackupPasswordsDontMatch => 'Passwords don\'t match';

  @override
  String get localBackupSavedToDownloadsMessage =>
      'Backup created and saved to the Dyooni folder in Downloads';

  @override
  String get localBackupSavedToAppFolderMessage =>
      'Backup created, but Downloads wasn\'t reachable on this device, so it was saved inside the app\'s own storage instead — use the share button to move it anywhere you like';

  @override
  String get localBackupShareLastTooltip => 'Share last backup';

  @override
  String get localBackupRestoreButton => 'Restore from file';

  @override
  String get localBackupRestoreConfirmTitle => 'Restore a backup';

  @override
  String get localBackupModeMerge => 'Merge with current data';

  @override
  String get localBackupModeMergeHint =>
      'Only adds or updates — nothing in your current data is deleted';

  @override
  String get localBackupModeReplace => 'Replace all data';

  @override
  String get localBackupModeReplaceHint =>
      'Permanently deletes all your current accounts and entries, then restores only what\'s in the file — this can\'t be undone';

  @override
  String get localBackupRestoredSuccessMessage => 'Data restored successfully';

  @override
  String get localBackupInvalidFileMessage =>
      'This file is not a valid Dyooni backup';

  @override
  String get localBackupIncompatibleMessage =>
      'This backup was made with a newer version of the app and can\'t be restored here';

  @override
  String get localBackupWrongPasswordMessage => 'Incorrect password';

  @override
  String get driveBackupScreenTitle => 'Google Drive Backup';

  @override
  String get driveBackupExplanation =>
      'The app automatically keeps the last 7 daily snapshots of your data on your own Google Drive, separate from normal syncing — these are historical restore points to protect against deletion or corruption, not a way to sync between your devices.';

  @override
  String get driveBackupStatusLabel => 'Status';

  @override
  String get driveBackupStatusEnabled => 'Enabled';

  @override
  String get driveBackupStatusNeedsAccount =>
      'Needs a connected Google account';

  @override
  String get driveBackupLastSuccessLabel => 'Last successful backup';

  @override
  String get driveBackupTodayLabel => 'Current version';

  @override
  String get driveBackupTodayReady => 'Today';

  @override
  String get driveBackupConnectButton => 'Connect Google account';

  @override
  String get driveBackupSaveNowButton => 'Save backup now';

  @override
  String get driveBackupSavedSuccessMessage => 'Backup saved successfully';

  @override
  String get driveBackupRestoreButton => 'Restore a backup';

  @override
  String get driveBackupNoAccountMessage =>
      'This requires connecting a Google account first';

  @override
  String get driveBackupListTitle => 'Drive Backups';

  @override
  String get driveBackupListEmpty => 'No Drive backups yet';

  @override
  String get driveBackupTypeDaily => 'Daily backup';

  @override
  String get driveBackupTypeManual => 'Manual backup';

  @override
  String get voiceModelDownloadingHint =>
      'Downloading the offline Arabic speech model for the first time (~300MB) — after this, voice commands work fully offline forever';

  @override
  String get voiceModelExtracting =>
      'Preparing the speech recognition model, one moment...';

  @override
  String get voiceModelDownloadFailedMessage =>
      'Couldn\'t finish preparing the speech model. See details below — retry resumes automatically, it won\'t restart the download from scratch';

  @override
  String get whisperPickTitle =>
      'Choose speech recognition quality';

  @override
  String get whisperPickBody =>
      'The model downloads once, then voice commands work without internet.';

  @override
  String get whisperOptionBalancedTitle =>
      'Balanced';

  @override
  String get whisperOptionBalancedSubtitle =>
      'About 190 MB — faster';

  @override
  String get whisperOptionAccurateTitle =>
      'Accurate';

  @override
  String get whisperOptionFastTitle => 'Fast';

  @override
  String get whisperOptionFastSubtitle =>
      'About 60 MB — much faster but less accurate in Arabic';

  @override
  String get whisperOptionArabicFastTitle =>
      'Arabic fast (recommended by the developer)';

  @override
  String get whisperOptionArabicFastSubtitle =>
      'About 166 MB — NVIDIA FastConformer built for Arabic (CC-BY-4.0). Try it and compare';

  @override
  String get whisperOptionAccurateSubtitle =>
      'About 540 MB — more accurate but slower, best on a powerful phone';

  @override
  String get whisperDownloadingHint =>
      'Downloading the speech model (one time only) — after this, voice commands work offline';

  @override
  String get voiceRecognitionModeTitle => 'Speech recognition mode';

  @override
  String get voiceRecognitionModeLocal => 'On device';

  @override
  String get voiceRecognitionModeCloud => 'Cloud';

  @override
  String get generalSettingsDefaultCategoryTitle => 'Default category when adding a new account';

  @override
  String get generalSettingsKeepLastCategory => 'Keep the last category';

  @override
  String get generalSettingsDefaultCurrencyTitle => 'Default currency when adding a new account or operation';

  @override
  String get generalSettingsKeepLastCurrency => 'Keep the last currency';

  @override
  String get whisperModelsTitle => 'Local recognition models';

  @override
  String get whisperModelsHint => 'Download any model at any time, switch between them, and delete the ones you do not need to free space.';

  @override
  String get whisperModelActive => 'In use';

  @override
  String get whisperModelInstalled => 'Downloaded';

  @override
  String get whisperModelNotInstalled => 'Not downloaded';

  @override
  String get whisperModelDownload => 'Download';

  @override
  String get whisperModelUse => 'Use';

  @override
  String get whisperModelDelete => 'Delete';

  @override
  String get whisperModelCancelDownload => 'Stop download';

  @override
  String get whisperModelDeleteTitle => 'Delete model';

  @override
  String get whisperModelDeleteBody => 'The model file will be removed from this device. You can download it again later.';

  @override
  String get whisperModelDeleteLastNote => 'This is the last downloaded model; you will be asked to pick one when you next use local recognition.';

  @override
  String get whisperModelsManageRow => 'Manage local models (download / switch / delete)';

  @override
  String get openLinkFailedMessage =>
      'Couldn\'t open the link, check your internet connection';

  @override
  String get generalSettingsScreenTitle => 'General Settings';

  @override
  String get generalSettingsDriveEditHint =>
      'Tap the pencil icon to choose the email connected to Google Drive';

  @override
  String get generalSettingsDriveConnectedLabel =>
      'Account connected to Google Drive';

  @override
  String get generalSettingsDriveNotConnected => 'Not connected';

  @override
  String get generalSettingsBiometricProtection => 'Biometric protection';

  @override
  String get generalSettingsPasswordProtection => 'Password protection';

  @override
  String get generalSettingsPinAccountsOnSearch =>
      'Pin the account list while searching';

  @override
  String get generalSettingsShowAmountInWords =>
      'Show the amount in words while typing';

  @override
  String get generalSettingsShowAccountCeiling =>
      'Show/hide the account ceiling when adding an account';

  @override
  String get generalSettingsVoiceNotifications =>
      'Enable voice notifications (spoken messages)';

  @override
  String get generalSettingsShowTimeInOperations =>
      'Show/hide the time in entries';

  @override
  String get generalSettingsAnnualClosingTitle => 'Annual closing for accounts';

  @override
  String generalSettingsAnnualClosingWithDate(String date) {
    return 'Annual closing for accounts — $date';
  }

  @override
  String get generalSettingsAnnualClosingConfirmTitle => 'Important Notice';

  @override
  String get generalSettingsAnnualClosingConfirmBody =>
      'We strongly recommend taking a backup before the annual closing. Are you sure you want to continue?';

  @override
  String get generalSettingsAnnualClosingConfirmContinue => 'Continue';

  @override
  String get generalSettingsChangeDebitLabel => 'Change debit label';

  @override
  String get generalSettingsChangeCreditLabel => 'Change credit label';

  @override
  String get generalSettingsEditDebitLabelTitle => 'Change debit label';

  @override
  String get generalSettingsEditCreditLabelTitle => 'Change credit label';

  @override
  String get generalSettingsDefaultDirectionTitle =>
      'Default when adding a new entry';

  @override
  String get generalSettingsKeepLastOperation =>
      'Keep the last entry\'s type (default)';

  @override
  String get generalSettingsAccountCeilingLabel => 'Account ceiling';

  @override
  String get generalSettingsBiometricNotSupported =>
      'Sorry, this device does not support biometric protection';

  @override
  String get generalSettingsBiometricEnabledSuccessMessage =>
      'Biometric protection enabled successfully';

  @override
  String get generalSettingsTermsUpdatedMessage =>
      'Terminology updated successfully';

  @override
  String get generalSettingsSettingsSavedMessage =>
      'Settings saved successfully';

  @override
  String get generalSettingsDisablePasswordConfirmTitle =>
      'Disable password protection';

  @override
  String get generalSettingsDisablePasswordConfirmBody =>
      'Are you sure you want to disable password protection?';

  @override
  String get generalSettingsDisableAction => 'Disable';

  @override
  String get generalSettingsSetPasswordTitle => 'Set lock password';

  @override
  String get generalSettingsPasswordFieldHint => 'Password';

  @override
  String get generalSettingsConfirmPasswordFieldHint => 'Confirm password';

  @override
  String get generalSettingsPasswordMinLengthMessage =>
      'Password must be at least 4 characters or digits';

  @override
  String get generalSettingsBiometricEnableReason =>
      'Authenticate to enable biometric protection';

  @override
  String get appLockTitle => 'The app is locked';

  @override
  String get appLockEnterPasswordOrBiometric =>
      'Enter your password or use biometrics';

  @override
  String get appLockEnterPasswordOnly => 'Enter your password to continue';

  @override
  String get appLockLoginButton => 'Log In';

  @override
  String get appLockWrongPasswordMessage =>
      'Incorrect password, please try again';

  @override
  String get appLockBiometricReason => 'Authenticate to access Dyooni';

  @override
  String get appLockBiometricFailed =>
      'Authentication failed, please try again';

  @override
  String get ceilingExceededTitle => 'Ceiling Exceeded';

  @override
  String ceilingExceededBody(
      String ceiling, String directionLabel, String balance) {
    return 'This entry would push the account\'s balance past its ceiling ($ceiling) — the account would become $directionLabel by $balance. Raise the ceiling to continue.';
  }

  @override
  String get ceilingExceededRaiseButton => 'Raise Ceiling';

  @override
  String get voiceDiagnosticsTitle => 'Diagnostic info';

  @override
  String get voiceDiagnosticsMicPermissionLabel => 'Microphone permission';

  @override
  String get voiceDiagnosticsLocaleLabel => 'Recognition locale used';

  @override
  String get voiceDiagnosticsRawCountLabel => 'Recognizer callback count';

  @override
  String get voiceDiagnosticsGranted => 'Granted';

  @override
  String get voiceDiagnosticsDenied => 'Denied';

  @override
  String get voiceDiagnosticsUnknown => 'Unknown';

  @override
  String get drawerAbout => 'About the app';

  @override
  String get contactUsScreenTitle => 'Contact Us';

  @override
  String get contactUsIntro =>
      'We\'d love to hear from you — reach out for any question or help with the app';

  @override
  String get contactUsManagementRole => 'Management & Engineering';

  @override
  String get contactUsManagementName => 'Loai Al-Qumairi';

  @override
  String get contactUsDevelopmentRole => 'Development';

  @override
  String get contactUsDevelopmentName => 'Abdulqudus Al-Shaibani';

  @override
  String get contactUsChooseMethod => 'Choose the way you\'d like to reach us';

  @override
  String get contactUsWhatsappLabel => 'Contact via WhatsApp';

  @override
  String get contactUsCallLabel => 'Phone call';

  @override
  String get contactUsEmailLabel => 'Contact via email';

  @override
  String get contactUsDefaultMessage =>
      'Hello, I need help with the Dyooni app';

  @override
  String get contactUsEmailSubject => 'Help request - Dyooni app';

  @override
  String get contactUsWhatsappFailedMessage =>
      'Couldn\'t open WhatsApp, make sure it\'s installed';

  @override
  String get contactUsEmailFailedMessage => 'Couldn\'t open an email app';

  @override
  String get aboutScreenTitle => 'About the App';

  @override
  String get aboutTagline =>
      'Manage your debts and accounts easily and securely';

  @override
  String get aboutDescription =>
      'Dyooni is a complete Arabic-first app for managing debts and accounts, combining ease of use with modern technology to give you a smooth, secure way to record and track every transaction.';

  @override
  String get aboutFeaturesTitle => 'Key Features';

  @override
  String get aboutFeatureAccountsTitle => 'Account Management';

  @override
  String get aboutFeatureAccountsDesc =>
      'Organize accounts as clients or suppliers, with full tracking for each';

  @override
  String get aboutFeatureTransactionsTitle => 'Transaction Ledger';

  @override
  String get aboutFeatureTransactionsDesc =>
      'Log every credit/debit entry with an automatically computed running balance';

  @override
  String get aboutFeatureVoiceTitle => 'Voice Commands';

  @override
  String get aboutFeatureVoiceDesc =>
      'Record entries with your voice — Arabic recognition works fully offline';

  @override
  String get aboutFeatureReportsTitle => 'Professional Reports';

  @override
  String get aboutFeatureReportsDesc =>
      'Export account statements and summary reports as PDF or Excel';

  @override
  String get aboutFeatureLocalBackupTitle => 'Encrypted Local Backup';

  @override
  String get aboutFeatureLocalBackupDesc =>
      'Save a password-protected backup of your data on your own device';

  @override
  String get aboutFeatureDriveBackupTitle => 'Google Drive Backup';

  @override
  String get aboutFeatureDriveBackupDesc =>
      'Automatic daily snapshots on your own Google account for extra protection';

  @override
  String get aboutFeatureAuthTitle => 'Secure Sign-In';

  @override
  String get aboutFeatureAuthDesc =>
      'Sign in with email, phone number, Google, or Facebook';

  @override
  String get aboutFeatureBilingualTitle => 'Fully Bilingual';

  @override
  String get aboutFeatureBilingualDesc =>
      'A complete Arabic/English interface with instant switching, plus light and dark modes';

  @override
  String get aboutTeamTitle => 'Our Team';

  @override
  String aboutVersionLabel(String version) {
    return 'App version: $version';
  }

  @override
  String get reportSignatureLabel => 'Signature';

  @override
  String get reportStampLabel => 'Stamp';

  @override
  String get voiceListeningSubtitle => 'Speak clearly and calmly now.\nYour words will be recorded accurately.';

  @override
  String get voiceStopLabel => 'Stop';

  @override
  String get voiceTipText => 'Speak clearly and unhurriedly\nfor the best recording result';

  @override
  String get voiceProcessingSubtitle => 'Extracting the debt details';

  @override
  String get voiceStepAnalyze => 'Analyzing the text';

  @override
  String get voiceStepExtract => 'Extracting the information';

  @override
  String get voiceStepValidate => 'Validating the data';

  @override
  String get voiceClarifyTitle => 'I need a clarification';

  @override
  String get voiceClarifySubtitle => 'Please complete the missing detail';

  @override
  String get voiceQuestionDirection => 'Which type is it?';

  @override
  String get voiceQuestionDirectionHint => '(Is the debt owed to or by them?)';

  @override
  String get voiceQuestionAmount => 'What is the amount?';

  @override
  String get voiceQuestionAmountHint => '(Say only the amount, e.g. five thousand two hundred)';

  @override
  String get voiceQuestionAmountUncertain => 'I was not sure about the amount';

  @override
  String get voiceQuestionAmountUncertainHint => '(Say only the amount again)';

  @override
  String get voiceQuestionAccount => 'Who is the account holder?';

  @override
  String get voiceQuestionAccountHint => '(Say the first and last name)';

  @override
  String get voiceQuestionAccountName => 'Complete the account name';

  @override
  String get voiceQuestionAccountNameHint => '(The name needs at least two words)';

  @override
  String get voiceQuestionSameAccount => 'Do you mean this account?';

  @override
  String voiceQuestionSameAccountHint(String name) {
    return '(Existing account: ${name})';
  }

  @override
  String get voiceQuestionCurrency => 'Which currency?';

  @override
  String get voiceQuestionCurrencyHint => '(Yemeni rial, Saudi riyal, dollar, dirham…)';

  @override
  String get voiceQuestionNoSpeech => 'I did not catch any sound';

  @override
  String get voiceQuestionNoSpeechHint => '(Try speaking clearly)';

  @override
  String get voiceYes => 'Yes';

  @override
  String get voiceNo => 'No';

  @override
  String get voiceConfirmYes => 'Yes';

  @override
  String get voiceConfirmSave => '(Save)';

  @override
  String get voiceSummaryTitle => 'Transaction summary:';

  @override
  String get voiceNameLabel => 'Name';

  @override
  String get voiceYouCanSay => 'You can say:';

  @override
  String get voiceYouCanSayExamples => '"Yes" or "Save" or "Edit the amount to 3500"';

  @override
  String get reportMonthHeader => 'Month';

  @override
  String get reportNetHeader => 'Net';

  @override
  String get reportAccountsCountHeader => 'Accounts';

  @override
  String get reportOpeningBalance => 'Opening balance';

  @override
  String get reportClosingBalance => 'Closing balance';

  @override
  String get reportMonthTotal => 'Month total';

  @override
  String get reportGrandTotal => 'Total';

  @override
  String get reportNoDataMessage => 'No entries in the selected period or category';

  @override
  String get shareAppSubject => 'Dyooni app';

  @override
  String shareAppMessage(String url) {
    return 'Dyooni helps you track debts and manage accounts with customers and suppliers, with Arabic voice entry.\nGet it here:\n$url';
  }

  @override
  String get rateSheetTitle => 'How do you like Dyooni?';

  @override
  String get rateSheetSubtitle => 'Tap the number of stars';

  @override
  String get rateHighBody => 'Glad you like it! Share it with someone who could use it.';

  @override
  String get rateStoreButton => 'Rate on the store';

  @override
  String get rateLowBody => 'Sorry it fell short. What could we improve?';

  @override
  String get rateFeedbackHint => 'Write your feedback here (optional)';

  @override
  String get rateSendWhatsapp => 'Send via WhatsApp';

  @override
  String get rateSendEmail => 'Send by email';

  @override
  String get rateEmailSubject => 'Dyooni feedback';

  @override
  String rateFeedbackMessage(String stars, String note) {
    return 'My rating of Dyooni: $stars of 5\n$note';
  }

  @override
  String get exportAllDataTitle => 'Export all data';

  @override
  String get exportAllDataBody => 'An Excel file with all accounts and entries will be created. It is NOT encrypted — share it only with people you trust.\nFor a restorable backup use local backup instead.';

  @override
  String get exportAllDataConfirm => 'Export';

  @override
  String get exportAllDataEmpty => 'There is no data to export yet';

  @override
  String get exportAccountsHeading => 'Accounts';

  @override
  String get exportEntriesHeading => 'Entries';

  @override
  String get exportAllDataFileTitle => 'All Dyooni data';

  @override
  String get createdDateLabel => 'Created on';

  @override
  String get transferTitle => 'Transfer';

  @override
  String get transferThisAccount => 'This account';

  @override
  String get transferFromHere => 'From this account';

  @override
  String get transferToHere => 'To this account';

  @override
  String get transferOtherAccount => 'Other account';

  @override
  String get transferChooseAccount => 'Choose the other account';

  @override
  String get transferSearchHint => 'Search accounts';

  @override
  String get transferNoOtherAccounts => 'There are no other accounts to transfer with. Add another account first.';

  @override
  String get transferNoteHint => 'Note (optional)';

  @override
  String get transferSave => 'Make the transfer';

  @override
  String get transferPreviewTitle => 'Transfer summary';

  @override
  String transferPreviewDebit(String name, String amount, String balance) {
    return '$name: $amount is deducted → balance after: $balance';
  }

  @override
  String transferPreviewCredit(String name, String amount, String balance) {
    return '$name: $amount is added → balance after: $balance';
  }

  @override
  String get transferSameAccount => 'You cannot transfer to the same account';

  @override
  String transferDetailsTo(String name) {
    return 'Transfer to $name';
  }

  @override
  String transferDetailsFrom(String name) {
    return 'Transfer from $name';
  }

  @override
  String get transferSuccess => 'Transfer completed';

  @override
  String get transferEntryTitle => 'This entry is part of a transfer';

  @override
  String get transferEntryBody => 'You can delete the whole transfer (both accounts) or edit only this entry. Editing one side does not change the other.';

  @override
  String get transferDeleteBoth => 'Delete the whole transfer';

  @override
  String get transferEditOne => 'Edit this entry only';

  @override
  String get transferDeleted => 'Transfer deleted from both accounts';

  @override
  String messageSheetTitle(String name) {
    return 'Message to $name';
  }

  @override
  String get messageNoPhoneTitle => 'This account has no phone number';

  @override
  String get messageNoPhoneBody => 'Add a phone number in “Edit account” to send messages directly.';

  @override
  String get messageChooseTemplate => 'Choose a message type';

  @override
  String get messageTemplateFriendly => 'Friendly reminder';

  @override
  String get messageTemplateDemand => 'Payment request';

  @override
  String get messageTemplateThanks => 'Thanks after payment';

  @override
  String get messageTemplateStatement => 'Account statement';

  @override
  String get messageTemplateConfirm => 'Balance confirmation';

  @override
  String messageBodyFriendly(String name, String balance) {
    return 'Hello $name,\nA friendly reminder that the amount due is $balance.\nPlease settle it when you can. Thank you!';
  }

  @override
  String messageBodyDemand(String name, String balance) {
    return 'Hello $name,\nThe amount you owe is $balance.\nPlease pay it soon or let us know a suitable date.';
  }

  @override
  String messageBodyThanks(String name, String balance) {
    return 'Hello $name,\nThank you for the payment.\nYour balance is now: $balance.';
  }

  @override
  String messageBodyConfirm(String name, String balance) {
    return 'Hello $name,\nTo confirm: your balance with us is $balance.\nPlease tell us if anything looks wrong.';
  }

  @override
  String messageBodyStatement(String name, String lines, String balance) {
    return 'Hello $name,\nYour account statement (latest entries):\n$lines\nBalance: $balance';
  }

  @override
  String messageStatementLine(String date, String amount, String direction, String details) {
    return '$date  $amount  $direction  $details';
  }

  @override
  String get messageEditHint => 'You can edit the message before sending';

  @override
  String get messageSendWhatsapp => 'WhatsApp';

  @override
  String get messageSendSms => 'SMS';

  @override
  String get messageCopy => 'Copy';

  @override
  String get messageCopied => 'Message copied';

  @override
  String get messageSendFailed => 'Could not open the messaging app';

  @override
  String messageLastSent(String date) {
    return 'Last sent: $date';
  }

  @override
  String get messageBalanceNone => 'no balance';

  @override
  String get reminderSheetTitle => 'Payment reminders';

  @override
  String get reminderAdd => 'Add reminder';

  @override
  String get reminderEmpty => 'No reminders for this account yet';

  @override
  String get reminderDateLabel => 'Date';

  @override
  String get reminderTimeLabel => 'Time';

  @override
  String get reminderRepeatLabel => 'Repeat';

  @override
  String get reminderRepeatNone => 'Once';

  @override
  String get reminderRepeatWeekly => 'Weekly';

  @override
  String get reminderRepeatMonthly => 'Monthly';

  @override
  String get reminderNoteHint => 'Note (optional)';

  @override
  String get reminderSave => 'Save reminder';

  @override
  String get reminderPastTime => 'Choose a time in the future';

  @override
  String reminderNext(String when) {
    return 'Next: $when';
  }

  @override
  String get reminderFinished => 'This reminder has finished';

  @override
  String get reminderDeleted => 'Reminder deleted';

  @override
  String get reminderSaved => 'Reminder saved';

  @override
  String get reminderPermissionDenied => 'Notifications are off for Dyooni. Turn them on in the phone settings to receive reminders.';

  @override
  String reminderNotifTitle(String name) {
    return 'Reminder: $name';
  }

  @override
  String get reminderNotifBody => 'Time to follow up on this account';

  @override
  String get reminderChannelName => 'Payment reminders';

  @override
  String get reminderChannelDescription => 'Reminders to follow up on or settle accounts';

  @override
  String get reminderDeleteConfirm => 'Delete this reminder?';

  @override
  String get rateOnPageButton => 'Rate on the app page';

  @override
  String get menuSendMessage => 'Send a message';

  @override
  String get menuAddReminder => 'Add a reminder';

  @override
  String get menuQuickCurrency => 'Quick currency switch';

  @override
  String get menuIssueReport => 'Issue a report';

  @override
  String get menuTransferAmount => 'Transfer an amount';

  @override
  String get menuRateApp => 'Give us five stars';

  @override
  String get autoSettingsTitle => 'Automatic message settings';

  @override
  String get autoIntroCard => 'After you save an entry, a ready message with the amount and balance appears so you can send it to the account holder in one tap. No app can send a message for you without your approval, so it opens ready in WhatsApp or Messages and you press Send.';

  @override
  String get autoSectionBehavior => 'Behaviour';

  @override
  String get autoEnableTitle => 'Offer a balance message after saving an entry';

  @override
  String get autoChannelTitle => 'Preferred app for sending';

  @override
  String get autoChannelSms => 'Text message (SMS)';

  @override
  String get autoChannelWhatsapp => 'WhatsApp';

  @override
  String get autoChannelAsk => 'Choose every time';

  @override
  String get autoContentTitle => 'Message content';

  @override
  String get autoContentBalanceOnly => 'Balance only';

  @override
  String get autoContentDetailed => 'With details (entry note and recent entries)';

  @override
  String get autoSkipPreviewTitle => 'Open the app directly, no preview';

  @override
  String get autoSkipPreviewSubtitle => 'The message is written and opened in the chosen app right after saving.';

  @override
  String get autoShowDate => 'Show the entry date';

  @override
  String get autoShowAllCurrencies => 'Show the account\'s balances in other currencies';

  @override
  String get autoMinAmountTitle => 'Minimum amount';

  @override
  String get autoMinAmountHint => 'Entries below this amount do not offer a message. Leave 0 to include every entry.';

  @override
  String get autoSectionTexts => 'Edit the message wording';

  @override
  String get autoTextsHint => 'Leave a field empty to use the default text.';

  @override
  String get autoFieldIntro => 'Introduction';

  @override
  String get autoFieldBusiness => 'Business name';

  @override
  String get autoFieldHolderOwes => 'Wording: amount the holder owes';

  @override
  String get autoFieldOwedToHolder => 'Wording: amount owed to the holder';

  @override
  String get autoFieldTotalHolderOwes => 'Total wording: holder owes';

  @override
  String get autoFieldTotalOwedToHolder => 'Total wording: owed to holder';

  @override
  String get autoFieldHolderOwesNote => 'Payment note (added when the holder owes)';

  @override
  String get autoFieldSettledNote => 'Settled note';

  @override
  String get autoFieldDetailsPrefix => 'Details prefix';

  @override
  String get autoFieldFooter => 'Closing line';

  @override
  String get autoResetTexts => 'Restore default wording';

  @override
  String get autoPreviewTitle => 'Message preview';

  @override
  String get autoDefaultIntro => 'Notice from';

  @override
  String get autoDefaultHolderOwes => 'You owe the amount of';

  @override
  String get autoDefaultOwedToHolder => 'You are owed the amount of';

  @override
  String get autoDefaultTotalHolderOwes => 'Remaining you owe';

  @override
  String get autoDefaultTotalOwedToHolder => 'Remaining in your favour';

  @override
  String get autoDefaultSettled => 'Balance fully settled';

  @override
  String get autoDefaultDetailsPrefix => 'For';

  @override
  String get autoDateLabel => 'Date';

  @override
  String get autoRecentHeader => 'Recent entries';

  @override
  String get autoShortHolderOwes => 'you owe';

  @override
  String get autoShortOwedToHolder => 'owed to you';

  @override
  String get autoSampleName => 'Account name';

  @override
  String get autoSampleDetails => 'Entry note';

  @override
  String autoAccountTitle(String name) {
    return 'Automatic messages for $name';
  }

  @override
  String get autoAccountTypeTitle => 'Automatic message type for this account';

  @override
  String get autoAccountBalanceOnly => 'Balance only';

  @override
  String get autoAccountDetailed => 'Detailed';

  @override
  String get autoAccountDefault => 'Default from settings';

  @override
  String get autoAccountOff => 'Turn automatic messages off';

  @override
  String get autoAccountChannelTitle => 'Preferred app for sending';

  @override
  String get autoAccountNoPhone => 'This account has no phone number. Add one so a message can be prepared for it.';

  @override
  String get autoAccountOpenGlobal => 'Open general settings';

  @override
  String autoPromptTitle(String name) {
    return 'Send a balance notice to $name?';
  }

  @override
  String get autoPromptSendWhatsapp => 'Send via WhatsApp';

  @override
  String get autoPromptSendSms => 'Send via SMS';

  @override
  String get autoPromptSend => 'Send';

  @override
  String get autoPromptSkip => 'Skip';

  @override
  String get autoPromptNoPhone => 'No phone number on this account, so no message was prepared.';

  @override
  String get autoSendFailed => 'Could not open the app to send the message';

  @override
  String get menuAutoMessages => 'Automatic message settings';

  @override
  String get homeSortNameNewest => 'Newest first';

  @override
  String get homeSortNameOldest => 'Oldest first';

  @override
  String get homeSortNameNameAsc => 'Name (A → Z)';

  @override
  String get homeSortNameNameDesc => 'Name (Z → A)';

  @override
  String get homeSortNameBalanceDesc => 'Largest balance';

  @override
  String get homeSortNameBalanceAsc => 'Smallest balance';

  @override
  String get homeSortNameRecentActivity => 'Latest activity';

  @override
  String homeSortPrefix(String sort) {
    return 'Sort: $sort';
  }

  @override
  String get homeArrangeTitle => 'Sort & filter accounts';

  @override
  String get homeSortSectionTitle => 'Sort by';

  @override
  String get homeFilterSectionTitle => 'Filter by status';

  @override
  String get homeFilterAll => 'All';

  @override
  String get homeFilterSettled => 'Settled';

  @override
  String get homeArrangeReset => 'Reset';

  @override
  String get homeArrangeDone => 'Done';

  @override
  String get menuDateSearch => 'Search by date';

  @override
  String dateFilterSummary(String from, String to, String count) {
    return '$from to $to · $count entries';
  }

  @override
  String get dateFilterClear => 'Clear date filter';

  @override
  String get reportFilterByStatus => 'Filter by account status';

  @override
  String get updateAvailableTitle => 'A new update is available';

  @override
  String updateNewVersion(String version) {
    return 'New version: $version';
  }

  @override
  String get updateRequiredNote => 'This update is required to keep using the app.';

  @override
  String get updateWhatsNew => 'What\'s new:';

  @override
  String get updateNow => 'Update now';

  @override
  String get updateLater => 'Later';

  @override
  String get updateCheckButton => 'Check for updates';

  @override
  String get updateUpToDate => 'You have the latest version.';

  @override
  String get updateCheckFailed => 'Couldn\'t check for updates. Check your connection and try again.';

  @override
  String updateBuildLabel(String build) {
    return 'Build number: $build';
  }

  @override
  String get voiceLogCopied => 'Voice log copied. Paste it in the chat.';

  @override
  String get attachmentsLabel => 'Attachments';

  @override
  String get attachmentTypePhoto => 'Photo';

  @override
  String get attachmentTypeVoice => 'Voice recording';

  @override
  String get attachmentViewerClose => 'Close';

  @override
  String get attachmentUnavailable => 'The picture can\'t be shown';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileGuestName => 'Dyooni user';

  @override
  String get profileEditName => 'Edit name';

  @override
  String get profileNameLabel => 'Name';

  @override
  String get profileNameHint => 'Enter your full name';

  @override
  String get profileNameRequired => 'Name is required';

  @override
  String get profileNameSaved => 'Name updated';

  @override
  String get profileSave => 'Save';

  @override
  String get profileStatsTitle => 'Your activity';

  @override
  String get profileStatAccounts => 'Accounts';

  @override
  String get profileStatTransactions => 'Entries';

  @override
  String get profileStatCurrencies => 'Currencies';

  @override
  String get profileStatMemberSince => 'Member since';

  @override
  String get profileSecurityTitle => 'Account & security';

  @override
  String get profileSignInMethod => 'Sign-in method';

  @override
  String get profileMethodGoogle => 'Google account';

  @override
  String get profileMethodFacebook => 'Facebook account';

  @override
  String get profileMethodPassword => 'Email & password';

  @override
  String get profileEmailVerified => 'Email verified';

  @override
  String get profileEmailNotVerified => 'Email not verified';

  @override
  String get profileSendVerification => 'Send verification link';

  @override
  String get profileVerificationSent => 'Verification link sent to your email';

  @override
  String get profileChangePassword => 'Change password';

  @override
  String get profileChangePasswordSub => 'We email you a link to change it';

  @override
  String get profilePasswordResetSent => 'We sent a password-reset link to your email';

  @override
  String get profileLastSignIn => 'Last sign-in';

  @override
  String get profileShortcutsTitle => 'My data';

  @override
  String get profilePhoneEmpty => 'No phone number added';

  @override
  String get profileEmailEmpty => 'No email address';

  @override
  String get appLockForgot => 'Forgot password?';

  @override
  String get appLockResetTitle => 'Reset app lock';

  @override
  String get appLockResetBodyPassword => 'To confirm it\'s you, enter your Dyooni account password. The current lock will be removed and you can set a new one in Settings.';

  @override
  String get appLockResetBodySocial => 'To confirm it\'s you, we\'ll ask you to sign in again with the account you registered with. The current lock will be removed and you can set a new one in Settings.';

  @override
  String get appLockResetPasswordHint => 'Your account password';

  @override
  String get appLockResetConfirm => 'Confirm & remove lock';

  @override
  String get appLockResetDone => 'Lock removed. Set a new password in Settings.';

  @override
  String get appLockResetFailed => 'Couldn\'t verify your identity. Check the password and your connection.';

  @override
  String get appLockTooManyAttempts => 'Too many wrong attempts. Wait about 30 seconds and try again.';

  @override
  String get socialLoginUnavailable => 'Sign-in with this service is unavailable right now. Try later or use another method';
}
