import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
    Locale('en'),
    Locale('es'),
    Locale('fr'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Bloom'**
  String get appName;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get commonNext;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonRetry;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get commonSeeAll;

  /// No description provided for @commonLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get commonLearnMore;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navMyPregnancy.
  ///
  /// In en, this message translates to:
  /// **'My pregnancy'**
  String get navMyPregnancy;

  /// No description provided for @navTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get navTools;

  /// No description provided for @navSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get navSupport;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the language you want Bloom to use.'**
  String get settingsLanguageDescription;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @settingsSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsSecurity;

  /// No description provided for @settingsAppLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get settingsAppLock;

  /// No description provided for @settingsBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication'**
  String get settingsBiometrics;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get homeGreeting;

  /// No description provided for @homeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeToday;

  /// No description provided for @homeYourJourney.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy journey'**
  String get homeYourJourney;

  /// No description provided for @moodTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood tracker'**
  String get moodTrackerTitle;

  /// No description provided for @moodTrackerPrompt.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling today?'**
  String get moodTrackerPrompt;

  /// No description provided for @moodGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get moodGood;

  /// No description provided for @moodCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get moodCalm;

  /// No description provided for @moodOkay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get moodOkay;

  /// No description provided for @moodWorried.
  ///
  /// In en, this message translates to:
  /// **'Worried'**
  String get moodWorried;

  /// No description provided for @moodAnxious.
  ///
  /// In en, this message translates to:
  /// **'Anxious'**
  String get moodAnxious;

  /// No description provided for @moodSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get moodSad;

  /// No description provided for @learnTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learnTitle;

  /// No description provided for @learnDescription.
  ///
  /// In en, this message translates to:
  /// **'Simple guides and clear explanations to help you feel more confident.'**
  String get learnDescription;

  /// No description provided for @learnSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search guides and pregnancy terms'**
  String get learnSearchHint;

  /// No description provided for @learnGuides.
  ///
  /// In en, this message translates to:
  /// **'Guides'**
  String get learnGuides;

  /// No description provided for @learnGlossary.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy glossary'**
  String get learnGlossary;

  /// No description provided for @learnMoreGuides.
  ///
  /// In en, this message translates to:
  /// **'More guides'**
  String get learnMoreGuides;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @settingsProfileView.
  ///
  /// In en, this message translates to:
  /// **'View and edit your details'**
  String get settingsProfileView;

  /// No description provided for @settingsProfileAdd.
  ///
  /// In en, this message translates to:
  /// **'Add your details'**
  String get settingsProfileAdd;

  /// No description provided for @settingsWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Bloom'**
  String get settingsWelcome;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsAppearanceDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose how Bloom looks'**
  String get settingsAppearanceDescription;

  /// No description provided for @settingsLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsLight;

  /// No description provided for @settingsDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsDark;

  /// No description provided for @settingsSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsSystem;

  /// No description provided for @settingsAppearanceLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading saved appearance…'**
  String get settingsAppearanceLoading;

  /// No description provided for @settingsAppearanceError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your saved appearance.'**
  String get settingsAppearanceError;

  /// No description provided for @settingsLanguageComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Bloom is in English for now. French and Spanish are coming. Your choice is saved, ready for when they arrive.'**
  String get settingsLanguageComingSoon;

  /// No description provided for @settingsLanguageSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your language. Please try again.'**
  String get settingsLanguageSaveError;

  /// No description provided for @settingsSafetyCircle.
  ///
  /// In en, this message translates to:
  /// **'Safety Circle'**
  String get settingsSafetyCircle;

  /// No description provided for @settingsSafetyCircleDescription.
  ///
  /// In en, this message translates to:
  /// **'People you can turn to'**
  String get settingsSafetyCircleDescription;

  /// No description provided for @settingsRemindersSecurity.
  ///
  /// In en, this message translates to:
  /// **'Reminders & Security'**
  String get settingsRemindersSecurity;

  /// No description provided for @settingsRemindersSecurityDescription.
  ///
  /// In en, this message translates to:
  /// **'Manage notifications and privacy'**
  String get settingsRemindersSecurityDescription;

  /// No description provided for @settingsSupportInformation.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT & INFORMATION'**
  String get settingsSupportInformation;

  /// No description provided for @settingsLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get settingsLearn;

  /// No description provided for @settingsLearnDescription.
  ///
  /// In en, this message translates to:
  /// **'Guides and pregnancy terms'**
  String get settingsLearnDescription;

  /// No description provided for @settingsTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get settingsTerms;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get settingsAccount;

  /// No description provided for @settingsEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get settingsEmailAddress;

  /// No description provided for @settingsNoEmail.
  ///
  /// In en, this message translates to:
  /// **'No email available'**
  String get settingsNoEmail;

  /// No description provided for @settingsAboutBloom.
  ///
  /// In en, this message translates to:
  /// **'ABOUT BLOOM'**
  String get settingsAboutBloom;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About Bloom'**
  String get settingsAbout;

  /// No description provided for @settingsAboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Our purpose and app information'**
  String get settingsAboutDescription;

  /// No description provided for @settingsLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get settingsLogOut;

  /// No description provided for @settingsFooter.
  ///
  /// In en, this message translates to:
  /// **'Bloom supports you, it doesn’t replace your care team.'**
  String get settingsFooter;

  /// No description provided for @settingsAccountEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account email'**
  String get settingsAccountEmailTitle;

  /// No description provided for @settingsNoEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'No email address is available.'**
  String get settingsNoEmailAddress;

  /// No description provided for @settingsChangingEmail.
  ///
  /// In en, this message translates to:
  /// **'Changing your account email isn’t available here yet.'**
  String get settingsChangingEmail;

  /// No description provided for @settingsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get settingsClose;

  /// No description provided for @settingsLogOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out of Bloom?'**
  String get settingsLogOutConfirmTitle;

  /// No description provided for @settingsLogOutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'You’ll need to sign in again to use Bloom.'**
  String get settingsLogOutConfirmMessage;

  /// No description provided for @settingsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get settingsCancel;

  /// No description provided for @settingsLogOutError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t log out. Please try again.'**
  String get settingsLogOutError;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'My home'**
  String get homeHeaderTitle;

  /// No description provided for @homeOpenProfile.
  ///
  /// In en, this message translates to:
  /// **'Open your profile'**
  String get homeOpenProfile;

  /// No description provided for @homeNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotifications;

  /// No description provided for @homeNotificationsNew.
  ///
  /// In en, this message translates to:
  /// **'Notifications, new'**
  String get homeNotificationsNew;

  /// No description provided for @homeTagline.
  ///
  /// In en, this message translates to:
  /// **'A little more supported, every step of the way.'**
  String get homeTagline;

  /// No description provided for @homePregnancyInfoMessage.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy information will appear here.'**
  String get homePregnancyInfoMessage;

  /// No description provided for @homePregnancyLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load your pregnancy'**
  String get homePregnancyLoadErrorTitle;

  /// No description provided for @homeYourPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy'**
  String get homeYourPregnancy;

  /// No description provided for @homeDueDateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your estimated due date isn’t available yet.'**
  String get homeDueDateUnavailable;

  /// No description provided for @homeTrimester.
  ///
  /// In en, this message translates to:
  /// **'Trimester {number}'**
  String homeTrimester(int number);

  /// No description provided for @homeWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 week} other{{count} weeks}}'**
  String homeWeeks(int count);

  /// No description provided for @homeExtraDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{and 1 day} other{and {count} days}}'**
  String homeExtraDays(int count);

  /// No description provided for @homeDaysToGo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 day to go} other{{count} days to go}}'**
  String homeDaysToGo(int count);

  /// No description provided for @homeDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get homeDueToday;

  /// No description provided for @homePastDue.
  ///
  /// In en, this message translates to:
  /// **'Past your due date'**
  String get homePastDue;

  /// No description provided for @homeBabyGrowing.
  ///
  /// In en, this message translates to:
  /// **'Your baby is growing'**
  String get homeBabyGrowing;

  /// No description provided for @homePhrTitle.
  ///
  /// In en, this message translates to:
  /// **'My Health Records'**
  String get homePhrTitle;

  /// No description provided for @homePhrSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your pregnancy health documents in one place.'**
  String get homePhrSubtitle;

  /// No description provided for @homePhrEmpty.
  ///
  /// In en, this message translates to:
  /// **'Store your scan results, test reports and medical documents.'**
  String get homePhrEmpty;

  /// No description provided for @homePhrRecordsSaved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 record saved} other{{count} records saved}}'**
  String homePhrRecordsSaved(int count);

  /// No description provided for @homeHey.
  ///
  /// In en, this message translates to:
  /// **'Hey'**
  String get homeHey;

  /// No description provided for @homeDailySupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a moment\nfor yourself'**
  String get homeDailySupportTitle;

  /// No description provided for @homeDailySupportTitleWithName.
  ///
  /// In en, this message translates to:
  /// **'\ntake a moment for yourself'**
  String get homeDailySupportTitleWithName;

  /// No description provided for @homeTakeFiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'Take 5 minutes'**
  String get homeTakeFiveMinutes;

  /// No description provided for @homeMoodFeelingToday.
  ///
  /// In en, this message translates to:
  /// **'You’re feeling {mood} today'**
  String homeMoodFeelingToday(String mood);

  /// No description provided for @homeMoodThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for checking in. It’s good to notice how you feel.'**
  String get homeMoodThanks;

  /// No description provided for @homeMoodQuickCheckIn.
  ///
  /// In en, this message translates to:
  /// **'A quick check-in helps you notice how you’re doing.'**
  String get homeMoodQuickCheckIn;

  /// No description provided for @homeMoodCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in today'**
  String get homeMoodCheckedIn;

  /// No description provided for @homeMoodNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet today'**
  String get homeMoodNotYet;

  /// No description provided for @homeSafetyTalkPrompt.
  ///
  /// In en, this message translates to:
  /// **'Do you need to talk to someone?'**
  String get homeSafetyTalkPrompt;

  /// No description provided for @homeSafetyTrustedCircle.
  ///
  /// In en, this message translates to:
  /// **'Check your trusted circle'**
  String get homeSafetyTrustedCircle;

  /// No description provided for @homeSafetyAddPeople.
  ///
  /// In en, this message translates to:
  /// **'Add people you can count on'**
  String get homeSafetyAddPeople;

  /// No description provided for @homeSafetyReachOut.
  ///
  /// In en, this message translates to:
  /// **'Reach out'**
  String get homeSafetyReachOut;

  /// No description provided for @homeSafetyAddSomeone.
  ///
  /// In en, this message translates to:
  /// **'Add someone'**
  String get homeSafetyAddSomeone;

  /// No description provided for @pregnancyScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'My Pregnancy'**
  String get pregnancyScreenTitle;

  /// No description provided for @pregnancyScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey, week by week'**
  String get pregnancyScreenSubtitle;

  /// No description provided for @pregnancyNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy Not Found'**
  String get pregnancyNotFoundTitle;

  /// No description provided for @pregnancyNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'It seems you don\'t have any pregnancy information available.'**
  String get pregnancyNotFoundMessage;

  /// No description provided for @pregnancyNoContentTitle.
  ///
  /// In en, this message translates to:
  /// **'No Content Available'**
  String get pregnancyNoContentTitle;

  /// No description provided for @pregnancyNoContentMessage.
  ///
  /// In en, this message translates to:
  /// **'There is no content available for your current pregnancy status.'**
  String get pregnancyNoContentMessage;

  /// No description provided for @pregnancyJourneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy journey'**
  String get pregnancyJourneyTitle;

  /// No description provided for @pregnancyCurrentWeekBanner.
  ///
  /// In en, this message translates to:
  /// **'You are currently {currentWeek} weeks pregnant. You are viewing week {selectedWeek}.'**
  String pregnancyCurrentWeekBanner(int currentWeek, int selectedWeek);

  /// No description provided for @pregnancyDatesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy dates are not available yet. You can still explore the weekly information below.'**
  String get pregnancyDatesUnavailable;

  /// No description provided for @pregnancyBabyThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Your baby this week'**
  String get pregnancyBabyThisWeek;

  /// No description provided for @pregnancyBabyGrowthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A little look at how your baby is growing.'**
  String get pregnancyBabyGrowthSubtitle;

  /// No description provided for @pregnancyBodyThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Your body this week'**
  String get pregnancyBodyThisWeek;

  /// No description provided for @pregnancyBodyChangesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Changes you may notice as your pregnancy progresses.'**
  String get pregnancyBodyChangesSubtitle;

  /// No description provided for @pregnancyGuidanceTitle.
  ///
  /// In en, this message translates to:
  /// **'A little guidance'**
  String get pregnancyGuidanceTitle;

  /// No description provided for @pregnancyGuidanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Helpful things to keep in mind this week.'**
  String get pregnancyGuidanceSubtitle;

  /// No description provided for @pregnancyLearnMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get pregnancyLearnMoreTitle;

  /// No description provided for @pregnancyLearnMoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore more about your pregnancy.'**
  String get pregnancyLearnMoreSubtitle;

  /// No description provided for @pregnancyHormonesTitle.
  ///
  /// In en, this message translates to:
  /// **'Understanding pregnancy hormones'**
  String get pregnancyHormonesTitle;

  /// No description provided for @pregnancyHormonesFallback.
  ///
  /// In en, this message translates to:
  /// **'Hormonal changes support your pregnancy and may contribute to changes in your body and emotions.'**
  String get pregnancyHormonesFallback;

  /// No description provided for @pregnancyContractionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Understanding contractions'**
  String get pregnancyContractionsTitle;

  /// No description provided for @pregnancyContractionsFallback.
  ///
  /// In en, this message translates to:
  /// **'Contractions can feel different throughout pregnancy. If you are concerned about pain, bleeding, fluid leakage, or regular contractions, contact your maternity care team.'**
  String get pregnancyContractionsFallback;

  /// No description provided for @pregnancyLoadingSemantics.
  ///
  /// In en, this message translates to:
  /// **'Loading your pregnancy information'**
  String get pregnancyLoadingSemantics;

  /// No description provided for @pregnancyWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'Week {week}'**
  String pregnancyWeekLabel(int week);

  /// No description provided for @pregnancyBeginning.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy journey is beginning'**
  String get pregnancyBeginning;

  /// No description provided for @pregnancyFirstTrimester.
  ///
  /// In en, this message translates to:
  /// **'First trimester'**
  String get pregnancyFirstTrimester;

  /// No description provided for @pregnancySecondTrimester.
  ///
  /// In en, this message translates to:
  /// **'Second trimester'**
  String get pregnancySecondTrimester;

  /// No description provided for @pregnancyThirdTrimester.
  ///
  /// In en, this message translates to:
  /// **'Third trimester'**
  String get pregnancyThirdTrimester;

  /// No description provided for @pregnancyGlanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy at a glance'**
  String get pregnancyGlanceTitle;

  /// No description provided for @pregnancyGlanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'General reference information for this week.'**
  String get pregnancyGlanceSubtitle;

  /// No description provided for @pregnancySize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get pregnancySize;

  /// No description provided for @pregnancyWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get pregnancyWeight;

  /// No description provided for @pregnancyHcg.
  ///
  /// In en, this message translates to:
  /// **'HCG'**
  String get pregnancyHcg;

  /// No description provided for @pregnancyHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate'**
  String get pregnancyHeartRate;

  /// No description provided for @pregnancyNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get pregnancyNotAvailable;

  /// No description provided for @pregnancyExerciseEmpty.
  ///
  /// In en, this message translates to:
  /// **'No exercise suggestion is available for this week yet.'**
  String get pregnancyExerciseEmpty;

  /// No description provided for @pregnancyExerciseError.
  ///
  /// In en, this message translates to:
  /// **'We could not load this exercise suggestion.'**
  String get pregnancyExerciseError;

  /// No description provided for @pregnancyExerciseRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get pregnancyExerciseRetry;

  /// No description provided for @pregnancyExerciseBenefit.
  ///
  /// In en, this message translates to:
  /// **'Why it may help'**
  String get pregnancyExerciseBenefit;

  /// No description provided for @supportTagline.
  ///
  /// In en, this message translates to:
  /// **'A little more supported, every step of the way.'**
  String get supportTagline;

  /// No description provided for @supportMoreWays.
  ///
  /// In en, this message translates to:
  /// **'More ways to feel supported'**
  String get supportMoreWays;

  /// No description provided for @supportUrgentNote.
  ///
  /// In en, this message translates to:
  /// **'If something feels urgent, please contact your maternity team or your local emergency services.'**
  String get supportUrgentNote;

  /// No description provided for @supportAssessmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy assessment'**
  String get supportAssessmentTitle;

  /// No description provided for @supportAssessmentDescription.
  ///
  /// In en, this message translates to:
  /// **'Bloom will help you explore relevant experiences, information and possible next steps.'**
  String get supportAssessmentDescription;

  /// No description provided for @supportAssessmentButton.
  ///
  /// In en, this message translates to:
  /// **'View my assessments'**
  String get supportAssessmentButton;

  /// No description provided for @supportJournalTitle.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get supportJournalTitle;

  /// No description provided for @supportJournalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your private thoughts'**
  String get supportJournalSubtitle;

  /// No description provided for @supportCalmSpaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Calm space'**
  String get supportCalmSpaceTitle;

  /// No description provided for @supportCalmSpaceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to breathe'**
  String get supportCalmSpaceSubtitle;

  /// No description provided for @supportMoodTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood tracker'**
  String get supportMoodTrackerTitle;

  /// No description provided for @supportMoodTrackerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling today?'**
  String get supportMoodTrackerSubtitle;

  /// No description provided for @supportSharedExperiencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared experiences'**
  String get supportSharedExperiencesTitle;

  /// No description provided for @supportSharedExperiencesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stories from other women'**
  String get supportSharedExperiencesSubtitle;

  /// No description provided for @supportAssessmentAppBar.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy support'**
  String get supportAssessmentAppBar;

  /// No description provided for @supportBeforeBegin.
  ///
  /// In en, this message translates to:
  /// **'Before we begin'**
  String get supportBeforeBegin;

  /// No description provided for @supportSafetyIntro.
  ///
  /// In en, this message translates to:
  /// **'Your safety matters. We’ll ask two important questions first. Your answers help us guide you towards appropriate support.'**
  String get supportSafetyIntro;

  /// No description provided for @supportImmediateDangerQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are you in immediate danger or unable to keep yourself safe right now?'**
  String get supportImmediateDangerQuestion;

  /// No description provided for @supportSelfHarmQuestion.
  ///
  /// In en, this message translates to:
  /// **'Have you had thoughts of harming yourself or wishing you were no longer here?'**
  String get supportSelfHarmQuestion;

  /// No description provided for @supportAnswerYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get supportAnswerYes;

  /// No description provided for @supportAnswerNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get supportAnswerNo;

  /// No description provided for @supportAnswerNotSure.
  ///
  /// In en, this message translates to:
  /// **'Not sure'**
  String get supportAnswerNotSure;

  /// No description provided for @supportContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get supportContinue;

  /// No description provided for @supportCrisisDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Bloom is a pregnancy companion, not an emergency or crisis service.'**
  String get supportCrisisDisclaimer;

  /// No description provided for @supportConcernsTitle.
  ///
  /// In en, this message translates to:
  /// **'What has been weighing on you?'**
  String get supportConcernsTitle;

  /// No description provided for @supportConcernsIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose anything that feels relevant. There are no right or wrong answers.'**
  String get supportConcernsIntro;

  /// No description provided for @supportConcernEmotions.
  ///
  /// In en, this message translates to:
  /// **'My emotions and mental wellbeing'**
  String get supportConcernEmotions;

  /// No description provided for @supportConcernPreviousExperience.
  ///
  /// In en, this message translates to:
  /// **'A previous difficult pregnancy or birth'**
  String get supportConcernPreviousExperience;

  /// No description provided for @supportConcernBodyChanges.
  ///
  /// In en, this message translates to:
  /// **'Changes in my body or physical symptoms'**
  String get supportConcernBodyChanges;

  /// No description provided for @supportConcernRelationships.
  ///
  /// In en, this message translates to:
  /// **'My relationships or support system'**
  String get supportConcernRelationships;

  /// No description provided for @supportConcernLabourFear.
  ///
  /// In en, this message translates to:
  /// **'Fear or uncertainty about labour and birth'**
  String get supportConcernLabourFear;

  /// No description provided for @supportConcernAntenatalCare.
  ///
  /// In en, this message translates to:
  /// **'Antenatal care and pregnancy information'**
  String get supportConcernAntenatalCare;

  /// No description provided for @supportUrgentTitle.
  ///
  /// In en, this message translates to:
  /// **'You deserve support right now.'**
  String get supportUrgentTitle;

  /// No description provided for @supportUrgentThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for telling us. You do not have to manage this alone. Your safety is more important than completing this assessment.'**
  String get supportUrgentThanks;

  /// No description provided for @supportUrgentInstructionsTitle.
  ///
  /// In en, this message translates to:
  /// **'If you may harm yourself, cannot keep yourself safe, or are in immediate danger:'**
  String get supportUrgentInstructionsTitle;

  /// No description provided for @supportUrgentInstructions.
  ///
  /// In en, this message translates to:
  /// **'• Please do not stay alone. Move near someone you trust.\n• Tell them clearly that you need help right now.\n• Contact your local emergency services or go to the nearest hospital emergency department.\n• If possible, contact your maternity care team as well.'**
  String get supportUrgentInstructions;

  /// No description provided for @supportUrgentTrustedPerson.
  ///
  /// In en, this message translates to:
  /// **'If you are unsure what to do, reach out to a trusted person or healthcare professional now. Bloom cannot provide crisis intervention or monitor your safety.'**
  String get supportUrgentTrustedPerson;

  /// No description provided for @supportOpenCareCircle.
  ///
  /// In en, this message translates to:
  /// **'Open my Care Circle'**
  String get supportOpenCareCircle;

  /// No description provided for @supportCloseAssessment.
  ///
  /// In en, this message translates to:
  /// **'Close assessment'**
  String get supportCloseAssessment;

  /// No description provided for @supportRecommendationsTitle.
  ///
  /// In en, this message translates to:
  /// **'You are not alone in this.'**
  String get supportRecommendationsTitle;

  /// No description provided for @supportRecommendationsIntro.
  ///
  /// In en, this message translates to:
  /// **'There is no need to figure everything out at once. Here are two ways to find support.'**
  String get supportRecommendationsIntro;

  /// No description provided for @supportStoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Stories from women'**
  String get supportStoriesTitle;

  /// No description provided for @supportStoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore experiences shared by women on similar journeys.'**
  String get supportStoriesSubtitle;

  /// No description provided for @supportResourcesNote.
  ///
  /// In en, this message translates to:
  /// **'These resources are optional. If your feelings are persistent, distressing, or affecting daily life, consider speaking with your midwife, doctor, or a qualified mental health professional.'**
  String get supportResourcesNote;

  /// No description provided for @supportFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get supportFinish;

  /// No description provided for @journalTitle.
  ///
  /// In en, this message translates to:
  /// **'The Journal'**
  String get journalTitle;

  /// No description provided for @journalTagline.
  ///
  /// In en, this message translates to:
  /// **'Your thoughts, always within reach.'**
  String get journalTagline;

  /// No description provided for @journalSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search an entry'**
  String get journalSearchHint;

  /// No description provided for @journalFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get journalFilterAll;

  /// No description provided for @journalNoEntriesTitle.
  ///
  /// In en, this message translates to:
  /// **'No entries found'**
  String get journalNoEntriesTitle;

  /// No description provided for @journalNoEntriesMessage.
  ///
  /// In en, this message translates to:
  /// **'Start by adding your first journal entry.'**
  String get journalNoEntriesMessage;

  /// No description provided for @journalSearchResults.
  ///
  /// In en, this message translates to:
  /// **'Search results'**
  String get journalSearchResults;

  /// No description provided for @journalRecentEntries.
  ///
  /// In en, this message translates to:
  /// **'Recent entries'**
  String get journalRecentEntries;

  /// No description provided for @journalShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get journalShowLess;

  /// No description provided for @journalViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get journalViewAll;

  /// No description provided for @journalDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get journalDeleteConfirmTitle;

  /// No description provided for @journalDeleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This can’t be undone.'**
  String get journalDeleteConfirmMessage;

  /// No description provided for @journalDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete that entry.'**
  String get journalDeleteError;

  /// No description provided for @journalNewEntry.
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get journalNewEntry;

  /// No description provided for @journalEditEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get journalEditEntry;

  /// No description provided for @journalEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get journalEditTooltip;

  /// No description provided for @journalMakeSpace.
  ///
  /// In en, this message translates to:
  /// **'Make space for your thoughts.'**
  String get journalMakeSpace;

  /// No description provided for @journalPrivateEntry.
  ///
  /// In en, this message translates to:
  /// **'This entry is private and belongs to you.'**
  String get journalPrivateEntry;

  /// No description provided for @journalOnlyYou.
  ///
  /// In en, this message translates to:
  /// **'Only you can see this entry.'**
  String get journalOnlyYou;

  /// No description provided for @journalEntryType.
  ///
  /// In en, this message translates to:
  /// **'Entry type'**
  String get journalEntryType;

  /// No description provided for @journalTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get journalTitleLabel;

  /// No description provided for @journalTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Give your entry a title (optional)'**
  String get journalTitleHint;

  /// No description provided for @journalThoughts.
  ///
  /// In en, this message translates to:
  /// **'Your thoughts'**
  String get journalThoughts;

  /// No description provided for @journalThoughtsHint.
  ///
  /// In en, this message translates to:
  /// **'Start writing...'**
  String get journalThoughtsHint;

  /// No description provided for @journalValidation.
  ///
  /// In en, this message translates to:
  /// **'Write something before saving.'**
  String get journalValidation;

  /// No description provided for @journalSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get journalSaveChanges;

  /// No description provided for @journalSaveEntry.
  ///
  /// In en, this message translates to:
  /// **'Save entry'**
  String get journalSaveEntry;

  /// No description provided for @journalSaveError.
  ///
  /// In en, this message translates to:
  /// **'Your entry could not be saved. Please try again.'**
  String get journalSaveError;

  /// No description provided for @journalLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your journal'**
  String get journalLoading;

  /// No description provided for @journalLoadError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load your journal.'**
  String get journalLoadError;

  /// No description provided for @journalPrivateQuestion.
  ///
  /// In en, this message translates to:
  /// **'Private question'**
  String get journalPrivateQuestion;

  /// No description provided for @journalAssessment.
  ///
  /// In en, this message translates to:
  /// **'Assessment'**
  String get journalAssessment;

  /// No description provided for @journalMoodNote.
  ///
  /// In en, this message translates to:
  /// **'Mood note'**
  String get journalMoodNote;

  /// No description provided for @journalPersonalReflection.
  ///
  /// In en, this message translates to:
  /// **'Personal reflection'**
  String get journalPersonalReflection;

  /// No description provided for @journalSavedSupport.
  ///
  /// In en, this message translates to:
  /// **'Saved support'**
  String get journalSavedSupport;

  /// No description provided for @calmGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get calmGreetingMorning;

  /// No description provided for @calmGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get calmGreetingAfternoon;

  /// No description provided for @calmGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get calmGreetingEvening;

  /// No description provided for @calmTakeMomentTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a moment for yourself.'**
  String get calmTakeMomentTitle;

  /// No description provided for @calmTakeMomentMessage.
  ///
  /// In en, this message translates to:
  /// **'You don’t have to figure everything out right now. Let’s take one gentle step at a time.'**
  String get calmTakeMomentMessage;

  /// No description provided for @calmFeaturedEyebrow.
  ///
  /// In en, this message translates to:
  /// **'A GENTLE PLACE TO START'**
  String get calmFeaturedEyebrow;

  /// No description provided for @calmMoreWays.
  ///
  /// In en, this message translates to:
  /// **'More ways to settle'**
  String get calmMoreWays;

  /// No description provided for @calmHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'My sessions'**
  String get calmHistoryTitle;

  /// No description provided for @calmHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'A private record of the moments you’ve taken'**
  String get calmHistorySubtitle;

  /// No description provided for @calmDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'These exercises are for relaxation. They are not a treatment for any condition. If you are worried about your health, please talk to your midwife or doctor.'**
  String get calmDisclaimer;

  /// No description provided for @calmBegin.
  ///
  /// In en, this message translates to:
  /// **'Begin'**
  String get calmBegin;

  /// No description provided for @calmBeginPractice.
  ///
  /// In en, this message translates to:
  /// **'Begin · {details}'**
  String calmBeginPractice(String details);

  /// No description provided for @calmBeforeYouBegin.
  ///
  /// In en, this message translates to:
  /// **'Before you begin'**
  String get calmBeforeYouBegin;

  /// No description provided for @calmWhatYouWillDo.
  ///
  /// In en, this message translates to:
  /// **'What you’ll do'**
  String get calmWhatYouWillDo;

  /// No description provided for @calmNoRush.
  ///
  /// In en, this message translates to:
  /// **'Take your time. There’s no rush.'**
  String get calmNoRush;

  /// No description provided for @calmCanStopAnytime.
  ///
  /// In en, this message translates to:
  /// **'You can stop at any time. There’s no timer and nothing to get right.'**
  String get calmCanStopAnytime;

  /// No description provided for @calmPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get calmPrevious;

  /// No description provided for @calmNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get calmNext;

  /// No description provided for @calmFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get calmFinish;

  /// No description provided for @calmStepProgress.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String calmStepProgress(int current, int total);

  /// No description provided for @calmBreatheIn.
  ///
  /// In en, this message translates to:
  /// **'Breathe in'**
  String get calmBreatheIn;

  /// No description provided for @calmBreatheOut.
  ///
  /// In en, this message translates to:
  /// **'Breathe out'**
  String get calmBreatheOut;

  /// No description provided for @calmBreathePrompt.
  ///
  /// In en, this message translates to:
  /// **'Breathe in gently, out slowly'**
  String get calmBreathePrompt;

  /// No description provided for @calmEndSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get calmEndSession;

  /// No description provided for @calmEndSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'End this session?'**
  String get calmEndSessionTitle;

  /// No description provided for @calmEndSessionMessage.
  ///
  /// In en, this message translates to:
  /// **'That’s okay. You can come back whenever you like.'**
  String get calmEndSessionMessage;

  /// No description provided for @calmKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get calmKeepGoing;

  /// No description provided for @calmEndSessionAction.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get calmEndSessionAction;

  /// No description provided for @calmSaveSessionError.
  ///
  /// In en, this message translates to:
  /// **'Your session couldn’t be saved to your history.'**
  String get calmSaveSessionError;

  /// No description provided for @calmCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Well done for taking a moment for yourself.'**
  String get calmCompleteTitle;

  /// No description provided for @calmTryAnother.
  ///
  /// In en, this message translates to:
  /// **'Try another practice'**
  String get calmTryAnother;

  /// No description provided for @calmViewSessions.
  ///
  /// In en, this message translates to:
  /// **'View my sessions'**
  String get calmViewSessions;

  /// No description provided for @calmHistoryPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private to you. There’s no score, just a record.'**
  String get calmHistoryPrivate;

  /// No description provided for @calmHistoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet'**
  String get calmHistoryEmptyTitle;

  /// No description provided for @calmHistoryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Whenever you’re ready, Calm Space is here. There’s no pressure.'**
  String get calmHistoryEmptyMessage;

  /// No description provided for @calmHistoryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your sessions'**
  String get calmHistoryLoading;

  /// No description provided for @calmHistoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load your sessions.'**
  String get calmHistoryLoadError;

  /// No description provided for @calmHistoryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this session?'**
  String get calmHistoryDeleteTitle;

  /// No description provided for @calmHistoryDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from your history.'**
  String get calmHistoryDeleteMessage;

  /// No description provided for @calmHistoryRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get calmHistoryRemove;

  /// No description provided for @calmHistoryDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not remove that session.'**
  String get calmHistoryDeleteError;

  /// No description provided for @calmMenuMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get calmMenuMore;

  /// No description provided for @calmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get calmDelete;

  /// No description provided for @calmPracticeFallback.
  ///
  /// In en, this message translates to:
  /// **'Calm practice'**
  String get calmPracticeFallback;

  /// No description provided for @calmSpacePreparingTitle.
  ///
  /// In en, this message translates to:
  /// **'Calm Space is being prepared'**
  String get calmSpacePreparingTitle;

  /// No description provided for @calmSpacePreparingMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check back soon.'**
  String get calmSpacePreparingMessage;

  /// No description provided for @calmSessionLengthUnderMinute.
  ///
  /// In en, this message translates to:
  /// **'Under a minute'**
  String get calmSessionLengthUnderMinute;

  /// No description provided for @calmSessionLengthMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String calmSessionLengthMinutes(int count);

  /// No description provided for @calmStepCountOne.
  ///
  /// In en, this message translates to:
  /// **'1 step'**
  String get calmStepCountOne;

  /// No description provided for @calmStepCountOther.
  ///
  /// In en, this message translates to:
  /// **'{count} steps'**
  String calmStepCountOther(int count);

  /// No description provided for @calmPracticeBreathingTitle.
  ///
  /// In en, this message translates to:
  /// **'Deep belly breathing'**
  String get calmPracticeBreathingTitle;

  /// No description provided for @calmPracticeBreathingTagline.
  ///
  /// In en, this message translates to:
  /// **'Slow, steady breathing'**
  String get calmPracticeBreathingTagline;

  /// No description provided for @calmPracticeBreathingDescription.
  ///
  /// In en, this message translates to:
  /// **'A few minutes of slow, gentle breathing. Follow the circle and go at your own pace.'**
  String get calmPracticeBreathingDescription;

  /// No description provided for @calmPracticeBodyScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Body scan'**
  String get calmPracticeBodyScanTitle;

  /// No description provided for @calmPracticeBodyScanTagline.
  ///
  /// In en, this message translates to:
  /// **'Head-to-toe softening'**
  String get calmPracticeBodyScanTagline;

  /// No description provided for @calmPracticeBodyScanDescription.
  ///
  /// In en, this message translates to:
  /// **'Soften your body one part at a time, from your head to your toes.'**
  String get calmPracticeBodyScanDescription;

  /// No description provided for @calmPracticeSelfCompassionTitle.
  ///
  /// In en, this message translates to:
  /// **'A kind moment'**
  String get calmPracticeSelfCompassionTitle;

  /// No description provided for @calmPracticeSelfCompassionTagline.
  ///
  /// In en, this message translates to:
  /// **'Kind, quiet reflection'**
  String get calmPracticeSelfCompassionTagline;

  /// No description provided for @calmPracticeSelfCompassionDescription.
  ///
  /// In en, this message translates to:
  /// **'A short, quiet reflection for when things feel heavy or uncertain.'**
  String get calmPracticeSelfCompassionDescription;

  /// No description provided for @calmPracticeYogaNidraTitle.
  ///
  /// In en, this message translates to:
  /// **'Guided deep rest'**
  String get calmPracticeYogaNidraTitle;

  /// No description provided for @calmPracticeYogaNidraTagline.
  ///
  /// In en, this message translates to:
  /// **'Guided deep rest'**
  String get calmPracticeYogaNidraTagline;

  /// No description provided for @calmPracticeYogaNidraDescription.
  ///
  /// In en, this message translates to:
  /// **'A longer, guided rest, inspired by yoga nidra, for when you need to fully let go.'**
  String get calmPracticeYogaNidraDescription;

  /// No description provided for @calmPracticeMuscleRelaxationTitle.
  ///
  /// In en, this message translates to:
  /// **'Tense and release'**
  String get calmPracticeMuscleRelaxationTitle;

  /// No description provided for @calmPracticeMuscleRelaxationTagline.
  ///
  /// In en, this message translates to:
  /// **'Let tension go, bit by bit'**
  String get calmPracticeMuscleRelaxationTagline;

  /// No description provided for @calmPracticeMuscleRelaxationDescription.
  ///
  /// In en, this message translates to:
  /// **'Gently tighten and let go of one muscle group at a time to feel the difference.'**
  String get calmPracticeMuscleRelaxationDescription;

  /// No description provided for @moodCheckInAppBar.
  ///
  /// In en, this message translates to:
  /// **'Mood check-in'**
  String get moodCheckInAppBar;

  /// No description provided for @moodCheckInTitle.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling today?'**
  String get moodCheckInTitle;

  /// No description provided for @moodCheckInIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick the one that fits best right now. There are no wrong answers.'**
  String get moodCheckInIntro;

  /// No description provided for @moodCheckInUpdatedIntro.
  ///
  /// In en, this message translates to:
  /// **'You’ve already checked in today. You can change it if how you feel has shifted.'**
  String get moodCheckInUpdatedIntro;

  /// No description provided for @moodCheckInSave.
  ///
  /// In en, this message translates to:
  /// **'Save check-in'**
  String get moodCheckInSave;

  /// No description provided for @moodCheckInUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update check-in'**
  String get moodCheckInUpdate;

  /// No description provided for @moodCheckInHistory.
  ///
  /// In en, this message translates to:
  /// **'View mood history'**
  String get moodCheckInHistory;

  /// No description provided for @moodCheckInNotePrompt.
  ///
  /// In en, this message translates to:
  /// **'Would you like to add anything about how you’re feeling? (optional)'**
  String get moodCheckInNotePrompt;

  /// No description provided for @moodCheckInNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Only if you want to…'**
  String get moodCheckInNoteHint;

  /// No description provided for @moodCheckInSaveError.
  ///
  /// In en, this message translates to:
  /// **'Your check-in could not be saved. Please try again.'**
  String get moodCheckInSaveError;

  /// No description provided for @moodCheckInSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved. Thank you for checking in.'**
  String get moodCheckInSavedTitle;

  /// No description provided for @moodCheckInSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Noticing how you feel is a kind thing to do for yourself.'**
  String get moodCheckInSavedMessage;

  /// No description provided for @moodCheckInBackSupport.
  ///
  /// In en, this message translates to:
  /// **'Back to Support'**
  String get moodCheckInBackSupport;

  /// No description provided for @moodCheckInViewHistory.
  ///
  /// In en, this message translates to:
  /// **'See my mood history'**
  String get moodCheckInViewHistory;

  /// No description provided for @moodCheckInSupportQuestion.
  ///
  /// In en, this message translates to:
  /// **'Would you like to talk through what’s on your mind?'**
  String get moodCheckInSupportQuestion;

  /// No description provided for @moodCheckInExploreSupport.
  ///
  /// In en, this message translates to:
  /// **'Explore support'**
  String get moodCheckInExploreSupport;

  /// No description provided for @moodCheckInMaybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get moodCheckInMaybeLater;

  /// No description provided for @moodHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood history'**
  String get moodHistoryTitle;

  /// No description provided for @moodHistoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No check-ins yet'**
  String get moodHistoryEmptyTitle;

  /// No description provided for @moodHistoryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your check-ins will appear here. There’s no pressure. You can start whenever you like.'**
  String get moodHistoryEmptyMessage;

  /// No description provided for @moodHistoryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this check-in?'**
  String get moodHistoryDeleteTitle;

  /// No description provided for @moodHistoryDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from your mood history.'**
  String get moodHistoryDeleteMessage;

  /// No description provided for @moodHistoryCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get moodHistoryCancel;

  /// No description provided for @moodHistoryDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get moodHistoryDelete;

  /// No description provided for @moodHistoryDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete that check-in.'**
  String get moodHistoryDeleteError;

  /// No description provided for @moodHistoryRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get moodHistoryRetry;

  /// No description provided for @moodHistoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load your mood history.'**
  String get moodHistoryLoadError;

  /// No description provided for @moodHistoryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your mood history'**
  String get moodHistoryLoading;

  /// No description provided for @moodHistoryWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get moodHistoryWeek;

  /// No description provided for @moodHistoryMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get moodHistoryMonth;

  /// No description provided for @moodHistoryPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get moodHistoryPrevious;

  /// No description provided for @moodHistoryNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get moodHistoryNext;

  /// No description provided for @moodHistoryGlance.
  ///
  /// In en, this message translates to:
  /// **'Mood at a glance'**
  String get moodHistoryGlance;

  /// No description provided for @moodHistoryCheckIns.
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get moodHistoryCheckIns;

  /// No description provided for @moodHistoryNotesWritten.
  ///
  /// In en, this message translates to:
  /// **'Notes written'**
  String get moodHistoryNotesWritten;

  /// No description provided for @moodHistoryMostOften.
  ///
  /// In en, this message translates to:
  /// **'Most often'**
  String get moodHistoryMostOften;

  /// No description provided for @moodHistoryLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get moodHistoryLatest;

  /// No description provided for @moodHistoryTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Your check-ins'**
  String get moodHistoryTimelineTitle;

  /// No description provided for @moodHistoryTimelineCaption.
  ///
  /// In en, this message translates to:
  /// **'This is a record of your check-ins, for your own reflection.'**
  String get moodHistoryTimelineCaption;

  /// No description provided for @moodHistoryNoEntriesPeriod.
  ///
  /// In en, this message translates to:
  /// **'No check-ins in this period. That’s completely okay.'**
  String get moodHistoryNoEntriesPeriod;

  /// No description provided for @moodHistoryMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moodHistoryMore;

  /// No description provided for @moodHistoryDayNoCheckIn.
  ///
  /// In en, this message translates to:
  /// **'No check-in'**
  String get moodHistoryDayNoCheckIn;

  /// No description provided for @moodHistoryDayDetails.
  ///
  /// In en, this message translates to:
  /// **'{day}, {mood}'**
  String moodHistoryDayDetails(String day, String mood);

  /// No description provided for @experienceFeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared experiences'**
  String get experienceFeedTitle;

  /// No description provided for @experienceFeedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Real stories from women on the same journey.'**
  String get experienceFeedSubtitle;

  /// No description provided for @experienceFeedMyStories.
  ///
  /// In en, this message translates to:
  /// **'My stories'**
  String get experienceFeedMyStories;

  /// No description provided for @experienceFeedShareStory.
  ///
  /// In en, this message translates to:
  /// **'Share your story'**
  String get experienceFeedShareStory;

  /// No description provided for @experienceFeedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No experiences found'**
  String get experienceFeedEmptyTitle;

  /// No description provided for @experienceFeedEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Check back later for more stories from the community.'**
  String get experienceFeedEmptyMessage;

  /// No description provided for @experienceFeedRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t refresh just now. Showing the stories saved on this device.'**
  String get experienceFeedRefreshError;

  /// No description provided for @experienceFeedIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy comes with questions.'**
  String get experienceFeedIntroTitle;

  /// No description provided for @experienceFeedIntroMessage.
  ///
  /// In en, this message translates to:
  /// **'Sometimes hearing from another woman makes the journey feel a little less lonely.'**
  String get experienceFeedIntroMessage;

  /// No description provided for @experienceFeedReadStory.
  ///
  /// In en, this message translates to:
  /// **'Read story'**
  String get experienceFeedReadStory;

  /// No description provided for @experienceFeedDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared experience'**
  String get experienceFeedDetailTitle;

  /// No description provided for @experienceFeedShareOwn.
  ///
  /// In en, this message translates to:
  /// **'Share your own experience'**
  String get experienceFeedShareOwn;

  /// No description provided for @experienceFeedLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading shared experiences'**
  String get experienceFeedLoading;

  /// No description provided for @experienceFeedError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load the shared experiences.'**
  String get experienceFeedError;

  /// No description provided for @experienceFeedRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get experienceFeedRetry;

  /// No description provided for @experienceCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get experienceCategoryAll;

  /// No description provided for @experienceCategoryPregnancy.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy journey'**
  String get experienceCategoryPregnancy;

  /// No description provided for @experienceCategoryEmotional.
  ///
  /// In en, this message translates to:
  /// **'Emotional wellbeing'**
  String get experienceCategoryEmotional;

  /// No description provided for @experienceCategoryPhysical.
  ///
  /// In en, this message translates to:
  /// **'Physical changes'**
  String get experienceCategoryPhysical;

  /// No description provided for @experienceCategoryRelationships.
  ///
  /// In en, this message translates to:
  /// **'Relationships'**
  String get experienceCategoryRelationships;

  /// No description provided for @experienceCategoryAntenatal.
  ///
  /// In en, this message translates to:
  /// **'Antenatal care'**
  String get experienceCategoryAntenatal;

  /// No description provided for @experienceCategoryBirthPrep.
  ///
  /// In en, this message translates to:
  /// **'Birth preparation'**
  String get experienceCategoryBirthPrep;

  /// No description provided for @experienceCategoryLabour.
  ///
  /// In en, this message translates to:
  /// **'Labour and birth'**
  String get experienceCategoryLabour;

  /// No description provided for @experienceAttributionAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get experienceAttributionAnonymous;

  /// No description provided for @experienceAttributionNamed.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get experienceAttributionNamed;

  /// No description provided for @experienceFormShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your story'**
  String get experienceFormShareTitle;

  /// No description provided for @experienceFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your story'**
  String get experienceFormEditTitle;

  /// No description provided for @experienceFormIntro.
  ///
  /// In en, this message translates to:
  /// **'Your experience might help another woman feel less alone.'**
  String get experienceFormIntro;

  /// No description provided for @experienceFormPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing is shared until you review it and give your consent on the next step.'**
  String get experienceFormPrivacyNote;

  /// No description provided for @experienceFormTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get experienceFormTitleLabel;

  /// No description provided for @experienceFormTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Give your story a short title'**
  String get experienceFormTitleHint;

  /// No description provided for @experienceFormTitleError.
  ///
  /// In en, this message translates to:
  /// **'Add a short title.'**
  String get experienceFormTitleError;

  /// No description provided for @experienceFormTopicLabel.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get experienceFormTopicLabel;

  /// No description provided for @experienceFormTopicHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the one that fits best.'**
  String get experienceFormTopicHint;

  /// No description provided for @experienceFormTopicError.
  ///
  /// In en, this message translates to:
  /// **'Please choose a topic.'**
  String get experienceFormTopicError;

  /// No description provided for @experienceFormStoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Your story'**
  String get experienceFormStoryLabel;

  /// No description provided for @experienceFormStoryHint.
  ///
  /// In en, this message translates to:
  /// **'Write as much or as little as you like. Please don’t include names, phone numbers or other details that could identify you or anyone else.'**
  String get experienceFormStoryHint;

  /// No description provided for @experienceFormStoryPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Start writing…'**
  String get experienceFormStoryPlaceholder;

  /// No description provided for @experienceFormStoryError.
  ///
  /// In en, this message translates to:
  /// **'Your story needs a little more detail (at least {count} characters).'**
  String experienceFormStoryError(int count);

  /// No description provided for @experienceFormAttributionLabel.
  ///
  /// In en, this message translates to:
  /// **'How should we show you?'**
  String get experienceFormAttributionLabel;

  /// No description provided for @experienceFormNameHint.
  ///
  /// In en, this message translates to:
  /// **'A first name or nickname'**
  String get experienceFormNameHint;

  /// No description provided for @experienceFormNameError.
  ///
  /// In en, this message translates to:
  /// **'Add a display name, or choose Anonymous.'**
  String get experienceFormNameError;

  /// No description provided for @experienceFormNamedPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Please don’t use your full name.'**
  String get experienceFormNamedPrivacy;

  /// No description provided for @experienceFormAnonymousPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your story will be shown as “Anonymous”.'**
  String get experienceFormAnonymousPrivacy;

  /// No description provided for @experienceFormReviewButton.
  ///
  /// In en, this message translates to:
  /// **'Review before sharing'**
  String get experienceFormReviewButton;

  /// No description provided for @experienceReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review your story'**
  String get experienceReviewTitle;

  /// No description provided for @experienceReviewIntro.
  ///
  /// In en, this message translates to:
  /// **'Here’s how your story will look.'**
  String get experienceReviewIntro;

  /// No description provided for @experienceReviewSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get experienceReviewSubmit;

  /// No description provided for @experienceReviewSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save as a draft'**
  String get experienceReviewSaveDraft;

  /// No description provided for @experienceReviewKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get experienceReviewKeepEditing;

  /// No description provided for @experienceReviewDraftNote.
  ///
  /// In en, this message translates to:
  /// **'A draft stays only on this device and is never shared. You can submit it whenever you’re ready.'**
  String get experienceReviewDraftNote;

  /// No description provided for @experienceReviewSubmitError.
  ///
  /// In en, this message translates to:
  /// **'Your story couldn’t be submitted. Please try again.'**
  String get experienceReviewSubmitError;

  /// No description provided for @experienceReviewDraftSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved as a draft on this device. Nothing has been shared.'**
  String get experienceReviewDraftSaved;

  /// No description provided for @experienceReviewDraftError.
  ///
  /// In en, this message translates to:
  /// **'Your draft couldn’t be saved. Please try again.'**
  String get experienceReviewDraftError;

  /// No description provided for @experienceConsentText.
  ///
  /// In en, this message translates to:
  /// **'I’d like to share this story in Bloom’s Shared experiences. I understand it will be reviewed first, shown to other women as described above, and that sharing is entirely optional.'**
  String get experienceConsentText;

  /// No description provided for @experiencePreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get experiencePreviewLabel;

  /// No description provided for @experienceShareInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'If you share it'**
  String get experienceShareInfoTitle;

  /// No description provided for @experienceShareInfoShown.
  ///
  /// In en, this message translates to:
  /// **'Your title, story and topic will be shown, after review.'**
  String get experienceShareInfoShown;

  /// No description provided for @experienceShareInfoName.
  ///
  /// In en, this message translates to:
  /// **'It will appear under the name: {name}.'**
  String experienceShareInfoName(String name);

  /// No description provided for @experienceShareInfoPrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Always private'**
  String get experienceShareInfoPrivateTitle;

  /// No description provided for @experienceShareInfoPrivateDetails.
  ///
  /// In en, this message translates to:
  /// **'Your account details, location, journal and mood check-ins.'**
  String get experienceShareInfoPrivateDetails;

  /// No description provided for @experienceDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is one woman’s personal experience, not medical advice. If something is worrying you, please talk to your midwife or doctor.'**
  String get experienceDisclaimer;

  /// No description provided for @experienceSubmittedClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get experienceSubmittedClose;

  /// No description provided for @experienceSubmittedSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your story is saved'**
  String get experienceSubmittedSavedTitle;

  /// No description provided for @experienceSubmittedThankYouTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you for sharing'**
  String get experienceSubmittedThankYouTitle;

  /// No description provided for @experienceSubmittedWaitingMessage.
  ///
  /// In en, this message translates to:
  /// **'Your story is saved on this device, but it hasn’t reached our review team yet. Bloom will try to send it again when it can connect. You can check its status in My stories.'**
  String get experienceSubmittedWaitingMessage;

  /// No description provided for @experienceSubmittedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your story has been received and is pending review. It will appear in Shared experiences once it has been approved. You can follow its progress in My stories.'**
  String get experienceSubmittedMessage;

  /// No description provided for @experienceSubmittedEncouragement.
  ///
  /// In en, this message translates to:
  /// **'Every question and shared experience helps Bloom build a more helpful knowledge bank for women navigating pregnancy.'**
  String get experienceSubmittedEncouragement;

  /// No description provided for @experienceSubmittedViewStories.
  ///
  /// In en, this message translates to:
  /// **'View my stories'**
  String get experienceSubmittedViewStories;

  /// No description provided for @experienceSubmittedBackToFeed.
  ///
  /// In en, this message translates to:
  /// **'Back to Shared experiences'**
  String get experienceSubmittedBackToFeed;

  /// No description provided for @myStoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'My stories'**
  String get myStoriesTitle;

  /// No description provided for @myStoriesWrite.
  ///
  /// In en, this message translates to:
  /// **'Write a story'**
  String get myStoriesWrite;

  /// No description provided for @myStoriesDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this story?'**
  String get myStoriesDeleteTitle;

  /// No description provided for @myStoriesDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from this device.'**
  String get myStoriesDeleteMessage;

  /// No description provided for @myStoriesCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get myStoriesCancel;

  /// No description provided for @myStoriesDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get myStoriesDelete;

  /// No description provided for @myStoriesDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete that story.'**
  String get myStoriesDeleteError;

  /// No description provided for @myStoriesLoadError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load your stories.'**
  String get myStoriesLoadError;

  /// No description provided for @myStoriesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No stories found'**
  String get myStoriesEmptyTitle;

  /// No description provided for @myStoriesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Whenever you’re ready, you can share your experience at any time.'**
  String get myStoriesEmptyMessage;

  /// No description provided for @myStoriesPrivateNote.
  ///
  /// In en, this message translates to:
  /// **'Your stories stay private until you submit them and our team approves them.'**
  String get myStoriesPrivateNote;

  /// No description provided for @myStoriesLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your stories'**
  String get myStoriesLoading;

  /// No description provided for @myStoriesEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get myStoriesEdit;

  /// No description provided for @myStoriesReviewSubmit.
  ///
  /// In en, this message translates to:
  /// **'Review and submit'**
  String get myStoriesReviewSubmit;

  /// No description provided for @myStoriesDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get myStoriesDeleteTooltip;

  /// No description provided for @myStoriesTeamNote.
  ///
  /// In en, this message translates to:
  /// **'A note from our team'**
  String get myStoriesTeamNote;

  /// No description provided for @experienceStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get experienceStatusDraft;

  /// No description provided for @experienceStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get experienceStatusPending;

  /// No description provided for @experienceStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get experienceStatusUnderReview;

  /// No description provided for @experienceStatusPublished.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get experienceStatusPublished;

  /// No description provided for @experienceStatusNotPublished.
  ///
  /// In en, this message translates to:
  /// **'Not published'**
  String get experienceStatusNotPublished;

  /// No description provided for @experienceStatusDraftDescription.
  ///
  /// In en, this message translates to:
  /// **'Only on this device. Nothing has been shared.'**
  String get experienceStatusDraftDescription;

  /// No description provided for @experienceStatusPendingDescription.
  ///
  /// In en, this message translates to:
  /// **'Waiting for our team to take a look.'**
  String get experienceStatusPendingDescription;

  /// No description provided for @experienceStatusUnderReviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Our team is reading it carefully.'**
  String get experienceStatusUnderReviewDescription;

  /// No description provided for @experienceStatusPublishedDescription.
  ///
  /// In en, this message translates to:
  /// **'Shared with other women. Thank you.'**
  String get experienceStatusPublishedDescription;

  /// No description provided for @experienceStatusNotPublishedDescription.
  ///
  /// In en, this message translates to:
  /// **'It wasn’t approved this time.'**
  String get experienceStatusNotPublishedDescription;

  /// No description provided for @experienceSyncPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting to upload'**
  String get experienceSyncPending;

  /// No description provided for @experienceSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'The upload didn’t go through. We’ll try again.'**
  String get experienceSyncFailed;

  /// No description provided for @experienceSubmissionLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your stories'**
  String get experienceSubmissionLoading;

  /// No description provided for @toolsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get toolsScreenTitle;

  /// No description provided for @toolsScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything Bloom can help you with, in one place.'**
  String get toolsScreenSubtitle;

  /// No description provided for @toolCareCircleTitle.
  ///
  /// In en, this message translates to:
  /// **'Care Circle'**
  String get toolCareCircleTitle;

  /// No description provided for @toolCareCircleDescription.
  ///
  /// In en, this message translates to:
  /// **'People and places to turn to'**
  String get toolCareCircleDescription;

  /// No description provided for @toolGrowthTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Growth Tracker'**
  String get toolGrowthTrackerTitle;

  /// No description provided for @toolGrowthTrackerDescription.
  ///
  /// In en, this message translates to:
  /// **'Follow your baby\'s development'**
  String get toolGrowthTrackerDescription;

  /// No description provided for @toolHealthRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Health Records'**
  String get toolHealthRecordsTitle;

  /// No description provided for @toolHealthRecordsDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep your pregnancy medical documents organised'**
  String get toolHealthRecordsDescription;

  /// No description provided for @toolCareLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Care Library'**
  String get toolCareLibraryTitle;

  /// No description provided for @toolCareLibraryDescription.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy articles to explore'**
  String get toolCareLibraryDescription;

  /// No description provided for @toolContractionTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Contraction Tracker'**
  String get toolContractionTrackerTitle;

  /// No description provided for @toolContractionTrackerDescription.
  ///
  /// In en, this message translates to:
  /// **'Time and record contractions'**
  String get toolContractionTrackerDescription;

  /// No description provided for @toolMovementTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Baby Movement Tracker'**
  String get toolMovementTrackerTitle;

  /// No description provided for @toolMovementTrackerDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep a note of kicks and moves'**
  String get toolMovementTrackerDescription;

  /// No description provided for @toolBirthChecklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Birth Preparation Checklist'**
  String get toolBirthChecklistTitle;

  /// No description provided for @toolBirthChecklistDescription.
  ///
  /// In en, this message translates to:
  /// **'Get organised for the big day'**
  String get toolBirthChecklistDescription;

  /// No description provided for @toolDueDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Due Date Calculator'**
  String get toolDueDateTitle;

  /// No description provided for @toolDueDateDescription.
  ///
  /// In en, this message translates to:
  /// **'Estimate your due date'**
  String get toolDueDateDescription;

  /// No description provided for @toolStatusComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get toolStatusComingSoon;

  /// No description provided for @toolStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open tool'**
  String get toolStatusOpen;

  /// No description provided for @toolComingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'{tool} is coming soon.'**
  String toolComingSoonMessage(String tool);

  /// No description provided for @toolCareCircleAddPeople.
  ///
  /// In en, this message translates to:
  /// **'Add the people you trust'**
  String get toolCareCircleAddPeople;

  /// No description provided for @toolCareCircleSaved.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} saved'**
  String toolCareCircleSaved(int count, int total);

  /// No description provided for @toolChecklistStart.
  ///
  /// In en, this message translates to:
  /// **'Start your list'**
  String get toolChecklistStart;

  /// No description provided for @toolChecklistComplete.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get toolChecklistComplete;

  /// No description provided for @toolChecklistProgress.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} ticked off'**
  String toolChecklistProgress(int completed, int total);

  /// No description provided for @toolDueDateAddDates.
  ///
  /// In en, this message translates to:
  /// **'Add your dates'**
  String get toolDueDateAddDates;

  /// No description provided for @toolDueDateStatus.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String toolDueDateStatus(String date);

  /// No description provided for @dueDateSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Let’s set up your pregnancy first'**
  String get dueDateSetupTitle;

  /// No description provided for @dueDateSetupMessage.
  ///
  /// In en, this message translates to:
  /// **'Finish the short setup questions and your due date calculator will be ready.'**
  String get dueDateSetupMessage;

  /// No description provided for @dueDateLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading pregnancy information'**
  String get dueDateLoading;

  /// No description provided for @dueDateCalculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate due date'**
  String get dueDateCalculate;

  /// No description provided for @dueDateSave.
  ///
  /// In en, this message translates to:
  /// **'Save to my pregnancy'**
  String get dueDateSave;

  /// No description provided for @dueDateSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. Your due date is up to date in Bloom.'**
  String get dueDateSaved;

  /// No description provided for @dueDateSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save just now. Please try again.'**
  String get dueDateSaveError;

  /// No description provided for @dueDateReplaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace your confirmed due date?'**
  String get dueDateReplaceTitle;

  /// No description provided for @dueDateReplaceMessage.
  ///
  /// In en, this message translates to:
  /// **'Your current due date was confirmed by your healthcare professional. Changing it here won’t change what they have on record. Do you want to replace it?'**
  String get dueDateReplaceMessage;

  /// No description provided for @dueDateKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get dueDateKeep;

  /// No description provided for @dueDateReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace it'**
  String get dueDateReplace;

  /// No description provided for @dueDateConfirmedBanner.
  ///
  /// In en, this message translates to:
  /// **'Your due date was confirmed by your healthcare professional. If you change it here, we’ll ask you to confirm first.'**
  String get dueDateConfirmedBanner;

  /// No description provided for @dueDateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is an estimate, not a promise. Babies can arrive before or after their due date, and that’s very common. Only your healthcare professional can confirm your due date, and Bloom can’t replace their care.'**
  String get dueDateDisclaimer;

  /// No description provided for @dueDateCalculateMethod.
  ///
  /// In en, this message translates to:
  /// **'How would you like to calculate?'**
  String get dueDateCalculateMethod;

  /// No description provided for @dueDateMethodLmp.
  ///
  /// In en, this message translates to:
  /// **'Last menstrual period'**
  String get dueDateMethodLmp;

  /// No description provided for @dueDateMethodConception.
  ///
  /// In en, this message translates to:
  /// **'Conception date'**
  String get dueDateMethodConception;

  /// No description provided for @dueDateMethodIvf.
  ///
  /// In en, this message translates to:
  /// **'IVF transfer'**
  String get dueDateMethodIvf;

  /// No description provided for @dueDateMethodUltrasound.
  ///
  /// In en, this message translates to:
  /// **'Ultrasound'**
  String get dueDateMethodUltrasound;

  /// No description provided for @dueDateMethodKnown.
  ///
  /// In en, this message translates to:
  /// **'I know my due date'**
  String get dueDateMethodKnown;

  /// No description provided for @dueDateMethodConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed by my healthcare provider'**
  String get dueDateMethodConfirmed;

  /// No description provided for @dueDateMethodUnknown.
  ///
  /// In en, this message translates to:
  /// **'I don’t know'**
  String get dueDateMethodUnknown;

  /// No description provided for @dueDateHintLmp.
  ///
  /// In en, this message translates to:
  /// **'Count from the first day of your last period.'**
  String get dueDateHintLmp;

  /// No description provided for @dueDateHintConception.
  ///
  /// In en, this message translates to:
  /// **'Use this if you know the day you conceived.'**
  String get dueDateHintConception;

  /// No description provided for @dueDateHintIvf.
  ///
  /// In en, this message translates to:
  /// **'We’ll use your transfer date and the age of the embryo.'**
  String get dueDateHintIvf;

  /// No description provided for @dueDateHintUltrasound.
  ///
  /// In en, this message translates to:
  /// **'Use the date of your scan and the age it gave you.'**
  String get dueDateHintUltrasound;

  /// No description provided for @dueDateHintKnown.
  ///
  /// In en, this message translates to:
  /// **'Add a date you were given or worked out yourself.'**
  String get dueDateHintKnown;

  /// No description provided for @dueDateHintConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Use the due date your doctor or midwife gave you.'**
  String get dueDateHintConfirmed;

  /// No description provided for @dueDateHintUnknown.
  ///
  /// In en, this message translates to:
  /// **'That’s okay. You can add your dates whenever you’re ready.'**
  String get dueDateHintUnknown;

  /// No description provided for @dueDateLabelLmp.
  ///
  /// In en, this message translates to:
  /// **'First day of last menstrual period'**
  String get dueDateLabelLmp;

  /// No description provided for @dueDateLabelConception.
  ///
  /// In en, this message translates to:
  /// **'Conception date'**
  String get dueDateLabelConception;

  /// No description provided for @dueDateLabelTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer date'**
  String get dueDateLabelTransfer;

  /// No description provided for @dueDateLabelScan.
  ///
  /// In en, this message translates to:
  /// **'Scan date'**
  String get dueDateLabelScan;

  /// No description provided for @dueDateLabelEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated due date'**
  String get dueDateLabelEstimated;

  /// No description provided for @dueDateLabelConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Provider-confirmed due date'**
  String get dueDateLabelConfirmed;

  /// No description provided for @dueDateSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get dueDateSelectDate;

  /// No description provided for @dueDateRegularQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are your menstrual cycles generally regular?'**
  String get dueDateRegularQuestion;

  /// No description provided for @dueDateRegularYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, they are regular'**
  String get dueDateRegularYes;

  /// No description provided for @dueDateRegularNo.
  ///
  /// In en, this message translates to:
  /// **'No, they are irregular'**
  String get dueDateRegularNo;

  /// No description provided for @dueDateCycleLength.
  ///
  /// In en, this message translates to:
  /// **'What is your usual cycle length?'**
  String get dueDateCycleLength;

  /// No description provided for @dueDateDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String dueDateDays(int count);

  /// No description provided for @dueDateCycleRange.
  ///
  /// In en, this message translates to:
  /// **'Cycle lengths between 21 and 35 days can adjust your due date. Outside that range, please pick “irregular” and confirm your dating with your healthcare provider.'**
  String get dueDateCycleRange;

  /// No description provided for @dueDateScanAge.
  ///
  /// In en, this message translates to:
  /// **'How far along were you at the scan?'**
  String get dueDateScanAge;

  /// No description provided for @dueDateWeeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get dueDateWeeks;

  /// No description provided for @dueDateDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get dueDateDaysLabel;

  /// No description provided for @dueDateEmbryoAge.
  ///
  /// In en, this message translates to:
  /// **'Embryo age'**
  String get dueDateEmbryoAge;

  /// No description provided for @dueDateEmbryoDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day} embryo'**
  String dueDateEmbryoDay(int day);

  /// No description provided for @dueDateEstimatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated due date'**
  String get dueDateEstimatedLabel;

  /// No description provided for @dueDateConfidenceConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Provider confirmed'**
  String get dueDateConfidenceConfirmed;

  /// No description provided for @dueDateConfidenceLow.
  ///
  /// In en, this message translates to:
  /// **'Needs confirmation'**
  String get dueDateConfidenceLow;

  /// No description provided for @dueDateConfidenceEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get dueDateConfidenceEstimated;

  /// No description provided for @dueDateDatesNeedReview.
  ///
  /// In en, this message translates to:
  /// **'Your dates need a second look'**
  String get dueDateDatesNeedReview;

  /// No description provided for @dueDateFuturePregnancy.
  ///
  /// In en, this message translates to:
  /// **'They put the start of your pregnancy in the future.'**
  String get dueDateFuturePregnancy;

  /// No description provided for @dueDateUnknownReassurance.
  ///
  /// In en, this message translates to:
  /// **'That’s completely okay. You can add your dates whenever you’re ready. A healthcare professional can also help you work out how far along you are.'**
  String get dueDateUnknownReassurance;

  /// No description provided for @dueDateGestationalAge.
  ///
  /// In en, this message translates to:
  /// **'{weeks} weeks, {days} days'**
  String dueDateGestationalAge(int weeks, int days);

  /// No description provided for @dueDateTrimester.
  ///
  /// In en, this message translates to:
  /// **'is how far along you are today (trimester {number})'**
  String dueDateTrimester(int number);

  /// No description provided for @dueDateAboutDate.
  ///
  /// In en, this message translates to:
  /// **'About this date'**
  String get dueDateAboutDate;

  /// No description provided for @dueDateMilestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get dueDateMilestones;

  /// No description provided for @dueDateTwelveWeeks.
  ///
  /// In en, this message translates to:
  /// **'12 weeks'**
  String get dueDateTwelveWeeks;

  /// No description provided for @dueDateReached.
  ///
  /// In en, this message translates to:
  /// **'Reached'**
  String get dueDateReached;

  /// No description provided for @dueDateEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated {relative}'**
  String dueDateEstimated(String relative);

  /// No description provided for @dueDateDueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get dueDateDueDate;

  /// No description provided for @dueDateToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get dueDateToday;

  /// No description provided for @dueDateTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get dueDateTomorrow;

  /// No description provided for @dueDateYesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get dueDateYesterday;

  /// No description provided for @dueDateInDays.
  ///
  /// In en, this message translates to:
  /// **'in {count} days'**
  String dueDateInDays(int count);

  /// No description provided for @dueDateDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String dueDateDaysAgo(int count);

  /// No description provided for @dueDateNoteUserProvided.
  ///
  /// In en, this message translates to:
  /// **'This date was provided by you and has not been confirmed by a healthcare professional.'**
  String get dueDateNoteUserProvided;

  /// No description provided for @dueDateNoteIrregularCycles.
  ///
  /// In en, this message translates to:
  /// **'When cycles vary, a last-period date can be unreliable. A dating scan gives a more accurate date, and your midwife or doctor can confirm it.'**
  String get dueDateNoteIrregularCycles;

  /// No description provided for @dueDateScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Due Date Calculator'**
  String get dueDateScreenTitle;

  /// No description provided for @dueDateErrorSelectMethod.
  ///
  /// In en, this message translates to:
  /// **'Please select how your pregnancy is dated.'**
  String get dueDateErrorSelectMethod;

  /// No description provided for @dueDateErrorLmp.
  ///
  /// In en, this message translates to:
  /// **'Please enter the first day of your last menstrual period.'**
  String get dueDateErrorLmp;

  /// No description provided for @dueDateErrorCycleRegularity.
  ///
  /// In en, this message translates to:
  /// **'Please tell us whether your menstrual cycles are regular.'**
  String get dueDateErrorCycleRegularity;

  /// No description provided for @dueDateErrorCycleLength.
  ///
  /// In en, this message translates to:
  /// **'Please enter a cycle length between 21 and 35 days.'**
  String get dueDateErrorCycleLength;

  /// No description provided for @dueDateErrorConception.
  ///
  /// In en, this message translates to:
  /// **'Please enter your conception date.'**
  String get dueDateErrorConception;

  /// No description provided for @dueDateErrorTransfer.
  ///
  /// In en, this message translates to:
  /// **'Please enter your embryo transfer date.'**
  String get dueDateErrorTransfer;

  /// No description provided for @dueDateErrorEmbryoAge.
  ///
  /// In en, this message translates to:
  /// **'Embryo age must be 3, 5 or 6 days.'**
  String get dueDateErrorEmbryoAge;

  /// No description provided for @dueDateErrorScanDate.
  ///
  /// In en, this message translates to:
  /// **'Please enter your ultrasound date.'**
  String get dueDateErrorScanDate;

  /// No description provided for @dueDateErrorScanWeeks.
  ///
  /// In en, this message translates to:
  /// **'Please enter the gestational weeks from your scan.'**
  String get dueDateErrorScanWeeks;

  /// No description provided for @dueDateErrorScanDays.
  ///
  /// In en, this message translates to:
  /// **'Gestational days must be between 0 and 6.'**
  String get dueDateErrorScanDays;

  /// No description provided for @dueDateErrorEstimatedDate.
  ///
  /// In en, this message translates to:
  /// **'Please enter your estimated due date.'**
  String get dueDateErrorEstimatedDate;

  /// No description provided for @dueDateErrorConfirmedDate.
  ///
  /// In en, this message translates to:
  /// **'Please enter the due date confirmed by your healthcare professional.'**
  String get dueDateErrorConfirmedDate;

  /// No description provided for @dueDateErrorCalculation.
  ///
  /// In en, this message translates to:
  /// **'We could not calculate your estimated due date. Please check your information.'**
  String get dueDateErrorCalculation;

  /// No description provided for @dueDateErrorGeneral.
  ///
  /// In en, this message translates to:
  /// **'Please check your pregnancy dating information.'**
  String get dueDateErrorGeneral;

  /// No description provided for @dueDateErrorLmpFuture.
  ///
  /// In en, this message translates to:
  /// **'The last period date cannot be in the future.'**
  String get dueDateErrorLmpFuture;

  /// No description provided for @dueDateErrorLmpTooOld.
  ///
  /// In en, this message translates to:
  /// **'That date is too long ago for a current pregnancy.'**
  String get dueDateErrorLmpTooOld;

  /// No description provided for @dueDateErrorWeeksRange.
  ///
  /// In en, this message translates to:
  /// **'Gestational weeks must be between 0 and 40.'**
  String get dueDateErrorWeeksRange;

  /// No description provided for @dueDateErrorDaysRange.
  ///
  /// In en, this message translates to:
  /// **'Gestational days must be between 0 and 6.'**
  String get dueDateErrorDaysRange;

  /// No description provided for @dueDateErrorAgeLimit.
  ///
  /// In en, this message translates to:
  /// **'Gestational age cannot exceed 40 weeks.'**
  String get dueDateErrorAgeLimit;

  /// No description provided for @dueDateErrorScanFuture.
  ///
  /// In en, this message translates to:
  /// **'The scan date cannot be in the future.'**
  String get dueDateErrorScanFuture;

  /// No description provided for @dueDateErrorConceptionFuture.
  ///
  /// In en, this message translates to:
  /// **'The conception date cannot be in the future.'**
  String get dueDateErrorConceptionFuture;

  /// No description provided for @dueDateErrorTransferFuture.
  ///
  /// In en, this message translates to:
  /// **'The transfer date cannot be in the future.'**
  String get dueDateErrorTransferFuture;

  /// No description provided for @checklistScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Birth Preparation Checklist'**
  String get checklistScreenTitle;

  /// No description provided for @checklistMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get checklistMoreOptions;

  /// No description provided for @checklistStartOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get checklistStartOver;

  /// No description provided for @checklistResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Start over?'**
  String get checklistResetTitle;

  /// No description provided for @checklistResetMessage.
  ///
  /// In en, this message translates to:
  /// **'This clears every tick. Your checklist stays, so you can begin again.'**
  String get checklistResetMessage;

  /// No description provided for @checklistCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get checklistCancel;

  /// No description provided for @checklistClearTicks.
  ///
  /// In en, this message translates to:
  /// **'Clear ticks'**
  String get checklistClearTicks;

  /// No description provided for @checklistToggleError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save that tick. Please try again.'**
  String get checklistToggleError;

  /// No description provided for @checklistResetError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t clear your ticks. Please try again.'**
  String get checklistResetError;

  /// No description provided for @checklistEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your checklist is on its way'**
  String get checklistEmptyTitle;

  /// No description provided for @checklistEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Items will appear here soon.'**
  String get checklistEmptyMessage;

  /// No description provided for @checklistEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get checklistEverything;

  /// No description provided for @checklistStillToDo.
  ///
  /// In en, this message translates to:
  /// **'Still to do ({count})'**
  String checklistStillToDo(int count);

  /// No description provided for @checklistEverythingDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Everything is ticked off'**
  String get checklistEverythingDoneTitle;

  /// No description provided for @checklistEverythingDoneMessage.
  ///
  /// In en, this message translates to:
  /// **'Lovely. Switch to “Everything” to see your full list.'**
  String get checklistEverythingDoneMessage;

  /// No description provided for @checklistSafetyNote.
  ///
  /// In en, this message translates to:
  /// **'This is a general guide, not a packing rule. Ask your maternity facility what they need, and follow their advice. Ticking items here is only about getting organised. If you notice any warning signs, contact your maternity team or get medical help rather than finishing the list.'**
  String get checklistSafetyNote;

  /// No description provided for @checklistAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get checklistAllDone;

  /// No description provided for @checklistGettingOrganised.
  ///
  /// In en, this message translates to:
  /// **'Getting organised'**
  String get checklistGettingOrganised;

  /// No description provided for @checklistProgressCount.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} ticked off'**
  String checklistProgressCount(int completed, int total);

  /// No description provided for @checklistCompletedOn.
  ///
  /// In en, this message translates to:
  /// **'Ticked off {date}'**
  String checklistCompletedOn(String date);

  /// No description provided for @checklistEncouragementEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your checklist will appear here.'**
  String get checklistEncouragementEmpty;

  /// No description provided for @checklistEncouragementComplete.
  ///
  /// In en, this message translates to:
  /// **'Everything is ticked off. Well done.'**
  String get checklistEncouragementComplete;

  /// No description provided for @checklistEncouragementStart.
  ///
  /// In en, this message translates to:
  /// **'There’s no rush. Start with whatever feels easiest.'**
  String get checklistEncouragementStart;

  /// No description provided for @checklistEncouragementHalfway.
  ///
  /// In en, this message translates to:
  /// **'A lovely start. Take it one step at a time.'**
  String get checklistEncouragementHalfway;

  /// No description provided for @checklistEncouragementAlmost.
  ///
  /// In en, this message translates to:
  /// **'You’re well on your way.'**
  String get checklistEncouragementAlmost;

  /// No description provided for @checklistCategoryBirthPlanning.
  ///
  /// In en, this message translates to:
  /// **'Birth planning'**
  String get checklistCategoryBirthPlanning;

  /// No description provided for @checklistCategoryMothersBag.
  ///
  /// In en, this message translates to:
  /// **'Your bag'**
  String get checklistCategoryMothersBag;

  /// No description provided for @checklistCategoryBabyBag.
  ///
  /// In en, this message translates to:
  /// **'Baby’s bag'**
  String get checklistCategoryBabyBag;

  /// No description provided for @checklistCategoryTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel and support'**
  String get checklistCategoryTravel;

  /// No description provided for @checklistCategoryHome.
  ///
  /// In en, this message translates to:
  /// **'Home preparation'**
  String get checklistCategoryHome;

  /// No description provided for @checklistTimingAntenatal.
  ///
  /// In en, this message translates to:
  /// **'During antenatal visits'**
  String get checklistTimingAntenatal;

  /// No description provided for @checklistTimingBeforeFinalMonth.
  ///
  /// In en, this message translates to:
  /// **'Before the final month'**
  String get checklistTimingBeforeFinalMonth;

  /// No description provided for @checklistTimingBeforeDueDate.
  ///
  /// In en, this message translates to:
  /// **'Before your due date'**
  String get checklistTimingBeforeDueDate;

  /// No description provided for @checklistTimingFewWeeks.
  ///
  /// In en, this message translates to:
  /// **'A few weeks before your due date'**
  String get checklistTimingFewWeeks;

  /// No description provided for @checklistTimingFourToSixWeeks.
  ///
  /// In en, this message translates to:
  /// **'Around 4–6 weeks before your due date'**
  String get checklistTimingFourToSixWeeks;

  /// No description provided for @checklistTimingBeforeBabyArrives.
  ///
  /// In en, this message translates to:
  /// **'Before the baby arrives'**
  String get checklistTimingBeforeBabyArrives;

  /// No description provided for @checklistBirthPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Discuss your birth preferences'**
  String get checklistBirthPlanTitle;

  /// No description provided for @checklistBirthPlanDescription.
  ///
  /// In en, this message translates to:
  /// **'Talk with your maternity care provider about your preferences, available options, and what may change if your care needs change.'**
  String get checklistBirthPlanDescription;

  /// No description provided for @checklistBirthCompanionTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your birth companion'**
  String get checklistBirthCompanionTitle;

  /// No description provided for @checklistBirthCompanionDescription.
  ///
  /// In en, this message translates to:
  /// **'Decide who you would like to support you and confirm your maternity facility’s companion policy.'**
  String get checklistBirthCompanionDescription;

  /// No description provided for @checklistMaternityRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Organise your maternity records'**
  String get checklistMaternityRecordsTitle;

  /// No description provided for @checklistMaternityRecordsDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep your antenatal notes, test results, scan reports, identification, and required documents together.'**
  String get checklistMaternityRecordsDescription;

  /// No description provided for @checklistFacilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your facility’s requirements'**
  String get checklistFacilityTitle;

  /// No description provided for @checklistFacilityDescription.
  ///
  /// In en, this message translates to:
  /// **'Ask your maternity facility what to bring, what they provide, visiting rules, payment arrangements, and who to contact.'**
  String get checklistFacilityDescription;

  /// No description provided for @checklistMothersClothesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack comfortable clothes'**
  String get checklistMothersClothesTitle;

  /// No description provided for @checklistMothersClothesDescription.
  ///
  /// In en, this message translates to:
  /// **'Pack loose, comfortable clothing and a going-home outfit.'**
  String get checklistMothersClothesDescription;

  /// No description provided for @checklistToiletriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack personal care items'**
  String get checklistToiletriesTitle;

  /// No description provided for @checklistToiletriesDescription.
  ///
  /// In en, this message translates to:
  /// **'Add toiletries, a towel, slippers, underwear, and other personal items you normally use.'**
  String get checklistToiletriesDescription;

  /// No description provided for @checklistMaternityPadsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack maternity pads'**
  String get checklistMaternityPadsTitle;

  /// No description provided for @checklistMaternityPadsDescription.
  ///
  /// In en, this message translates to:
  /// **'Pack maternity pads or the alternative recommended by your maternity facility.'**
  String get checklistMaternityPadsDescription;

  /// No description provided for @checklistPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack your phone and charger'**
  String get checklistPhoneTitle;

  /// No description provided for @checklistPhoneDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep your phone, charger, and any permitted power bank together.'**
  String get checklistPhoneDescription;

  /// No description provided for @checklistBabyClothesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack newborn clothes'**
  String get checklistBabyClothesTitle;

  /// No description provided for @checklistBabyClothesDescription.
  ///
  /// In en, this message translates to:
  /// **'Pack a few clean outfits appropriate for the weather, including a going-home outfit.'**
  String get checklistBabyClothesDescription;

  /// No description provided for @checklistNappiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack nappies and changing supplies'**
  String get checklistNappiesTitle;

  /// No description provided for @checklistNappiesDescription.
  ///
  /// In en, this message translates to:
  /// **'Pack newborn nappies and the changing supplies recommended by your facility.'**
  String get checklistNappiesDescription;

  /// No description provided for @checklistBlanketTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack a baby blanket'**
  String get checklistBlanketTitle;

  /// No description provided for @checklistBlanketDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a clean blanket suitable for the weather and your facility’s guidance.'**
  String get checklistBlanketDescription;

  /// No description provided for @checklistTransportTitle.
  ///
  /// In en, this message translates to:
  /// **'Arrange transport to the facility'**
  String get checklistTransportTitle;

  /// No description provided for @checklistTransportDescription.
  ///
  /// In en, this message translates to:
  /// **'Plan how you will get to your maternity facility, including a backup option.'**
  String get checklistTransportDescription;

  /// No description provided for @checklistContactsTitle.
  ///
  /// In en, this message translates to:
  /// **'Save important contact numbers'**
  String get checklistContactsTitle;

  /// No description provided for @checklistContactsDescription.
  ///
  /// In en, this message translates to:
  /// **'Save your maternity facility, care provider, birth companion, and transport contact numbers.'**
  String get checklistContactsDescription;

  /// No description provided for @checklistHomeSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Arrange help with home responsibilities'**
  String get checklistHomeSupportTitle;

  /// No description provided for @checklistHomeSupportDescription.
  ///
  /// In en, this message translates to:
  /// **'Discuss who can help with meals, household tasks, other children, pets, or errands while you are away.'**
  String get checklistHomeSupportDescription;

  /// No description provided for @checklistSleepSpaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Prepare a safe sleep space'**
  String get checklistSleepSpaceTitle;

  /// No description provided for @checklistSleepSpaceDescription.
  ///
  /// In en, this message translates to:
  /// **'Prepare a separate, firm, flat sleep surface for your baby and follow current safe-sleep guidance.'**
  String get checklistSleepSpaceDescription;

  /// No description provided for @checklistBabyLaundryTitle.
  ///
  /// In en, this message translates to:
  /// **'Wash and organise baby clothes'**
  String get checklistBabyLaundryTitle;

  /// No description provided for @checklistBabyLaundryDescription.
  ///
  /// In en, this message translates to:
  /// **'Wash the baby’s clothes and bedding, then store them somewhere clean and easy to reach.'**
  String get checklistBabyLaundryDescription;

  /// No description provided for @movementTitle.
  ///
  /// In en, this message translates to:
  /// **'Baby Movement'**
  String get movementTitle;

  /// No description provided for @movementSessionInProgress.
  ///
  /// In en, this message translates to:
  /// **'Session in progress'**
  String get movementSessionInProgress;

  /// No description provided for @movementStartSession.
  ///
  /// In en, this message translates to:
  /// **'Start new movement session'**
  String get movementStartSession;

  /// No description provided for @movementEndSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get movementEndSession;

  /// No description provided for @movementHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get movementHistory;

  /// No description provided for @movementSessionDetails.
  ///
  /// In en, this message translates to:
  /// **'Session Details'**
  String get movementSessionDetails;

  /// No description provided for @movementSession.
  ///
  /// In en, this message translates to:
  /// **'SESSION'**
  String get movementSession;

  /// No description provided for @movementPeriod.
  ///
  /// In en, this message translates to:
  /// **'PERIOD'**
  String get movementPeriod;

  /// No description provided for @movementLast.
  ///
  /// In en, this message translates to:
  /// **'LAST'**
  String get movementLast;

  /// No description provided for @movementCount.
  ///
  /// In en, this message translates to:
  /// **'COUNT'**
  String get movementCount;

  /// No description provided for @movementSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get movementSessions;

  /// No description provided for @movementTotalTime.
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get movementTotalTime;

  /// No description provided for @movementAverageTime.
  ///
  /// In en, this message translates to:
  /// **'Avg. Time'**
  String get movementAverageTime;

  /// No description provided for @movementTimes.
  ///
  /// In en, this message translates to:
  /// **'times'**
  String get movementTimes;

  /// No description provided for @movementMinutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get movementMinutes;

  /// No description provided for @movementHours.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get movementHours;

  /// No description provided for @movementNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet'**
  String get movementNoSessions;

  /// No description provided for @movementNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records for this day'**
  String get movementNoRecords;

  /// No description provided for @movementSessionSummary.
  ///
  /// In en, this message translates to:
  /// **'Session Summary'**
  String get movementSessionSummary;

  /// No description provided for @movementRecordedCount.
  ///
  /// In en, this message translates to:
  /// **'Movements recorded'**
  String get movementRecordedCount;

  /// No description provided for @movementDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get movementDuration;

  /// No description provided for @movementStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get movementStarted;

  /// No description provided for @movementEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get movementEnded;

  /// No description provided for @movementNotEnded.
  ///
  /// In en, this message translates to:
  /// **'Not ended'**
  String get movementNotEnded;

  /// No description provided for @movementInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get movementInProgress;

  /// No description provided for @movementRecordedMovements.
  ///
  /// In en, this message translates to:
  /// **'Recorded Movements'**
  String get movementRecordedMovements;

  /// No description provided for @movementNoMovements.
  ///
  /// In en, this message translates to:
  /// **'No movements recorded.'**
  String get movementNoMovements;

  /// No description provided for @movementMovement.
  ///
  /// In en, this message translates to:
  /// **'Movement {number}'**
  String movementMovement(int number);

  /// No description provided for @movementNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get movementNotes;

  /// No description provided for @movementEditTime.
  ///
  /// In en, this message translates to:
  /// **'Edit time'**
  String get movementEditTime;

  /// No description provided for @movementDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get movementDelete;

  /// No description provided for @movementDeleteMovement.
  ///
  /// In en, this message translates to:
  /// **'Delete movement'**
  String get movementDeleteMovement;

  /// No description provided for @movementDeleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'This movement record will be permanently deleted.'**
  String get movementDeleteConfirmation;

  /// No description provided for @movementCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get movementCancel;

  /// No description provided for @movementUpdated.
  ///
  /// In en, this message translates to:
  /// **'Movement updated.'**
  String get movementUpdated;

  /// No description provided for @movementDeleted.
  ///
  /// In en, this message translates to:
  /// **'Movement deleted.'**
  String get movementDeleted;

  /// No description provided for @movementNotFound.
  ///
  /// In en, this message translates to:
  /// **'This movement could not be found.'**
  String get movementNotFound;

  /// No description provided for @movementSessionNotFound.
  ///
  /// In en, this message translates to:
  /// **'This session could not be found.'**
  String get movementSessionNotFound;

  /// No description provided for @movementDeleteError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t delete that movement. Please try again.'**
  String get movementDeleteError;

  /// No description provided for @movementUrgentGuidance.
  ///
  /// In en, this message translates to:
  /// **'If your baby’s movements decrease, stop, become weaker or change from their usual pattern, contact your maternity team immediately. Do not wait until the following day.'**
  String get movementUrgentGuidance;

  /// No description provided for @movementSessionCount.
  ///
  /// In en, this message translates to:
  /// **'{count} {label}'**
  String movementSessionCount(int count, String label);

  /// No description provided for @movementSingularSession.
  ///
  /// In en, this message translates to:
  /// **'session'**
  String get movementSingularSession;

  /// No description provided for @movementPluralSessions.
  ///
  /// In en, this message translates to:
  /// **'sessions'**
  String get movementPluralSessions;

  /// No description provided for @movementStartNewSession.
  ///
  /// In en, this message translates to:
  /// **'Start new movement session'**
  String get movementStartNewSession;

  /// No description provided for @careCircleTitle.
  ///
  /// In en, this message translates to:
  /// **'Safety Circle'**
  String get careCircleTitle;

  /// No description provided for @careCircleLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your Safety Circle'**
  String get careCircleLoadErrorTitle;

  /// No description provided for @careCircleTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please try again'**
  String get careCircleTryAgain;

  /// No description provided for @careCircleYourCircle.
  ///
  /// In en, this message translates to:
  /// **'Your circle'**
  String get careCircleYourCircle;

  /// No description provided for @careCircleHiddenContacts.
  ///
  /// In en, this message translates to:
  /// **'Hidden contacts ({count})'**
  String careCircleHiddenContacts(int count);

  /// No description provided for @careCircleHiddenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Kept on your phone, not shown in your circle.'**
  String get careCircleHiddenSubtitle;

  /// No description provided for @careCircleHiddenNotice.
  ///
  /// In en, this message translates to:
  /// **'{name} is hidden. Find them under Hidden contacts.'**
  String careCircleHiddenNotice(Object name);

  /// No description provided for @careCircleUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update that contact. Try again.'**
  String get careCircleUpdateError;

  /// No description provided for @careCircleRemoveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t remove that contact. Please try again.'**
  String get careCircleRemoveError;

  /// No description provided for @careCircleRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String careCircleRemoveTitle(Object name);

  /// No description provided for @careCircleRemoveMessage.
  ///
  /// In en, this message translates to:
  /// **'They\'ll be removed from your Safety Circle on this phone. You can add someone again any time.'**
  String get careCircleRemoveMessage;

  /// No description provided for @careCircleCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get careCircleCancel;

  /// No description provided for @careCircleRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get careCircleRemove;

  /// No description provided for @careCircleNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get careCircleNeedHelp;

  /// No description provided for @careCircleFindNearbyHospital.
  ///
  /// In en, this message translates to:
  /// **'Find a nearby hospital or maternity clinic.'**
  String get careCircleFindNearbyHospital;

  /// No description provided for @careCircleReachSavedHospital.
  ///
  /// In en, this message translates to:
  /// **'Reach the hospital you\'ve saved in your Safety Circle.'**
  String get careCircleReachSavedHospital;

  /// No description provided for @careCircleCall.
  ///
  /// In en, this message translates to:
  /// **'Call {name}'**
  String careCircleCall(Object name);

  /// No description provided for @careCircleView.
  ///
  /// In en, this message translates to:
  /// **'View {name}'**
  String careCircleView(Object name);

  /// No description provided for @careCircleFindHospital.
  ///
  /// In en, this message translates to:
  /// **'Find a hospital'**
  String get careCircleFindHospital;

  /// No description provided for @careCircleIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Your support, close at hand'**
  String get careCircleIntroTitle;

  /// No description provided for @careCircleIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Add the people and places you may want to reach during your pregnancy. Your details stay on this phone.'**
  String get careCircleIntroBody;

  /// No description provided for @careCircleSafetyTitle.
  ///
  /// In en, this message translates to:
  /// **'A little safety reminder'**
  String get careCircleSafetyTitle;

  /// No description provided for @careCircleSafetyBody1.
  ///
  /// In en, this message translates to:
  /// **'Your Safety Circle is here to help you keep important contacts close.'**
  String get careCircleSafetyBody1;

  /// No description provided for @careCircleSafetyBody2.
  ///
  /// In en, this message translates to:
  /// **'It is not an emergency service and does not replace medical care.'**
  String get careCircleSafetyBody2;

  /// No description provided for @careCircleSafetyBody3.
  ///
  /// In en, this message translates to:
  /// **'If you think you may be experiencing an emergency, contact your local emergency service or go to the nearest appropriate health facility.'**
  String get careCircleSafetyBody3;

  /// No description provided for @careCircleSafetyBody4.
  ///
  /// In en, this message translates to:
  /// **'Keep your care provider informed about any concerns during your pregnancy.'**
  String get careCircleSafetyBody4;

  /// No description provided for @careCirclePartner.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get careCirclePartner;

  /// No description provided for @careCircleDoctor.
  ///
  /// In en, this message translates to:
  /// **'GP / Doctor'**
  String get careCircleDoctor;

  /// No description provided for @careCircleHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital / Maternity Clinic'**
  String get careCircleHospital;

  /// No description provided for @careCircleFriend.
  ///
  /// In en, this message translates to:
  /// **'Friend'**
  String get careCircleFriend;

  /// No description provided for @careCircleTrustedPerson.
  ///
  /// In en, this message translates to:
  /// **'Trusted person'**
  String get careCircleTrustedPerson;

  /// No description provided for @careCircleName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get careCircleName;

  /// No description provided for @careCirclePartnerName.
  ///
  /// In en, this message translates to:
  /// **'Partner\'s name'**
  String get careCirclePartnerName;

  /// No description provided for @careCircleDoctorName.
  ///
  /// In en, this message translates to:
  /// **'Doctor or clinic name'**
  String get careCircleDoctorName;

  /// No description provided for @careCircleHospitalName.
  ///
  /// In en, this message translates to:
  /// **'Hospital or clinic name'**
  String get careCircleHospitalName;

  /// No description provided for @careCircleAddPartner.
  ///
  /// In en, this message translates to:
  /// **'Add partner'**
  String get careCircleAddPartner;

  /// No description provided for @careCircleAddDoctor.
  ///
  /// In en, this message translates to:
  /// **'Add GP or doctor'**
  String get careCircleAddDoctor;

  /// No description provided for @careCircleAddFriend.
  ///
  /// In en, this message translates to:
  /// **'Add friend'**
  String get careCircleAddFriend;

  /// No description provided for @careCircleAddTrustedPerson.
  ///
  /// In en, this message translates to:
  /// **'Add trusted person'**
  String get careCircleAddTrustedPerson;

  /// No description provided for @careCirclePartnerHelp.
  ///
  /// In en, this message translates to:
  /// **'Someone who can support you emotionally and practically throughout your pregnancy.'**
  String get careCirclePartnerHelp;

  /// No description provided for @careCircleDoctorHelp.
  ///
  /// In en, this message translates to:
  /// **'A healthcare professional you can contact about your pregnancy and care.'**
  String get careCircleDoctorHelp;

  /// No description provided for @careCircleHospitalHelp.
  ///
  /// In en, this message translates to:
  /// **'A hospital or maternity clinic you may plan to visit for care or birth.'**
  String get careCircleHospitalHelp;

  /// No description provided for @careCircleFriendHelp.
  ///
  /// In en, this message translates to:
  /// **'A friend you feel comfortable reaching out to when you need support.'**
  String get careCircleFriendHelp;

  /// No description provided for @careCircleTrustedHelp.
  ///
  /// In en, this message translates to:
  /// **'Someone you trust and feel safe contacting when you need help.'**
  String get careCircleTrustedHelp;

  /// No description provided for @careCircleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get careCircleEdit;

  /// No description provided for @careCircleHide.
  ///
  /// In en, this message translates to:
  /// **'Hide contact'**
  String get careCircleHide;

  /// No description provided for @careCircleUnhide.
  ///
  /// In en, this message translates to:
  /// **'Show contact'**
  String get careCircleUnhide;

  /// No description provided for @careCircleMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get careCircleMoreOptions;

  /// No description provided for @careCircleNoPhone.
  ///
  /// In en, this message translates to:
  /// **'No phone number added'**
  String get careCircleNoPhone;

  /// No description provided for @careCircleReported24Hours.
  ///
  /// In en, this message translates to:
  /// **'Reported as open 24 hours'**
  String get careCircleReported24Hours;

  /// No description provided for @careCircleAddDetailsMyself.
  ///
  /// In en, this message translates to:
  /// **'Add details myself'**
  String get careCircleAddDetailsMyself;

  /// No description provided for @careCircleEditDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit details'**
  String get careCircleEditDetails;

  /// No description provided for @careCirclePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get careCirclePhone;

  /// No description provided for @careCircleAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get careCircleAddress;

  /// No description provided for @careCircleTownLga.
  ///
  /// In en, this message translates to:
  /// **'Town / LGA'**
  String get careCircleTownLga;

  /// No description provided for @careCircleHours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get careCircleHours;

  /// No description provided for @careCircleReported24HourServices.
  ///
  /// In en, this message translates to:
  /// **'Reported as offering 24-hour services'**
  String get careCircleReported24HourServices;

  /// No description provided for @careCircleHospitalCallNotice.
  ///
  /// In en, this message translates to:
  /// **'Hospital information may change. Please call to confirm before travelling.'**
  String get careCircleHospitalCallNotice;

  /// No description provided for @careCircleCallContact.
  ///
  /// In en, this message translates to:
  /// **'Call {name}'**
  String careCircleCallContact(Object name);

  /// No description provided for @careCircleCallError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the phone app. The number is {phone}.'**
  String careCircleCallError(Object phone);

  /// No description provided for @careCircleEditSlot.
  ///
  /// In en, this message translates to:
  /// **'Edit {slot}'**
  String careCircleEditSlot(Object slot);

  /// No description provided for @careCircleAddSlot.
  ///
  /// In en, this message translates to:
  /// **'Add {slot}'**
  String careCircleAddSlot(Object slot);

  /// No description provided for @careCirclePleaseAddName.
  ///
  /// In en, this message translates to:
  /// **'Please add a name.'**
  String get careCirclePleaseAddName;

  /// No description provided for @careCirclePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get careCirclePhoneNumber;

  /// No description provided for @careCirclePhoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone number (optional)'**
  String get careCirclePhoneOptional;

  /// No description provided for @careCirclePhoneRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Add a phone number so you can call them.'**
  String get careCirclePhoneRequiredError;

  /// No description provided for @careCirclePhoneCharactersError.
  ///
  /// In en, this message translates to:
  /// **'Use digits, spaces, +, brackets or hyphens only.'**
  String get careCirclePhoneCharactersError;

  /// No description provided for @careCirclePhoneInvalidError.
  ///
  /// In en, this message translates to:
  /// **'That number doesn\'t look right.'**
  String get careCirclePhoneInvalidError;

  /// No description provided for @careCircleAddressOptional.
  ///
  /// In en, this message translates to:
  /// **'Address (optional)'**
  String get careCircleAddressOptional;

  /// No description provided for @careCircleClinicAddressOptional.
  ///
  /// In en, this message translates to:
  /// **'Clinic address (optional)'**
  String get careCircleClinicAddressOptional;

  /// No description provided for @careCircleTownOptional.
  ///
  /// In en, this message translates to:
  /// **'Town (optional)'**
  String get careCircleTownOptional;

  /// No description provided for @careCircleLgaOptional.
  ///
  /// In en, this message translates to:
  /// **'LGA (optional)'**
  String get careCircleLgaOptional;

  /// No description provided for @careCircleOpen24Title.
  ///
  /// In en, this message translates to:
  /// **'Open 24 hours'**
  String get careCircleOpen24Title;

  /// No description provided for @careCircleOpen24Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Reported opening hours. Please confirm directly with the hospital.'**
  String get careCircleOpen24Subtitle;

  /// No description provided for @careCircleSave.
  ///
  /// In en, this message translates to:
  /// **'Save contact'**
  String get careCircleSave;

  /// No description provided for @careCircleSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get careCircleSaveChanges;

  /// No description provided for @careCircleSavingError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save those details. Please try again.'**
  String get careCircleSavingError;

  /// No description provided for @careCircleCallShort.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get careCircleCallShort;

  /// No description provided for @careCircleFindHospitalTitle.
  ///
  /// In en, this message translates to:
  /// **'Find a hospital'**
  String get careCircleFindHospitalTitle;

  /// No description provided for @careCircleFinderIntro.
  ///
  /// In en, this message translates to:
  /// **'Find hospitals and maternity clinics near you or in another town. Search results need an internet connection. Your saved hospital remains available offline.'**
  String get careCircleFinderIntro;

  /// No description provided for @careCircleUseLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get careCircleUseLocation;

  /// No description provided for @careCircleOrSearchTown.
  ///
  /// In en, this message translates to:
  /// **'or search by town or LGA'**
  String get careCircleOrSearchTown;

  /// No description provided for @careCirclePlaceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Bauchi or Ningi'**
  String get careCirclePlaceHint;

  /// No description provided for @careCircleChooseSearch.
  ///
  /// In en, this message translates to:
  /// **'Choose how you\'d like to search. You can save one hospital or maternity clinic to your Safety Circle.'**
  String get careCircleChooseSearch;

  /// No description provided for @careCircleOpenLocationSettings.
  ///
  /// In en, this message translates to:
  /// **'Open location settings'**
  String get careCircleOpenLocationSettings;

  /// No description provided for @careCircleOpenBloomSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Bloom settings'**
  String get careCircleOpenBloomSettings;

  /// No description provided for @careCircleSearchGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Search hospitals in Google Maps'**
  String get careCircleSearchGoogleMaps;

  /// No description provided for @careCircleSearchInGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Search in Google Maps'**
  String get careCircleSearchInGoogleMaps;

  /// No description provided for @careCircleExploreGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Explore more in Google Maps'**
  String get careCircleExploreGoogleMaps;

  /// No description provided for @careCircleMapsError.
  ///
  /// In en, this message translates to:
  /// **'Google Maps could not be opened. Please try again.'**
  String get careCircleMapsError;

  /// No description provided for @careCircleLocationSettingsError.
  ///
  /// In en, this message translates to:
  /// **'Please enable location in your phone settings.'**
  String get careCircleLocationSettingsError;

  /// No description provided for @careCircleBloomSettingsError.
  ///
  /// In en, this message translates to:
  /// **'Please enable Bloom\'s location permission.'**
  String get careCircleBloomSettingsError;

  /// No description provided for @careCircleNoHospitals.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find any hospitals {area} in OpenStreetMap. Try a nearby town or use Google Maps to search more broadly.'**
  String careCircleNoHospitals(Object area);

  /// No description provided for @careCirclePlaceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place} other{{count} places}} {area}'**
  String careCirclePlaceCount(int count, Object area);

  /// No description provided for @careCircleMapDataNotice.
  ///
  /// In en, this message translates to:
  /// **'Details come from public map data and may be out of date. Please call to confirm before you travel.'**
  String get careCircleMapDataNotice;

  /// No description provided for @careCircleHospitalSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save that hospital. Please try again.'**
  String get careCircleHospitalSaveError;

  /// No description provided for @careCircleReplaceHospitalTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace your saved hospital?'**
  String get careCircleReplaceHospitalTitle;

  /// No description provided for @careCircleReplaceHospitalMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{oldName}\" will be replaced with \"{newName}\".'**
  String careCircleReplaceHospitalMessage(Object oldName, Object newName);

  /// No description provided for @careCircleReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get careCircleReplace;

  /// No description provided for @careCircleHospitalSaved.
  ///
  /// In en, this message translates to:
  /// **'{name} saved. It\'s on your phone now.'**
  String careCircleHospitalSaved(Object name);

  /// No description provided for @careCircleAddressNotListed.
  ///
  /// In en, this message translates to:
  /// **'Address not listed'**
  String get careCircleAddressNotListed;

  /// No description provided for @careCirclePhoneNotListed.
  ///
  /// In en, this message translates to:
  /// **'Phone number not listed'**
  String get careCirclePhoneNotListed;

  /// No description provided for @careCircleSourceLastChecked.
  ///
  /// In en, this message translates to:
  /// **'Source: {source} · Last checked: {date}'**
  String careCircleSourceLastChecked(Object source, Object date);

  /// No description provided for @careCircleSourceDateMissing.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String careCircleSourceDateMissing(Object source);

  /// No description provided for @careCircleSaveAsHospital.
  ///
  /// In en, this message translates to:
  /// **'Save as my hospital'**
  String get careCircleSaveAsHospital;

  /// No description provided for @careCircleViewGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'View location in Google Maps'**
  String get careCircleViewGoogleMaps;

  /// No description provided for @careCircleSearchOffline.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t connect to the hospital search service. Check your internet connection and try again. You can also search in Google Maps.'**
  String get careCircleSearchOffline;

  /// No description provided for @careCircleSearchTimedOut.
  ///
  /// In en, this message translates to:
  /// **'The hospital search is taking too long. Please try again or use Google Maps instead.'**
  String get careCircleSearchTimedOut;

  /// No description provided for @careCirclePlaceNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that place. Check the spelling or try a nearby town or LGA.'**
  String get careCirclePlaceNotFound;

  /// No description provided for @careCircleLocationDenied.
  ///
  /// In en, this message translates to:
  /// **'Bloom doesn\'t have location permission. You can still search by town or LGA above.'**
  String get careCircleLocationDenied;

  /// No description provided for @careCircleLocationDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location permission is disabled for Bloom. You can enable it in your phone settings or search by town or LGA.'**
  String get careCircleLocationDeniedForever;

  /// No description provided for @careCircleLocationServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s location service is switched off. Turn it on or search by town or LGA.'**
  String get careCircleLocationServiceOff;

  /// No description provided for @careCircleLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t determine your location. Try again or search by town or LGA.'**
  String get careCircleLocationUnavailable;

  /// No description provided for @careCircleSearchServiceError.
  ///
  /// In en, this message translates to:
  /// **'The hospital search service is temporarily unavailable. Please try again or continue in Google Maps.'**
  String get careCircleSearchServiceError;

  /// No description provided for @phrTitle.
  ///
  /// In en, this message translates to:
  /// **'My Medical Records'**
  String get phrTitle;

  /// No description provided for @phrTipBanner.
  ///
  /// In en, this message translates to:
  /// **'Keep your pregnancy documents organised and ready for every appointment.'**
  String get phrTipBanner;

  /// No description provided for @phrGroupPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get phrGroupPrescriptions;

  /// No description provided for @phrGroupPrescriptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor notes and medicine plans'**
  String get phrGroupPrescriptionsSubtitle;

  /// No description provided for @phrGroupScans.
  ///
  /// In en, this message translates to:
  /// **'Scans'**
  String get phrGroupScans;

  /// No description provided for @phrGroupScansSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ultrasound images and reports'**
  String get phrGroupScansSubtitle;

  /// No description provided for @phrGroupTestResults.
  ///
  /// In en, this message translates to:
  /// **'Test Results'**
  String get phrGroupTestResults;

  /// No description provided for @phrGroupTestResultsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bloodwork and laboratory reports'**
  String get phrGroupTestResultsSubtitle;

  /// No description provided for @phrGroupOther.
  ///
  /// In en, this message translates to:
  /// **'Other Records'**
  String get phrGroupOther;

  /// No description provided for @phrGroupOtherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Referral letters and additional documents'**
  String get phrGroupOtherSubtitle;

  /// No description provided for @phrUploadPhotoOrPdf.
  ///
  /// In en, this message translates to:
  /// **'Upload a photo or PDF'**
  String get phrUploadPhotoOrPdf;

  /// No description provided for @phrViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get phrViewAll;

  /// No description provided for @phrAddRecord.
  ///
  /// In en, this message translates to:
  /// **'Add record'**
  String get phrAddRecord;

  /// No description provided for @phrUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload Medical Record'**
  String get phrUploadTitle;

  /// No description provided for @phrCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get phrCamera;

  /// No description provided for @phrImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get phrImages;

  /// No description provided for @phrPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get phrPdf;

  /// No description provided for @phrSupportedFormats.
  ///
  /// In en, this message translates to:
  /// **'Supported formats: JPG, PNG and PDF'**
  String get phrSupportedFormats;

  /// No description provided for @phrOnlySupportedFormats.
  ///
  /// In en, this message translates to:
  /// **'Only JPG, PNG and PDF files are supported.'**
  String get phrOnlySupportedFormats;

  /// No description provided for @phrUploadSourceError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open that source. Check app permissions and try again.'**
  String get phrUploadSourceError;

  /// No description provided for @phrNoRecordsInGroup.
  ///
  /// In en, this message translates to:
  /// **'No {group} yet'**
  String phrNoRecordsInGroup(String group);

  /// No description provided for @phrCategoryPrescription.
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get phrCategoryPrescription;

  /// No description provided for @phrCategoryUltrasound.
  ///
  /// In en, this message translates to:
  /// **'Ultrasound'**
  String get phrCategoryUltrasound;

  /// No description provided for @phrCategoryLabResult.
  ///
  /// In en, this message translates to:
  /// **'Lab result'**
  String get phrCategoryLabResult;

  /// No description provided for @phrCategoryAntenatal.
  ///
  /// In en, this message translates to:
  /// **'Antenatal record'**
  String get phrCategoryAntenatal;

  /// No description provided for @phrCategoryMedicalReport.
  ///
  /// In en, this message translates to:
  /// **'Medical report'**
  String get phrCategoryMedicalReport;

  /// No description provided for @phrCategoryVaccination.
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get phrCategoryVaccination;

  /// No description provided for @phrCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get phrCategoryOther;

  /// No description provided for @phrDefaultUltrasoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Ultrasound Scan'**
  String get phrDefaultUltrasoundTitle;

  /// No description provided for @phrDefaultLabTitle.
  ///
  /// In en, this message translates to:
  /// **'Lab Test Report'**
  String get phrDefaultLabTitle;

  /// No description provided for @phrDefaultAntenatalTitle.
  ///
  /// In en, this message translates to:
  /// **'Antenatal Record'**
  String get phrDefaultAntenatalTitle;

  /// No description provided for @phrDefaultPrescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get phrDefaultPrescriptionTitle;

  /// No description provided for @phrDefaultMedicalReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical Report'**
  String get phrDefaultMedicalReportTitle;

  /// No description provided for @phrDefaultVaccinationTitle.
  ///
  /// In en, this message translates to:
  /// **'Vaccination Record'**
  String get phrDefaultVaccinationTitle;

  /// No description provided for @phrDefaultOtherTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical Record'**
  String get phrDefaultOtherTitle;

  /// No description provided for @phrRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'{group}'**
  String phrRecordsTitle(String group);

  /// No description provided for @phrEmptyGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'No {group} yet'**
  String phrEmptyGroupTitle(String group);

  /// No description provided for @phrEmptyGroupMessage.
  ///
  /// In en, this message translates to:
  /// **'Your saved records in this category will appear here.'**
  String get phrEmptyGroupMessage;

  /// No description provided for @phrRecordDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Record details'**
  String get phrRecordDetailsTitle;

  /// No description provided for @phrRecordNotFound.
  ///
  /// In en, this message translates to:
  /// **'Record not found'**
  String get phrRecordNotFound;

  /// No description provided for @phrRecordDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'It may have been deleted.'**
  String get phrRecordDeletedMessage;

  /// No description provided for @phrDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get phrDetails;

  /// No description provided for @phrNoExtraDetails.
  ///
  /// In en, this message translates to:
  /// **'No extra details'**
  String get phrNoExtraDetails;

  /// No description provided for @phrFilesCount.
  ///
  /// In en, this message translates to:
  /// **'Files ({count})'**
  String phrFilesCount(int count);

  /// No description provided for @phrDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get phrDate;

  /// No description provided for @phrPageCountOne.
  ///
  /// In en, this message translates to:
  /// **'1 Page'**
  String get phrPageCountOne;

  /// No description provided for @phrPageCountOther.
  ///
  /// In en, this message translates to:
  /// **'{count} Pages'**
  String phrPageCountOther(int count);

  /// No description provided for @phrMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get phrMoreOptions;

  /// No description provided for @phrEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get phrEdit;

  /// No description provided for @phrDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get phrDelete;

  /// No description provided for @phrDeleteRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete record?'**
  String get phrDeleteRecordTitle;

  /// No description provided for @phrDeleteRecordMessage.
  ///
  /// In en, this message translates to:
  /// **'This will remove “{title}” and its files from this phone. This can’t be undone.'**
  String phrDeleteRecordMessage(String title);

  /// No description provided for @phrCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get phrCancel;

  /// No description provided for @phrDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete this record. Try again.'**
  String get phrDeleteError;

  /// No description provided for @phrOpenFileError.
  ///
  /// In en, this message translates to:
  /// **'No app found to open this file.'**
  String get phrOpenFileError;

  /// No description provided for @phrEditRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit record'**
  String get phrEditRecordTitle;

  /// No description provided for @phrNewRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'New record'**
  String get phrNewRecordTitle;

  /// No description provided for @phrFilesLabel.
  ///
  /// In en, this message translates to:
  /// **'Files ({count})'**
  String phrFilesLabel(int count);

  /// No description provided for @phrTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get phrTitleLabel;

  /// No description provided for @phrTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Lab Test Report'**
  String get phrTitleHint;

  /// No description provided for @phrTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Give this record a title'**
  String get phrTitleRequired;

  /// No description provided for @phrTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get phrTypeLabel;

  /// No description provided for @phrDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get phrDateLabel;

  /// No description provided for @phrDetailsOptional.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get phrDetailsOptional;

  /// No description provided for @phrDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Add notes about this record'**
  String get phrDetailsHint;

  /// No description provided for @phrAddAtLeastOneFile.
  ///
  /// In en, this message translates to:
  /// **'Add at least one photo or PDF.'**
  String get phrAddAtLeastOneFile;

  /// No description provided for @phrSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save this record. Try again.'**
  String get phrSaveError;

  /// No description provided for @phrSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get phrSaveChanges;

  /// No description provided for @phrSaveRecord.
  ///
  /// In en, this message translates to:
  /// **'Save record'**
  String get phrSaveRecord;

  /// No description provided for @phrRemoveFile.
  ///
  /// In en, this message translates to:
  /// **'Remove file'**
  String get phrRemoveFile;

  /// No description provided for @phrAddAnotherFile.
  ///
  /// In en, this message translates to:
  /// **'Add another file'**
  String get phrAddAnotherFile;

  /// No description provided for @contractionTrackerTitle.
  ///
  /// In en, this message translates to:
  /// **'Contraction tracker'**
  String get contractionTrackerTitle;

  /// No description provided for @contractionTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Contraction timer'**
  String get contractionTimerTitle;

  /// No description provided for @contractionSessionSummary.
  ///
  /// In en, this message translates to:
  /// **'Session summary'**
  String get contractionSessionSummary;

  /// No description provided for @contractionMySessions.
  ///
  /// In en, this message translates to:
  /// **'My sessions'**
  String get contractionMySessions;

  /// No description provided for @contractionAllSessions.
  ///
  /// In en, this message translates to:
  /// **'All sessions'**
  String get contractionAllSessions;

  /// No description provided for @contractionRecentSessions.
  ///
  /// In en, this message translates to:
  /// **'Recent sessions'**
  String get contractionRecentSessions;

  /// No description provided for @contractionViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get contractionViewAll;

  /// No description provided for @contractionEmptyHistory.
  ///
  /// In en, this message translates to:
  /// **'Your finished sessions will appear here, privately on this device.'**
  String get contractionEmptyHistory;

  /// No description provided for @contractionReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready when you are'**
  String get contractionReadyTitle;

  /// No description provided for @contractionReadyMessage.
  ///
  /// In en, this message translates to:
  /// **'Start tracking, then tap each time a contraction begins and ends. Everything is saved on this device, even offline.'**
  String get contractionReadyMessage;

  /// No description provided for @contractionStartTracking.
  ///
  /// In en, this message translates to:
  /// **'Start tracking'**
  String get contractionStartTracking;

  /// No description provided for @contractionSessionInProgress.
  ///
  /// In en, this message translates to:
  /// **'A session is in progress'**
  String get contractionSessionInProgress;

  /// No description provided for @contractionContinueTracking.
  ///
  /// In en, this message translates to:
  /// **'Continue tracking'**
  String get contractionContinueTracking;

  /// No description provided for @contractionContractionInProgress.
  ///
  /// In en, this message translates to:
  /// **'Contraction in progress'**
  String get contractionContractionInProgress;

  /// No description provided for @contractionSinceLastStarted.
  ///
  /// In en, this message translates to:
  /// **'since the last contraction started'**
  String get contractionSinceLastStarted;

  /// No description provided for @contractionTapWhenStarts.
  ///
  /// In en, this message translates to:
  /// **'Tap when a contraction begins'**
  String get contractionTapWhenStarts;

  /// No description provided for @contractionStartContraction.
  ///
  /// In en, this message translates to:
  /// **'Contraction started'**
  String get contractionStartContraction;

  /// No description provided for @contractionStopContraction.
  ///
  /// In en, this message translates to:
  /// **'Stop contraction'**
  String get contractionStopContraction;

  /// No description provided for @contractionDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get contractionDuration;

  /// No description provided for @contractionInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get contractionInterval;

  /// No description provided for @contractionContractions.
  ///
  /// In en, this message translates to:
  /// **'Contractions'**
  String get contractionContractions;

  /// No description provided for @contractionAverageDuration.
  ///
  /// In en, this message translates to:
  /// **'Avg duration'**
  String get contractionAverageDuration;

  /// No description provided for @contractionAverageInterval.
  ///
  /// In en, this message translates to:
  /// **'Avg interval'**
  String get contractionAverageInterval;

  /// No description provided for @contractionRecentContractions.
  ///
  /// In en, this message translates to:
  /// **'Recent contractions'**
  String get contractionRecentContractions;

  /// No description provided for @contractionInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get contractionInProgress;

  /// No description provided for @contractionEndSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get contractionEndSession;

  /// No description provided for @contractionStopBeforeEnding.
  ///
  /// In en, this message translates to:
  /// **'Stop the current contraction before ending the session.'**
  String get contractionStopBeforeEnding;

  /// No description provided for @contractionSessionRemainsOpen.
  ///
  /// In en, this message translates to:
  /// **'Leaving this screen keeps your session open. You can come back any time.'**
  String get contractionSessionRemainsOpen;

  /// No description provided for @contractionTrackedFor.
  ///
  /// In en, this message translates to:
  /// **'Tracked for {duration}'**
  String contractionTrackedFor(Object duration);

  /// No description provided for @contractionNoRecordedItems.
  ///
  /// In en, this message translates to:
  /// **'No contractions were recorded in this session.'**
  String get contractionNoRecordedItems;

  /// No description provided for @contractionTapToEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap a contraction to add details or correct a time.'**
  String get contractionTapToEdit;

  /// No description provided for @contractionFirst.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get contractionFirst;

  /// No description provided for @contractionLasted.
  ///
  /// In en, this message translates to:
  /// **'Lasted {duration}'**
  String contractionLasted(Object duration);

  /// No description provided for @contractionStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get contractionStarted;

  /// No description provided for @contractionEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get contractionEnded;

  /// No description provided for @contractionIntensityQuestion.
  ///
  /// In en, this message translates to:
  /// **'How strong was it? (optional)'**
  String get contractionIntensityQuestion;

  /// No description provided for @contractionIntensityMild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get contractionIntensityMild;

  /// No description provided for @contractionIntensityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get contractionIntensityModerate;

  /// No description provided for @contractionIntensityStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get contractionIntensityStrong;

  /// No description provided for @contractionIntensityNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Intensity not recorded'**
  String get contractionIntensityNotRecorded;

  /// No description provided for @contractionIntensityDescription.
  ///
  /// In en, this message translates to:
  /// **'{intensity} intensity'**
  String contractionIntensityDescription(Object intensity);

  /// No description provided for @contractionAddNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note (optional)'**
  String get contractionAddNoteHint;

  /// No description provided for @contractionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get contractionSave;

  /// No description provided for @contractionKeepTiming.
  ///
  /// In en, this message translates to:
  /// **'Stopped by mistake? Keep timing'**
  String get contractionKeepTiming;

  /// No description provided for @contractionDeleteThis.
  ///
  /// In en, this message translates to:
  /// **'Delete this contraction'**
  String get contractionDeleteThis;

  /// No description provided for @contractionRecorded.
  ///
  /// In en, this message translates to:
  /// **'Contraction recorded'**
  String get contractionRecorded;

  /// No description provided for @contractionNumber.
  ///
  /// In en, this message translates to:
  /// **'Contraction {number}'**
  String contractionNumber(Object number);

  /// No description provided for @contractionDeleteSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this session?'**
  String get contractionDeleteSessionTitle;

  /// No description provided for @contractionDeleteSessionMessage.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from this device and can’t be restored.'**
  String get contractionDeleteSessionMessage;

  /// No description provided for @contractionEndSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'End this session?'**
  String get contractionEndSessionTitle;

  /// No description provided for @contractionEndSessionMessage.
  ///
  /// In en, this message translates to:
  /// **'Your contractions are saved. You can still look back at them any time.'**
  String get contractionEndSessionMessage;

  /// No description provided for @contractionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get contractionCancel;

  /// No description provided for @contractionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get contractionDelete;

  /// No description provided for @contractionMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get contractionMore;

  /// No description provided for @contractionNoSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'No sessions found'**
  String get contractionNoSessionsTitle;

  /// No description provided for @contractionNoSessionsMessage.
  ///
  /// In en, this message translates to:
  /// **'Your contraction sessions will appear here once you start tracking.'**
  String get contractionNoSessionsMessage;

  /// No description provided for @contractionNoSessionInProgress.
  ///
  /// In en, this message translates to:
  /// **'There’s no session in progress.'**
  String get contractionNoSessionInProgress;

  /// No description provided for @contractionSessionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This session is no longer available.'**
  String get contractionSessionUnavailable;

  /// No description provided for @contractionLoadSessionError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load your session.'**
  String get contractionLoadSessionError;

  /// No description provided for @contractionLoadThisSessionError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load this session.'**
  String get contractionLoadThisSessionError;

  /// No description provided for @contractionLoadSessionsError.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t load your contraction sessions.'**
  String get contractionLoadSessionsError;

  /// No description provided for @contractionTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get contractionTryAgain;

  /// No description provided for @contractionBackToTracker.
  ///
  /// In en, this message translates to:
  /// **'Back to the tracker'**
  String get contractionBackToTracker;

  /// No description provided for @contractionGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get contractionGenericError;

  /// No description provided for @contractionDeleteError.
  ///
  /// In en, this message translates to:
  /// **'That contraction couldn’t be deleted.'**
  String get contractionDeleteError;

  /// No description provided for @contractionSafetyHeadline.
  ///
  /// In en, this message translates to:
  /// **'A timing tool, not a diagnosis'**
  String get contractionSafetyHeadline;

  /// No description provided for @contractionSafetyPattern.
  ///
  /// In en, this message translates to:
  /// **'Contraction patterns alone can’t tell you whether labour has started. Follow your maternity team’s advice about when to contact them.'**
  String get contractionSafetyPattern;

  /// No description provided for @contractionSafetyUrgent.
  ///
  /// In en, this message translates to:
  /// **'Please don’t wait for a particular pattern if you have vaginal bleeding, your baby is moving less than usual, you have severe or constant pain, or anything else is worrying you. Contact your maternity team straight away.'**
  String get contractionSafetyUrgent;

  /// No description provided for @contractionSafetyCompact.
  ///
  /// In en, this message translates to:
  /// **'This is a timing tool, not a diagnosis. Contact your maternity team straight away if you’re worried. Tap to read more.'**
  String get contractionSafetyCompact;

  /// No description provided for @contractionGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get contractionGotIt;

  /// No description provided for @contractionSessionDuration.
  ///
  /// In en, this message translates to:
  /// **'Session {duration}'**
  String contractionSessionDuration(Object duration);

  /// No description provided for @contractionTrackedLengthHours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String contractionTrackedLengthHours(Object hours, Object minutes);

  /// No description provided for @contractionTrackedLengthMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String contractionTrackedLengthMinutes(Object minutes);

  /// No description provided for @contractionTrackedLengthUnderMinute.
  ///
  /// In en, this message translates to:
  /// **'Under a minute'**
  String get contractionTrackedLengthUnderMinute;

  /// No description provided for @contractionCountOne.
  ///
  /// In en, this message translates to:
  /// **'1 contraction'**
  String get contractionCountOne;

  /// No description provided for @contractionCountOther.
  ///
  /// In en, this message translates to:
  /// **'{count} contractions'**
  String contractionCountOther(Object count);

  /// No description provided for @contractionTimeFirst.
  ///
  /// In en, this message translates to:
  /// **'First'**
  String get contractionTimeFirst;

  /// No description provided for @contractionTooltipIntensity.
  ///
  /// In en, this message translates to:
  /// **'{intensity} intensity'**
  String contractionTooltipIntensity(Object intensity);

  /// No description provided for @contractionInvalidTime.
  ///
  /// In en, this message translates to:
  /// **'The end time can\'t be before the start time.'**
  String get contractionInvalidTime;

  /// No description provided for @contractionSessionAverage.
  ///
  /// In en, this message translates to:
  /// **'Avg {duration} long · every {interval}'**
  String contractionSessionAverage(String duration, String interval);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileTitle;

  /// No description provided for @profileChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get profileChangePhoto;

  /// No description provided for @profileYourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get profileYourName;

  /// No description provided for @profileIntroNote.
  ///
  /// In en, this message translates to:
  /// **'Add your details so Bloom can feel a little more like yours. Only your name is needed.'**
  String get profileIntroNote;

  /// No description provided for @profileNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileNameLabel;

  /// No description provided for @profileNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please add your name'**
  String get profileNameRequired;

  /// No description provided for @profileEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get profileEmailLabel;

  /// No description provided for @profileEmailHelper.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in email cannot be edited here.'**
  String get profileEmailHelper;

  /// No description provided for @profileDateOfBirthLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth (optional)'**
  String get profileDateOfBirthLabel;

  /// No description provided for @profileCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country (optional)'**
  String get profileCountryLabel;

  /// No description provided for @profileStateLabel.
  ///
  /// In en, this message translates to:
  /// **'State or region (optional)'**
  String get profileStateLabel;

  /// No description provided for @profileCityLabel.
  ///
  /// In en, this message translates to:
  /// **'Town or city (optional)'**
  String get profileCityLabel;

  /// No description provided for @profileLocalStorageNote.
  ///
  /// In en, this message translates to:
  /// **'Your details are kept on this phone.'**
  String get profileLocalStorageNote;

  /// No description provided for @profilePregnancySectionTitle.
  ///
  /// In en, this message translates to:
  /// **'MY PREGNANCY'**
  String get profilePregnancySectionTitle;

  /// No description provided for @profileMyPregnancy.
  ///
  /// In en, this message translates to:
  /// **'My pregnancy'**
  String get profileMyPregnancy;

  /// No description provided for @profilePregnancySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey, week by week'**
  String get profilePregnancySubtitle;

  /// No description provided for @profileDueDateCalculator.
  ///
  /// In en, this message translates to:
  /// **'Due Date Calculator'**
  String get profileDueDateCalculator;

  /// No description provided for @profileDueDateCalculatorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review or update your pregnancy dates'**
  String get profileDueDateCalculatorSubtitle;

  /// No description provided for @profileSaveNew.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get profileSaveNew;

  /// No description provided for @profileSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get profileSaveChanges;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @profileSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your profile. Please try again.'**
  String get profileSaveError;

  /// No description provided for @profileAvatarError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t update your photo. Please try again.'**
  String get profileAvatarError;

  /// No description provided for @profileDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get profileDiscardTitle;

  /// No description provided for @profileDiscardMessage.
  ///
  /// In en, this message translates to:
  /// **'Your changes haven’t been saved yet.'**
  String get profileDiscardMessage;

  /// No description provided for @profileKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get profileKeepEditing;

  /// No description provided for @profileLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get profileLeave;

  /// No description provided for @profileSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get profileSelectDate;

  /// No description provided for @profilePregnancyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy information is currently unavailable.'**
  String get profilePregnancyUnavailable;

  /// No description provided for @profilePregnancyNotAdded.
  ///
  /// In en, this message translates to:
  /// **'Your pregnancy information hasn’t been added yet.'**
  String get profilePregnancyNotAdded;

  /// No description provided for @profilePregnancyProgress.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, one{{weeks} week} other{{weeks} weeks}}, {days, plural, one{{days} day} other{{days} days}}'**
  String profilePregnancyProgress(int weeks, int days);

  /// No description provided for @profileDueDatePassed.
  ///
  /// In en, this message translates to:
  /// **'Estimated due date has passed'**
  String get profileDueDatePassed;

  /// No description provided for @profileEstimatedDueDate.
  ///
  /// In en, this message translates to:
  /// **'Estimated due date'**
  String get profileEstimatedDueDate;

  /// No description provided for @profileDatingSource.
  ///
  /// In en, this message translates to:
  /// **'Dating source'**
  String get profileDatingSource;

  /// No description provided for @profileDueDateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Your due date is an estimate. Your healthcare provider can confirm or update it.'**
  String get profileDueDateDisclaimer;

  /// No description provided for @profileDatingProviderConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Provider-confirmed'**
  String get profileDatingProviderConfirmed;

  /// No description provided for @profileDatingLastPeriod.
  ///
  /// In en, this message translates to:
  /// **'Last menstrual period'**
  String get profileDatingLastPeriod;

  /// No description provided for @profileDatingConception.
  ///
  /// In en, this message translates to:
  /// **'Conception date'**
  String get profileDatingConception;

  /// No description provided for @profileDatingIvf.
  ///
  /// In en, this message translates to:
  /// **'IVF transfer'**
  String get profileDatingIvf;

  /// No description provided for @profileDatingUltrasound.
  ///
  /// In en, this message translates to:
  /// **'Ultrasound'**
  String get profileDatingUltrasound;

  /// No description provided for @profileDatingUserProvided.
  ///
  /// In en, this message translates to:
  /// **'User-provided due date'**
  String get profileDatingUserProvided;

  /// No description provided for @profileDatingNotSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get profileDatingNotSpecified;

  /// No description provided for @loginWelcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, let us take it one gentle step at a time'**
  String get loginWelcomeTagline;

  /// No description provided for @loginEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get loginEmailLabel;

  /// No description provided for @loginEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmailHint;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordHint;

  /// No description provided for @loginEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get loginEmailRequired;

  /// No description provided for @loginEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get loginEmailInvalid;

  /// No description provided for @loginPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get loginPasswordRequired;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get loginButton;

  /// No description provided for @loginNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get loginNoAccount;

  /// No description provided for @loginSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get loginSignUp;

  /// No description provided for @authSharedTagline.
  ///
  /// In en, this message translates to:
  /// **'A little more supported, every step of the way'**
  String get authSharedTagline;

  /// No description provided for @signUpTagline.
  ///
  /// In en, this message translates to:
  /// **'A little more supported, every step of the way'**
  String get signUpTagline;

  /// No description provided for @signUpNameRequired.
  ///
  /// In en, this message translates to:
  /// **'First name is required'**
  String get signUpNameRequired;

  /// No description provided for @signUpEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get signUpEmailRequired;

  /// No description provided for @signUpEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get signUpEmailInvalid;

  /// No description provided for @signUpPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get signUpPasswordRequired;

  /// No description provided for @signUpPasswordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Must be at least 8 characters'**
  String get signUpPasswordMinLength;

  /// No description provided for @signUpPasswordUppercase.
  ///
  /// In en, this message translates to:
  /// **'Must contain an uppercase letter'**
  String get signUpPasswordUppercase;

  /// No description provided for @signUpPasswordLowercase.
  ///
  /// In en, this message translates to:
  /// **'Must contain a lowercase letter'**
  String get signUpPasswordLowercase;

  /// No description provided for @signUpPasswordNumber.
  ///
  /// In en, this message translates to:
  /// **'Must contain a number'**
  String get signUpPasswordNumber;

  /// No description provided for @signUpPasswordSpecial.
  ///
  /// In en, this message translates to:
  /// **'Must contain a special character'**
  String get signUpPasswordSpecial;

  /// No description provided for @signUpConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get signUpConfirmPasswordRequired;

  /// No description provided for @signUpPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get signUpPasswordsDoNotMatch;

  /// No description provided for @signUpTermsRequired.
  ///
  /// In en, this message translates to:
  /// **'Please agree to the terms & conditions to continue'**
  String get signUpTermsRequired;

  /// No description provided for @signUpFirstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get signUpFirstName;

  /// No description provided for @signUpFirstNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get signUpFirstNameHint;

  /// No description provided for @signUpEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get signUpEmailLabel;

  /// No description provided for @signUpEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signUpEmailHint;

  /// No description provided for @signUpPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signUpPasswordLabel;

  /// No description provided for @signUpPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signUpPasswordHint;

  /// No description provided for @signUpRuleMinLength.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get signUpRuleMinLength;

  /// No description provided for @signUpRuleUppercase.
  ///
  /// In en, this message translates to:
  /// **'At least one uppercase letter'**
  String get signUpRuleUppercase;

  /// No description provided for @signUpRuleLowercase.
  ///
  /// In en, this message translates to:
  /// **'At least one lowercase letter'**
  String get signUpRuleLowercase;

  /// No description provided for @signUpRuleNumber.
  ///
  /// In en, this message translates to:
  /// **'At least one number'**
  String get signUpRuleNumber;

  /// No description provided for @signUpRuleSpecial.
  ///
  /// In en, this message translates to:
  /// **'At least one special character (!@#^&*?)'**
  String get signUpRuleSpecial;

  /// No description provided for @signUpConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get signUpConfirmPassword;

  /// No description provided for @signUpTermsAgreement.
  ///
  /// In en, this message translates to:
  /// **'I agree to terms & conditions'**
  String get signUpTermsAgreement;

  /// No description provided for @signUpButton.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUpButton;

  /// No description provided for @signUpAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get signUpAlreadyHaveAccount;

  /// No description provided for @signUpLogin.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get signUpLogin;

  /// No description provided for @forgotPasswordEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get forgotPasswordEmailRequired;

  /// No description provided for @forgotPasswordEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get forgotPasswordEmailInvalid;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'It happens. Enter the email address associated with your account and we will send you a link to reset your password.'**
  String get forgotPasswordDescription;

  /// No description provided for @forgotPasswordEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get forgotPasswordEmailLabel;

  /// No description provided for @forgotPasswordEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get forgotPasswordEmailHint;

  /// No description provided for @forgotPasswordSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get forgotPasswordSendButton;

  /// No description provided for @forgotPasswordBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Log In'**
  String get forgotPasswordBackToLogin;

  /// No description provided for @resetEmailSentAgain.
  ///
  /// In en, this message translates to:
  /// **'Reset email sent again.'**
  String get resetEmailSentAgain;

  /// No description provided for @resetEmailCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get resetEmailCheckTitle;

  /// No description provided for @resetEmailSentDescription.
  ///
  /// In en, this message translates to:
  /// **'We have sent a password reset link to:'**
  String get resetEmailSentDescription;

  /// No description provided for @resetEmailInstructions.
  ///
  /// In en, this message translates to:
  /// **'Open the link in your email to continue resetting your password. If you cannot find it, check your spam or junk folder.'**
  String get resetEmailInstructions;

  /// No description provided for @resetEmailBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Log In'**
  String get resetEmailBackToLogin;

  /// No description provided for @resetEmailSending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get resetEmailSending;

  /// No description provided for @resetEmailResend.
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get resetEmailResend;

  /// No description provided for @newPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get newPasswordRequired;

  /// No description provided for @newPasswordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Must be at least 8 characters'**
  String get newPasswordMinLength;

  /// No description provided for @newPasswordUppercase.
  ///
  /// In en, this message translates to:
  /// **'Must contain an uppercase letter'**
  String get newPasswordUppercase;

  /// No description provided for @newPasswordLowercase.
  ///
  /// In en, this message translates to:
  /// **'Must contain a lowercase letter'**
  String get newPasswordLowercase;

  /// No description provided for @newPasswordNumber.
  ///
  /// In en, this message translates to:
  /// **'Must contain a number'**
  String get newPasswordNumber;

  /// No description provided for @newPasswordSpecial.
  ///
  /// In en, this message translates to:
  /// **'Must contain a special character'**
  String get newPasswordSpecial;

  /// No description provided for @newPasswordConfirmRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get newPasswordConfirmRequired;

  /// No description provided for @newPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get newPasswordMismatch;

  /// No description provided for @newPasswordUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your password has been updated. Please log in.'**
  String get newPasswordUpdatedMessage;

  /// No description provided for @newPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new password'**
  String get newPasswordTitle;

  /// No description provided for @newPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password for your account. Make sure it is secure and easy for you to remember.'**
  String get newPasswordDescription;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordLabel;

  /// No description provided for @newPasswordRuleMinLength.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get newPasswordRuleMinLength;

  /// No description provided for @newPasswordRuleUppercase.
  ///
  /// In en, this message translates to:
  /// **'At least one uppercase letter'**
  String get newPasswordRuleUppercase;

  /// No description provided for @newPasswordRuleLowercase.
  ///
  /// In en, this message translates to:
  /// **'At least one lowercase letter'**
  String get newPasswordRuleLowercase;

  /// No description provided for @newPasswordRuleNumber.
  ///
  /// In en, this message translates to:
  /// **'At least one number'**
  String get newPasswordRuleNumber;

  /// No description provided for @newPasswordRuleSpecial.
  ///
  /// In en, this message translates to:
  /// **'At least one special character (!@#^&*?)'**
  String get newPasswordRuleSpecial;

  /// No description provided for @newPasswordConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get newPasswordConfirmLabel;

  /// No description provided for @newPasswordUpdateButton.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get newPasswordUpdateButton;

  /// No description provided for @onboardingPersonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s get to know you'**
  String get onboardingPersonalTitle;

  /// No description provided for @onboardingPersonalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'First we\'d love to know a little about you. This helps make your Bloom experience feel more personal.'**
  String get onboardingPersonalSubtitle;

  /// No description provided for @onboardingFirstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get onboardingFirstName;

  /// No description provided for @onboardingFirstNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get onboardingFirstNameHint;

  /// No description provided for @onboardingLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get onboardingLocation;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingStep.
  ///
  /// In en, this message translates to:
  /// **'Step {currentStep} of {totalSteps}'**
  String onboardingStep(int currentStep, int totalSteps);

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get onboardingFinish;

  /// No description provided for @onboardingSkipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get onboardingSkipForNow;

  /// No description provided for @onboardingLoadError.
  ///
  /// In en, this message translates to:
  /// **'We could not load your onboarding progress.'**
  String get onboardingLoadError;

  /// No description provided for @onboardingTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get onboardingTryAgain;

  /// No description provided for @onboardingSaveProgressError.
  ///
  /// In en, this message translates to:
  /// **'We could not save your progress.'**
  String get onboardingSaveProgressError;

  /// No description provided for @onboardingSaveTryAgainError.
  ///
  /// In en, this message translates to:
  /// **'We could not save your progress. Please try again.'**
  String get onboardingSaveTryAgainError;

  /// No description provided for @onboardingErrorName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name.'**
  String get onboardingErrorName;

  /// No description provided for @onboardingErrorCountry.
  ///
  /// In en, this message translates to:
  /// **'Please select your country.'**
  String get onboardingErrorCountry;

  /// No description provided for @onboardingErrorState.
  ///
  /// In en, this message translates to:
  /// **'Please select your state.'**
  String get onboardingErrorState;

  /// No description provided for @onboardingErrorCity.
  ///
  /// In en, this message translates to:
  /// **'Please select your city.'**
  String get onboardingErrorCity;

  /// No description provided for @onboardingErrorDatingMethod.
  ///
  /// In en, this message translates to:
  /// **'Please select how your pregnancy is dated.'**
  String get onboardingErrorDatingMethod;

  /// No description provided for @onboardingErrorLastPeriod.
  ///
  /// In en, this message translates to:
  /// **'Please enter the first day of your last menstrual period.'**
  String get onboardingErrorLastPeriod;

  /// No description provided for @onboardingErrorCycleRegularity.
  ///
  /// In en, this message translates to:
  /// **'Please tell us whether your menstrual cycles are regular.'**
  String get onboardingErrorCycleRegularity;

  /// No description provided for @onboardingErrorCycleLength.
  ///
  /// In en, this message translates to:
  /// **'Please enter a cycle length between 21 and 35 days.'**
  String get onboardingErrorCycleLength;

  /// No description provided for @onboardingErrorConceptionDate.
  ///
  /// In en, this message translates to:
  /// **'Please enter your conception date.'**
  String get onboardingErrorConceptionDate;

  /// No description provided for @onboardingErrorTransferDate.
  ///
  /// In en, this message translates to:
  /// **'Please enter your embryo transfer date.'**
  String get onboardingErrorTransferDate;

  /// No description provided for @onboardingErrorEmbryoAge.
  ///
  /// In en, this message translates to:
  /// **'Embryo age must be 3, 5 or 6 days.'**
  String get onboardingErrorEmbryoAge;

  /// No description provided for @onboardingErrorUltrasoundDate.
  ///
  /// In en, this message translates to:
  /// **'Please enter your ultrasound date.'**
  String get onboardingErrorUltrasoundDate;

  /// No description provided for @onboardingErrorGestationalWeeks.
  ///
  /// In en, this message translates to:
  /// **'Please enter the gestational weeks from your scan.'**
  String get onboardingErrorGestationalWeeks;

  /// No description provided for @onboardingErrorGestationalDays.
  ///
  /// In en, this message translates to:
  /// **'Gestational days must be between 0 and 6.'**
  String get onboardingErrorGestationalDays;

  /// No description provided for @onboardingErrorEstimatedDueDate.
  ///
  /// In en, this message translates to:
  /// **'Please enter your estimated due date.'**
  String get onboardingErrorEstimatedDueDate;

  /// No description provided for @onboardingErrorConfirmedDueDate.
  ///
  /// In en, this message translates to:
  /// **'Please enter the due date confirmed by your healthcare professional.'**
  String get onboardingErrorConfirmedDueDate;

  /// No description provided for @onboardingErrorCalculateDueDate.
  ///
  /// In en, this message translates to:
  /// **'We could not calculate your estimated due date. Please check your information.'**
  String get onboardingErrorCalculateDueDate;

  /// No description provided for @onboardingErrorCheckDating.
  ///
  /// In en, this message translates to:
  /// **'Please check your pregnancy dating information.'**
  String get onboardingErrorCheckDating;

  /// No description provided for @onboardingPregnancyTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s get to know your pregnancy'**
  String get onboardingPregnancyTitle;

  /// No description provided for @onboardingPregnancySubtitle.
  ///
  /// In en, this message translates to:
  /// **'This helps Bloom personalize your updates. Dates are estimates, and you can change them anytime.'**
  String get onboardingPregnancySubtitle;

  /// No description provided for @onboardingDatingQuestion.
  ///
  /// In en, this message translates to:
  /// **'How would you like to calculate your due date?'**
  String get onboardingDatingQuestion;

  /// No description provided for @onboardingDatingLmp.
  ///
  /// In en, this message translates to:
  /// **'Last menstrual period'**
  String get onboardingDatingLmp;

  /// No description provided for @onboardingDatingConception.
  ///
  /// In en, this message translates to:
  /// **'Conception date'**
  String get onboardingDatingConception;

  /// No description provided for @onboardingDatingIvf.
  ///
  /// In en, this message translates to:
  /// **'IVF transfer'**
  String get onboardingDatingIvf;

  /// No description provided for @onboardingDatingUltrasound.
  ///
  /// In en, this message translates to:
  /// **'Ultrasound'**
  String get onboardingDatingUltrasound;

  /// No description provided for @onboardingDatingKnownDueDate.
  ///
  /// In en, this message translates to:
  /// **'I know my due date'**
  String get onboardingDatingKnownDueDate;

  /// No description provided for @onboardingDatingUnknown.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know'**
  String get onboardingDatingUnknown;

  /// No description provided for @onboardingDatingProviderConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed by my healthcare provider'**
  String get onboardingDatingProviderConfirmed;

  /// No description provided for @onboardingFirstDayLastPeriod.
  ///
  /// In en, this message translates to:
  /// **'First day of last menstrual period'**
  String get onboardingFirstDayLastPeriod;

  /// No description provided for @onboardingConceptionDate.
  ///
  /// In en, this message translates to:
  /// **'Conception date'**
  String get onboardingConceptionDate;

  /// No description provided for @onboardingTransferDate.
  ///
  /// In en, this message translates to:
  /// **'Transfer date'**
  String get onboardingTransferDate;

  /// No description provided for @onboardingScanDate.
  ///
  /// In en, this message translates to:
  /// **'Scan date'**
  String get onboardingScanDate;

  /// No description provided for @onboardingEstimatedDueDate.
  ///
  /// In en, this message translates to:
  /// **'Estimated due date'**
  String get onboardingEstimatedDueDate;

  /// No description provided for @onboardingProviderConfirmedDueDate.
  ///
  /// In en, this message translates to:
  /// **'Provider-confirmed due date'**
  String get onboardingProviderConfirmedDueDate;

  /// No description provided for @onboardingSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get onboardingSelectDate;

  /// No description provided for @onboardingCyclesRegularQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are your menstrual cycles generally regular?'**
  String get onboardingCyclesRegularQuestion;

  /// No description provided for @onboardingCyclesRegularYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, they are regular'**
  String get onboardingCyclesRegularYes;

  /// No description provided for @onboardingCyclesRegularNo.
  ///
  /// In en, this message translates to:
  /// **'No, they are irregular'**
  String get onboardingCyclesRegularNo;

  /// No description provided for @onboardingCycleLengthQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is your usual cycle length?'**
  String get onboardingCycleLengthQuestion;

  /// No description provided for @onboardingDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String onboardingDays(int days);

  /// No description provided for @onboardingWeeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get onboardingWeeks;

  /// No description provided for @onboardingWeeksShort.
  ///
  /// In en, this message translates to:
  /// **'{weeks} wks'**
  String onboardingWeeksShort(int weeks);

  /// No description provided for @onboardingDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get onboardingDaysLabel;

  /// No description provided for @onboardingEmbryoAge.
  ///
  /// In en, this message translates to:
  /// **'Embryo age'**
  String get onboardingEmbryoAge;

  /// No description provided for @onboardingEmbryoDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day} embryo'**
  String onboardingEmbryoDay(int day);

  /// No description provided for @onboardingUnknownDatingGuidance.
  ///
  /// In en, this message translates to:
  /// **'No worries. You can continue without an estimated due date and add or confirm one with your healthcare provider later.'**
  String get onboardingUnknownDatingGuidance;

  /// No description provided for @onboardingIrregularCycleGuidance.
  ///
  /// In en, this message translates to:
  /// **'Because your cycles are irregular, an LMP-based due date may be less reliable. An early ultrasound or dating confirmed by your healthcare provider is recommended.'**
  String get onboardingIrregularCycleGuidance;

  /// No description provided for @onboardingUnusualCycleGuidance.
  ///
  /// In en, this message translates to:
  /// **'Your cycle length is outside the typical 21–35-day range. Bloom can use the length you provided, but please confirm your pregnancy dating with your healthcare provider.'**
  String get onboardingUnusualCycleGuidance;

  /// No description provided for @onboardingDateCannotBeFuture.
  ///
  /// In en, this message translates to:
  /// **'This date cannot be in the future.'**
  String get onboardingDateCannotBeFuture;

  /// No description provided for @onboardingDateTooOld.
  ///
  /// In en, this message translates to:
  /// **'That date is too long ago for a current pregnancy.'**
  String get onboardingDateTooOld;

  /// No description provided for @onboardingInvalidGestationalWeeks.
  ///
  /// In en, this message translates to:
  /// **'Gestational weeks must be between 0 and 40.'**
  String get onboardingInvalidGestationalWeeks;

  /// No description provided for @onboardingGestationalAgeTooHigh.
  ///
  /// In en, this message translates to:
  /// **'Gestational age cannot exceed 40 weeks.'**
  String get onboardingGestationalAgeTooHigh;

  /// No description provided for @onboardingUserProvidedDueDateNote.
  ///
  /// In en, this message translates to:
  /// **'Based on the due date you provided; not independently confirmed.'**
  String get onboardingUserProvidedDueDateNote;

  /// No description provided for @onboardingIrregularDatingNote.
  ///
  /// In en, this message translates to:
  /// **'When cycles vary, a last-period date can be unreliable. A dating scan gives a more accurate date, and your midwife or doctor can confirm it.'**
  String get onboardingIrregularDatingNote;

  /// No description provided for @onboardingConfidenceConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Provider confirmed'**
  String get onboardingConfidenceConfirmed;

  /// No description provided for @onboardingConfidenceNeedsConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Needs confirmation'**
  String get onboardingConfidenceNeedsConfirmation;

  /// No description provided for @onboardingConfidenceEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get onboardingConfidenceEstimated;

  /// No description provided for @onboardingGestationalAge.
  ///
  /// In en, this message translates to:
  /// **'{weeks}w {days}d • Trimester {trimester}'**
  String onboardingGestationalAge(int weeks, int days, int trimester);

  /// No description provided for @learnHowToUseBloom.
  ///
  /// In en, this message translates to:
  /// **'How to use Bloom'**
  String get learnHowToUseBloom;

  /// No description provided for @learnLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load Learn'**
  String get learnLoadErrorTitle;

  /// No description provided for @learnLoadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get learnLoadErrorMessage;

  /// No description provided for @learnEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get learnEmptyTitle;

  /// No description provided for @learnEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'New guides and terms will appear here.'**
  String get learnEmptyMessage;

  /// No description provided for @learnStartHere.
  ///
  /// In en, this message translates to:
  /// **'START HERE'**
  String get learnStartHere;

  /// No description provided for @learnNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for “{query}”'**
  String learnNoResultsTitle(String query);

  /// No description provided for @learnNoResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a shorter word, like “due date” or “scan”.'**
  String get learnNoResultsMessage;

  /// No description provided for @learnGuideTag.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get learnGuideTag;

  /// No description provided for @learnGlossaryTag.
  ///
  /// In en, this message translates to:
  /// **'Glossary'**
  String get learnGlossaryTag;

  /// No description provided for @learnGuideCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 guide} other{{count} guides}}'**
  String learnGuideCount(int count);

  /// No description provided for @learnGlossaryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 term, A to Z} other{{count} terms, A to Z}}'**
  String learnGlossaryCount(int count);

  /// No description provided for @learnResultCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 result} other{{count} results}}'**
  String learnResultCount(int count);

  /// No description provided for @learnFeaturedGuide.
  ///
  /// In en, this message translates to:
  /// **'Featured guide: {title}'**
  String learnFeaturedGuide(String title);

  /// No description provided for @learnFootnote.
  ///
  /// In en, this message translates to:
  /// **'Learn is here to help you understand Bloom and your pregnancy. It isn’t medical advice. Talk to your healthcare professional about anything that worries you.'**
  String get learnFootnote;

  /// Welcome back
  String get lockWelcomeBack;

  /// Unlock Bloom to access your information.
  String get lockSubtitle;

  /// Unlock Bloom
  String get lockUnlock;

  /// Use biometrics
  String get lockBiometrics;

  /// Enter your six-digit PIN.
  String get lockEnterPin;

  /// That PIN is incorrect. Try again.
  String get lockWrongPin;

  /// Couldn’t verify your PIN. Please try again.
  String get lockVerifyFailed;

  /// Forgot PIN?
  String get lockForgotPin;

  /// You’ll be signed out and your PIN removed. Sign in with your password to continue.
  String get lockResetMessage;

  /// Sign out and reset PIN
  String get lockResetConfirm;

  /// Couldn’t reset your PIN. Please try again.
  String get lockResetFailed;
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
      <String>['en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
