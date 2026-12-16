// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Bloom';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDone => 'Done';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonBack => 'Back';

  @override
  String get commonNext => 'Next';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonClose => 'Close';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonSeeAll => 'See all';

  @override
  String get commonLearnMore => 'Learn more';

  @override
  String get navHome => 'Home';

  @override
  String get navMyPregnancy => 'My pregnancy';

  @override
  String get navTools => 'Tools';

  @override
  String get navSupport => 'Support';

  @override
  String get navProfile => 'Profile';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageDescription =>
      'Choose the language you want Bloom to use.';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsSecurity => 'Security';

  @override
  String get settingsAppLock => 'App lock';

  @override
  String get settingsBiometrics => 'Biometric authentication';

  @override
  String get homeGreeting => 'Hello';

  @override
  String get homeToday => 'Today';

  @override
  String get homeYourJourney => 'Your pregnancy journey';

  @override
  String get moodTrackerTitle => 'Mood tracker';

  @override
  String get moodTrackerPrompt => 'How are you feeling today?';

  @override
  String get moodGood => 'Good';

  @override
  String get moodCalm => 'Calm';

  @override
  String get moodOkay => 'Okay';

  @override
  String get moodWorried => 'Worried';

  @override
  String get moodAnxious => 'Anxious';

  @override
  String get moodSad => 'Sad';

  @override
  String get learnTitle => 'Learn';

  @override
  String get learnDescription =>
      'Simple guides and clear explanations to help you feel more confident.';

  @override
  String get learnSearchHint => 'Search guides and pregnancy terms';

  @override
  String get learnGuides => 'Guides';

  @override
  String get learnGlossary => 'Pregnancy glossary';

  @override
  String get learnMoreGuides => 'More guides';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get settingsProfileView => 'View and edit your details';

  @override
  String get settingsProfileAdd => 'Add your details';

  @override
  String get settingsWelcome => 'Welcome to Bloom';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceDescription => 'Choose how Bloom looks';

  @override
  String get settingsLight => 'Light';

  @override
  String get settingsDark => 'Dark';

  @override
  String get settingsSystem => 'System';

  @override
  String get settingsAppearanceLoading => 'Loading saved appearance…';

  @override
  String get settingsAppearanceError => 'Could not load your saved appearance.';

  @override
  String get settingsLanguageComingSoon =>
      'Bloom is in English for now. French and Spanish are coming. Your choice is saved, ready for when they arrive.';

  @override
  String get settingsLanguageSaveError =>
      'Couldn\'t save your language. Please try again.';

  @override
  String get settingsSafetyCircle => 'Safety Circle';

  @override
  String get settingsSafetyCircleDescription => 'People you can turn to';

  @override
  String get settingsRemindersSecurity => 'Reminders & Security';

  @override
  String get settingsRemindersSecurityDescription =>
      'Manage notifications and privacy';

  @override
  String get settingsSupportInformation => 'SUPPORT & INFORMATION';

  @override
  String get settingsLearn => 'Learn';

  @override
  String get settingsLearnDescription => 'Guides and pregnancy terms';

  @override
  String get settingsTerms => 'Terms of service';

  @override
  String get settingsPrivacyPolicy => 'Privacy policy';

  @override
  String get settingsAccount => 'ACCOUNT';

  @override
  String get settingsEmailAddress => 'Email address';

  @override
  String get settingsNoEmail => 'No email available';

  @override
  String get settingsAboutBloom => 'ABOUT BLOOM';

  @override
  String get settingsAbout => 'About Bloom';

  @override
  String get settingsAboutDescription => 'Our purpose and app information';

  @override
  String get settingsLogOut => 'Log out';

  @override
  String get settingsFooter =>
      'Bloom supports you, it doesn’t replace your care team.';

  @override
  String get settingsAccountEmailTitle => 'Your account email';

  @override
  String get settingsNoEmailAddress => 'No email address is available.';

  @override
  String get settingsChangingEmail =>
      'Changing your account email isn’t available here yet.';

  @override
  String get settingsClose => 'Close';

  @override
  String get settingsLogOutConfirmTitle => 'Log out of Bloom?';

  @override
  String get settingsLogOutConfirmMessage =>
      'You’ll need to sign in again to use Bloom.';

  @override
  String get settingsCancel => 'Cancel';

  @override
  String get settingsLogOutError => 'Couldn’t log out. Please try again.';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeHeaderTitle => 'My home';

  @override
  String get homeOpenProfile => 'Open your profile';

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get homeNotificationsNew => 'Notifications, new';

  @override
  String get homeTagline => 'A little more supported, every step of the way.';

  @override
  String get homePregnancyInfoMessage =>
      'Your pregnancy information will appear here.';

  @override
  String get homePregnancyLoadErrorTitle => 'We couldn’t load your pregnancy';

  @override
  String get homeYourPregnancy => 'Your pregnancy';

  @override
  String get homeDueDateUnavailable =>
      'Your estimated due date isn’t available yet.';

  @override
  String homeTrimester(int number) {
    return 'Trimester $number';
  }

  @override
  String homeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String homeExtraDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count days',
      one: 'and 1 day',
    );
    return '$_temp0';
  }

  @override
  String homeDaysToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days to go',
      one: '1 day to go',
    );
    return '$_temp0';
  }

  @override
  String get homeDueToday => 'Due today';

  @override
  String get homePastDue => 'Past your due date';

  @override
  String get homeBabyGrowing => 'Your baby is growing';

  @override
  String get homePhrTitle => 'My Health Records';

  @override
  String get homePhrSubtitle =>
      'Keep your pregnancy health documents in one place.';

  @override
  String get homePhrEmpty =>
      'Store your scan results, test reports and medical documents.';

  @override
  String homePhrRecordsSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records saved',
      one: '1 record saved',
    );
    return '$_temp0';
  }

  @override
  String get homeHey => 'Hey';

  @override
  String get homeDailySupportTitle => 'Take a moment\nfor yourself';

  @override
  String get homeDailySupportTitleWithName => '\ntake a moment for yourself';

  @override
  String get homeTakeFiveMinutes => 'Take 5 minutes';

  @override
  String homeMoodFeelingToday(String mood) {
    return 'You’re feeling $mood today';
  }

  @override
  String get homeMoodThanks =>
      'Thanks for checking in. It’s good to notice how you feel.';

  @override
  String get homeMoodQuickCheckIn =>
      'A quick check-in helps you notice how you’re doing.';

  @override
  String get homeMoodCheckedIn => 'Checked in today';

  @override
  String get homeMoodNotYet => 'Not yet today';

  @override
  String get homeSafetyTalkPrompt => 'Do you need to talk to someone?';

  @override
  String get homeSafetyTrustedCircle => 'Check your trusted circle';

  @override
  String get homeSafetyAddPeople => 'Add people you can count on';

  @override
  String get homeSafetyReachOut => 'Reach out';

  @override
  String get homeSafetyAddSomeone => 'Add someone';
}
