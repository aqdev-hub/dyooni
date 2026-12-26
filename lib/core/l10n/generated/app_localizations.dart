import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// Confirmed brand name (user override, see project notes on the prior name-conflict flag)
  ///
  /// In ar, this message translates to:
  /// **'ديوني'**
  String get appName;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بك في'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeSubtitlePrefix.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق ذكي يساعدك على إدارة ديونك ومتابعتها بسهولة وأمان'**
  String get onboardingWelcomeSubtitlePrefix;

  /// No description provided for @onboardingTitle2.
  ///
  /// In ar, this message translates to:
  /// **'سجل ديونك بسهولة'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In ar, this message translates to:
  /// **'أضف ديونك وتفاصيلها في ثوانٍ وبكل سهولة عبر التطبيق'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In ar, this message translates to:
  /// **'مساعد ذكي يفهمك'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In ar, this message translates to:
  /// **'ذكاء اصطناعي يساعدك ويتأكد من التفاصيل قبل حفظها'**
  String get onboardingBody3;

  /// No description provided for @onboardingTitle4.
  ///
  /// In ar, this message translates to:
  /// **'آمن وموثوق دائمًا'**
  String get onboardingTitle4;

  /// No description provided for @onboardingBody4.
  ///
  /// In ar, this message translates to:
  /// **'بياناتك محمية ومتزامنة تلقائيًا على جميع أجهزتك'**
  String get onboardingBody4;

  /// No description provided for @onboardingNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get onboardingNext;

  /// No description provided for @onboardingPrevious.
  ///
  /// In ar, this message translates to:
  /// **'السابق'**
  String get onboardingPrevious;

  /// No description provided for @onboardingStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الآن'**
  String get onboardingStart;

  /// No description provided for @loginWelcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'👋 مرحبًا بعودتك'**
  String get loginWelcomeTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجل دخولك لمتابعة ديونك'**
  String get loginSubtitle;

  /// No description provided for @loginIdentifierLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني أو رقم الهاتف'**
  String get loginIdentifierLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get passwordLabel;

  /// No description provided for @forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotPassword;

  /// No description provided for @guestReminderTitle.
  ///
  /// In ar, this message translates to:
  /// **'احمِ بياناتك بحساب'**
  String get guestReminderTitle;

  /// No description provided for @guestReminderBody.
  ///
  /// In ar, this message translates to:
  /// **'أنت تستخدم ديوني بدون حساب، لذلك تبقى بياناتك على هذا الجهاز فقط. سجّل الدخول أو أنشئ حسابًا لتحصل على النسخ الاحتياطي والتخزين السحابي واسترجاع بياناتك إذا فقدت الجهاز أو غيّرته.'**
  String get guestReminderBody;

  /// No description provided for @guestReminderSignIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول / إنشاء حساب'**
  String get guestReminderSignIn;

  /// No description provided for @guestReminderLater.
  ///
  /// In ar, this message translates to:
  /// **'لاحقًا'**
  String get guestReminderLater;

  /// No description provided for @guestFeatureNeedsAccount.
  ///
  /// In ar, this message translates to:
  /// **'هذه الميزة تحتاج إلى تسجيل الدخول أولًا.'**
  String get guestFeatureNeedsAccount;

  /// No description provided for @loginButton.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginButton;

  /// No description provided for @orLoginWith.
  ///
  /// In ar, this message translates to:
  /// **'أو سجل دخولك باستخدام'**
  String get orLoginWith;

  /// No description provided for @noAccount.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟'**
  String get noAccount;

  /// No description provided for @createAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get createAccount;

  /// No description provided for @signupTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get signupTitle;

  /// No description provided for @signupSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ رحلتك في إدارة ديونك بسهولة وأمان'**
  String get signupSubtitle;

  /// No description provided for @lastNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم العائلة'**
  String get lastNameLabel;

  /// No description provided for @firstNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الأول'**
  String get firstNameLabel;

  /// No description provided for @emailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get emailLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phoneLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPasswordLabel;

  /// No description provided for @agreeToTermsPrefix.
  ///
  /// In ar, this message translates to:
  /// **'أوافق على '**
  String get agreeToTermsPrefix;

  /// No description provided for @termsAndConditions.
  ///
  /// In ar, this message translates to:
  /// **'الشروط والأحكام'**
  String get termsAndConditions;

  /// No description provided for @and.
  ///
  /// In ar, this message translates to:
  /// **' و'**
  String get and;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacyPolicy;

  /// No description provided for @signupButton.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get signupButton;

  /// No description provided for @haveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get haveAccount;

  /// No description provided for @loginSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الدخول بنجاح'**
  String get loginSuccessMessage;

  /// No description provided for @signupSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء الحساب بنجاح'**
  String get signupSuccessMessage;

  /// No description provided for @forgotPasswordEmailSentMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني'**
  String get forgotPasswordEmailSentMessage;

  /// No description provided for @forgotPasswordDialogTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تعيين كلمة المرور'**
  String get forgotPasswordDialogTitle;

  /// No description provided for @forgotPasswordDialogBody.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الإلكتروني وسنرسل لك رابطًا لإعادة تعيين كلمة المرور'**
  String get forgotPasswordDialogBody;

  /// No description provided for @sendResetLink.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرابط'**
  String get sendResetLink;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @fieldRequired.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get fieldRequired;

  /// No description provided for @networkUnreachable.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاتصال بالإنترنت، حاول مرة أخرى'**
  String get networkUnreachable;

  /// No description provided for @unexpectedError.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع'**
  String get unexpectedError;

  /// No description provided for @invalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'صيغة البريد الإلكتروني غير صحيحة'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تكون كلمة المرور 8 أحرف على الأقل'**
  String get passwordTooShort;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get passwordsDontMatch;

  /// No description provided for @mustAcceptTerms.
  ///
  /// In ar, this message translates to:
  /// **'يجب الموافقة على الشروط والأحكام'**
  String get mustAcceptTerms;

  /// No description provided for @invalidCredentials.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني أو كلمة المرور غير صحيحة'**
  String get invalidCredentials;

  /// No description provided for @emailAlreadyInUse.
  ///
  /// In ar, this message translates to:
  /// **'هذا البريد الإلكتروني مستخدم بالفعل'**
  String get emailAlreadyInUse;

  /// No description provided for @tooManyRequests.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة جدًا، حاول لاحقًا'**
  String get tooManyRequests;

  /// No description provided for @userDisabled.
  ///
  /// In ar, this message translates to:
  /// **'تم تعطيل هذا الحساب، تواصل مع الدعم'**
  String get userDisabled;

  /// No description provided for @userNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد حساب مرتبط بهذا البريد الإلكتروني'**
  String get userNotFound;

  /// No description provided for @homeSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'بحث عن حساب...'**
  String get homeSearchHint;

  /// No description provided for @homeTabClients.
  ///
  /// In ar, this message translates to:
  /// **'عملاء'**
  String get homeTabClients;

  /// No description provided for @homeTabSuppliers.
  ///
  /// In ar, this message translates to:
  /// **'موردين'**
  String get homeTabSuppliers;

  /// No description provided for @homeTabGeneral.
  ///
  /// In ar, this message translates to:
  /// **'عام'**
  String get homeTabGeneral;

  /// No description provided for @homeAccountsCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد الحسابات'**
  String get homeAccountsCount;

  /// No description provided for @homeTotalBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد الإجمالي'**
  String get homeTotalBalance;

  /// No description provided for @homeTotalCredit.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي له'**
  String get homeTotalCredit;

  /// No description provided for @homeTotalDebit.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي عليه'**
  String get homeTotalDebit;

  /// No description provided for @homeSortNewest.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب: الأحدث'**
  String get homeSortNewest;

  /// No description provided for @homeAddAccount.
  ///
  /// In ar, this message translates to:
  /// **'إضافة حساب'**
  String get homeAddAccount;

  /// No description provided for @homeEmptyAccounts.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حسابات بعد — اضغط \"إضافة حساب\" للبدء'**
  String get homeEmptyAccounts;

  /// No description provided for @homeTransactionsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} عملية'**
  String homeTransactionsCount(int count);

  /// No description provided for @comingSoonMessage.
  ///
  /// In ar, this message translates to:
  /// **'هذه الميزة قيد التطوير حاليًا'**
  String get comingSoonMessage;

  /// No description provided for @drawerAdsRemoval.
  ///
  /// In ar, this message translates to:
  /// **'المزايا وإزالة الإعلانات'**
  String get drawerAdsRemoval;

  /// No description provided for @drawerContactUs.
  ///
  /// In ar, this message translates to:
  /// **'تواصل معنا'**
  String get drawerContactUs;

  /// No description provided for @drawerFreePoints.
  ///
  /// In ar, this message translates to:
  /// **'احصل على نقاط مجانية'**
  String get drawerFreePoints;

  /// No description provided for @drawerPersonalData.
  ///
  /// In ar, this message translates to:
  /// **'البيانات الشخصية'**
  String get drawerPersonalData;

  /// No description provided for @drawerSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get drawerSettings;

  /// No description provided for @drawerAutoBalanceAlerts.
  ///
  /// In ar, this message translates to:
  /// **'إشعارات الرصيد التلقائية'**
  String get drawerAutoBalanceAlerts;

  /// No description provided for @drawerCategories.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات'**
  String get drawerCategories;

  /// No description provided for @categoriesScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة التصنيفات'**
  String get categoriesScreenTitle;

  /// No description provided for @categoryAddTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تصنيف'**
  String get categoryAddTitle;

  /// No description provided for @categoryEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل التصنيف'**
  String get categoryEditTitle;

  /// No description provided for @categoryNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم التصنيف'**
  String get categoryNameLabel;

  /// No description provided for @categoryNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم التصنيف'**
  String get categoryNameRequired;

  /// No description provided for @categoryNameDuplicate.
  ///
  /// In ar, this message translates to:
  /// **'هذا التصنيف موجود مسبقًا'**
  String get categoryNameDuplicate;

  /// No description provided for @categoryDeleteInUse.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن حذف تصنيف يحتوي على حسابات'**
  String get categoryDeleteInUse;

  /// No description provided for @categoryDeleteProtected.
  ///
  /// In ar, this message translates to:
  /// **'هذا التصنيف أساسي ولا يمكن حذفه'**
  String get categoryDeleteProtected;

  /// No description provided for @categoryDeleteLastOne.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يبقى تصنيف واحد على الأقل للحسابات'**
  String get categoryDeleteLastOne;

  /// No description provided for @categoryDeleteConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد حذف هذا التصنيف؟'**
  String get categoryDeleteConfirmBody;

  /// No description provided for @categoryKeepOneVisible.
  ///
  /// In ar, this message translates to:
  /// **'يجب إبقاء تبويب واحد ظاهرًا على الأقل'**
  String get categoryKeepOneVisible;

  /// No description provided for @drawerCurrencies.
  ///
  /// In ar, this message translates to:
  /// **'العملات'**
  String get drawerCurrencies;

  /// No description provided for @currenciesScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة العملات'**
  String get currenciesScreenTitle;

  /// No description provided for @currencyAddTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عملة'**
  String get currencyAddTitle;

  /// No description provided for @currencyEditTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل العملة'**
  String get currencyEditTitle;

  /// No description provided for @currencyNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم العملة'**
  String get currencyNameLabel;

  /// No description provided for @currencyNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم العملة'**
  String get currencyNameRequired;

  /// No description provided for @currencyNameDuplicate.
  ///
  /// In ar, this message translates to:
  /// **'هذه العملة موجودة مسبقًا'**
  String get currencyNameDuplicate;

  /// No description provided for @currencyDeleteInUse.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن حذف عملة لها عمليات مسجّلة'**
  String get currencyDeleteInUse;

  /// No description provided for @currencyDeleteProtected.
  ///
  /// In ar, this message translates to:
  /// **'هذه هي العملة الأساسية ولا يمكن حذفها'**
  String get currencyDeleteProtected;

  /// No description provided for @currencyDeleteConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد حذف هذه العملة؟'**
  String get currencyDeleteConfirmBody;

  /// No description provided for @currencySwitchTooltip.
  ///
  /// In ar, this message translates to:
  /// **'تغيير العملة'**
  String get currencySwitchTooltip;

  /// No description provided for @currencyNoTransactionsHere.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عمليات بهذه العملة'**
  String get currencyNoTransactionsHere;

  /// No description provided for @homeEmptyAccountsInCurrency.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حسابات بهذه العملة'**
  String get homeEmptyAccountsInCurrency;

  /// No description provided for @drawerLocalBackup.
  ///
  /// In ar, this message translates to:
  /// **'حفظ واسترجاع البيانات من الجهاز'**
  String get drawerLocalBackup;

  /// No description provided for @drawerGoogleBackup.
  ///
  /// In ar, this message translates to:
  /// **'حفظ/استرجاع البيانات من جوجل'**
  String get drawerGoogleBackup;

  /// No description provided for @drawerGoogleDriveSync.
  ///
  /// In ar, this message translates to:
  /// **'مزامنة البيانات على جوجل درايف'**
  String get drawerGoogleDriveSync;

  /// No description provided for @drawerSendDatabase.
  ///
  /// In ar, this message translates to:
  /// **'تصدير جميع البيانات'**
  String get drawerSendDatabase;

  /// No description provided for @drawerShareApp.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة التطبيق'**
  String get drawerShareApp;

  /// No description provided for @drawerRateApp.
  ///
  /// In ar, this message translates to:
  /// **'قيّم التطبيق'**
  String get drawerRateApp;

  /// No description provided for @drawerPrivacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get drawerPrivacyPolicy;

  /// No description provided for @drawerSupport.
  ///
  /// In ar, this message translates to:
  /// **'الدعم الفني'**
  String get drawerSupport;

  /// No description provided for @drawerLogout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get drawerLogout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد تسجيل الخروج'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد أنك تريد تسجيل الخروج؟'**
  String get logoutConfirmBody;

  /// No description provided for @addAccountTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة حساب جديد'**
  String get addAccountTitle;

  /// No description provided for @accountNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم الحساب'**
  String get accountNameLabel;

  /// No description provided for @amountLabel.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ'**
  String get amountLabel;

  /// No description provided for @currencyLabel.
  ///
  /// In ar, this message translates to:
  /// **'العملة'**
  String get currencyLabel;

  /// No description provided for @dateLabel.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get dateLabel;

  /// No description provided for @detailsLabel.
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل'**
  String get detailsLabel;

  /// No description provided for @directionCredit.
  ///
  /// In ar, this message translates to:
  /// **'له'**
  String get directionCredit;

  /// No description provided for @directionDebit.
  ///
  /// In ar, this message translates to:
  /// **'عليه'**
  String get directionDebit;

  /// No description provided for @saveButton.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get saveButton;

  /// No description provided for @invalidAmount.
  ///
  /// In ar, this message translates to:
  /// **'أدخل مبلغًا صحيحًا أكبر من صفر'**
  String get invalidAmount;

  /// No description provided for @accountSavedSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الحساب بنجاح'**
  String get accountSavedSuccessMessage;

  /// No description provided for @currencyLocal.
  ///
  /// In ar, this message translates to:
  /// **'محلي'**
  String get currencyLocal;

  /// No description provided for @currencyYER.
  ///
  /// In ar, this message translates to:
  /// **'ريال يمني'**
  String get currencyYER;

  /// No description provided for @currencyUSD.
  ///
  /// In ar, this message translates to:
  /// **'دولار أمريكي'**
  String get currencyUSD;

  /// No description provided for @currencySAR.
  ///
  /// In ar, this message translates to:
  /// **'ريال سعودي'**
  String get currencySAR;

  /// No description provided for @currencyAED.
  ///
  /// In ar, this message translates to:
  /// **'درهم إماراتي'**
  String get currencyAED;

  /// No description provided for @currencyEGP.
  ///
  /// In ar, this message translates to:
  /// **'جنيه مصري'**
  String get currencyEGP;

  /// No description provided for @currencyKWD.
  ///
  /// In ar, this message translates to:
  /// **'دينار كويتي'**
  String get currencyKWD;

  /// No description provided for @categoryLabel.
  ///
  /// In ar, this message translates to:
  /// **'التصنيف'**
  String get categoryLabel;

  /// No description provided for @categoryClient.
  ///
  /// In ar, this message translates to:
  /// **'عميل'**
  String get categoryClient;

  /// No description provided for @categorySupplier.
  ///
  /// In ar, this message translates to:
  /// **'مورد'**
  String get categorySupplier;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد أنك تريد حذف هذا الحساب؟ لا يمكن التراجع عن هذا الإجراء'**
  String get deleteAccountConfirmBody;

  /// No description provided for @delete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get edit;

  /// No description provided for @accountDeletedSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف الحساب بنجاح'**
  String get accountDeletedSuccessMessage;

  /// No description provided for @addTransactionTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عملية'**
  String get addTransactionTitle;

  /// No description provided for @transactionSavedSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ العملية بنجاح'**
  String get transactionSavedSuccessMessage;

  /// No description provided for @noTransactionsYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عمليات بعد'**
  String get noTransactionsYet;

  /// No description provided for @reportsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get reportsTitle;

  /// No description provided for @reportsGeneralSummary.
  ///
  /// In ar, this message translates to:
  /// **'الملخص العام'**
  String get reportsGeneralSummary;

  /// No description provided for @reportsAccountsBreakdown.
  ///
  /// In ar, this message translates to:
  /// **'تفصيل الحسابات'**
  String get reportsAccountsBreakdown;

  /// No description provided for @reportsFilterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get reportsFilterAll;

  /// No description provided for @reportsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات لعرضها في التقرير'**
  String get reportsEmpty;

  /// No description provided for @reportsOpenTooltip.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get reportsOpenTooltip;

  /// No description provided for @reportBalanceHeader.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد'**
  String get reportBalanceHeader;

  /// No description provided for @reportEntriesHeader.
  ///
  /// In ar, this message translates to:
  /// **'عدد العمليات'**
  String get reportEntriesHeader;

  /// No description provided for @reportStatusHeader.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get reportStatusHeader;

  /// No description provided for @exportFailedMessage.
  ///
  /// In ar, this message translates to:
  /// **'فشل التصدير، حاول مرة أخرى'**
  String get exportFailedMessage;

  /// No description provided for @switchToLightMode.
  ///
  /// In ar, this message translates to:
  /// **'التبديل للوضع الفاتح'**
  String get switchToLightMode;

  /// No description provided for @switchToDarkMode.
  ///
  /// In ar, this message translates to:
  /// **'التبديل للوضع الداكن'**
  String get switchToDarkMode;

  /// No description provided for @saveAndExit.
  ///
  /// In ar, this message translates to:
  /// **'حفظ وخروج'**
  String get saveAndExit;

  /// No description provided for @saveAndAddAnother.
  ///
  /// In ar, this message translates to:
  /// **'حفظ وإضافة عملية جديدة'**
  String get saveAndAddAnother;

  /// No description provided for @voiceRecordingTitle.
  ///
  /// In ar, this message translates to:
  /// **'جار التسجيل'**
  String get voiceRecordingTitle;

  /// No description provided for @personalDataLogoLabel.
  ///
  /// In ar, this message translates to:
  /// **'الشعار'**
  String get personalDataLogoLabel;

  /// No description provided for @personalDataChangeLogo.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الشعار'**
  String get personalDataChangeLogo;

  /// No description provided for @personalDataDeleteLogo.
  ///
  /// In ar, this message translates to:
  /// **'حذف الشعار'**
  String get personalDataDeleteLogo;

  /// No description provided for @nameArLabel.
  ///
  /// In ar, this message translates to:
  /// **'الإسم (عربي)'**
  String get nameArLabel;

  /// No description provided for @nameEnLabel.
  ///
  /// In ar, this message translates to:
  /// **'الإسم (إنجليزي)'**
  String get nameEnLabel;

  /// No description provided for @addressArLabel.
  ///
  /// In ar, this message translates to:
  /// **'العنوان (عربي)'**
  String get addressArLabel;

  /// No description provided for @addressEnLabel.
  ///
  /// In ar, this message translates to:
  /// **'العنوان (إنجليزي)'**
  String get addressEnLabel;

  /// No description provided for @personalDataAddSignature.
  ///
  /// In ar, this message translates to:
  /// **'إضافة توقيع'**
  String get personalDataAddSignature;

  /// No description provided for @personalDataChooseStamp.
  ///
  /// In ar, this message translates to:
  /// **'اختيار الختم'**
  String get personalDataChooseStamp;

  /// No description provided for @personalDataSavedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ البيانات بنجاح'**
  String get personalDataSavedMessage;

  /// No description provided for @signatureScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'التوقيع'**
  String get signatureScreenTitle;

  /// No description provided for @signaturePromptLabel.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء التوقيع هنا'**
  String get signaturePromptLabel;

  /// No description provided for @signatureRetryLabel.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get signatureRetryLabel;

  /// No description provided for @signatureEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء رسم التوقيع أولًا'**
  String get signatureEmptyMessage;

  /// No description provided for @voiceStartListening.
  ///
  /// In ar, this message translates to:
  /// **'اضغط لبدء التسجيل'**
  String get voiceStartListening;

  /// No description provided for @voiceListening.
  ///
  /// In ar, this message translates to:
  /// **'جاري الاستماع…'**
  String get voiceListening;

  /// No description provided for @voiceProcessing.
  ///
  /// In ar, this message translates to:
  /// **'جاري فهم كلامك…'**
  String get voiceProcessing;

  /// No description provided for @voiceConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد البيانات'**
  String get voiceConfirmTitle;

  /// No description provided for @voiceConfirmQuestion.
  ///
  /// In ar, this message translates to:
  /// **'هل هذه البيانات صحيحة؟'**
  String get voiceConfirmQuestion;

  /// No description provided for @voiceConfirm.
  ///
  /// In ar, this message translates to:
  /// **'نعم، احفظ'**
  String get voiceConfirm;

  /// No description provided for @voiceEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get voiceEdit;

  /// No description provided for @voiceRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get voiceRetry;

  /// No description provided for @voiceSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ العملية بنجاح'**
  String get voiceSaved;

  /// No description provided for @voiceNeedAccount.
  ///
  /// In ar, this message translates to:
  /// **'لم أتعرف على اسم حساب مطابق. اختر حسابًا أو أعد المحاولة.'**
  String get voiceNeedAccount;

  /// No description provided for @voiceNeedAmount.
  ///
  /// In ar, this message translates to:
  /// **'لم أتعرف على مبلغ صحيح. قل المبلغ ثم أعد المحاولة.'**
  String get voiceNeedAmount;

  /// No description provided for @voiceNeedDirection.
  ///
  /// In ar, this message translates to:
  /// **'لم أتعرف على نوع العملية. اختر \"له\" أو \"عليه\".'**
  String get voiceNeedDirection;

  /// No description provided for @voiceNeedFullAccountName.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يتكون اسم الحساب من اسمين على الأقل (الاسم الأول واسم العائلة). من فضلك قل اسم الحساب بوضوح.'**
  String get voiceNeedFullAccountName;

  /// No description provided for @voiceCurrencyUnsupported.
  ///
  /// In ar, this message translates to:
  /// **'هذه العملة غير مدعومة حاليًا. من فضلك قل عملة مدعومة (مثل ريال يمني، سعودي، دولار، درهم، جنيه، أو دينار) ثم أعد المحاولة.'**
  String get voiceCurrencyUnsupported;

  /// No description provided for @voiceNoSpeechCaptured.
  ///
  /// In ar, this message translates to:
  /// **'لم ألتقط أي صوت. تحدث بوضوح بالقرب من الميكروفون ثم أعد المحاولة.'**
  String get voiceNoSpeechCaptured;

  /// No description provided for @voiceTranscriptLabel.
  ///
  /// In ar, this message translates to:
  /// **'ما تم سماعه'**
  String get voiceTranscriptLabel;

  /// No description provided for @voiceBluetoothConnecting.
  ///
  /// In ar, this message translates to:
  /// **'جاري الاتصال بسماعة البلوتوث…'**
  String get voiceBluetoothConnecting;

  /// No description provided for @voiceBluetoothConnected.
  ///
  /// In ar, this message translates to:
  /// **'تم الاتصال بسماعة البلوتوث'**
  String get voiceBluetoothConnected;

  /// No description provided for @voiceBluetoothWaitingWakeWord.
  ///
  /// In ar, this message translates to:
  /// **'في انتظار كلمة «ديوني»'**
  String get voiceBluetoothWaitingWakeWord;

  /// No description provided for @voiceBluetoothWakeWordDetected.
  ///
  /// In ar, this message translates to:
  /// **'تم اكتشاف كلمة «ديوني»'**
  String get voiceBluetoothWakeWordDetected;

  /// No description provided for @voiceBluetoothListeningCommand.
  ///
  /// In ar, this message translates to:
  /// **'الاستماع للأمر…'**
  String get voiceBluetoothListeningCommand;

  /// No description provided for @voiceBluetoothDisconnected.
  ///
  /// In ar, this message translates to:
  /// **'انقطع اتصال البلوتوث'**
  String get voiceBluetoothDisconnected;

  /// No description provided for @voiceBtActivatingTitle.
  ///
  /// In ar, this message translates to:
  /// **'جاري تفعيل وضع البلوتوث…'**
  String get voiceBtActivatingTitle;

  /// No description provided for @voiceBtSearchingSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'جاري البحث عن سماعة بلوتوث متاحة والاتصال بها'**
  String get voiceBtSearchingSubtitle;

  /// No description provided for @voiceBtPairingHint.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من أن السماعة قريبة من الهاتف وفي وضع الاقتران إذا لم تكن متصلة مسبقًا.'**
  String get voiceBtPairingHint;

  /// No description provided for @voiceBtStepInit.
  ///
  /// In ar, this message translates to:
  /// **'التهيئة'**
  String get voiceBtStepInit;

  /// No description provided for @voiceBtStepConnect.
  ///
  /// In ar, this message translates to:
  /// **'الاتصال'**
  String get voiceBtStepConnect;

  /// No description provided for @voiceBtStepSearching.
  ///
  /// In ar, this message translates to:
  /// **'جاري البحث'**
  String get voiceBtStepSearching;

  /// No description provided for @voiceBtConnectedTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم الاتصال بالسماعة'**
  String get voiceBtConnectedTitle;

  /// No description provided for @voiceBtConnectedSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تم الاتصال بنجاح، والآن في وضع الاستماع المستمر'**
  String get voiceBtConnectedSubtitle;

  /// No description provided for @voiceBtConnectedBadge.
  ///
  /// In ar, this message translates to:
  /// **'متصل'**
  String get voiceBtConnectedBadge;

  /// No description provided for @voiceBtWakeWaiting.
  ///
  /// In ar, this message translates to:
  /// **'في انتظار كلمة التنبيه'**
  String get voiceBtWakeWaiting;

  /// No description provided for @voiceBtWakeHeard.
  ///
  /// In ar, this message translates to:
  /// **'تم سماع كلمة التنبيه'**
  String get voiceBtWakeHeard;

  /// No description provided for @voiceBtWakeWaitingHint.
  ///
  /// In ar, this message translates to:
  /// **'سيتم الاستماع إلى كلمة التنبيه عبر السماعة وفي الخلفية حتى تنطق بها.'**
  String get voiceBtWakeWaitingHint;

  /// No description provided for @voiceBtReadyNow.
  ///
  /// In ar, this message translates to:
  /// **'تفضل، أنا مستعد، تحدث الآن'**
  String get voiceBtReadyNow;

  /// No description provided for @voiceBtStop.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف وضع البلوتوث'**
  String get voiceBtStop;

  /// No description provided for @voiceBtStopTip.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك إيقاف وضع البلوتوث في أي وقت من خلال الزر أعلاه.'**
  String get voiceBtStopTip;

  /// No description provided for @voiceBtDeviceUnknown.
  ///
  /// In ar, this message translates to:
  /// **'سماعة بلوتوث'**
  String get voiceBtDeviceUnknown;

  /// No description provided for @voiceBtOffTitle.
  ///
  /// In ar, this message translates to:
  /// **'البلوتوث مغلق'**
  String get voiceBtOffTitle;

  /// No description provided for @voiceBtOffBody.
  ///
  /// In ar, this message translates to:
  /// **'فعّل البلوتوث من إعدادات الهاتف ثم عد إلى هنا وأعد المحاولة.'**
  String get voiceBtOffBody;

  /// No description provided for @voiceBtNotFoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على سماعة'**
  String get voiceBtNotFoundTitle;

  /// No description provided for @voiceBtNotFoundBody.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من تشغيل السماعة وقربها من الهاتف وأنها مقترنة به، ثم أعد المحاولة.'**
  String get voiceBtNotFoundBody;

  /// No description provided for @voiceBtDroppedTitle.
  ///
  /// In ar, this message translates to:
  /// **'انقطع الاتصال بالسماعة'**
  String get voiceBtDroppedTitle;

  /// No description provided for @voiceBtDroppedBody.
  ///
  /// In ar, this message translates to:
  /// **'ربما ابتعدت السماعة أو انطفأت. سيعود الاتصال تلقائيًا فور رجوعها، أو يمكنك إعادة المحاولة الآن.'**
  String get voiceBtDroppedBody;

  /// No description provided for @voiceBtOpenSettings.
  ///
  /// In ar, this message translates to:
  /// **'فتح إعدادات البلوتوث'**
  String get voiceBtOpenSettings;

  /// No description provided for @voiceBluetoothRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get voiceBluetoothRetry;

  /// No description provided for @voiceNoSpeechPermission.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الوصول إلى الميكروفون أو التعرف على الكلام.'**
  String get voiceNoSpeechPermission;

  /// No description provided for @voiceNetworkError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاتصال بالشبكة أثناء التعرف على الصوت.'**
  String get voiceNetworkError;

  /// No description provided for @voiceRecognitionError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فهم الصوت، حاول التحدث بوضوح مرة أخرى.'**
  String get voiceRecognitionError;

  /// No description provided for @voiceAudioUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'ملف التسجيل غير متوفر على هذا الجهاز'**
  String get voiceAudioUnavailable;

  /// No description provided for @voiceDirectionLabel.
  ///
  /// In ar, this message translates to:
  /// **'النوع'**
  String get voiceDirectionLabel;

  /// No description provided for @voiceAccountLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get voiceAccountLabel;

  /// No description provided for @voiceAccountWillBeCreated.
  ///
  /// In ar, this message translates to:
  /// **'سيتم إنشاء حساب جديد بهذا الاسم'**
  String get voiceAccountWillBeCreated;

  /// No description provided for @voiceRecordingDuration.
  ///
  /// In ar, this message translates to:
  /// **'مدة التسجيل: {seconds} ث'**
  String voiceRecordingDuration(int seconds);

  /// No description provided for @voiceUseAppLanguage.
  ///
  /// In ar, this message translates to:
  /// **'لغة التعرف: العربية'**
  String get voiceUseAppLanguage;

  /// No description provided for @voiceConfirmationListening.
  ///
  /// In ar, this message translates to:
  /// **'جاري الاستماع لتأكيدك…'**
  String get voiceConfirmationListening;

  /// No description provided for @voiceConfirmationHint.
  ///
  /// In ar, this message translates to:
  /// **'قل «نعم» للحفظ أو «تعديل» لإعادة الأمر'**
  String get voiceConfirmationHint;

  /// No description provided for @voiceConfirmationNotUnderstood.
  ///
  /// In ar, this message translates to:
  /// **'لم أفهم التأكيد. قل «نعم» أو «تعديل».'**
  String get voiceConfirmationNotUnderstood;

  /// No description provided for @voiceContinueSpeakingHint.
  ///
  /// In ar, this message translates to:
  /// **'استمر في التحدث'**
  String get voiceContinueSpeakingHint;

  /// No description provided for @voiceIdleSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تحدث وستقوم بتحويل كلامك إلى نص'**
  String get voiceIdleSubtitle;

  /// No description provided for @voiceInfoTitle.
  ///
  /// In ar, this message translates to:
  /// **'عن التسجيل الصوتي'**
  String get voiceInfoTitle;

  /// No description provided for @voiceInfoBody.
  ///
  /// In ar, this message translates to:
  /// **'اضغط ضغطة قصيرة على الميكروفون لتسجيل عملية مباشرة بصوتك. اضغط مطولًا لتفعيل وضع سماعة البلوتوث، حيث يستمع التطبيق لكلمة التنبيه \"ديوني\" قبل تسجيل أي أمر.'**
  String get voiceInfoBody;

  /// No description provided for @voiceLanguageArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get voiceLanguageArabic;

  /// No description provided for @voiceLanguageEnglish.
  ///
  /// In ar, this message translates to:
  /// **'الإنجليزية'**
  String get voiceLanguageEnglish;

  /// No description provided for @voicePauseAction.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف مؤقت'**
  String get voicePauseAction;

  /// No description provided for @voicePausedHint.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك متابعة التسجيل'**
  String get voicePausedHint;

  /// No description provided for @voicePausedTitle.
  ///
  /// In ar, this message translates to:
  /// **'متوقف مؤقتًا'**
  String get voicePausedTitle;

  /// No description provided for @voicePreparing.
  ///
  /// In ar, this message translates to:
  /// **'جاري التحضير…'**
  String get voicePreparing;

  /// No description provided for @voiceRecordAnother.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل عملية جديدة'**
  String get voiceRecordAnother;

  /// No description provided for @voiceRecordingResumedTitle.
  ///
  /// In ar, this message translates to:
  /// **'جار التسجيل مجددًا'**
  String get voiceRecordingResumedTitle;

  /// No description provided for @voiceRecordingTimerIdleLabel.
  ///
  /// In ar, this message translates to:
  /// **'مؤقت التسجيل'**
  String get voiceRecordingTimerIdleLabel;

  /// No description provided for @voiceResumeAction.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get voiceResumeAction;

  /// No description provided for @voiceSavingHint.
  ///
  /// In ar, this message translates to:
  /// **'يتم حفظ البيانات الآن'**
  String get voiceSavingHint;

  /// No description provided for @reportsSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get reportsSheetTitle;

  /// No description provided for @reportTypeTotalAmounts.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي المبالغ'**
  String get reportTypeTotalAmounts;

  /// No description provided for @reportTypeAllAmountsDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل جميع المبالغ'**
  String get reportTypeAllAmountsDetails;

  /// No description provided for @reportTypeMonthlyTotals.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي المبالغ شهرياً'**
  String get reportTypeMonthlyTotals;

  /// No description provided for @reportTypeCategoryAndCurrencyTotals.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي التصنيفات والعملات'**
  String get reportTypeCategoryAndCurrencyTotals;

  /// No description provided for @reportTypeMonthlyDetailsCurrentCategory.
  ///
  /// In ar, this message translates to:
  /// **'تفصيلي المبالغ شهرياً للتصنيف الحالي'**
  String get reportTypeMonthlyDetailsCurrentCategory;

  /// No description provided for @reportTypeStatement.
  ///
  /// In ar, this message translates to:
  /// **'تقرير كشف الحساب'**
  String get reportTypeStatement;

  /// No description provided for @reportTypeMonthlyStatement.
  ///
  /// In ar, this message translates to:
  /// **'تقرير كشف حساب شهري'**
  String get reportTypeMonthlyStatement;

  /// No description provided for @reportTypeStatementAllCurrencies.
  ///
  /// In ar, this message translates to:
  /// **'تقرير كشف حساب شامل لكل العملات'**
  String get reportTypeStatementAllCurrencies;

  /// No description provided for @reportShowSortOptions.
  ///
  /// In ar, this message translates to:
  /// **'إظهار خيارات ترتيب التقرير'**
  String get reportShowSortOptions;

  /// No description provided for @reportSetDateRange.
  ///
  /// In ar, this message translates to:
  /// **'تحديد تاريخ الفترة'**
  String get reportSetDateRange;

  /// No description provided for @reportSortSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'طريقة ترتيب التقرير'**
  String get reportSortSheetTitle;

  /// No description provided for @reportSortDateAsc.
  ///
  /// In ar, this message translates to:
  /// **'تصاعدي حسب تاريخ العمليات'**
  String get reportSortDateAsc;

  /// No description provided for @reportSortDateDesc.
  ///
  /// In ar, this message translates to:
  /// **'تنازلي حسب تاريخ العمليات'**
  String get reportSortDateDesc;

  /// No description provided for @reportSortBalanceAsc.
  ///
  /// In ar, this message translates to:
  /// **'تصاعدي حسب الرصيد'**
  String get reportSortBalanceAsc;

  /// No description provided for @reportSortBalanceDesc.
  ///
  /// In ar, this message translates to:
  /// **'تنازلي حسب الرصيد'**
  String get reportSortBalanceDesc;

  /// No description provided for @reportSortNameAsc.
  ///
  /// In ar, this message translates to:
  /// **'تصاعدي حسب إسم الحساب'**
  String get reportSortNameAsc;

  /// No description provided for @reportSortNameDesc.
  ///
  /// In ar, this message translates to:
  /// **'تنازلي حسب إسم الحساب'**
  String get reportSortNameDesc;

  /// No description provided for @reportShareFormatTitle.
  ///
  /// In ar, this message translates to:
  /// **'نوع ملف المشاركة'**
  String get reportShareFormatTitle;

  /// No description provided for @reportShareFormatExcel.
  ///
  /// In ar, this message translates to:
  /// **'إكسل'**
  String get reportShareFormatExcel;

  /// No description provided for @reportShareFormatPdf.
  ///
  /// In ar, this message translates to:
  /// **'بي دي إف'**
  String get reportShareFormatPdf;

  /// No description provided for @reportFeatureNotReadyMessage.
  ///
  /// In ar, this message translates to:
  /// **'هذا النوع من التقارير قيد التطوير حاليًا'**
  String get reportFeatureNotReadyMessage;

  /// No description provided for @voiceScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'التسجيل الصوتي'**
  String get voiceScreenTitle;

  /// No description provided for @voiceShortPressHint.
  ///
  /// In ar, this message translates to:
  /// **'تحدث الآن بوضوح'**
  String get voiceShortPressHint;

  /// No description provided for @voiceLongPressHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط مطولًا لوضع سماعة البلوتوث'**
  String get voiceLongPressHint;

  /// No description provided for @imageOptionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'خيارات الصورة'**
  String get imageOptionsTitle;

  /// No description provided for @imageSourceCamera.
  ///
  /// In ar, this message translates to:
  /// **'الكاميرا'**
  String get imageSourceCamera;

  /// No description provided for @imageSourceGallery.
  ///
  /// In ar, this message translates to:
  /// **'المعرض'**
  String get imageSourceGallery;

  /// No description provided for @confirm.
  ///
  /// In ar, this message translates to:
  /// **'موافق'**
  String get confirm;

  /// No description provided for @calculatorTitle.
  ///
  /// In ar, this message translates to:
  /// **'الآلة الحاسبة'**
  String get calculatorTitle;

  /// No description provided for @calculatorApply.
  ///
  /// In ar, this message translates to:
  /// **'استخدام النتيجة'**
  String get calculatorApply;

  /// No description provided for @editTransactionTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل عملية'**
  String get editTransactionTitle;

  /// No description provided for @transactionUpdatedSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم تعديل العملية بنجاح'**
  String get transactionUpdatedSuccessMessage;

  /// No description provided for @transactionDeletedSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف العملية بنجاح'**
  String get transactionDeletedSuccessMessage;

  /// No description provided for @deleteTransactionConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف العملية'**
  String get deleteTransactionConfirmTitle;

  /// No description provided for @deleteTransactionConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد أنك تريد حذف هذه العملية؟ لا يمكن التراجع عن هذا الإجراء'**
  String get deleteTransactionConfirmBody;

  /// No description provided for @shareAction.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة'**
  String get shareAction;

  /// No description provided for @transferAction.
  ///
  /// In ar, this message translates to:
  /// **'تحويل'**
  String get transferAction;

  /// No description provided for @selectOne.
  ///
  /// In ar, this message translates to:
  /// **'تحديد'**
  String get selectOne;

  /// No description provided for @selectAllAction.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل'**
  String get selectAllAction;

  /// No description provided for @selectedCountLabel.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديد {count}'**
  String selectedCountLabel(int count);

  /// No description provided for @deleteSelectedAccountsConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد أنك تريد حذف الحسابات المحددة؟ لا يمكن التراجع عن هذا الإجراء'**
  String get deleteSelectedAccountsConfirmBody;

  /// No description provided for @deleteSelectedTransactionsConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد أنك تريد حذف العمليات المحددة؟ لا يمكن التراجع عن هذا الإجراء'**
  String get deleteSelectedTransactionsConfirmBody;

  /// No description provided for @editAccountTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الحساب'**
  String get editAccountTitle;

  /// No description provided for @accountUpdatedSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم تعديل الحساب بنجاح'**
  String get accountUpdatedSuccessMessage;

  /// No description provided for @transactionSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'بحث بالمبلغ أو التاريخ أو التفاصيل'**
  String get transactionSearchHint;

  /// No description provided for @callAction.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get callAction;

  /// No description provided for @callFailedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح تطبيق الهاتف'**
  String get callFailedMessage;

  /// No description provided for @contactPickFailedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح جهات الاتصال'**
  String get contactPickFailedMessage;

  /// No description provided for @accountNameMustBeTwoWords.
  ///
  /// In ar, this message translates to:
  /// **'أدخل الاسم الأول واسم العائلة على الأقل'**
  String get accountNameMustBeTwoWords;

  /// No description provided for @attachmentRotateAction.
  ///
  /// In ar, this message translates to:
  /// **'تدوير'**
  String get attachmentRotateAction;

  /// No description provided for @attachmentPresentLabel.
  ///
  /// In ar, this message translates to:
  /// **'(يوجد مرفق)'**
  String get attachmentPresentLabel;

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navVoice.
  ///
  /// In ar, this message translates to:
  /// **'صوتي'**
  String get navVoice;

  /// No description provided for @searchNoResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج مطابقة للبحث'**
  String get searchNoResults;

  /// No description provided for @accountNameAlreadyExists.
  ///
  /// In ar, this message translates to:
  /// **'هذا الاسم مستخدم بالفعل لحساب آخر'**
  String get accountNameAlreadyExists;

  /// No description provided for @accountNameFullHint.
  ///
  /// In ar, this message translates to:
  /// **'اسم الحساب الكامل (الاسم الأول واسم العائلة)'**
  String get accountNameFullHint;

  /// No description provided for @contactPermissionDeniedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تعذر الوصول إلى جهات الاتصال — تحقق من صلاحيات التطبيق'**
  String get contactPermissionDeniedMessage;

  /// No description provided for @localBackupScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي المحلي'**
  String get localBackupScreenTitle;

  /// No description provided for @localBackupExplanation.
  ///
  /// In ar, this message translates to:
  /// **'تُنشئ نسخة احتياطية مشفّرة بكلمة مرور تختارها، تشمل كل الحسابات والعمليات والبيانات الشخصية، وتُحفظ تلقائيًا داخل مجلد \"ديوني\" في مجلد التنزيلات على جهازك. ملاحظة: ملفات التسجيلات الصوتية نفسها لا تُضمَّن، فقط نص العملية المرتبط بها.'**
  String get localBackupExplanation;

  /// No description provided for @localBackupNeverLabel.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نسخة احتياطية بعد'**
  String get localBackupNeverLabel;

  /// No description provided for @localBackupLastLabel.
  ///
  /// In ar, this message translates to:
  /// **'آخر نسخة احتياطية: {date}'**
  String localBackupLastLabel(String date);

  /// No description provided for @localBackupCreateButton.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء نسخة احتياطية الآن'**
  String get localBackupCreateButton;

  /// No description provided for @localBackupSetPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'كلمة مرور النسخة الاحتياطية'**
  String get localBackupSetPasswordTitle;

  /// No description provided for @localBackupSetPasswordHint.
  ///
  /// In ar, this message translates to:
  /// **'تُستخدم هذه الكلمة لتشفير الملف — احفظها جيدًا، فلن تتمكن من استعادة البيانات بدونها'**
  String get localBackupSetPasswordHint;

  /// No description provided for @localBackupPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get localBackupPasswordLabel;

  /// No description provided for @localBackupConfirmPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get localBackupConfirmPasswordLabel;

  /// No description provided for @localBackupPasswordTooShort.
  ///
  /// In ar, this message translates to:
  /// **'يجب ألا تقل كلمة المرور عن 5 أحرف أو أرقام'**
  String get localBackupPasswordTooShort;

  /// No description provided for @localBackupPasswordsDontMatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get localBackupPasswordsDontMatch;

  /// No description provided for @localBackupSavedToDownloadsMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء النسخة الاحتياطية وحفظها في مجلد ديوني بالتنزيلات'**
  String get localBackupSavedToDownloadsMessage;

  /// No description provided for @localBackupSavedToAppFolderMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء النسخة الاحتياطية، لكن تعذّر الوصول لمجلد التنزيلات على هذا الجهاز فحُفظت داخل مساحة التطبيق الخاصة — استخدم زر المشاركة لنقلها لأي مكان تريده'**
  String get localBackupSavedToAppFolderMessage;

  /// No description provided for @localBackupShareLastTooltip.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة آخر نسخة احتياطية'**
  String get localBackupShareLastTooltip;

  /// No description provided for @localBackupRestoreButton.
  ///
  /// In ar, this message translates to:
  /// **'استعادة من ملف'**
  String get localBackupRestoreButton;

  /// No description provided for @localBackupRestoreConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'استعادة نسخة احتياطية'**
  String get localBackupRestoreConfirmTitle;

  /// No description provided for @localBackupModeMerge.
  ///
  /// In ar, this message translates to:
  /// **'دمج مع البيانات الحالية'**
  String get localBackupModeMerge;

  /// No description provided for @localBackupModeMergeHint.
  ///
  /// In ar, this message translates to:
  /// **'يضيف أو يحدّث فقط — لن يُحذف أي شيء من بياناتك الحالية'**
  String get localBackupModeMergeHint;

  /// No description provided for @localBackupModeReplace.
  ///
  /// In ar, this message translates to:
  /// **'استبدال كل البيانات'**
  String get localBackupModeReplace;

  /// No description provided for @localBackupModeReplaceHint.
  ///
  /// In ar, this message translates to:
  /// **'يحذف كل حساباتك وعملياتك الحالية نهائيًا ثم يستعيد محتوى الملف فقط — لا يمكن التراجع عن هذا'**
  String get localBackupModeReplaceHint;

  /// No description provided for @localBackupRestoredSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تمت استعادة البيانات بنجاح'**
  String get localBackupRestoredSuccessMessage;

  /// No description provided for @localBackupInvalidFileMessage.
  ///
  /// In ar, this message translates to:
  /// **'هذا الملف ليس نسخة احتياطية صالحة من ديوني'**
  String get localBackupInvalidFileMessage;

  /// No description provided for @localBackupIncompatibleMessage.
  ///
  /// In ar, this message translates to:
  /// **'هذه النسخة الاحتياطية من إصدار أحدث من التطبيق ولا يمكن استعادتها هنا'**
  String get localBackupIncompatibleMessage;

  /// No description provided for @localBackupWrongPasswordMessage.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور غير صحيحة'**
  String get localBackupWrongPasswordMessage;

  /// No description provided for @driveBackupScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطي إلى جوجل درايف'**
  String get driveBackupScreenTitle;

  /// No description provided for @driveBackupExplanation.
  ///
  /// In ar, this message translates to:
  /// **'يحتفظ التطبيق تلقائيًا بآخر 7 نسخ يومية من بياناتك على Google Drive الخاص بك، بمعزل عن المزامنة المعتادة — هذه نقاط استعادة تاريخية للحماية من الحذف أو التلف، وليست وسيلة مزامنة بين أجهزتك.'**
  String get driveBackupExplanation;

  /// No description provided for @driveBackupStatusLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get driveBackupStatusLabel;

  /// No description provided for @driveBackupStatusEnabled.
  ///
  /// In ar, this message translates to:
  /// **'مفعّل'**
  String get driveBackupStatusEnabled;

  /// No description provided for @driveBackupStatusNeedsAccount.
  ///
  /// In ar, this message translates to:
  /// **'يتطلب ربط حساب جوجل'**
  String get driveBackupStatusNeedsAccount;

  /// No description provided for @driveBackupLastSuccessLabel.
  ///
  /// In ar, this message translates to:
  /// **'آخر نسخة ناجحة'**
  String get driveBackupLastSuccessLabel;

  /// No description provided for @driveBackupTodayLabel.
  ///
  /// In ar, this message translates to:
  /// **'النسخة الحالية'**
  String get driveBackupTodayLabel;

  /// No description provided for @driveBackupTodayReady.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get driveBackupTodayReady;

  /// No description provided for @driveBackupConnectButton.
  ///
  /// In ar, this message translates to:
  /// **'ربط حساب جوجل'**
  String get driveBackupConnectButton;

  /// No description provided for @driveBackupSaveNowButton.
  ///
  /// In ar, this message translates to:
  /// **'حفظ نسخة احتياطية الآن'**
  String get driveBackupSaveNowButton;

  /// No description provided for @driveBackupSavedSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ النسخة الاحتياطية بنجاح'**
  String get driveBackupSavedSuccessMessage;

  /// No description provided for @driveBackupRestoreButton.
  ///
  /// In ar, this message translates to:
  /// **'استعادة نسخة احتياطية'**
  String get driveBackupRestoreButton;

  /// No description provided for @driveBackupNoAccountMessage.
  ///
  /// In ar, this message translates to:
  /// **'يتطلب هذا ربط حساب جوجل أولًا'**
  String get driveBackupNoAccountMessage;

  /// No description provided for @driveBackupListTitle.
  ///
  /// In ar, this message translates to:
  /// **'النسخ الاحتياطية على درايف'**
  String get driveBackupListTitle;

  /// No description provided for @driveBackupListEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نسخ احتياطية على درايف بعد'**
  String get driveBackupListEmpty;

  /// No description provided for @driveBackupTypeDaily.
  ///
  /// In ar, this message translates to:
  /// **'نسخة يومية'**
  String get driveBackupTypeDaily;

  /// No description provided for @driveBackupTypeManual.
  ///
  /// In ar, this message translates to:
  /// **'نسخة يدوية'**
  String get driveBackupTypeManual;

  /// No description provided for @voiceModelDownloadingHint.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تحميل نموذج التعرف الصوتي العربي لأول مرة (~300 ميجابايت) — بعدها سيعمل الأمر الصوتي بلا إنترنت نهائيًا'**
  String get voiceModelDownloadingHint;

  /// No description provided for @voiceModelExtracting.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تجهيز نموذج التعرف الصوتي، لحظات...'**
  String get voiceModelExtracting;

  /// No description provided for @voiceModelDownloadFailedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تجهيز نموذج التعرف الصوتي. التفاصيل أدناه — أعد المحاولة (سيُكمل تلقائيًا من حيث توقف، ولن يعيد التنزيل من الصفر)'**
  String get voiceModelDownloadFailedMessage;

  /// No description provided for @whisperPickTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر دقة التعرف الصوتي'**
  String get whisperPickTitle;

  /// No description provided for @whisperPickBody.
  ///
  /// In ar, this message translates to:
  /// **'يُحمَّل النموذج مرة واحدة فقط، ثم يعمل الأمر الصوتي بلا إنترنت.'**
  String get whisperPickBody;

  /// No description provided for @whisperOptionBalancedTitle.
  ///
  /// In ar, this message translates to:
  /// **'متوازن'**
  String get whisperOptionBalancedTitle;

  /// No description provided for @whisperOptionBalancedSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حجمه نحو 190 ميجابايت — أسرع في الفهم'**
  String get whisperOptionBalancedSubtitle;

  /// No description provided for @whisperOptionAccurateTitle.
  ///
  /// In ar, this message translates to:
  /// **'دقيق'**
  String get whisperOptionAccurateTitle;

  /// No description provided for @whisperOptionFastTitle.
  ///
  /// In ar, this message translates to:
  /// **'سريع'**
  String get whisperOptionFastTitle;

  /// No description provided for @whisperOptionFastSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حجمه نحو 60 ميجابايت — الأسرع بفارق كبير لكنه أقل دقة في العربية'**
  String get whisperOptionFastSubtitle;

  /// No description provided for @whisperOptionArabicFastTitle.
  ///
  /// In ar, this message translates to:
  /// **'عربي سريع (موصى به من المطوّر)'**
  String get whisperOptionArabicFastTitle;

  /// No description provided for @whisperOptionArabicFastSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حجمه نحو 166 ميجابايت — نموذج NVIDIA FastConformer المصمّم للعربية (CC-BY-4.0). جرّبه وقارنه بغيره'**
  String get whisperOptionArabicFastSubtitle;

  /// No description provided for @whisperOptionAccurateSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حجمه نحو 540 ميجابايت — أدق لكنه أبطأ، ويناسب الهاتف القوي'**
  String get whisperOptionAccurateSubtitle;

  /// No description provided for @whisperDownloadingHint.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تحميل نموذج التعرف الصوتي (مرة واحدة فقط) — بعدها يعمل الأمر الصوتي بلا إنترنت'**
  String get whisperDownloadingHint;

  /// No description provided for @voiceRecognitionModeTitle.
  ///
  /// In ar, this message translates to:
  /// **'طريقة التعرف الصوتي'**
  String get voiceRecognitionModeTitle;

  /// No description provided for @voiceRecognitionModeLocal.
  ///
  /// In ar, this message translates to:
  /// **'محلي'**
  String get voiceRecognitionModeLocal;

  /// No description provided for @voiceRecognitionModeCloud.
  ///
  /// In ar, this message translates to:
  /// **'سحابي'**
  String get voiceRecognitionModeCloud;

  /// No description provided for @generalSettingsDefaultCategoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديد التصنيف الافتراضي عند إضافة حساب جديد'**
  String get generalSettingsDefaultCategoryTitle;

  /// No description provided for @generalSettingsKeepLastCategory.
  ///
  /// In ar, this message translates to:
  /// **'الاحتفاظ بآخر تصنيف'**
  String get generalSettingsKeepLastCategory;

  /// No description provided for @generalSettingsDefaultCurrencyTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديد العملة الافتراضية عند إضافة حساب أو عملية جديدة'**
  String get generalSettingsDefaultCurrencyTitle;

  /// No description provided for @generalSettingsKeepLastCurrency.
  ///
  /// In ar, this message translates to:
  /// **'الاحتفاظ بآخر عملة'**
  String get generalSettingsKeepLastCurrency;

  /// No description provided for @whisperModelsTitle.
  ///
  /// In ar, this message translates to:
  /// **'نماذج التعرف المحلي'**
  String get whisperModelsTitle;

  /// No description provided for @whisperModelsHint.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك تنزيل أي نموذج في أي وقت، والتبديل بينها، وحذف ما لا تحتاجه لتوفير المساحة.'**
  String get whisperModelsHint;

  /// No description provided for @whisperModelActive.
  ///
  /// In ar, this message translates to:
  /// **'قيد الاستخدام'**
  String get whisperModelActive;

  /// No description provided for @whisperModelInstalled.
  ///
  /// In ar, this message translates to:
  /// **'محمَّل على الجهاز'**
  String get whisperModelInstalled;

  /// No description provided for @whisperModelNotInstalled.
  ///
  /// In ar, this message translates to:
  /// **'غير محمَّل'**
  String get whisperModelNotInstalled;

  /// No description provided for @whisperModelDownload.
  ///
  /// In ar, this message translates to:
  /// **'تنزيل'**
  String get whisperModelDownload;

  /// No description provided for @whisperModelUse.
  ///
  /// In ar, this message translates to:
  /// **'استخدام'**
  String get whisperModelUse;

  /// No description provided for @whisperModelDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get whisperModelDelete;

  /// No description provided for @whisperModelCancelDownload.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف التنزيل'**
  String get whisperModelCancelDownload;

  /// No description provided for @whisperModelDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف النموذج'**
  String get whisperModelDeleteTitle;

  /// No description provided for @whisperModelDeleteBody.
  ///
  /// In ar, this message translates to:
  /// **'سيُحذف ملف النموذج من الجهاز، ويمكنك تنزيله مرة أخرى لاحقًا.'**
  String get whisperModelDeleteBody;

  /// No description provided for @whisperModelDeleteLastNote.
  ///
  /// In ar, this message translates to:
  /// **'هذا آخر نموذج محمَّل، فسيُطلب منك اختيار نموذج جديد عند استخدام التعرف المحلي.'**
  String get whisperModelDeleteLastNote;

  /// No description provided for @whisperModelsManageRow.
  ///
  /// In ar, this message translates to:
  /// **'إدارة نماذج التعرف المحلي (تنزيل / تبديل / حذف)'**
  String get whisperModelsManageRow;

  /// No description provided for @openLinkFailedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح الرابط، تحقق من اتصالك بالإنترنت'**
  String get openLinkFailedMessage;

  /// No description provided for @generalSettingsScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات العامة'**
  String get generalSettingsScreenTitle;

  /// No description provided for @generalSettingsDriveEditHint.
  ///
  /// In ar, this message translates to:
  /// **'لتحديد البريد المتصل بجوجل درايف اضغط زر القلم'**
  String get generalSettingsDriveEditHint;

  /// No description provided for @generalSettingsDriveConnectedLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحساب المتصل بجوجل درايف'**
  String get generalSettingsDriveConnectedLabel;

  /// No description provided for @generalSettingsDriveNotConnected.
  ///
  /// In ar, this message translates to:
  /// **'غير متصل'**
  String get generalSettingsDriveNotConnected;

  /// No description provided for @generalSettingsBiometricProtection.
  ///
  /// In ar, this message translates to:
  /// **'الحماية بالبصمة'**
  String get generalSettingsBiometricProtection;

  /// No description provided for @generalSettingsPasswordProtection.
  ///
  /// In ar, this message translates to:
  /// **'الحماية بكلمة مرور'**
  String get generalSettingsPasswordProtection;

  /// No description provided for @generalSettingsPinAccountsOnSearch.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت قائمة الحسابات عند البحث'**
  String get generalSettingsPinAccountsOnSearch;

  /// No description provided for @generalSettingsShowAmountInWords.
  ///
  /// In ar, this message translates to:
  /// **'إظهار المبلغ كتابة عند الإدخال'**
  String get generalSettingsShowAmountInWords;

  /// No description provided for @generalSettingsShowAccountCeiling.
  ///
  /// In ar, this message translates to:
  /// **'إظهار/إخفاء سقف الحساب عند اضافة حساب'**
  String get generalSettingsShowAccountCeiling;

  /// No description provided for @generalSettingsVoiceNotifications.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل التنبيه الصوتي (رسائل الإشعارات)'**
  String get generalSettingsVoiceNotifications;

  /// No description provided for @generalSettingsShowTimeInOperations.
  ///
  /// In ar, this message translates to:
  /// **'إظهار/إخفاء الوقت في العمليات'**
  String get generalSettingsShowTimeInOperations;

  /// No description provided for @generalSettingsAnnualClosingTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإغلاق السنوي للحسابات'**
  String get generalSettingsAnnualClosingTitle;

  /// No description provided for @generalSettingsAnnualClosingWithDate.
  ///
  /// In ar, this message translates to:
  /// **'الإغلاق السنوي للحسابات — {date}'**
  String generalSettingsAnnualClosingWithDate(String date);

  /// No description provided for @generalSettingsAnnualClosingConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه مهم'**
  String get generalSettingsAnnualClosingConfirmTitle;

  /// No description provided for @generalSettingsAnnualClosingConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'ننصح بشدة بأخذ نسخة احتياطية قبل الإغلاق السنوي. هل أنت متأكد من المتابعة؟'**
  String get generalSettingsAnnualClosingConfirmBody;

  /// No description provided for @generalSettingsAnnualClosingConfirmContinue.
  ///
  /// In ar, this message translates to:
  /// **'استمرار'**
  String get generalSettingsAnnualClosingConfirmContinue;

  /// No description provided for @generalSettingsChangeDebitLabel.
  ///
  /// In ar, this message translates to:
  /// **'تغيير عبارة (مدين)'**
  String get generalSettingsChangeDebitLabel;

  /// No description provided for @generalSettingsChangeCreditLabel.
  ///
  /// In ar, this message translates to:
  /// **'تغيير عبارة (دائن)'**
  String get generalSettingsChangeCreditLabel;

  /// No description provided for @generalSettingsEditDebitLabelTitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير عبارة (مدين)'**
  String get generalSettingsEditDebitLabelTitle;

  /// No description provided for @generalSettingsEditCreditLabelTitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير عبارة (دائن)'**
  String get generalSettingsEditCreditLabelTitle;

  /// No description provided for @generalSettingsDefaultDirectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الافتراضي عند إضافة عملية جديدة'**
  String get generalSettingsDefaultDirectionTitle;

  /// No description provided for @generalSettingsKeepLastOperation.
  ///
  /// In ar, this message translates to:
  /// **'الإحتفاظ بآخر عملية (افتراضي)'**
  String get generalSettingsKeepLastOperation;

  /// No description provided for @generalSettingsAccountCeilingLabel.
  ///
  /// In ar, this message translates to:
  /// **'سقف الحساب'**
  String get generalSettingsAccountCeilingLabel;

  /// No description provided for @generalSettingsBiometricNotSupported.
  ///
  /// In ar, this message translates to:
  /// **'عذرًا، هذا الجهاز لا يدعم الحماية بالبصمة'**
  String get generalSettingsBiometricNotSupported;

  /// No description provided for @generalSettingsBiometricEnabledSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم تفعيل الحماية بالبصمة بنجاح'**
  String get generalSettingsBiometricEnabledSuccessMessage;

  /// No description provided for @generalSettingsTermsUpdatedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير المصطلحات بنجاح'**
  String get generalSettingsTermsUpdatedMessage;

  /// No description provided for @generalSettingsSettingsSavedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الإعدادات بنجاح'**
  String get generalSettingsSettingsSavedMessage;

  /// No description provided for @generalSettingsDisablePasswordConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعطيل الحماية بكلمة مرور'**
  String get generalSettingsDisablePasswordConfirmTitle;

  /// No description provided for @generalSettingsDisablePasswordConfirmBody.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد أنك تريد تعطيل الحماية بكلمة المرور؟'**
  String get generalSettingsDisablePasswordConfirmBody;

  /// No description provided for @generalSettingsDisableAction.
  ///
  /// In ar, this message translates to:
  /// **'تعطيل'**
  String get generalSettingsDisableAction;

  /// No description provided for @generalSettingsSetPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعيين كلمة مرور الحماية'**
  String get generalSettingsSetPasswordTitle;

  /// No description provided for @generalSettingsPasswordFieldHint.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get generalSettingsPasswordFieldHint;

  /// No description provided for @generalSettingsConfirmPasswordFieldHint.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get generalSettingsConfirmPasswordFieldHint;

  /// No description provided for @generalSettingsPasswordMinLengthMessage.
  ///
  /// In ar, this message translates to:
  /// **'يجب ألا تقل كلمة المرور عن 4 أرقام أو أحرف'**
  String get generalSettingsPasswordMinLengthMessage;

  /// No description provided for @generalSettingsBiometricEnableReason.
  ///
  /// In ar, this message translates to:
  /// **'قم بالمصادقة لتفعيل الحماية بالبصمة'**
  String get generalSettingsBiometricEnableReason;

  /// No description provided for @appLockTitle.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق مقفل'**
  String get appLockTitle;

  /// No description provided for @appLockEnterPasswordOrBiometric.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور أو استخدم البصمة'**
  String get appLockEnterPasswordOrBiometric;

  /// No description provided for @appLockEnterPasswordOnly.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور للمتابعة'**
  String get appLockEnterPasswordOnly;

  /// No description provided for @appLockLoginButton.
  ///
  /// In ar, this message translates to:
  /// **'دخول'**
  String get appLockLoginButton;

  /// No description provided for @appLockWrongPasswordMessage.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور غير صحيحة، يرجى المحاولة مرة أخرى'**
  String get appLockWrongPasswordMessage;

  /// No description provided for @appLockBiometricReason.
  ///
  /// In ar, this message translates to:
  /// **'قم بالمصادقة للدخول إلى ديوني'**
  String get appLockBiometricReason;

  /// No description provided for @appLockBiometricFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذرت المصادقة، حاول مرة أخرى'**
  String get appLockBiometricFailed;

  /// No description provided for @ceilingExceededTitle.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه تجاوز السقف'**
  String get ceilingExceededTitle;

  /// No description provided for @ceilingExceededBody.
  ///
  /// In ar, this message translates to:
  /// **'سيتجاوز رصيد الحساب بعد هذه العملية السقف المحدد ({ceiling}) — سيصبح الحساب {directionLabel} بمبلغ {balance}. يجب رفع السقف للمتابعة.'**
  String ceilingExceededBody(
      String ceiling, String directionLabel, String balance);

  /// No description provided for @ceilingExceededRaiseButton.
  ///
  /// In ar, this message translates to:
  /// **'رفع السقف'**
  String get ceilingExceededRaiseButton;

  /// No description provided for @voiceDiagnosticsTitle.
  ///
  /// In ar, this message translates to:
  /// **'معلومات تشخيصية'**
  String get voiceDiagnosticsTitle;

  /// No description provided for @voiceDiagnosticsMicPermissionLabel.
  ///
  /// In ar, this message translates to:
  /// **'إذن الميكروفون'**
  String get voiceDiagnosticsMicPermissionLabel;

  /// No description provided for @voiceDiagnosticsLocaleLabel.
  ///
  /// In ar, this message translates to:
  /// **'لغة التعرف المستخدمة'**
  String get voiceDiagnosticsLocaleLabel;

  /// No description provided for @voiceDiagnosticsRawCountLabel.
  ///
  /// In ar, this message translates to:
  /// **'عدد استجابات المُتعرِّف'**
  String get voiceDiagnosticsRawCountLabel;

  /// No description provided for @voiceDiagnosticsGranted.
  ///
  /// In ar, this message translates to:
  /// **'ممنوح'**
  String get voiceDiagnosticsGranted;

  /// No description provided for @voiceDiagnosticsDenied.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get voiceDiagnosticsDenied;

  /// No description provided for @voiceDiagnosticsUnknown.
  ///
  /// In ar, this message translates to:
  /// **'غير معروف'**
  String get voiceDiagnosticsUnknown;

  /// No description provided for @drawerAbout.
  ///
  /// In ar, this message translates to:
  /// **'حول التطبيق'**
  String get drawerAbout;

  /// No description provided for @contactUsScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'تواصل معنا'**
  String get contactUsScreenTitle;

  /// No description provided for @contactUsIntro.
  ///
  /// In ar, this message translates to:
  /// **'يسعدنا تواصلك معنا لأي استفسار أو طلب مساعدة بخصوص التطبيق'**
  String get contactUsIntro;

  /// No description provided for @contactUsManagementRole.
  ///
  /// In ar, this message translates to:
  /// **'إدارة وهندسة'**
  String get contactUsManagementRole;

  /// No description provided for @contactUsManagementName.
  ///
  /// In ar, this message translates to:
  /// **'لؤي القميري'**
  String get contactUsManagementName;

  /// No description provided for @contactUsDevelopmentRole.
  ///
  /// In ar, this message translates to:
  /// **'تطوير'**
  String get contactUsDevelopmentRole;

  /// No description provided for @contactUsDevelopmentName.
  ///
  /// In ar, this message translates to:
  /// **'عبدالقدوس الشيباني'**
  String get contactUsDevelopmentName;

  /// No description provided for @contactUsChooseMethod.
  ///
  /// In ar, this message translates to:
  /// **'اختر طريقة التواصل المناسبة لك'**
  String get contactUsChooseMethod;

  /// No description provided for @contactUsWhatsappLabel.
  ///
  /// In ar, this message translates to:
  /// **'تواصل عبر واتساب'**
  String get contactUsWhatsappLabel;

  /// No description provided for @contactUsCallLabel.
  ///
  /// In ar, this message translates to:
  /// **'اتصال هاتفي'**
  String get contactUsCallLabel;

  /// No description provided for @contactUsEmailLabel.
  ///
  /// In ar, this message translates to:
  /// **'تواصل عبر البريد الإلكتروني'**
  String get contactUsEmailLabel;

  /// No description provided for @contactUsDefaultMessage.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا، أحتاج مساعدة بخصوص تطبيق ديوني'**
  String get contactUsDefaultMessage;

  /// No description provided for @contactUsEmailSubject.
  ///
  /// In ar, this message translates to:
  /// **'طلب مساعدة - تطبيق ديوني'**
  String get contactUsEmailSubject;

  /// No description provided for @contactUsWhatsappFailedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح واتساب، تأكد من تثبيت التطبيق'**
  String get contactUsWhatsappFailedMessage;

  /// No description provided for @contactUsEmailFailedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح تطبيق البريد الإلكتروني'**
  String get contactUsEmailFailedMessage;

  /// No description provided for @aboutScreenTitle.
  ///
  /// In ar, this message translates to:
  /// **'حول التطبيق'**
  String get aboutScreenTitle;

  /// No description provided for @aboutTagline.
  ///
  /// In ar, this message translates to:
  /// **'إدارة ديونك وحساباتك بسهولة وأمان'**
  String get aboutTagline;

  /// No description provided for @aboutDescription.
  ///
  /// In ar, this message translates to:
  /// **'ديوني تطبيق عربي متكامل لإدارة الديون والحسابات، يجمع بين البساطة في الاستخدام والتقنيات الحديثة، ليمنحك تجربة سلسة وآمنة في تسجيل ومتابعة كل عملياتك المالية.'**
  String get aboutDescription;

  /// No description provided for @aboutFeaturesTitle.
  ///
  /// In ar, this message translates to:
  /// **'أبرز الميزات'**
  String get aboutFeaturesTitle;

  /// No description provided for @aboutFeatureAccountsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الحسابات'**
  String get aboutFeatureAccountsTitle;

  /// No description provided for @aboutFeatureAccountsDesc.
  ///
  /// In ar, this message translates to:
  /// **'تصنيف الحسابات إلى عملاء وموردين مع متابعة كاملة لكل حساب'**
  String get aboutFeatureAccountsDesc;

  /// No description provided for @aboutFeatureTransactionsTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجل العمليات'**
  String get aboutFeatureTransactionsTitle;

  /// No description provided for @aboutFeatureTransactionsDesc.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل كل عملية له/عليه مع حساب الرصيد التراكمي تلقائيًا'**
  String get aboutFeatureTransactionsDesc;

  /// No description provided for @aboutFeatureVoiceTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأوامر الصوتية'**
  String get aboutFeatureVoiceTitle;

  /// No description provided for @aboutFeatureVoiceDesc.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل العمليات بصوتك مباشرة، ويعمل التعرف الصوتي بالعربية دون إنترنت'**
  String get aboutFeatureVoiceDesc;

  /// No description provided for @aboutFeatureReportsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقارير احترافية'**
  String get aboutFeatureReportsTitle;

  /// No description provided for @aboutFeatureReportsDesc.
  ///
  /// In ar, this message translates to:
  /// **'تصدير كشوفات الحسابات والتقارير الإجمالية بصيغتي PDF وExcel'**
  String get aboutFeatureReportsDesc;

  /// No description provided for @aboutFeatureLocalBackupTitle.
  ///
  /// In ar, this message translates to:
  /// **'نسخ احتياطي محلي مشفّر'**
  String get aboutFeatureLocalBackupTitle;

  /// No description provided for @aboutFeatureLocalBackupDesc.
  ///
  /// In ar, this message translates to:
  /// **'احفظ نسخة من بياناتك على جهازك بكلمة مرور خاصة بك'**
  String get aboutFeatureLocalBackupDesc;

  /// No description provided for @aboutFeatureDriveBackupTitle.
  ///
  /// In ar, this message translates to:
  /// **'نسخ احتياطي على جوجل درايف'**
  String get aboutFeatureDriveBackupTitle;

  /// No description provided for @aboutFeatureDriveBackupDesc.
  ///
  /// In ar, this message translates to:
  /// **'نسخة يومية تلقائية على حساب جوجل الخاص بك كحماية إضافية'**
  String get aboutFeatureDriveBackupDesc;

  /// No description provided for @aboutFeatureAuthTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل دخول آمن'**
  String get aboutFeatureAuthTitle;

  /// No description provided for @aboutFeatureAuthDesc.
  ///
  /// In ar, this message translates to:
  /// **'عبر البريد الإلكتروني أو رقم الهاتف أو حساب جوجل أو فيسبوك'**
  String get aboutFeatureAuthDesc;

  /// No description provided for @aboutFeatureBilingualTitle.
  ///
  /// In ar, this message translates to:
  /// **'عربي وإنجليزي بالكامل'**
  String get aboutFeatureBilingualTitle;

  /// No description provided for @aboutFeatureBilingualDesc.
  ///
  /// In ar, this message translates to:
  /// **'واجهة كاملة الدعم للغتين مع تبديل فوري، والوضعين الفاتح والداكن'**
  String get aboutFeatureBilingualDesc;

  /// No description provided for @aboutTeamTitle.
  ///
  /// In ar, this message translates to:
  /// **'فريق العمل'**
  String get aboutTeamTitle;

  /// No description provided for @aboutVersionLabel.
  ///
  /// In ar, this message translates to:
  /// **'إصدار التطبيق: {version}'**
  String aboutVersionLabel(String version);

  /// No description provided for @reportSignatureLabel.
  ///
  /// In ar, this message translates to:
  /// **'التوقيع'**
  String get reportSignatureLabel;

  /// No description provided for @reportStampLabel.
  ///
  /// In ar, this message translates to:
  /// **'الختم'**
  String get reportStampLabel;

  /// No description provided for @voiceListeningSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تحدث الآن بوضوح وبهدوء\nوستقوم بتسجيل كلامك بدقة'**
  String get voiceListeningSubtitle;

  /// No description provided for @voiceStopLabel.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف'**
  String get voiceStopLabel;

  /// No description provided for @voiceTipText.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من التحدث بوضوح وتأنٍّ\nللحصول على أفضل نتيجة للتسجيل'**
  String get voiceTipText;

  /// No description provided for @voiceProcessingSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'جاري استخراج بيانات الدين'**
  String get voiceProcessingSubtitle;

  /// No description provided for @voiceStepAnalyze.
  ///
  /// In ar, this message translates to:
  /// **'تحليل النص'**
  String get voiceStepAnalyze;

  /// No description provided for @voiceStepExtract.
  ///
  /// In ar, this message translates to:
  /// **'استخراج المعلومات'**
  String get voiceStepExtract;

  /// No description provided for @voiceStepValidate.
  ///
  /// In ar, this message translates to:
  /// **'التحقق من البيانات'**
  String get voiceStepValidate;

  /// No description provided for @voiceClarifyTitle.
  ///
  /// In ar, this message translates to:
  /// **'أحتاج إلى توضيح'**
  String get voiceClarifyTitle;

  /// No description provided for @voiceClarifySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك أكمل المعلومة'**
  String get voiceClarifySubtitle;

  /// No description provided for @voiceQuestionDirection.
  ///
  /// In ar, this message translates to:
  /// **'ما هو النوع؟'**
  String get voiceQuestionDirection;

  /// No description provided for @voiceQuestionDirectionHint.
  ///
  /// In ar, this message translates to:
  /// **'(هل الدين له أم عليه؟)'**
  String get voiceQuestionDirectionHint;

  /// No description provided for @voiceQuestionAmount.
  ///
  /// In ar, this message translates to:
  /// **'كم المبلغ؟'**
  String get voiceQuestionAmount;

  /// No description provided for @voiceQuestionAmountHint.
  ///
  /// In ar, this message translates to:
  /// **'(قل المبلغ فقط، مثل: خمسة آلاف ومئتين)'**
  String get voiceQuestionAmountHint;

  /// No description provided for @voiceQuestionAmountUncertain.
  ///
  /// In ar, this message translates to:
  /// **'لم أتأكد من المبلغ'**
  String get voiceQuestionAmountUncertain;

  /// No description provided for @voiceQuestionAmountUncertainHint.
  ///
  /// In ar, this message translates to:
  /// **'(قل المبلغ فقط مرة أخرى)'**
  String get voiceQuestionAmountUncertainHint;

  /// No description provided for @voiceQuestionAccount.
  ///
  /// In ar, this message translates to:
  /// **'من هو صاحب الحساب؟'**
  String get voiceQuestionAccount;

  /// No description provided for @voiceQuestionAccountHint.
  ///
  /// In ar, this message translates to:
  /// **'(قل الاسم الأول والأخير)'**
  String get voiceQuestionAccountHint;

  /// No description provided for @voiceQuestionAccountName.
  ///
  /// In ar, this message translates to:
  /// **'أكمل اسم الحساب'**
  String get voiceQuestionAccountName;

  /// No description provided for @voiceQuestionAccountNameHint.
  ///
  /// In ar, this message translates to:
  /// **'(الاسم يتكون من اسمين على الأقل)'**
  String get voiceQuestionAccountNameHint;

  /// No description provided for @voiceQuestionSameAccount.
  ///
  /// In ar, this message translates to:
  /// **'هل تقصد هذا الحساب؟'**
  String get voiceQuestionSameAccount;

  /// No description provided for @voiceQuestionSameAccountHint.
  ///
  /// In ar, this message translates to:
  /// **'(الحساب الموجود: {name})'**
  String voiceQuestionSameAccountHint(String name);

  /// No description provided for @voiceQuestionCurrency.
  ///
  /// In ar, this message translates to:
  /// **'ما هي العملة؟'**
  String get voiceQuestionCurrency;

  /// No description provided for @voiceQuestionCurrencyHint.
  ///
  /// In ar, this message translates to:
  /// **'(ريال يمني، سعودي، دولار، درهم…)'**
  String get voiceQuestionCurrencyHint;

  /// No description provided for @voiceQuestionNoSpeech.
  ///
  /// In ar, this message translates to:
  /// **'لم ألتقط أي صوت'**
  String get voiceQuestionNoSpeech;

  /// No description provided for @voiceQuestionNoSpeechHint.
  ///
  /// In ar, this message translates to:
  /// **'(حاول التحدث بوضوح)'**
  String get voiceQuestionNoSpeechHint;

  /// No description provided for @voiceYes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get voiceYes;

  /// No description provided for @voiceNo.
  ///
  /// In ar, this message translates to:
  /// **'لا'**
  String get voiceNo;

  /// No description provided for @voiceConfirmYes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get voiceConfirmYes;

  /// No description provided for @voiceConfirmSave.
  ///
  /// In ar, this message translates to:
  /// **'(إحفظ)'**
  String get voiceConfirmSave;

  /// No description provided for @voiceSummaryTitle.
  ///
  /// In ar, this message translates to:
  /// **'تلخيص العملية:'**
  String get voiceSummaryTitle;

  /// No description provided for @voiceNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get voiceNameLabel;

  /// No description provided for @voiceYouCanSay.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك قول:'**
  String get voiceYouCanSay;

  /// No description provided for @voiceYouCanSayExamples.
  ///
  /// In ar, this message translates to:
  /// **'"نعم" أو "احفظ" أو "عدل المبلغ إلى 3500"'**
  String get voiceYouCanSayExamples;

  /// No description provided for @attachmentsLabel.
  ///
  /// In ar, this message translates to:
  /// **'المرفقات'**
  String get attachmentsLabel;

  /// No description provided for @attachmentTypePhoto.
  ///
  /// In ar, this message translates to:
  /// **'صورة'**
  String get attachmentTypePhoto;

  /// No description provided for @attachmentTypeVoice.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل صوتي'**
  String get attachmentTypeVoice;

  /// No description provided for @attachmentViewerClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get attachmentViewerClose;

  /// No description provided for @attachmentUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر عرض الصورة'**
  String get attachmentUnavailable;

  /// No description provided for @voiceLogCopied.
  ///
  /// In ar, this message translates to:
  /// **'نُسخ سجل الصوت. الصقه في المحادثة.'**
  String get voiceLogCopied;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In ar, this message translates to:
  /// **'يتوفر تحديث جديد'**
  String get updateAvailableTitle;

  /// No description provided for @updateNewVersion.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار الجديد: {version}'**
  String updateNewVersion(String version);

  /// No description provided for @updateRequiredNote.
  ///
  /// In ar, this message translates to:
  /// **'هذا التحديث إلزامي لمتابعة استخدام التطبيق.'**
  String get updateRequiredNote;

  /// No description provided for @updateWhatsNew.
  ///
  /// In ar, this message translates to:
  /// **'ما الجديد:'**
  String get updateWhatsNew;

  /// No description provided for @updateNow.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الآن'**
  String get updateNow;

  /// No description provided for @updateLater.
  ///
  /// In ar, this message translates to:
  /// **'لاحقًا'**
  String get updateLater;

  /// No description provided for @updateCheckButton.
  ///
  /// In ar, this message translates to:
  /// **'البحث عن تحديث'**
  String get updateCheckButton;

  /// No description provided for @updateUpToDate.
  ///
  /// In ar, this message translates to:
  /// **'أنت تستخدم أحدث إصدار.'**
  String get updateUpToDate;

  /// No description provided for @updateCheckFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فحص التحديثات. تأكد من الاتصال بالإنترنت وحاول مجددًا.'**
  String get updateCheckFailed;

  /// No description provided for @updateBuildLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الإصدار الداخلي: {build}'**
  String updateBuildLabel(String build);

  /// No description provided for @homeSortNameNewest.
  ///
  /// In ar, this message translates to:
  /// **'الأحدث أولًا'**
  String get homeSortNameNewest;

  /// No description provided for @homeSortNameOldest.
  ///
  /// In ar, this message translates to:
  /// **'الأقدم أولًا'**
  String get homeSortNameOldest;

  /// No description provided for @homeSortNameNameAsc.
  ///
  /// In ar, this message translates to:
  /// **'الاسم (أ ← ي)'**
  String get homeSortNameNameAsc;

  /// No description provided for @homeSortNameNameDesc.
  ///
  /// In ar, this message translates to:
  /// **'الاسم (ي ← أ)'**
  String get homeSortNameNameDesc;

  /// No description provided for @homeSortNameBalanceDesc.
  ///
  /// In ar, this message translates to:
  /// **'الأكبر رصيدًا'**
  String get homeSortNameBalanceDesc;

  /// No description provided for @homeSortNameBalanceAsc.
  ///
  /// In ar, this message translates to:
  /// **'الأصغر رصيدًا'**
  String get homeSortNameBalanceAsc;

  /// No description provided for @homeSortNameRecentActivity.
  ///
  /// In ar, this message translates to:
  /// **'آخر نشاط'**
  String get homeSortNameRecentActivity;

  /// No description provided for @homeSortPrefix.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب: {sort}'**
  String homeSortPrefix(String sort);

  /// No description provided for @homeArrangeTitle.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب وتصفية الحسابات'**
  String get homeArrangeTitle;

  /// No description provided for @homeSortSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب'**
  String get homeSortSectionTitle;

  /// No description provided for @homeFilterSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصفية حسب الحالة'**
  String get homeFilterSectionTitle;

  /// No description provided for @homeFilterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get homeFilterAll;

  /// No description provided for @homeFilterSettled.
  ///
  /// In ar, this message translates to:
  /// **'مسدّد'**
  String get homeFilterSettled;

  /// No description provided for @homeArrangeReset.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الضبط'**
  String get homeArrangeReset;

  /// No description provided for @homeArrangeDone.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get homeArrangeDone;

  /// No description provided for @menuDateSearch.
  ///
  /// In ar, this message translates to:
  /// **'البحث بالتاريخ'**
  String get menuDateSearch;

  /// No description provided for @dateFilterSummary.
  ///
  /// In ar, this message translates to:
  /// **'من {from} إلى {to} · {count} عملية'**
  String dateFilterSummary(String from, String to, String count);

  /// No description provided for @dateFilterClear.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء تصفية التاريخ'**
  String get dateFilterClear;

  /// No description provided for @reportFilterByStatus.
  ///
  /// In ar, this message translates to:
  /// **'تصفية حسب حالة الحساب'**
  String get reportFilterByStatus;

  /// No description provided for @autoSettingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الرسائل التلقائية'**
  String get autoSettingsTitle;

  /// No description provided for @autoIntroCard.
  ///
  /// In ar, this message translates to:
  /// **'بعد حفظ أي عملية تظهر رسالة جاهزة تحمل المبلغ والرصيد لتُرسلها لصاحب الحساب بضغطة واحدة. لا يستطيع أي تطبيق إرسال رسالة بالنيابة عنك دون موافقتك، لذلك تفتح الرسالة جاهزة في واتساب أو الرسائل وتضغط أنت «إرسال».'**
  String get autoIntroCard;

  /// No description provided for @autoSectionBehavior.
  ///
  /// In ar, this message translates to:
  /// **'السلوك'**
  String get autoSectionBehavior;

  /// No description provided for @autoEnableTitle.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رسالة الرصيد بعد حفظ العملية'**
  String get autoEnableTitle;

  /// No description provided for @autoChannelTitle.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق المفضل للإرسال'**
  String get autoChannelTitle;

  /// No description provided for @autoChannelSms.
  ///
  /// In ar, this message translates to:
  /// **'رسالة نصية (SMS)'**
  String get autoChannelSms;

  /// No description provided for @autoChannelWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get autoChannelWhatsapp;

  /// No description provided for @autoChannelAsk.
  ///
  /// In ar, this message translates to:
  /// **'التحديد عند كل إرسال'**
  String get autoChannelAsk;

  /// No description provided for @autoContentTitle.
  ///
  /// In ar, this message translates to:
  /// **'محتوى الرسالة'**
  String get autoContentTitle;

  /// No description provided for @autoContentBalanceOnly.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد فقط'**
  String get autoContentBalanceOnly;

  /// No description provided for @autoContentDetailed.
  ///
  /// In ar, this message translates to:
  /// **'مع التفاصيل (بيان العملية وآخر العمليات)'**
  String get autoContentDetailed;

  /// No description provided for @autoSkipPreviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'فتح التطبيق مباشرة دون معاينة'**
  String get autoSkipPreviewTitle;

  /// No description provided for @autoSkipPreviewSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تُكتب الرسالة وتُفتح في التطبيق المختار فورًا بعد الحفظ.'**
  String get autoSkipPreviewSubtitle;

  /// No description provided for @autoShowDate.
  ///
  /// In ar, this message translates to:
  /// **'إظهار تاريخ العملية'**
  String get autoShowDate;

  /// No description provided for @autoShowAllCurrencies.
  ///
  /// In ar, this message translates to:
  /// **'إظهار أرصدة العملات الأخرى للحساب'**
  String get autoShowAllCurrencies;

  /// No description provided for @autoMinAmountTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى للمبلغ'**
  String get autoMinAmountTitle;

  /// No description provided for @autoMinAmountHint.
  ///
  /// In ar, this message translates to:
  /// **'العمليات الأقل من هذا المبلغ لا تُظهر رسالة. اتركه 0 لتشمل كل العمليات.'**
  String get autoMinAmountHint;

  /// No description provided for @autoSectionTexts.
  ///
  /// In ar, this message translates to:
  /// **'تغيير نصوص الرسالة'**
  String get autoSectionTexts;

  /// No description provided for @autoTextsHint.
  ///
  /// In ar, this message translates to:
  /// **'اترك أي حقل فارغًا ليُستخدم النص الافتراضي.'**
  String get autoTextsHint;

  /// No description provided for @autoFieldIntro.
  ///
  /// In ar, this message translates to:
  /// **'المقدمة'**
  String get autoFieldIntro;

  /// No description provided for @autoFieldBusiness.
  ///
  /// In ar, this message translates to:
  /// **'الاسم التجاري'**
  String get autoFieldBusiness;

  /// No description provided for @autoFieldHolderOwes.
  ///
  /// In ar, this message translates to:
  /// **'عبارة: المبلغ على صاحب الحساب'**
  String get autoFieldHolderOwes;

  /// No description provided for @autoFieldOwedToHolder.
  ///
  /// In ar, this message translates to:
  /// **'عبارة: المبلغ لصاحب الحساب'**
  String get autoFieldOwedToHolder;

  /// No description provided for @autoFieldTotalHolderOwes.
  ///
  /// In ar, this message translates to:
  /// **'عبارة الإجمالي: عليه'**
  String get autoFieldTotalHolderOwes;

  /// No description provided for @autoFieldTotalOwedToHolder.
  ///
  /// In ar, this message translates to:
  /// **'عبارة الإجمالي: له'**
  String get autoFieldTotalOwedToHolder;

  /// No description provided for @autoFieldHolderOwesNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة السداد (تُضاف إذا كان عليه مبلغ)'**
  String get autoFieldHolderOwesNote;

  /// No description provided for @autoFieldSettledNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة التصفية'**
  String get autoFieldSettledNote;

  /// No description provided for @autoFieldDetailsPrefix.
  ///
  /// In ar, this message translates to:
  /// **'إضافة للتفاصيل'**
  String get autoFieldDetailsPrefix;

  /// No description provided for @autoFieldFooter.
  ///
  /// In ar, this message translates to:
  /// **'ختام الرسالة'**
  String get autoFieldFooter;

  /// No description provided for @autoResetTexts.
  ///
  /// In ar, this message translates to:
  /// **'استعادة النصوص الافتراضية'**
  String get autoResetTexts;

  /// No description provided for @autoPreviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'معاينة الرسالة'**
  String get autoPreviewTitle;

  /// No description provided for @autoDefaultIntro.
  ///
  /// In ar, this message translates to:
  /// **'إشعار من'**
  String get autoDefaultIntro;

  /// No description provided for @autoDefaultHolderOwes.
  ///
  /// In ar, this message translates to:
  /// **'عليك مبلغ وقدره'**
  String get autoDefaultHolderOwes;

  /// No description provided for @autoDefaultOwedToHolder.
  ///
  /// In ar, this message translates to:
  /// **'لك مبلغ وقدره'**
  String get autoDefaultOwedToHolder;

  /// No description provided for @autoDefaultTotalHolderOwes.
  ///
  /// In ar, this message translates to:
  /// **'متبقي عليك'**
  String get autoDefaultTotalHolderOwes;

  /// No description provided for @autoDefaultTotalOwedToHolder.
  ///
  /// In ar, this message translates to:
  /// **'متبقي لك'**
  String get autoDefaultTotalOwedToHolder;

  /// No description provided for @autoDefaultSettled.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد مسدّد بالكامل'**
  String get autoDefaultSettled;

  /// No description provided for @autoDefaultDetailsPrefix.
  ///
  /// In ar, this message translates to:
  /// **'مقابل'**
  String get autoDefaultDetailsPrefix;

  /// No description provided for @autoDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get autoDateLabel;

  /// No description provided for @autoRecentHeader.
  ///
  /// In ar, this message translates to:
  /// **'آخر العمليات'**
  String get autoRecentHeader;

  /// No description provided for @autoShortHolderOwes.
  ///
  /// In ar, this message translates to:
  /// **'عليك'**
  String get autoShortHolderOwes;

  /// No description provided for @autoShortOwedToHolder.
  ///
  /// In ar, this message translates to:
  /// **'لك'**
  String get autoShortOwedToHolder;

  /// No description provided for @autoSampleName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الحساب'**
  String get autoSampleName;

  /// No description provided for @autoSampleDetails.
  ///
  /// In ar, this message translates to:
  /// **'بيان العملية'**
  String get autoSampleDetails;

  /// No description provided for @autoAccountTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل التلقائية لحساب {name}'**
  String autoAccountTitle(String name);

  /// No description provided for @autoAccountTypeTitle.
  ///
  /// In ar, this message translates to:
  /// **'نوع الرسائل التلقائية على مستوى الحساب'**
  String get autoAccountTypeTitle;

  /// No description provided for @autoAccountBalanceOnly.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد فقط'**
  String get autoAccountBalanceOnly;

  /// No description provided for @autoAccountDetailed.
  ///
  /// In ar, this message translates to:
  /// **'تفصيلي'**
  String get autoAccountDetailed;

  /// No description provided for @autoAccountDefault.
  ///
  /// In ar, this message translates to:
  /// **'الافتراضي في الإعدادات'**
  String get autoAccountDefault;

  /// No description provided for @autoAccountOff.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الرسائل التلقائية'**
  String get autoAccountOff;

  /// No description provided for @autoAccountChannelTitle.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق المفضل للإرسال'**
  String get autoAccountChannelTitle;

  /// No description provided for @autoAccountNoPhone.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد رقم هاتف لهذا الحساب. أضِف الرقم ليتمكن التطبيق من تجهيز الرسالة له.'**
  String get autoAccountNoPhone;

  /// No description provided for @autoAccountOpenGlobal.
  ///
  /// In ar, this message translates to:
  /// **'فتح الإعدادات العامة'**
  String get autoAccountOpenGlobal;

  /// No description provided for @autoPromptTitle.
  ///
  /// In ar, this message translates to:
  /// **'إرسال إشعار الرصيد إلى {name}؟'**
  String autoPromptTitle(String name);

  /// No description provided for @autoPromptSendWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'إرسال واتساب'**
  String get autoPromptSendWhatsapp;

  /// No description provided for @autoPromptSendSms.
  ///
  /// In ar, this message translates to:
  /// **'إرسال SMS'**
  String get autoPromptSendSms;

  /// No description provided for @autoPromptSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get autoPromptSend;

  /// No description provided for @autoPromptSkip.
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get autoPromptSkip;

  /// No description provided for @autoPromptNoPhone.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد رقم هاتف لهذا الحساب، لذلك لم تُجهَّز رسالة.'**
  String get autoPromptNoPhone;

  /// No description provided for @autoSendFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح التطبيق لإرسال الرسالة'**
  String get autoSendFailed;

  /// No description provided for @menuAutoMessages.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الرسائل التلقائية'**
  String get menuAutoMessages;

  /// No description provided for @rateOnPageButton.
  ///
  /// In ar, this message translates to:
  /// **'قيّم من صفحة التطبيق'**
  String get rateOnPageButton;

  /// No description provided for @menuSendMessage.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رسالة'**
  String get menuSendMessage;

  /// No description provided for @menuAddReminder.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تذكير'**
  String get menuAddReminder;

  /// No description provided for @menuQuickCurrency.
  ///
  /// In ar, this message translates to:
  /// **'الانتقال السريع للعملات'**
  String get menuQuickCurrency;

  /// No description provided for @menuIssueReport.
  ///
  /// In ar, this message translates to:
  /// **'إصدار تقرير'**
  String get menuIssueReport;

  /// No description provided for @menuTransferAmount.
  ///
  /// In ar, this message translates to:
  /// **'تحويل مبلغ'**
  String get menuTransferAmount;

  /// No description provided for @menuRateApp.
  ///
  /// In ar, this message translates to:
  /// **'امنحنا خمس نجوم'**
  String get menuRateApp;

  /// No description provided for @transferTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحويل'**
  String get transferTitle;

  /// No description provided for @transferThisAccount.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحساب'**
  String get transferThisAccount;

  /// No description provided for @transferFromHere.
  ///
  /// In ar, this message translates to:
  /// **'من هذا الحساب'**
  String get transferFromHere;

  /// No description provided for @transferToHere.
  ///
  /// In ar, this message translates to:
  /// **'إلى هذا الحساب'**
  String get transferToHere;

  /// No description provided for @transferOtherAccount.
  ///
  /// In ar, this message translates to:
  /// **'الحساب الآخر'**
  String get transferOtherAccount;

  /// No description provided for @transferChooseAccount.
  ///
  /// In ar, this message translates to:
  /// **'اختر الحساب الآخر'**
  String get transferChooseAccount;

  /// No description provided for @transferSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن حساب'**
  String get transferSearchHint;

  /// No description provided for @transferNoOtherAccounts.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حسابات أخرى للتحويل منها أو إليها. أضف حساباً آخر أولاً.'**
  String get transferNoOtherAccounts;

  /// No description provided for @transferNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة (اختياري)'**
  String get transferNoteHint;

  /// No description provided for @transferSave.
  ///
  /// In ar, this message translates to:
  /// **'تنفيذ التحويل'**
  String get transferSave;

  /// No description provided for @transferPreviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص التحويل'**
  String get transferPreviewTitle;

  /// No description provided for @transferPreviewDebit.
  ///
  /// In ar, this message translates to:
  /// **'{name}: يُخصم {amount} ← الرصيد بعد التحويل {balance}'**
  String transferPreviewDebit(String name, String amount, String balance);

  /// No description provided for @transferPreviewCredit.
  ///
  /// In ar, this message translates to:
  /// **'{name}: يُضاف {amount} ← الرصيد بعد التحويل {balance}'**
  String transferPreviewCredit(String name, String amount, String balance);

  /// No description provided for @transferSameAccount.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن التحويل إلى نفس الحساب'**
  String get transferSameAccount;

  /// No description provided for @transferDetailsTo.
  ///
  /// In ar, this message translates to:
  /// **'تحويل إلى {name}'**
  String transferDetailsTo(String name);

  /// No description provided for @transferDetailsFrom.
  ///
  /// In ar, this message translates to:
  /// **'تحويل من {name}'**
  String transferDetailsFrom(String name);

  /// No description provided for @transferSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم التحويل بنجاح'**
  String get transferSuccess;

  /// No description provided for @transferEntryTitle.
  ///
  /// In ar, this message translates to:
  /// **'هذا القيد جزء من تحويل'**
  String get transferEntryTitle;

  /// No description provided for @transferEntryBody.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك حذف التحويل كاملاً (من الحسابين معاً) أو تعديل هذا القيد وحده. تعديل أحد الطرفين وحده لا يغيّر الطرف الآخر.'**
  String get transferEntryBody;

  /// No description provided for @transferDeleteBoth.
  ///
  /// In ar, this message translates to:
  /// **'حذف التحويل كاملاً'**
  String get transferDeleteBoth;

  /// No description provided for @transferEditOne.
  ///
  /// In ar, this message translates to:
  /// **'تعديل هذا القيد فقط'**
  String get transferEditOne;

  /// No description provided for @transferDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف التحويل من الحسابين'**
  String get transferDeleted;

  /// No description provided for @messageSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'رسالة إلى {name}'**
  String messageSheetTitle(String name);

  /// No description provided for @messageNoPhoneTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد رقم هاتف لهذا الحساب'**
  String get messageNoPhoneTitle;

  /// No description provided for @messageNoPhoneBody.
  ///
  /// In ar, this message translates to:
  /// **'أضف رقم الهاتف من «تعديل الحساب» لتتمكن من إرسال الرسائل مباشرة.'**
  String get messageNoPhoneBody;

  /// No description provided for @messageChooseTemplate.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الرسالة'**
  String get messageChooseTemplate;

  /// No description provided for @messageTemplateFriendly.
  ///
  /// In ar, this message translates to:
  /// **'تذكير ودّي'**
  String get messageTemplateFriendly;

  /// No description provided for @messageTemplateDemand.
  ///
  /// In ar, this message translates to:
  /// **'مطالبة بالسداد'**
  String get messageTemplateDemand;

  /// No description provided for @messageTemplateThanks.
  ///
  /// In ar, this message translates to:
  /// **'شكر بعد السداد'**
  String get messageTemplateThanks;

  /// No description provided for @messageTemplateStatement.
  ///
  /// In ar, this message translates to:
  /// **'كشف الحساب'**
  String get messageTemplateStatement;

  /// No description provided for @messageTemplateConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الرصيد'**
  String get messageTemplateConfirm;

  /// No description provided for @messageBodyFriendly.
  ///
  /// In ar, this message translates to:
  /// **'السلام عليكم {name}، تذكير ودّي بأن رصيدكم المستحق لدينا {balance}. نرجو التكرم بالسداد في أقرب وقت ممكن، وشكراً لتعاونكم.'**
  String messageBodyFriendly(String name, String balance);

  /// No description provided for @messageBodyDemand.
  ///
  /// In ar, this message translates to:
  /// **'السلام عليكم {name}، نفيدكم بأن المبلغ المستحق عليكم هو {balance}. نرجو سداده في أقرب وقت، أو إبلاغنا بموعد السداد المناسب.'**
  String messageBodyDemand(String name, String balance);

  /// No description provided for @messageBodyThanks.
  ///
  /// In ar, this message translates to:
  /// **'السلام عليكم {name}، شكراً لكم على السداد، جزاكم الله خيراً. رصيد حسابكم الآن: {balance}.'**
  String messageBodyThanks(String name, String balance);

  /// No description provided for @messageBodyConfirm.
  ///
  /// In ar, this message translates to:
  /// **'السلام عليكم {name}، للتأكيد: رصيد حسابكم لدينا {balance}. إن كان لديكم أي ملاحظة فنرجو إبلاغنا.'**
  String messageBodyConfirm(String name, String balance);

  /// No description provided for @messageBodyStatement.
  ///
  /// In ar, this message translates to:
  /// **'السلام عليكم {name}، كشف حسابكم (آخر العمليات): {lines} الرصيد: {balance}'**
  String messageBodyStatement(String name, String lines, String balance);

  /// No description provided for @messageStatementLine.
  ///
  /// In ar, this message translates to:
  /// **'{date}  {amount}  {direction}  {details}'**
  String messageStatementLine(String date, String amount, String direction, String details);

  /// No description provided for @messageEditHint.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك تعديل نص الرسالة قبل الإرسال'**
  String get messageEditHint;

  /// No description provided for @messageSendWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get messageSendWhatsapp;

  /// No description provided for @messageSendSms.
  ///
  /// In ar, this message translates to:
  /// **'رسالة نصية'**
  String get messageSendSms;

  /// No description provided for @messageCopy.
  ///
  /// In ar, this message translates to:
  /// **'نسخ'**
  String get messageCopy;

  /// No description provided for @messageCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ الرسالة'**
  String get messageCopied;

  /// No description provided for @messageSendFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح تطبيق الإرسال'**
  String get messageSendFailed;

  /// No description provided for @messageLastSent.
  ///
  /// In ar, this message translates to:
  /// **'آخر إرسال: {date}'**
  String messageLastSent(String date);

  /// No description provided for @messageBalanceNone.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد رصيد'**
  String get messageBalanceNone;

  /// No description provided for @reminderSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات السداد'**
  String get reminderSheetTitle;

  /// No description provided for @reminderAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة تنبيه'**
  String get reminderAdd;

  /// No description provided for @reminderEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تنبيهات لهذا الحساب بعد'**
  String get reminderEmpty;

  /// No description provided for @reminderDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get reminderDateLabel;

  /// No description provided for @reminderTimeLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوقت'**
  String get reminderTimeLabel;

  /// No description provided for @reminderRepeatLabel.
  ///
  /// In ar, this message translates to:
  /// **'التكرار'**
  String get reminderRepeatLabel;

  /// No description provided for @reminderRepeatNone.
  ///
  /// In ar, this message translates to:
  /// **'مرة واحدة'**
  String get reminderRepeatNone;

  /// No description provided for @reminderRepeatWeekly.
  ///
  /// In ar, this message translates to:
  /// **'أسبوعياً'**
  String get reminderRepeatWeekly;

  /// No description provided for @reminderRepeatMonthly.
  ///
  /// In ar, this message translates to:
  /// **'شهرياً'**
  String get reminderRepeatMonthly;

  /// No description provided for @reminderNoteHint.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة (اختياري)'**
  String get reminderNoteHint;

  /// No description provided for @reminderSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التنبيه'**
  String get reminderSave;

  /// No description provided for @reminderPastTime.
  ///
  /// In ar, this message translates to:
  /// **'اختر وقتاً في المستقبل'**
  String get reminderPastTime;

  /// No description provided for @reminderNext.
  ///
  /// In ar, this message translates to:
  /// **'التنبيه القادم: {when}'**
  String reminderNext(String when);

  /// No description provided for @reminderFinished.
  ///
  /// In ar, this message translates to:
  /// **'انتهى هذا التنبيه'**
  String get reminderFinished;

  /// No description provided for @reminderDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف التنبيه'**
  String get reminderDeleted;

  /// No description provided for @reminderSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التنبيه'**
  String get reminderSaved;

  /// No description provided for @reminderPermissionDenied.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات غير مفعّلة لتطبيق ديوني. فعّلها من إعدادات الهاتف ليصلك التنبيه في موعده.'**
  String get reminderPermissionDenied;

  /// No description provided for @reminderNotifTitle.
  ///
  /// In ar, this message translates to:
  /// **'تذكير: {name}'**
  String reminderNotifTitle(String name);

  /// No description provided for @reminderNotifBody.
  ///
  /// In ar, this message translates to:
  /// **'حان موعد متابعة هذا الحساب'**
  String get reminderNotifBody;

  /// No description provided for @reminderChannelName.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات السداد'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In ar, this message translates to:
  /// **'تذكيرات بمواعيد متابعة وسداد الحسابات'**
  String get reminderChannelDescription;

  /// No description provided for @reminderDeleteConfirm.
  ///
  /// In ar, this message translates to:
  /// **'حذف هذا التنبيه؟'**
  String get reminderDeleteConfirm;

  /// No description provided for @reportMonthHeader.
  ///
  /// In ar, this message translates to:
  /// **'الشهر'**
  String get reportMonthHeader;

  /// No description provided for @reportNetHeader.
  ///
  /// In ar, this message translates to:
  /// **'الصافي'**
  String get reportNetHeader;

  /// No description provided for @reportAccountsCountHeader.
  ///
  /// In ar, this message translates to:
  /// **'عدد الحسابات'**
  String get reportAccountsCountHeader;

  /// No description provided for @reportOpeningBalance.
  ///
  /// In ar, this message translates to:
  /// **'رصيد سابق'**
  String get reportOpeningBalance;

  /// No description provided for @reportClosingBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد في نهاية الشهر'**
  String get reportClosingBalance;

  /// No description provided for @reportMonthTotal.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي الشهر'**
  String get reportMonthTotal;

  /// No description provided for @reportGrandTotal.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get reportGrandTotal;

  /// No description provided for @reportNoDataMessage.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عمليات ضمن الفترة أو التصنيف المحدد'**
  String get reportNoDataMessage;

  /// No description provided for @shareAppSubject.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق ديوني'**
  String get shareAppSubject;

  /// No description provided for @shareAppMessage.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق ديوني لتسجيل الديون وإدارة الحسابات بين العملاء والموردين، ويدعم الإدخال الصوتي بالعربية. حمّله من هنا: {url}'**
  String shareAppMessage(String url);

  /// No description provided for @rateSheetTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما رأيك في ديوني؟'**
  String get rateSheetTitle;

  /// No description provided for @rateSheetSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على عدد النجوم الذي يناسبك'**
  String get rateSheetSubtitle;

  /// No description provided for @rateHighBody.
  ///
  /// In ar, this message translates to:
  /// **'يسعدنا أن التطبيق أعجبك! شاركه مع من قد يستفيد منه.'**
  String get rateHighBody;

  /// No description provided for @rateStoreButton.
  ///
  /// In ar, this message translates to:
  /// **'قيّم على المتجر'**
  String get rateStoreButton;

  /// No description provided for @rateLowBody.
  ///
  /// In ar, this message translates to:
  /// **'نأسف لأن التجربة لم تكن كما تتوقع. ما الذي يمكننا تحسينه؟'**
  String get rateLowBody;

  /// No description provided for @rateFeedbackHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب ملاحظتك هنا (اختياري)'**
  String get rateFeedbackHint;

  /// No description provided for @rateSendWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'إرسال عبر واتساب'**
  String get rateSendWhatsapp;

  /// No description provided for @rateSendEmail.
  ///
  /// In ar, this message translates to:
  /// **'إرسال بالبريد الإلكتروني'**
  String get rateSendEmail;

  /// No description provided for @rateEmailSubject.
  ///
  /// In ar, this message translates to:
  /// **'تقييم تطبيق ديوني'**
  String get rateEmailSubject;

  /// No description provided for @rateFeedbackMessage.
  ///
  /// In ar, this message translates to:
  /// **'تقييمي لتطبيق ديوني: {stars} من 5 {note}'**
  String rateFeedbackMessage(String stars, String note);

  /// No description provided for @exportAllDataTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصدير جميع البيانات'**
  String get exportAllDataTitle;

  /// No description provided for @exportAllDataBody.
  ///
  /// In ar, this message translates to:
  /// **'سيُنشأ ملف Excel يضم كل الحسابات والعمليات، وهو غير مشفّر. اختر بعد ذلك التطبيق الذي سترسله عبره وشاركه مع من تثق به فقط. لنسخة احتياطية قابلة للاستعادة استخدم «حفظ واسترجاع البيانات من الجهاز».'**
  String get exportAllDataBody;

  /// No description provided for @exportAllDataConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تصدير'**
  String get exportAllDataConfirm;

  /// No description provided for @exportAllDataEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات لتصديرها بعد'**
  String get exportAllDataEmpty;

  /// No description provided for @exportAccountsHeading.
  ///
  /// In ar, this message translates to:
  /// **'الحسابات'**
  String get exportAccountsHeading;

  /// No description provided for @exportEntriesHeading.
  ///
  /// In ar, this message translates to:
  /// **'العمليات'**
  String get exportEntriesHeading;

  /// No description provided for @exportAllDataFileTitle.
  ///
  /// In ar, this message translates to:
  /// **'جميع بيانات ديوني'**
  String get exportAllDataFileTitle;

  /// No description provided for @createdDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الإنشاء'**
  String get createdDateLabel;

  /// No description provided for @profileTitle.
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get profileTitle;

  /// No description provided for @profileGuestName.
  ///
  /// In ar, this message translates to:
  /// **'مستخدم ديوني'**
  String get profileGuestName;

  /// No description provided for @profileEditName.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الاسم'**
  String get profileEditName;

  /// No description provided for @profileNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get profileNameLabel;

  /// No description provided for @profileNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسمك الكامل'**
  String get profileNameHint;

  /// No description provided for @profileNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'الاسم مطلوب'**
  String get profileNameRequired;

  /// No description provided for @profileNameSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الاسم'**
  String get profileNameSaved;

  /// No description provided for @profileSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get profileSave;

  /// No description provided for @profileStatsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملخص نشاطك'**
  String get profileStatsTitle;

  /// No description provided for @profileStatAccounts.
  ///
  /// In ar, this message translates to:
  /// **'الحسابات'**
  String get profileStatAccounts;

  /// No description provided for @profileStatTransactions.
  ///
  /// In ar, this message translates to:
  /// **'العمليات'**
  String get profileStatTransactions;

  /// No description provided for @profileStatCurrencies.
  ///
  /// In ar, this message translates to:
  /// **'العملات'**
  String get profileStatCurrencies;

  /// No description provided for @profileStatMemberSince.
  ///
  /// In ar, this message translates to:
  /// **'عضو منذ'**
  String get profileStatMemberSince;

  /// No description provided for @profileSecurityTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحساب والأمان'**
  String get profileSecurityTitle;

  /// No description provided for @profileSignInMethod.
  ///
  /// In ar, this message translates to:
  /// **'طريقة تسجيل الدخول'**
  String get profileSignInMethod;

  /// No description provided for @profileMethodGoogle.
  ///
  /// In ar, this message translates to:
  /// **'حساب Google'**
  String get profileMethodGoogle;

  /// No description provided for @profileMethodFacebook.
  ///
  /// In ar, this message translates to:
  /// **'حساب Facebook'**
  String get profileMethodFacebook;

  /// No description provided for @profileMethodPassword.
  ///
  /// In ar, this message translates to:
  /// **'البريد وكلمة المرور'**
  String get profileMethodPassword;

  /// No description provided for @profileEmailVerified.
  ///
  /// In ar, this message translates to:
  /// **'البريد مؤكَّد'**
  String get profileEmailVerified;

  /// No description provided for @profileEmailNotVerified.
  ///
  /// In ar, this message translates to:
  /// **'البريد غير مؤكَّد'**
  String get profileEmailNotVerified;

  /// No description provided for @profileSendVerification.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رابط التأكيد'**
  String get profileSendVerification;

  /// No description provided for @profileVerificationSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رابط التأكيد إلى بريدك'**
  String get profileVerificationSent;

  /// No description provided for @profileChangePassword.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get profileChangePassword;

  /// No description provided for @profileChangePasswordSub.
  ///
  /// In ar, this message translates to:
  /// **'نرسل لك رابط تغييرها على بريدك'**
  String get profileChangePasswordSub;

  /// No description provided for @profilePasswordResetSent.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رابط تغيير كلمة المرور إلى بريدك'**
  String get profilePasswordResetSent;

  /// No description provided for @profileLastSignIn.
  ///
  /// In ar, this message translates to:
  /// **'آخر تسجيل دخول'**
  String get profileLastSignIn;

  /// No description provided for @profileShortcutsTitle.
  ///
  /// In ar, this message translates to:
  /// **'بياناتي'**
  String get profileShortcutsTitle;

  /// No description provided for @profilePhoneEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لم تُضف رقم هاتف'**
  String get profilePhoneEmpty;

  /// No description provided for @profileEmailEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد بريد إلكتروني'**
  String get profileEmailEmpty;

  /// No description provided for @appLockForgot.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get appLockForgot;

  /// No description provided for @appLockResetTitle.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تعيين قفل التطبيق'**
  String get appLockResetTitle;

  /// No description provided for @appLockResetBodyPassword.
  ///
  /// In ar, this message translates to:
  /// **'للتأكد أنك صاحب الحساب، أدخل كلمة مرور حسابك في ديوني. سيُلغى القفل الحالي، ثم تعيّن كلمة مرور جديدة من الإعدادات.'**
  String get appLockResetBodyPassword;

  /// No description provided for @appLockResetBodySocial.
  ///
  /// In ar, this message translates to:
  /// **'للتأكد أنك صاحب الحساب، سنطلب منك تأكيد دخولك بالحساب الذي سجّلت به. سيُلغى القفل الحالي، ثم تعيّن كلمة مرور جديدة من الإعدادات.'**
  String get appLockResetBodySocial;

  /// No description provided for @appLockResetPasswordHint.
  ///
  /// In ar, this message translates to:
  /// **'كلمة مرور حسابك'**
  String get appLockResetPasswordHint;

  /// No description provided for @appLockResetConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد وإلغاء القفل'**
  String get appLockResetConfirm;

  /// No description provided for @appLockResetDone.
  ///
  /// In ar, this message translates to:
  /// **'أُلغي القفل. عيّن كلمة مرور جديدة من الإعدادات.'**
  String get appLockResetDone;

  /// No description provided for @appLockResetFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر التأكد من هويتك. تحقق من كلمة المرور والاتصال.'**
  String get appLockResetFailed;

  /// No description provided for @appLockTooManyAttempts.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة خاطئة، انتظر نحو نصف دقيقة ثم حاول.'**
  String get appLockTooManyAttempts;

  /// No description provided for @socialLoginUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تسجيل الدخول عبر هذه الخدمة حالياً، حاول لاحقاً أو استخدم طريقة أخرى'**
  String get socialLoginUnavailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
