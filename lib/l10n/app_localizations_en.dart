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

  @override
  String get pregnancyScreenTitle => 'My Pregnancy';

  @override
  String get pregnancyScreenSubtitle => 'Your journey, week by week';

  @override
  String get pregnancyNotFoundTitle => 'Pregnancy Not Found';

  @override
  String get pregnancyNotFoundMessage =>
      'It seems you don\'t have any pregnancy information available.';

  @override
  String get pregnancyNoContentTitle => 'No Content Available';

  @override
  String get pregnancyNoContentMessage =>
      'There is no content available for your current pregnancy status.';

  @override
  String get pregnancyJourneyTitle => 'Your pregnancy journey';

  @override
  String pregnancyCurrentWeekBanner(int currentWeek, int selectedWeek) {
    return 'You are currently $currentWeek weeks pregnant. You are viewing week $selectedWeek.';
  }

  @override
  String get pregnancyDatesUnavailable =>
      'Your pregnancy dates are not available yet. You can still explore the weekly information below.';

  @override
  String get pregnancyBabyThisWeek => 'Your baby this week';

  @override
  String get pregnancyBabyGrowthSubtitle =>
      'A little look at how your baby is growing.';

  @override
  String get pregnancyBodyThisWeek => 'Your body this week';

  @override
  String get pregnancyBodyChangesSubtitle =>
      'Changes you may notice as your pregnancy progresses.';

  @override
  String get pregnancyGuidanceTitle => 'A little guidance';

  @override
  String get pregnancyGuidanceSubtitle =>
      'Helpful things to keep in mind this week.';

  @override
  String get pregnancyLearnMoreTitle => 'Learn more';

  @override
  String get pregnancyLearnMoreSubtitle => 'Explore more about your pregnancy.';

  @override
  String get pregnancyHormonesTitle => 'Understanding pregnancy hormones';

  @override
  String get pregnancyHormonesFallback =>
      'Hormonal changes support your pregnancy and may contribute to changes in your body and emotions.';

  @override
  String get pregnancyContractionsTitle => 'Understanding contractions';

  @override
  String get pregnancyContractionsFallback =>
      'Contractions can feel different throughout pregnancy. If you are concerned about pain, bleeding, fluid leakage, or regular contractions, contact your maternity care team.';

  @override
  String get pregnancyLoadingSemantics => 'Loading your pregnancy information';

  @override
  String pregnancyWeekLabel(int week) {
    return 'Week $week';
  }

  @override
  String get pregnancyBeginning => 'Your pregnancy journey is beginning';

  @override
  String get pregnancyFirstTrimester => 'First trimester';

  @override
  String get pregnancySecondTrimester => 'Second trimester';

  @override
  String get pregnancyThirdTrimester => 'Third trimester';

  @override
  String get pregnancyGlanceTitle => 'Pregnancy at a glance';

  @override
  String get pregnancyGlanceSubtitle =>
      'General reference information for this week.';

  @override
  String get pregnancySize => 'Size';

  @override
  String get pregnancyWeight => 'Weight';

  @override
  String get pregnancyHcg => 'HCG';

  @override
  String get pregnancyHeartRate => 'Heart rate';

  @override
  String get pregnancyNotAvailable => 'Not available';

  @override
  String get pregnancyExerciseEmpty =>
      'No exercise suggestion is available for this week yet.';

  @override
  String get pregnancyExerciseError =>
      'We could not load this exercise suggestion.';

  @override
  String get pregnancyExerciseRetry => 'Try again';

  @override
  String get pregnancyExerciseBenefit => 'Why it may help';

  @override
  String get supportTagline =>
      'A little more supported, every step of the way.';

  @override
  String get supportMoreWays => 'More ways to feel supported';

  @override
  String get supportUrgentNote =>
      'If something feels urgent, please contact your maternity team or your local emergency services.';

  @override
  String get supportAssessmentTitle => 'Pregnancy assessment';

  @override
  String get supportAssessmentDescription =>
      'Bloom will help you explore relevant experiences, information and possible next steps.';

  @override
  String get supportAssessmentButton => 'View my assessments';

  @override
  String get supportJournalTitle => 'Journal';

  @override
  String get supportJournalSubtitle => 'Your private thoughts';

  @override
  String get supportCalmSpaceTitle => 'Calm space';

  @override
  String get supportCalmSpaceSubtitle => 'Take a moment to breathe';

  @override
  String get supportMoodTrackerTitle => 'Mood tracker';

  @override
  String get supportMoodTrackerSubtitle => 'How are you feeling today?';

  @override
  String get supportSharedExperiencesTitle => 'Shared experiences';

  @override
  String get supportSharedExperiencesSubtitle => 'Stories from other women';

  @override
  String get supportAssessmentAppBar => 'Pregnancy support';

  @override
  String get supportBeforeBegin => 'Before we begin';

  @override
  String get supportSafetyIntro =>
      'Your safety matters. We’ll ask two important questions first. Your answers help us guide you towards appropriate support.';

  @override
  String get supportImmediateDangerQuestion =>
      'Are you in immediate danger or unable to keep yourself safe right now?';

  @override
  String get supportSelfHarmQuestion =>
      'Have you had thoughts of harming yourself or wishing you were no longer here?';

  @override
  String get supportAnswerYes => 'Yes';

  @override
  String get supportAnswerNo => 'No';

  @override
  String get supportAnswerNotSure => 'Not sure';

  @override
  String get supportContinue => 'Continue';

  @override
  String get supportCrisisDisclaimer =>
      'Bloom is a pregnancy companion, not an emergency or crisis service.';

  @override
  String get supportConcernsTitle => 'What has been weighing on you?';

  @override
  String get supportConcernsIntro =>
      'Choose anything that feels relevant. There are no right or wrong answers.';

  @override
  String get supportConcernEmotions => 'My emotions and mental wellbeing';

  @override
  String get supportConcernPreviousExperience =>
      'A previous difficult pregnancy or birth';

  @override
  String get supportConcernBodyChanges =>
      'Changes in my body or physical symptoms';

  @override
  String get supportConcernRelationships =>
      'My relationships or support system';

  @override
  String get supportConcernLabourFear =>
      'Fear or uncertainty about labour and birth';

  @override
  String get supportConcernAntenatalCare =>
      'Antenatal care and pregnancy information';

  @override
  String get supportUrgentTitle => 'You deserve support right now.';

  @override
  String get supportUrgentThanks =>
      'Thank you for telling us. You do not have to manage this alone. Your safety is more important than completing this assessment.';

  @override
  String get supportUrgentInstructionsTitle =>
      'If you may harm yourself, cannot keep yourself safe, or are in immediate danger:';

  @override
  String get supportUrgentInstructions =>
      '• Please do not stay alone. Move near someone you trust.\n• Tell them clearly that you need help right now.\n• Contact your local emergency services or go to the nearest hospital emergency department.\n• If possible, contact your maternity care team as well.';

  @override
  String get supportUrgentTrustedPerson =>
      'If you are unsure what to do, reach out to a trusted person or healthcare professional now. Bloom cannot provide crisis intervention or monitor your safety.';

  @override
  String get supportOpenCareCircle => 'Open my Care Circle';

  @override
  String get supportCloseAssessment => 'Close assessment';

  @override
  String get supportRecommendationsTitle => 'You are not alone in this.';

  @override
  String get supportRecommendationsIntro =>
      'There is no need to figure everything out at once. Here are two ways to find support.';

  @override
  String get supportStoriesTitle => 'Stories from women';

  @override
  String get supportStoriesSubtitle =>
      'Explore experiences shared by women on similar journeys.';

  @override
  String get supportResourcesNote =>
      'These resources are optional. If your feelings are persistent, distressing, or affecting daily life, consider speaking with your midwife, doctor, or a qualified mental health professional.';

  @override
  String get supportFinish => 'Finish';

  @override
  String get journalTitle => 'The Journal';

  @override
  String get journalTagline => 'Your thoughts, always within reach.';

  @override
  String get journalSearchHint => 'Search an entry';

  @override
  String get journalFilterAll => 'All';

  @override
  String get journalNoEntriesTitle => 'No entries found';

  @override
  String get journalNoEntriesMessage =>
      'Start by adding your first journal entry.';

  @override
  String get journalSearchResults => 'Search results';

  @override
  String get journalRecentEntries => 'Recent entries';

  @override
  String get journalShowLess => 'Show less';

  @override
  String get journalViewAll => 'View all';

  @override
  String get journalDeleteConfirmTitle => 'Delete this entry?';

  @override
  String get journalDeleteConfirmMessage => 'This can’t be undone.';

  @override
  String get journalDeleteError => 'Could not delete that entry.';

  @override
  String get journalNewEntry => 'New entry';

  @override
  String get journalEditEntry => 'Edit entry';

  @override
  String get journalEditTooltip => 'Edit entry';

  @override
  String get journalMakeSpace => 'Make space for your thoughts.';

  @override
  String get journalPrivateEntry => 'This entry is private and belongs to you.';

  @override
  String get journalOnlyYou => 'Only you can see this entry.';

  @override
  String get journalEntryType => 'Entry type';

  @override
  String get journalTitleLabel => 'Title';

  @override
  String get journalTitleHint => 'Give your entry a title (optional)';

  @override
  String get journalThoughts => 'Your thoughts';

  @override
  String get journalThoughtsHint => 'Start writing...';

  @override
  String get journalValidation => 'Write something before saving.';

  @override
  String get journalSaveChanges => 'Save changes';

  @override
  String get journalSaveEntry => 'Save entry';

  @override
  String get journalSaveError =>
      'Your entry could not be saved. Please try again.';

  @override
  String get journalLoading => 'Loading your journal';

  @override
  String get journalLoadError => 'We couldn’t load your journal.';

  @override
  String get journalPrivateQuestion => 'Private question';

  @override
  String get journalAssessment => 'Assessment';

  @override
  String get journalMoodNote => 'Mood note';

  @override
  String get journalPersonalReflection => 'Personal reflection';

  @override
  String get journalSavedSupport => 'Saved support';

  @override
  String get calmGreetingMorning => 'Good morning';

  @override
  String get calmGreetingAfternoon => 'Good afternoon';

  @override
  String get calmGreetingEvening => 'Good evening';

  @override
  String get calmTakeMomentTitle => 'Take a moment for yourself.';

  @override
  String get calmTakeMomentMessage =>
      'You don’t have to figure everything out right now. Let’s take one gentle step at a time.';

  @override
  String get calmFeaturedEyebrow => 'A GENTLE PLACE TO START';

  @override
  String get calmMoreWays => 'More ways to settle';

  @override
  String get calmHistoryTitle => 'My sessions';

  @override
  String get calmHistorySubtitle =>
      'A private record of the moments you’ve taken';

  @override
  String get calmDisclaimer =>
      'These exercises are for relaxation. They are not a treatment for any condition. If you are worried about your health, please talk to your midwife or doctor.';

  @override
  String get calmBegin => 'Begin';

  @override
  String calmBeginPractice(String details) {
    return 'Begin · $details';
  }

  @override
  String get calmBeforeYouBegin => 'Before you begin';

  @override
  String get calmWhatYouWillDo => 'What you’ll do';

  @override
  String get calmNoRush => 'Take your time. There’s no rush.';

  @override
  String get calmCanStopAnytime =>
      'You can stop at any time. There’s no timer and nothing to get right.';

  @override
  String get calmPrevious => 'Previous';

  @override
  String get calmNext => 'Next';

  @override
  String get calmFinish => 'Finish';

  @override
  String calmStepProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get calmBreatheIn => 'Breathe in';

  @override
  String get calmBreatheOut => 'Breathe out';

  @override
  String get calmBreathePrompt => 'Breathe in gently, out slowly';

  @override
  String get calmEndSession => 'End session';

  @override
  String get calmEndSessionTitle => 'End this session?';

  @override
  String get calmEndSessionMessage =>
      'That’s okay. You can come back whenever you like.';

  @override
  String get calmKeepGoing => 'Keep going';

  @override
  String get calmEndSessionAction => 'End session';

  @override
  String get calmSaveSessionError =>
      'Your session couldn’t be saved to your history.';

  @override
  String get calmCompleteTitle => 'Well done for taking a moment for yourself.';

  @override
  String get calmTryAnother => 'Try another practice';

  @override
  String get calmViewSessions => 'View my sessions';

  @override
  String get calmHistoryPrivate =>
      'Private to you. There’s no score, just a record.';

  @override
  String get calmHistoryEmptyTitle => 'No sessions yet';

  @override
  String get calmHistoryEmptyMessage =>
      'Whenever you’re ready, Calm Space is here. There’s no pressure.';

  @override
  String get calmHistoryLoading => 'Loading your sessions';

  @override
  String get calmHistoryLoadError => 'We couldn’t load your sessions.';

  @override
  String get calmHistoryDeleteTitle => 'Remove this session?';

  @override
  String get calmHistoryDeleteMessage =>
      'It will be removed from your history.';

  @override
  String get calmHistoryRemove => 'Remove';

  @override
  String get calmHistoryDeleteError => 'Could not remove that session.';

  @override
  String get calmMenuMore => 'More';

  @override
  String get calmDelete => 'Delete';

  @override
  String get calmPracticeFallback => 'Calm practice';

  @override
  String get calmSpacePreparingTitle => 'Calm Space is being prepared';

  @override
  String get calmSpacePreparingMessage => 'Please check back soon.';

  @override
  String get calmSessionLengthUnderMinute => 'Under a minute';

  @override
  String calmSessionLengthMinutes(int count) {
    return '$count min';
  }

  @override
  String get calmStepCountOne => '1 step';

  @override
  String calmStepCountOther(int count) {
    return '$count steps';
  }

  @override
  String get calmPracticeBreathingTitle => 'Deep belly breathing';

  @override
  String get calmPracticeBreathingTagline => 'Slow, steady breathing';

  @override
  String get calmPracticeBreathingDescription =>
      'A few minutes of slow, gentle breathing. Follow the circle and go at your own pace.';

  @override
  String get calmPracticeBodyScanTitle => 'Body scan';

  @override
  String get calmPracticeBodyScanTagline => 'Head-to-toe softening';

  @override
  String get calmPracticeBodyScanDescription =>
      'Soften your body one part at a time, from your head to your toes.';

  @override
  String get calmPracticeSelfCompassionTitle => 'A kind moment';

  @override
  String get calmPracticeSelfCompassionTagline => 'Kind, quiet reflection';

  @override
  String get calmPracticeSelfCompassionDescription =>
      'A short, quiet reflection for when things feel heavy or uncertain.';

  @override
  String get calmPracticeYogaNidraTitle => 'Guided deep rest';

  @override
  String get calmPracticeYogaNidraTagline => 'Guided deep rest';

  @override
  String get calmPracticeYogaNidraDescription =>
      'A longer, guided rest, inspired by yoga nidra, for when you need to fully let go.';

  @override
  String get calmPracticeMuscleRelaxationTitle => 'Tense and release';

  @override
  String get calmPracticeMuscleRelaxationTagline =>
      'Let tension go, bit by bit';

  @override
  String get calmPracticeMuscleRelaxationDescription =>
      'Gently tighten and let go of one muscle group at a time to feel the difference.';

  @override
  String get moodCheckInAppBar => 'Mood check-in';

  @override
  String get moodCheckInTitle => 'How are you feeling today?';

  @override
  String get moodCheckInIntro =>
      'Pick the one that fits best right now. There are no wrong answers.';

  @override
  String get moodCheckInUpdatedIntro =>
      'You’ve already checked in today. You can change it if how you feel has shifted.';

  @override
  String get moodCheckInSave => 'Save check-in';

  @override
  String get moodCheckInUpdate => 'Update check-in';

  @override
  String get moodCheckInHistory => 'View mood history';

  @override
  String get moodCheckInNotePrompt =>
      'Would you like to add anything about how you’re feeling? (optional)';

  @override
  String get moodCheckInNoteHint => 'Only if you want to…';

  @override
  String get moodCheckInSaveError =>
      'Your check-in could not be saved. Please try again.';

  @override
  String get moodCheckInSavedTitle => 'Saved. Thank you for checking in.';

  @override
  String get moodCheckInSavedMessage =>
      'Noticing how you feel is a kind thing to do for yourself.';

  @override
  String get moodCheckInBackSupport => 'Back to Support';

  @override
  String get moodCheckInViewHistory => 'See my mood history';

  @override
  String get moodCheckInSupportQuestion =>
      'Would you like to talk through what’s on your mind?';

  @override
  String get moodCheckInExploreSupport => 'Explore support';

  @override
  String get moodCheckInMaybeLater => 'Maybe later';

  @override
  String get moodHistoryTitle => 'Mood history';

  @override
  String get moodHistoryEmptyTitle => 'No check-ins yet';

  @override
  String get moodHistoryEmptyMessage =>
      'Your check-ins will appear here. There’s no pressure. You can start whenever you like.';

  @override
  String get moodHistoryDeleteTitle => 'Delete this check-in?';

  @override
  String get moodHistoryDeleteMessage =>
      'It will be removed from your mood history.';

  @override
  String get moodHistoryCancel => 'Cancel';

  @override
  String get moodHistoryDelete => 'Delete';

  @override
  String get moodHistoryDeleteError => 'Could not delete that check-in.';

  @override
  String get moodHistoryRetry => 'Try again';

  @override
  String get moodHistoryLoadError => 'We couldn’t load your mood history.';

  @override
  String get moodHistoryLoading => 'Loading your mood history';

  @override
  String get moodHistoryWeek => 'Week';

  @override
  String get moodHistoryMonth => 'Month';

  @override
  String get moodHistoryPrevious => 'Previous';

  @override
  String get moodHistoryNext => 'Next';

  @override
  String get moodHistoryGlance => 'Mood at a glance';

  @override
  String get moodHistoryCheckIns => 'Check-ins';

  @override
  String get moodHistoryNotesWritten => 'Notes written';

  @override
  String get moodHistoryMostOften => 'Most often';

  @override
  String get moodHistoryLatest => 'Latest';

  @override
  String get moodHistoryTimelineTitle => 'Your check-ins';

  @override
  String get moodHistoryTimelineCaption =>
      'This is a record of your check-ins, for your own reflection.';

  @override
  String get moodHistoryNoEntriesPeriod =>
      'No check-ins in this period. That’s completely okay.';

  @override
  String get moodHistoryMore => 'More';

  @override
  String get moodHistoryDayNoCheckIn => 'No check-in';

  @override
  String moodHistoryDayDetails(String day, String mood) {
    return '$day, $mood';
  }

  @override
  String get experienceFeedTitle => 'Shared experiences';

  @override
  String get experienceFeedSubtitle =>
      'Real stories from women on the same journey.';

  @override
  String get experienceFeedMyStories => 'My stories';

  @override
  String get experienceFeedShareStory => 'Share your story';

  @override
  String get experienceFeedEmptyTitle => 'No experiences found';

  @override
  String get experienceFeedEmptyMessage =>
      'Check back later for more stories from the community.';

  @override
  String get experienceFeedRefreshError =>
      'Couldn’t refresh just now. Showing the stories saved on this device.';

  @override
  String get experienceFeedIntroTitle => 'Pregnancy comes with questions.';

  @override
  String get experienceFeedIntroMessage =>
      'Sometimes hearing from another woman makes the journey feel a little less lonely.';

  @override
  String get experienceFeedReadStory => 'Read story';

  @override
  String get experienceFeedDetailTitle => 'Shared experience';

  @override
  String get experienceFeedShareOwn => 'Share your own experience';

  @override
  String get experienceFeedLoading => 'Loading shared experiences';

  @override
  String get experienceFeedError => 'We couldn’t load the shared experiences.';

  @override
  String get experienceFeedRetry => 'Try again';

  @override
  String get experienceCategoryAll => 'All';

  @override
  String get experienceCategoryPregnancy => 'Pregnancy journey';

  @override
  String get experienceCategoryEmotional => 'Emotional wellbeing';

  @override
  String get experienceCategoryPhysical => 'Physical changes';

  @override
  String get experienceCategoryRelationships => 'Relationships';

  @override
  String get experienceCategoryAntenatal => 'Antenatal care';

  @override
  String get experienceCategoryBirthPrep => 'Birth preparation';

  @override
  String get experienceCategoryLabour => 'Labour and birth';

  @override
  String get experienceAttributionAnonymous => 'Anonymous';

  @override
  String get experienceAttributionNamed => 'Display name';
}
