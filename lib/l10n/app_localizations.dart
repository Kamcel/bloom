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
