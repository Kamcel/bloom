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

  @override
  String get experienceFormShareTitle => 'Share your story';

  @override
  String get experienceFormEditTitle => 'Edit your story';

  @override
  String get experienceFormIntro =>
      'Your experience might help another woman feel less alone.';

  @override
  String get experienceFormPrivacyNote =>
      'Nothing is shared until you review it and give your consent on the next step.';

  @override
  String get experienceFormTitleLabel => 'Title';

  @override
  String get experienceFormTitleHint => 'Give your story a short title';

  @override
  String get experienceFormTitleError => 'Add a short title.';

  @override
  String get experienceFormTopicLabel => 'Topic';

  @override
  String get experienceFormTopicHint => 'Choose the one that fits best.';

  @override
  String get experienceFormTopicError => 'Please choose a topic.';

  @override
  String get experienceFormStoryLabel => 'Your story';

  @override
  String get experienceFormStoryHint =>
      'Write as much or as little as you like. Please don’t include names, phone numbers or other details that could identify you or anyone else.';

  @override
  String get experienceFormStoryPlaceholder => 'Start writing…';

  @override
  String experienceFormStoryError(int count) {
    return 'Your story needs a little more detail (at least $count characters).';
  }

  @override
  String get experienceFormAttributionLabel => 'How should we show you?';

  @override
  String get experienceFormNameHint => 'A first name or nickname';

  @override
  String get experienceFormNameError =>
      'Add a display name, or choose Anonymous.';

  @override
  String get experienceFormNamedPrivacy => 'Please don’t use your full name.';

  @override
  String get experienceFormAnonymousPrivacy =>
      'Your story will be shown as “Anonymous”.';

  @override
  String get experienceFormReviewButton => 'Review before sharing';

  @override
  String get experienceReviewTitle => 'Review your story';

  @override
  String get experienceReviewIntro => 'Here’s how your story will look.';

  @override
  String get experienceReviewSubmit => 'Submit for review';

  @override
  String get experienceReviewSaveDraft => 'Save as a draft';

  @override
  String get experienceReviewKeepEditing => 'Keep editing';

  @override
  String get experienceReviewDraftNote =>
      'A draft stays only on this device and is never shared. You can submit it whenever you’re ready.';

  @override
  String get experienceReviewSubmitError =>
      'Your story couldn’t be submitted. Please try again.';

  @override
  String get experienceReviewDraftSaved =>
      'Saved as a draft on this device. Nothing has been shared.';

  @override
  String get experienceReviewDraftError =>
      'Your draft couldn’t be saved. Please try again.';

  @override
  String get experienceConsentText =>
      'I’d like to share this story in Bloom’s Shared experiences. I understand it will be reviewed first, shown to other women as described above, and that sharing is entirely optional.';

  @override
  String get experiencePreviewLabel => 'Preview';

  @override
  String get experienceShareInfoTitle => 'If you share it';

  @override
  String get experienceShareInfoShown =>
      'Your title, story and topic will be shown, after review.';

  @override
  String experienceShareInfoName(String name) {
    return 'It will appear under the name: $name.';
  }

  @override
  String get experienceShareInfoPrivateTitle => 'Always private';

  @override
  String get experienceShareInfoPrivateDetails =>
      'Your account details, location, journal and mood check-ins.';

  @override
  String get experienceDisclaimer =>
      'This is one woman’s personal experience, not medical advice. If something is worrying you, please talk to your midwife or doctor.';

  @override
  String get experienceSubmittedClose => 'Close';

  @override
  String get experienceSubmittedSavedTitle => 'Your story is saved';

  @override
  String get experienceSubmittedThankYouTitle => 'Thank you for sharing';

  @override
  String get experienceSubmittedWaitingMessage =>
      'Your story is saved on this device, but it hasn’t reached our review team yet. Bloom will try to send it again when it can connect. You can check its status in My stories.';

  @override
  String get experienceSubmittedMessage =>
      'Your story has been received and is pending review. It will appear in Shared experiences once it has been approved. You can follow its progress in My stories.';

  @override
  String get experienceSubmittedEncouragement =>
      'Every question and shared experience helps Bloom build a more helpful knowledge bank for women navigating pregnancy.';

  @override
  String get experienceSubmittedViewStories => 'View my stories';

  @override
  String get experienceSubmittedBackToFeed => 'Back to Shared experiences';

  @override
  String get myStoriesTitle => 'My stories';

  @override
  String get myStoriesWrite => 'Write a story';

  @override
  String get myStoriesDeleteTitle => 'Delete this story?';

  @override
  String get myStoriesDeleteMessage => 'It will be removed from this device.';

  @override
  String get myStoriesCancel => 'Cancel';

  @override
  String get myStoriesDelete => 'Delete';

  @override
  String get myStoriesDeleteError => 'Could not delete that story.';

  @override
  String get myStoriesLoadError => 'We couldn’t load your stories.';

  @override
  String get myStoriesEmptyTitle => 'No stories found';

  @override
  String get myStoriesEmptyMessage =>
      'Whenever you’re ready, you can share your experience at any time.';

  @override
  String get myStoriesPrivateNote =>
      'Your stories stay private until you submit them and our team approves them.';

  @override
  String get myStoriesLoading => 'Loading your stories';

  @override
  String get myStoriesEdit => 'Edit';

  @override
  String get myStoriesReviewSubmit => 'Review and submit';

  @override
  String get myStoriesDeleteTooltip => 'Delete';

  @override
  String get myStoriesTeamNote => 'A note from our team';

  @override
  String get experienceStatusDraft => 'Draft';

  @override
  String get experienceStatusPending => 'Pending review';

  @override
  String get experienceStatusUnderReview => 'Under review';

  @override
  String get experienceStatusPublished => 'Published';

  @override
  String get experienceStatusNotPublished => 'Not published';

  @override
  String get experienceStatusDraftDescription =>
      'Only on this device. Nothing has been shared.';

  @override
  String get experienceStatusPendingDescription =>
      'Waiting for our team to take a look.';

  @override
  String get experienceStatusUnderReviewDescription =>
      'Our team is reading it carefully.';

  @override
  String get experienceStatusPublishedDescription =>
      'Shared with other women. Thank you.';

  @override
  String get experienceStatusNotPublishedDescription =>
      'It wasn’t approved this time.';

  @override
  String get experienceSyncPending => 'Waiting to upload';

  @override
  String get experienceSyncFailed =>
      'The upload didn’t go through. We’ll try again.';

  @override
  String get experienceSubmissionLoading => 'Loading your stories';

  @override
  String get toolsScreenTitle => 'Tools';

  @override
  String get toolsScreenSubtitle =>
      'Everything Bloom can help you with, in one place.';

  @override
  String get toolCareCircleTitle => 'Care Circle';

  @override
  String get toolCareCircleDescription => 'People and places to turn to';

  @override
  String get toolGrowthTrackerTitle => 'Growth Tracker';

  @override
  String get toolGrowthTrackerDescription => 'Follow your baby\'s development';

  @override
  String get toolHealthRecordsTitle => 'Personal Health Records';

  @override
  String get toolHealthRecordsDescription =>
      'Keep your pregnancy medical documents organised';

  @override
  String get toolCareLibraryTitle => 'Care Library';

  @override
  String get toolCareLibraryDescription => 'Pregnancy articles to explore';

  @override
  String get toolContractionTrackerTitle => 'Contraction Tracker';

  @override
  String get toolContractionTrackerDescription =>
      'Time and record contractions';

  @override
  String get toolMovementTrackerTitle => 'Baby Movement Tracker';

  @override
  String get toolMovementTrackerDescription => 'Keep a note of kicks and moves';

  @override
  String get toolBirthChecklistTitle => 'Birth Preparation Checklist';

  @override
  String get toolBirthChecklistDescription => 'Get organised for the big day';

  @override
  String get toolDueDateTitle => 'Due Date Calculator';

  @override
  String get toolDueDateDescription => 'Estimate your due date';

  @override
  String get toolStatusComingSoon => 'Coming soon';

  @override
  String get toolStatusOpen => 'Open tool';

  @override
  String toolComingSoonMessage(String tool) {
    return '$tool is coming soon.';
  }

  @override
  String get toolCareCircleAddPeople => 'Add the people you trust';

  @override
  String toolCareCircleSaved(int count, int total) {
    return '$count of $total saved';
  }

  @override
  String get toolChecklistStart => 'Start your list';

  @override
  String get toolChecklistComplete => 'All done';

  @override
  String toolChecklistProgress(int completed, int total) {
    return '$completed of $total ticked off';
  }

  @override
  String get toolDueDateAddDates => 'Add your dates';

  @override
  String toolDueDateStatus(String date) {
    return 'Due $date';
  }

  @override
  String get dueDateSetupTitle => 'Let’s set up your pregnancy first';

  @override
  String get dueDateSetupMessage =>
      'Finish the short setup questions and your due date calculator will be ready.';

  @override
  String get dueDateLoading => 'Loading pregnancy information';

  @override
  String get dueDateCalculate => 'Calculate due date';

  @override
  String get dueDateSave => 'Save to my pregnancy';

  @override
  String get dueDateSaved => 'Saved. Your due date is up to date in Bloom.';

  @override
  String get dueDateSaveError => 'Couldn’t save just now. Please try again.';

  @override
  String get dueDateReplaceTitle => 'Replace your confirmed due date?';

  @override
  String get dueDateReplaceMessage =>
      'Your current due date was confirmed by your healthcare professional. Changing it here won’t change what they have on record. Do you want to replace it?';

  @override
  String get dueDateKeep => 'Keep it';

  @override
  String get dueDateReplace => 'Replace it';

  @override
  String get dueDateConfirmedBanner =>
      'Your due date was confirmed by your healthcare professional. If you change it here, we’ll ask you to confirm first.';

  @override
  String get dueDateDisclaimer =>
      'This is an estimate, not a promise. Babies can arrive before or after their due date, and that’s very common. Only your healthcare professional can confirm your due date, and Bloom can’t replace their care.';

  @override
  String get dueDateCalculateMethod => 'How would you like to calculate?';

  @override
  String get dueDateMethodLmp => 'Last menstrual period';

  @override
  String get dueDateMethodConception => 'Conception date';

  @override
  String get dueDateMethodIvf => 'IVF transfer';

  @override
  String get dueDateMethodUltrasound => 'Ultrasound';

  @override
  String get dueDateMethodKnown => 'I know my due date';

  @override
  String get dueDateMethodConfirmed => 'Confirmed by my healthcare provider';

  @override
  String get dueDateMethodUnknown => 'I don’t know';

  @override
  String get dueDateHintLmp => 'Count from the first day of your last period.';

  @override
  String get dueDateHintConception =>
      'Use this if you know the day you conceived.';

  @override
  String get dueDateHintIvf =>
      'We’ll use your transfer date and the age of the embryo.';

  @override
  String get dueDateHintUltrasound =>
      'Use the date of your scan and the age it gave you.';

  @override
  String get dueDateHintKnown =>
      'Add a date you were given or worked out yourself.';

  @override
  String get dueDateHintConfirmed =>
      'Use the due date your doctor or midwife gave you.';

  @override
  String get dueDateHintUnknown =>
      'That’s okay. You can add your dates whenever you’re ready.';

  @override
  String get dueDateLabelLmp => 'First day of last menstrual period';

  @override
  String get dueDateLabelConception => 'Conception date';

  @override
  String get dueDateLabelTransfer => 'Transfer date';

  @override
  String get dueDateLabelScan => 'Scan date';

  @override
  String get dueDateLabelEstimated => 'Estimated due date';

  @override
  String get dueDateLabelConfirmed => 'Provider-confirmed due date';

  @override
  String get dueDateSelectDate => 'Select a date';

  @override
  String get dueDateRegularQuestion =>
      'Are your menstrual cycles generally regular?';

  @override
  String get dueDateRegularYes => 'Yes, they are regular';

  @override
  String get dueDateRegularNo => 'No, they are irregular';

  @override
  String get dueDateCycleLength => 'What is your usual cycle length?';

  @override
  String dueDateDays(int count) {
    return '$count days';
  }

  @override
  String get dueDateCycleRange =>
      'Cycle lengths between 21 and 35 days can adjust your due date. Outside that range, please pick “irregular” and confirm your dating with your healthcare provider.';

  @override
  String get dueDateScanAge => 'How far along were you at the scan?';

  @override
  String get dueDateWeeks => 'Weeks';

  @override
  String get dueDateDaysLabel => 'Days';

  @override
  String get dueDateEmbryoAge => 'Embryo age';

  @override
  String dueDateEmbryoDay(int day) {
    return 'Day $day embryo';
  }

  @override
  String get dueDateEstimatedLabel => 'Estimated due date';

  @override
  String get dueDateConfidenceConfirmed => 'Provider confirmed';

  @override
  String get dueDateConfidenceLow => 'Needs confirmation';

  @override
  String get dueDateConfidenceEstimated => 'Estimated';

  @override
  String get dueDateDatesNeedReview => 'Your dates need a second look';

  @override
  String get dueDateFuturePregnancy =>
      'They put the start of your pregnancy in the future.';

  @override
  String get dueDateUnknownReassurance =>
      'That’s completely okay. You can add your dates whenever you’re ready. A healthcare professional can also help you work out how far along you are.';

  @override
  String dueDateGestationalAge(int weeks, int days) {
    return '$weeks weeks, $days days';
  }

  @override
  String dueDateTrimester(int number) {
    return 'is how far along you are today (trimester $number)';
  }

  @override
  String get dueDateAboutDate => 'About this date';

  @override
  String get dueDateMilestones => 'Milestones';

  @override
  String get dueDateTwelveWeeks => '12 weeks';

  @override
  String get dueDateReached => 'Reached';

  @override
  String dueDateEstimated(String relative) {
    return 'Estimated $relative';
  }

  @override
  String get dueDateDueDate => 'Due date';

  @override
  String get dueDateToday => 'today';

  @override
  String get dueDateTomorrow => 'tomorrow';

  @override
  String get dueDateYesterday => 'yesterday';

  @override
  String dueDateInDays(int count) {
    return 'in $count days';
  }

  @override
  String dueDateDaysAgo(int count) {
    return '$count days ago';
  }

  @override
  String get dueDateNoteUserProvided =>
      'This date was provided by you and has not been confirmed by a healthcare professional.';

  @override
  String get dueDateNoteIrregularCycles =>
      'When cycles vary, a last-period date can be unreliable. A dating scan gives a more accurate date, and your midwife or doctor can confirm it.';

  @override
  String get dueDateScreenTitle => 'Due Date Calculator';

  @override
  String get dueDateErrorSelectMethod =>
      'Please select how your pregnancy is dated.';

  @override
  String get dueDateErrorLmp =>
      'Please enter the first day of your last menstrual period.';

  @override
  String get dueDateErrorCycleRegularity =>
      'Please tell us whether your menstrual cycles are regular.';

  @override
  String get dueDateErrorCycleLength =>
      'Please enter a cycle length between 21 and 35 days.';

  @override
  String get dueDateErrorConception => 'Please enter your conception date.';

  @override
  String get dueDateErrorTransfer => 'Please enter your embryo transfer date.';

  @override
  String get dueDateErrorEmbryoAge => 'Embryo age must be 3, 5 or 6 days.';

  @override
  String get dueDateErrorScanDate => 'Please enter your ultrasound date.';

  @override
  String get dueDateErrorScanWeeks =>
      'Please enter the gestational weeks from your scan.';

  @override
  String get dueDateErrorScanDays =>
      'Gestational days must be between 0 and 6.';

  @override
  String get dueDateErrorEstimatedDate =>
      'Please enter your estimated due date.';

  @override
  String get dueDateErrorConfirmedDate =>
      'Please enter the due date confirmed by your healthcare professional.';

  @override
  String get dueDateErrorCalculation =>
      'We could not calculate your estimated due date. Please check your information.';

  @override
  String get dueDateErrorGeneral =>
      'Please check your pregnancy dating information.';

  @override
  String get dueDateErrorLmpFuture =>
      'The last period date cannot be in the future.';

  @override
  String get dueDateErrorLmpTooOld =>
      'That date is too long ago for a current pregnancy.';

  @override
  String get dueDateErrorWeeksRange =>
      'Gestational weeks must be between 0 and 40.';

  @override
  String get dueDateErrorDaysRange =>
      'Gestational days must be between 0 and 6.';

  @override
  String get dueDateErrorAgeLimit => 'Gestational age cannot exceed 40 weeks.';

  @override
  String get dueDateErrorScanFuture => 'The scan date cannot be in the future.';

  @override
  String get dueDateErrorConceptionFuture =>
      'The conception date cannot be in the future.';

  @override
  String get dueDateErrorTransferFuture =>
      'The transfer date cannot be in the future.';

  @override
  String get checklistScreenTitle => 'Birth Preparation Checklist';

  @override
  String get checklistMoreOptions => 'More options';

  @override
  String get checklistStartOver => 'Start over';

  @override
  String get checklistResetTitle => 'Start over?';

  @override
  String get checklistResetMessage =>
      'This clears every tick. Your checklist stays, so you can begin again.';

  @override
  String get checklistCancel => 'Cancel';

  @override
  String get checklistClearTicks => 'Clear ticks';

  @override
  String get checklistToggleError =>
      'Couldn’t save that tick. Please try again.';

  @override
  String get checklistResetError =>
      'Couldn’t clear your ticks. Please try again.';

  @override
  String get checklistEmptyTitle => 'Your checklist is on its way';

  @override
  String get checklistEmptyMessage => 'Items will appear here soon.';

  @override
  String get checklistEverything => 'Everything';

  @override
  String checklistStillToDo(int count) {
    return 'Still to do ($count)';
  }

  @override
  String get checklistEverythingDoneTitle => 'Everything is ticked off';

  @override
  String get checklistEverythingDoneMessage =>
      'Lovely. Switch to “Everything” to see your full list.';

  @override
  String get checklistSafetyNote =>
      'This is a general guide, not a packing rule. Ask your maternity facility what they need, and follow their advice. Ticking items here is only about getting organised. If you notice any warning signs, contact your maternity team or get medical help rather than finishing the list.';

  @override
  String get checklistAllDone => 'All done';

  @override
  String get checklistGettingOrganised => 'Getting organised';

  @override
  String checklistProgressCount(int completed, int total) {
    return '$completed of $total ticked off';
  }

  @override
  String checklistCompletedOn(String date) {
    return 'Ticked off $date';
  }

  @override
  String get checklistEncouragementEmpty => 'Your checklist will appear here.';

  @override
  String get checklistEncouragementComplete =>
      'Everything is ticked off. Well done.';

  @override
  String get checklistEncouragementStart =>
      'There’s no rush. Start with whatever feels easiest.';

  @override
  String get checklistEncouragementHalfway =>
      'A lovely start. Take it one step at a time.';

  @override
  String get checklistEncouragementAlmost => 'You’re well on your way.';

  @override
  String get checklistCategoryBirthPlanning => 'Birth planning';

  @override
  String get checklistCategoryMothersBag => 'Your bag';

  @override
  String get checklistCategoryBabyBag => 'Baby’s bag';

  @override
  String get checklistCategoryTravel => 'Travel and support';

  @override
  String get checklistCategoryHome => 'Home preparation';

  @override
  String get checklistTimingAntenatal => 'During antenatal visits';

  @override
  String get checklistTimingBeforeFinalMonth => 'Before the final month';

  @override
  String get checklistTimingBeforeDueDate => 'Before your due date';

  @override
  String get checklistTimingFewWeeks => 'A few weeks before your due date';

  @override
  String get checklistTimingFourToSixWeeks =>
      'Around 4–6 weeks before your due date';

  @override
  String get checklistTimingBeforeBabyArrives => 'Before the baby arrives';

  @override
  String get checklistBirthPlanTitle => 'Discuss your birth preferences';

  @override
  String get checklistBirthPlanDescription =>
      'Talk with your maternity care provider about your preferences, available options, and what may change if your care needs change.';

  @override
  String get checklistBirthCompanionTitle => 'Choose your birth companion';

  @override
  String get checklistBirthCompanionDescription =>
      'Decide who you would like to support you and confirm your maternity facility’s companion policy.';

  @override
  String get checklistMaternityRecordsTitle =>
      'Organise your maternity records';

  @override
  String get checklistMaternityRecordsDescription =>
      'Keep your antenatal notes, test results, scan reports, identification, and required documents together.';

  @override
  String get checklistFacilityTitle => 'Confirm your facility’s requirements';

  @override
  String get checklistFacilityDescription =>
      'Ask your maternity facility what to bring, what they provide, visiting rules, payment arrangements, and who to contact.';

  @override
  String get checklistMothersClothesTitle => 'Pack comfortable clothes';

  @override
  String get checklistMothersClothesDescription =>
      'Pack loose, comfortable clothing and a going-home outfit.';

  @override
  String get checklistToiletriesTitle => 'Pack personal care items';

  @override
  String get checklistToiletriesDescription =>
      'Add toiletries, a towel, slippers, underwear, and other personal items you normally use.';

  @override
  String get checklistMaternityPadsTitle => 'Pack maternity pads';

  @override
  String get checklistMaternityPadsDescription =>
      'Pack maternity pads or the alternative recommended by your maternity facility.';

  @override
  String get checklistPhoneTitle => 'Pack your phone and charger';

  @override
  String get checklistPhoneDescription =>
      'Keep your phone, charger, and any permitted power bank together.';

  @override
  String get checklistBabyClothesTitle => 'Pack newborn clothes';

  @override
  String get checklistBabyClothesDescription =>
      'Pack a few clean outfits appropriate for the weather, including a going-home outfit.';

  @override
  String get checklistNappiesTitle => 'Pack nappies and changing supplies';

  @override
  String get checklistNappiesDescription =>
      'Pack newborn nappies and the changing supplies recommended by your facility.';

  @override
  String get checklistBlanketTitle => 'Pack a baby blanket';

  @override
  String get checklistBlanketDescription =>
      'Choose a clean blanket suitable for the weather and your facility’s guidance.';

  @override
  String get checklistTransportTitle => 'Arrange transport to the facility';

  @override
  String get checklistTransportDescription =>
      'Plan how you will get to your maternity facility, including a backup option.';

  @override
  String get checklistContactsTitle => 'Save important contact numbers';

  @override
  String get checklistContactsDescription =>
      'Save your maternity facility, care provider, birth companion, and transport contact numbers.';

  @override
  String get checklistHomeSupportTitle =>
      'Arrange help with home responsibilities';

  @override
  String get checklistHomeSupportDescription =>
      'Discuss who can help with meals, household tasks, other children, pets, or errands while you are away.';

  @override
  String get checklistSleepSpaceTitle => 'Prepare a safe sleep space';

  @override
  String get checklistSleepSpaceDescription =>
      'Prepare a separate, firm, flat sleep surface for your baby and follow current safe-sleep guidance.';

  @override
  String get checklistBabyLaundryTitle => 'Wash and organise baby clothes';

  @override
  String get checklistBabyLaundryDescription =>
      'Wash the baby’s clothes and bedding, then store them somewhere clean and easy to reach.';

  @override
  String get movementTitle => 'Baby Movement';

  @override
  String get movementSessionInProgress => 'Session in progress';

  @override
  String get movementStartSession => 'Start new movement session';

  @override
  String get movementEndSession => 'End session';

  @override
  String get movementHistory => 'History';

  @override
  String get movementSessionDetails => 'Session Details';

  @override
  String get movementSession => 'SESSION';

  @override
  String get movementPeriod => 'PERIOD';

  @override
  String get movementLast => 'LAST';

  @override
  String get movementCount => 'COUNT';

  @override
  String get movementSessions => 'Sessions';

  @override
  String get movementTotalTime => 'Total Time';

  @override
  String get movementAverageTime => 'Avg. Time';

  @override
  String get movementTimes => 'times';

  @override
  String get movementMinutes => 'min';

  @override
  String get movementHours => 'h';

  @override
  String get movementNoSessions => 'No sessions yet';

  @override
  String get movementNoRecords => 'No records for this day';

  @override
  String get movementSessionSummary => 'Session Summary';

  @override
  String get movementRecordedCount => 'Movements recorded';

  @override
  String get movementDuration => 'Duration';

  @override
  String get movementStarted => 'Started';

  @override
  String get movementEnded => 'Ended';

  @override
  String get movementNotEnded => 'Not ended';

  @override
  String get movementInProgress => 'In progress';

  @override
  String get movementRecordedMovements => 'Recorded Movements';

  @override
  String get movementNoMovements => 'No movements recorded.';

  @override
  String movementMovement(int number) {
    return 'Movement $number';
  }

  @override
  String get movementNotes => 'Notes';

  @override
  String get movementEditTime => 'Edit time';

  @override
  String get movementDelete => 'Delete';

  @override
  String get movementDeleteMovement => 'Delete movement';

  @override
  String get movementDeleteConfirmation =>
      'This movement record will be permanently deleted.';

  @override
  String get movementCancel => 'Cancel';

  @override
  String get movementUpdated => 'Movement updated.';

  @override
  String get movementDeleted => 'Movement deleted.';

  @override
  String get movementNotFound => 'This movement could not be found.';

  @override
  String get movementSessionNotFound => 'This session could not be found.';

  @override
  String get movementDeleteError =>
      'We couldn’t delete that movement. Please try again.';

  @override
  String get movementUrgentGuidance =>
      'If your baby’s movements decrease, stop, become weaker or change from their usual pattern, contact your maternity team immediately. Do not wait until the following day.';

  @override
  String movementSessionCount(int count, String label) {
    return '$count $label';
  }

  @override
  String get movementSingularSession => 'session';

  @override
  String get movementPluralSessions => 'sessions';

  @override
  String get movementStartNewSession => 'Start new movement session';

  @override
  String get careCircleTitle => 'Safety Circle';

  @override
  String get careCircleLoadErrorTitle => 'Couldn\'t load your Safety Circle';

  @override
  String get careCircleTryAgain => 'Please try again';

  @override
  String get careCircleYourCircle => 'Your circle';

  @override
  String careCircleHiddenContacts(int count) {
    return 'Hidden contacts ($count)';
  }

  @override
  String get careCircleHiddenSubtitle =>
      'Kept on your phone, not shown in your circle.';

  @override
  String careCircleHiddenNotice(Object name) {
    return '$name is hidden. Find them under Hidden contacts.';
  }

  @override
  String get careCircleUpdateError =>
      'Couldn\'t update that contact. Try again.';

  @override
  String get careCircleRemoveError =>
      'Couldn\'t remove that contact. Please try again.';

  @override
  String careCircleRemoveTitle(Object name) {
    return 'Remove $name?';
  }

  @override
  String get careCircleRemoveMessage =>
      'They\'ll be removed from your Safety Circle on this phone. You can add someone again any time.';

  @override
  String get careCircleCancel => 'Cancel';

  @override
  String get careCircleRemove => 'Remove';

  @override
  String get careCircleNeedHelp => 'Need help?';

  @override
  String get careCircleFindNearbyHospital =>
      'Find a nearby hospital or maternity clinic.';

  @override
  String get careCircleReachSavedHospital =>
      'Reach the hospital you\'ve saved in your Safety Circle.';

  @override
  String careCircleCall(Object name) {
    return 'Call $name';
  }

  @override
  String careCircleView(Object name) {
    return 'View $name';
  }

  @override
  String get careCircleFindHospital => 'Find a hospital';

  @override
  String get careCircleIntroTitle => 'Your support, close at hand';

  @override
  String get careCircleIntroBody =>
      'Add the people and places you may want to reach during your pregnancy. Your details stay on this phone.';

  @override
  String get careCircleSafetyTitle => 'A little safety reminder';

  @override
  String get careCircleSafetyBody1 =>
      'Your Safety Circle is here to help you keep important contacts close.';

  @override
  String get careCircleSafetyBody2 =>
      'It is not an emergency service and does not replace medical care.';

  @override
  String get careCircleSafetyBody3 =>
      'If you think you may be experiencing an emergency, contact your local emergency service or go to the nearest appropriate health facility.';

  @override
  String get careCircleSafetyBody4 =>
      'Keep your care provider informed about any concerns during your pregnancy.';

  @override
  String get careCirclePartner => 'Partner';

  @override
  String get careCircleDoctor => 'GP / Doctor';

  @override
  String get careCircleHospital => 'Hospital / Maternity Clinic';

  @override
  String get careCircleFriend => 'Friend';

  @override
  String get careCircleTrustedPerson => 'Trusted person';

  @override
  String get careCircleName => 'Name';

  @override
  String get careCirclePartnerName => 'Partner\'s name';

  @override
  String get careCircleDoctorName => 'Doctor or clinic name';

  @override
  String get careCircleHospitalName => 'Hospital or clinic name';

  @override
  String get careCircleAddPartner => 'Add partner';

  @override
  String get careCircleAddDoctor => 'Add GP or doctor';

  @override
  String get careCircleAddFriend => 'Add friend';

  @override
  String get careCircleAddTrustedPerson => 'Add trusted person';

  @override
  String get careCirclePartnerHelp =>
      'Someone who can support you emotionally and practically throughout your pregnancy.';

  @override
  String get careCircleDoctorHelp =>
      'A healthcare professional you can contact about your pregnancy and care.';

  @override
  String get careCircleHospitalHelp =>
      'A hospital or maternity clinic you may plan to visit for care or birth.';

  @override
  String get careCircleFriendHelp =>
      'A friend you feel comfortable reaching out to when you need support.';

  @override
  String get careCircleTrustedHelp =>
      'Someone you trust and feel safe contacting when you need help.';

  @override
  String get careCircleEdit => 'Edit';

  @override
  String get careCircleHide => 'Hide contact';

  @override
  String get careCircleUnhide => 'Show contact';

  @override
  String get careCircleMoreOptions => 'More options';

  @override
  String get careCircleNoPhone => 'No phone number added';

  @override
  String get careCircleReported24Hours => 'Reported as open 24 hours';

  @override
  String get careCircleAddDetailsMyself => 'Add details myself';

  @override
  String get careCircleEditDetails => 'Edit details';

  @override
  String get careCirclePhone => 'Phone';

  @override
  String get careCircleAddress => 'Address';

  @override
  String get careCircleTownLga => 'Town / LGA';

  @override
  String get careCircleHours => 'Hours';

  @override
  String get careCircleReported24HourServices =>
      'Reported as offering 24-hour services';

  @override
  String get careCircleHospitalCallNotice =>
      'Hospital information may change. Please call to confirm before travelling.';

  @override
  String careCircleCallContact(Object name) {
    return 'Call $name';
  }

  @override
  String careCircleCallError(Object phone) {
    return 'Couldn\'t open the phone app. The number is $phone.';
  }

  @override
  String careCircleEditSlot(Object slot) {
    return 'Edit $slot';
  }

  @override
  String careCircleAddSlot(Object slot) {
    return 'Add $slot';
  }

  @override
  String get careCirclePleaseAddName => 'Please add a name.';

  @override
  String get careCirclePhoneNumber => 'Phone number';

  @override
  String get careCirclePhoneOptional => 'Phone number (optional)';

  @override
  String get careCirclePhoneRequiredError =>
      'Add a phone number so you can call them.';

  @override
  String get careCirclePhoneCharactersError =>
      'Use digits, spaces, +, brackets or hyphens only.';

  @override
  String get careCirclePhoneInvalidError => 'That number doesn\'t look right.';

  @override
  String get careCircleAddressOptional => 'Address (optional)';

  @override
  String get careCircleClinicAddressOptional => 'Clinic address (optional)';

  @override
  String get careCircleTownOptional => 'Town (optional)';

  @override
  String get careCircleLgaOptional => 'LGA (optional)';

  @override
  String get careCircleOpen24Title => 'Open 24 hours';

  @override
  String get careCircleOpen24Subtitle =>
      'Reported opening hours. Please confirm directly with the hospital.';

  @override
  String get careCircleSave => 'Save contact';

  @override
  String get careCircleSaveChanges => 'Save changes';

  @override
  String get careCircleSavingError =>
      'Couldn\'t save those details. Please try again.';

  @override
  String get careCircleCallShort => 'Call';

  @override
  String get careCircleFindHospitalTitle => 'Find a hospital';

  @override
  String get careCircleFinderIntro =>
      'Find hospitals and maternity clinics near you or in another town. Search results need an internet connection. Your saved hospital remains available offline.';

  @override
  String get careCircleUseLocation => 'Use my location';

  @override
  String get careCircleOrSearchTown => 'or search by town or LGA';

  @override
  String get careCirclePlaceHint => 'e.g. Bauchi or Ningi';

  @override
  String get careCircleChooseSearch =>
      'Choose how you\'d like to search. You can save one hospital or maternity clinic to your Safety Circle.';

  @override
  String get careCircleOpenLocationSettings => 'Open location settings';

  @override
  String get careCircleOpenBloomSettings => 'Open Bloom settings';

  @override
  String get careCircleSearchGoogleMaps => 'Search hospitals in Google Maps';

  @override
  String get careCircleSearchInGoogleMaps => 'Search in Google Maps';

  @override
  String get careCircleExploreGoogleMaps => 'Explore more in Google Maps';

  @override
  String get careCircleMapsError =>
      'Google Maps could not be opened. Please try again.';

  @override
  String get careCircleLocationSettingsError =>
      'Please enable location in your phone settings.';

  @override
  String get careCircleBloomSettingsError =>
      'Please enable Bloom\'s location permission.';

  @override
  String careCircleNoHospitals(Object area) {
    return 'We couldn\'t find any hospitals $area in OpenStreetMap. Try a nearby town or use Google Maps to search more broadly.';
  }

  @override
  String careCirclePlaceCount(int count, Object area) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
    );
    return '$_temp0 $area';
  }

  @override
  String get careCircleMapDataNotice =>
      'Details come from public map data and may be out of date. Please call to confirm before you travel.';

  @override
  String get careCircleHospitalSaveError =>
      'Couldn\'t save that hospital. Please try again.';

  @override
  String get careCircleReplaceHospitalTitle => 'Replace your saved hospital?';

  @override
  String careCircleReplaceHospitalMessage(Object oldName, Object newName) {
    return '\"$oldName\" will be replaced with \"$newName\".';
  }

  @override
  String get careCircleReplace => 'Replace';

  @override
  String careCircleHospitalSaved(Object name) {
    return '$name saved. It\'s on your phone now.';
  }

  @override
  String get careCircleAddressNotListed => 'Address not listed';

  @override
  String get careCirclePhoneNotListed => 'Phone number not listed';

  @override
  String careCircleSourceLastChecked(Object source, Object date) {
    return 'Source: $source · Last checked: $date';
  }

  @override
  String careCircleSourceDateMissing(Object source) {
    return 'Source: $source';
  }

  @override
  String get careCircleSaveAsHospital => 'Save as my hospital';

  @override
  String get careCircleViewGoogleMaps => 'View location in Google Maps';

  @override
  String get careCircleSearchOffline =>
      'We couldn\'t connect to the hospital search service. Check your internet connection and try again. You can also search in Google Maps.';

  @override
  String get careCircleSearchTimedOut =>
      'The hospital search is taking too long. Please try again or use Google Maps instead.';

  @override
  String get careCirclePlaceNotFound =>
      'We couldn\'t find that place. Check the spelling or try a nearby town or LGA.';

  @override
  String get careCircleLocationDenied =>
      'Bloom doesn\'t have location permission. You can still search by town or LGA above.';

  @override
  String get careCircleLocationDeniedForever =>
      'Location permission is disabled for Bloom. You can enable it in your phone settings or search by town or LGA.';

  @override
  String get careCircleLocationServiceOff =>
      'Your phone\'s location service is switched off. Turn it on or search by town or LGA.';

  @override
  String get careCircleLocationUnavailable =>
      'We couldn\'t determine your location. Try again or search by town or LGA.';

  @override
  String get careCircleSearchServiceError =>
      'The hospital search service is temporarily unavailable. Please try again or continue in Google Maps.';

  @override
  String get phrTitle => 'My Medical Records';

  @override
  String get phrTipBanner =>
      'Keep your pregnancy documents organised and ready for every appointment.';

  @override
  String get phrGroupPrescriptions => 'Prescriptions';

  @override
  String get phrGroupPrescriptionsSubtitle => 'Doctor notes and medicine plans';

  @override
  String get phrGroupScans => 'Scans';

  @override
  String get phrGroupScansSubtitle => 'Ultrasound images and reports';

  @override
  String get phrGroupTestResults => 'Test Results';

  @override
  String get phrGroupTestResultsSubtitle => 'Bloodwork and laboratory reports';

  @override
  String get phrGroupOther => 'Other Records';

  @override
  String get phrGroupOtherSubtitle =>
      'Referral letters and additional documents';

  @override
  String get phrUploadPhotoOrPdf => 'Upload a photo or PDF';

  @override
  String get phrViewAll => 'View all';

  @override
  String get phrAddRecord => 'Add record';

  @override
  String get phrUploadTitle => 'Upload Medical Record';

  @override
  String get phrCamera => 'Camera';

  @override
  String get phrImages => 'Images';

  @override
  String get phrPdf => 'PDF';

  @override
  String get phrSupportedFormats => 'Supported formats: JPG, PNG and PDF';

  @override
  String get phrOnlySupportedFormats =>
      'Only JPG, PNG and PDF files are supported.';

  @override
  String get phrUploadSourceError =>
      'Couldn’t open that source. Check app permissions and try again.';

  @override
  String phrNoRecordsInGroup(String group) {
    return 'No $group yet';
  }

  @override
  String get phrCategoryPrescription => 'Prescription';

  @override
  String get phrCategoryUltrasound => 'Ultrasound';

  @override
  String get phrCategoryLabResult => 'Lab result';

  @override
  String get phrCategoryAntenatal => 'Antenatal record';

  @override
  String get phrCategoryMedicalReport => 'Medical report';

  @override
  String get phrCategoryVaccination => 'Vaccination';

  @override
  String get phrCategoryOther => 'Other';

  @override
  String get phrDefaultUltrasoundTitle => 'Ultrasound Scan';

  @override
  String get phrDefaultLabTitle => 'Lab Test Report';

  @override
  String get phrDefaultAntenatalTitle => 'Antenatal Record';

  @override
  String get phrDefaultPrescriptionTitle => 'Prescription';

  @override
  String get phrDefaultMedicalReportTitle => 'Medical Report';

  @override
  String get phrDefaultVaccinationTitle => 'Vaccination Record';

  @override
  String get phrDefaultOtherTitle => 'Medical Record';

  @override
  String phrRecordsTitle(String group) {
    return '$group';
  }

  @override
  String phrEmptyGroupTitle(String group) {
    return 'No $group yet';
  }

  @override
  String get phrEmptyGroupMessage =>
      'Your saved records in this category will appear here.';

  @override
  String get phrRecordDetailsTitle => 'Record details';

  @override
  String get phrRecordNotFound => 'Record not found';

  @override
  String get phrRecordDeletedMessage => 'It may have been deleted.';

  @override
  String get phrDetails => 'Details';

  @override
  String get phrNoExtraDetails => 'No extra details';

  @override
  String phrFilesCount(int count) {
    return 'Files ($count)';
  }

  @override
  String get phrDate => 'Date';

  @override
  String get phrPageCountOne => '1 Page';

  @override
  String phrPageCountOther(int count) {
    return '$count Pages';
  }

  @override
  String get phrMoreOptions => 'More options';

  @override
  String get phrEdit => 'Edit';

  @override
  String get phrDelete => 'Delete';

  @override
  String get phrDeleteRecordTitle => 'Delete record?';

  @override
  String phrDeleteRecordMessage(String title) {
    return 'This will remove “$title” and its files from this phone. This can’t be undone.';
  }

  @override
  String get phrCancel => 'Cancel';

  @override
  String get phrDeleteError => 'Couldn’t delete this record. Try again.';

  @override
  String get phrOpenFileError => 'No app found to open this file.';

  @override
  String get phrEditRecordTitle => 'Edit record';

  @override
  String get phrNewRecordTitle => 'New record';

  @override
  String phrFilesLabel(int count) {
    return 'Files ($count)';
  }

  @override
  String get phrTitleLabel => 'Title';

  @override
  String get phrTitleHint => 'e.g. Lab Test Report';

  @override
  String get phrTitleRequired => 'Give this record a title';

  @override
  String get phrTypeLabel => 'Type';

  @override
  String get phrDateLabel => 'Date';

  @override
  String get phrDetailsOptional => 'Details (optional)';

  @override
  String get phrDetailsHint => 'Add notes about this record';

  @override
  String get phrAddAtLeastOneFile => 'Add at least one photo or PDF.';

  @override
  String get phrSaveError => 'Couldn’t save this record. Try again.';

  @override
  String get phrSaveChanges => 'Save changes';

  @override
  String get phrSaveRecord => 'Save record';

  @override
  String get phrRemoveFile => 'Remove file';

  @override
  String get phrAddAnotherFile => 'Add another file';

  @override
  String get contractionTrackerTitle => 'Contraction tracker';

  @override
  String get contractionTimerTitle => 'Contraction timer';

  @override
  String get contractionSessionSummary => 'Session summary';

  @override
  String get contractionMySessions => 'My sessions';

  @override
  String get contractionAllSessions => 'All sessions';

  @override
  String get contractionRecentSessions => 'Recent sessions';

  @override
  String get contractionViewAll => 'View all';

  @override
  String get contractionEmptyHistory =>
      'Your finished sessions will appear here, privately on this device.';

  @override
  String get contractionReadyTitle => 'Ready when you are';

  @override
  String get contractionReadyMessage =>
      'Start tracking, then tap each time a contraction begins and ends. Everything is saved on this device, even offline.';

  @override
  String get contractionStartTracking => 'Start tracking';

  @override
  String get contractionSessionInProgress => 'A session is in progress';

  @override
  String get contractionContinueTracking => 'Continue tracking';

  @override
  String get contractionContractionInProgress => 'Contraction in progress';

  @override
  String get contractionSinceLastStarted =>
      'since the last contraction started';

  @override
  String get contractionTapWhenStarts => 'Tap when a contraction begins';

  @override
  String get contractionStartContraction => 'Contraction started';

  @override
  String get contractionStopContraction => 'Stop contraction';

  @override
  String get contractionDuration => 'Duration';

  @override
  String get contractionInterval => 'Interval';

  @override
  String get contractionContractions => 'Contractions';

  @override
  String get contractionAverageDuration => 'Avg duration';

  @override
  String get contractionAverageInterval => 'Avg interval';

  @override
  String get contractionRecentContractions => 'Recent contractions';

  @override
  String get contractionInProgress => 'In progress';

  @override
  String get contractionEndSession => 'End session';

  @override
  String get contractionStopBeforeEnding =>
      'Stop the current contraction before ending the session.';

  @override
  String get contractionSessionRemainsOpen =>
      'Leaving this screen keeps your session open. You can come back any time.';

  @override
  String contractionTrackedFor(Object duration) {
    return 'Tracked for $duration';
  }

  @override
  String get contractionNoRecordedItems =>
      'No contractions were recorded in this session.';

  @override
  String get contractionTapToEdit =>
      'Tap a contraction to add details or correct a time.';

  @override
  String get contractionFirst => 'First';

  @override
  String contractionLasted(Object duration) {
    return 'Lasted $duration';
  }

  @override
  String get contractionStarted => 'Started';

  @override
  String get contractionEnded => 'Ended';

  @override
  String get contractionIntensityQuestion => 'How strong was it? (optional)';

  @override
  String get contractionIntensityMild => 'Mild';

  @override
  String get contractionIntensityModerate => 'Moderate';

  @override
  String get contractionIntensityStrong => 'Strong';

  @override
  String get contractionIntensityNotRecorded => 'Intensity not recorded';

  @override
  String contractionIntensityDescription(Object intensity) {
    return '$intensity intensity';
  }

  @override
  String get contractionAddNoteHint => 'Add a note (optional)';

  @override
  String get contractionSave => 'Save';

  @override
  String get contractionKeepTiming => 'Stopped by mistake? Keep timing';

  @override
  String get contractionDeleteThis => 'Delete this contraction';

  @override
  String get contractionRecorded => 'Contraction recorded';

  @override
  String contractionNumber(Object number) {
    return 'Contraction $number';
  }

  @override
  String get contractionDeleteSessionTitle => 'Delete this session?';

  @override
  String get contractionDeleteSessionMessage =>
      'It will be removed from this device and can’t be restored.';

  @override
  String get contractionEndSessionTitle => 'End this session?';

  @override
  String get contractionEndSessionMessage =>
      'Your contractions are saved. You can still look back at them any time.';

  @override
  String get contractionCancel => 'Cancel';

  @override
  String get contractionDelete => 'Delete';

  @override
  String get contractionMore => 'More';

  @override
  String get contractionNoSessionsTitle => 'No sessions found';

  @override
  String get contractionNoSessionsMessage =>
      'Your contraction sessions will appear here once you start tracking.';

  @override
  String get contractionNoSessionInProgress =>
      'There’s no session in progress.';

  @override
  String get contractionSessionUnavailable =>
      'This session is no longer available.';

  @override
  String get contractionLoadSessionError => 'We couldn’t load your session.';

  @override
  String get contractionLoadThisSessionError =>
      'We couldn’t load this session.';

  @override
  String get contractionLoadSessionsError =>
      'We couldn’t load your contraction sessions.';

  @override
  String get contractionTryAgain => 'Try again';

  @override
  String get contractionBackToTracker => 'Back to the tracker';

  @override
  String get contractionGenericError =>
      'Something went wrong. Please try again.';

  @override
  String get contractionDeleteError => 'That contraction couldn’t be deleted.';

  @override
  String get contractionSafetyHeadline => 'A timing tool, not a diagnosis';

  @override
  String get contractionSafetyPattern =>
      'Contraction patterns alone can’t tell you whether labour has started. Follow your maternity team’s advice about when to contact them.';

  @override
  String get contractionSafetyUrgent =>
      'Please don’t wait for a particular pattern if you have vaginal bleeding, your baby is moving less than usual, you have severe or constant pain, or anything else is worrying you. Contact your maternity team straight away.';

  @override
  String get contractionSafetyCompact =>
      'This is a timing tool, not a diagnosis. Contact your maternity team straight away if you’re worried. Tap to read more.';

  @override
  String get contractionGotIt => 'Got it';

  @override
  String contractionSessionDuration(Object duration) {
    return 'Session $duration';
  }

  @override
  String contractionTrackedLengthHours(Object hours, Object minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String contractionTrackedLengthMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String get contractionTrackedLengthUnderMinute => 'Under a minute';

  @override
  String get contractionCountOne => '1 contraction';

  @override
  String contractionCountOther(Object count) {
    return '$count contractions';
  }

  @override
  String get contractionTimeFirst => 'First';

  @override
  String contractionTooltipIntensity(Object intensity) {
    return '$intensity intensity';
  }

  @override
  String get contractionInvalidTime =>
      'The end time can\'t be before the start time.';

  @override
  String contractionSessionAverage(String duration, String interval) {
    return 'Avg $duration long · every $interval';
  }

  @override
  String get profileTitle => 'My profile';

  @override
  String get profileChangePhoto => 'Change photo';

  @override
  String get profileYourName => 'Your name';

  @override
  String get profileIntroNote =>
      'Add your details so Bloom can feel a little more like yours. Only your name is needed.';

  @override
  String get profileNameLabel => 'Name';

  @override
  String get profileNameRequired => 'Please add your name';

  @override
  String get profileEmailLabel => 'Email address';

  @override
  String get profileEmailHelper => 'Your sign-in email cannot be edited here.';

  @override
  String get profileDateOfBirthLabel => 'Date of birth (optional)';

  @override
  String get profileCountryLabel => 'Country (optional)';

  @override
  String get profileStateLabel => 'State or region (optional)';

  @override
  String get profileCityLabel => 'Town or city (optional)';

  @override
  String get profileLocalStorageNote => 'Your details are kept on this phone.';

  @override
  String get profilePregnancySectionTitle => 'MY PREGNANCY';

  @override
  String get profileMyPregnancy => 'My pregnancy';

  @override
  String get profilePregnancySubtitle => 'Your journey, week by week';

  @override
  String get profileDueDateCalculator => 'Due Date Calculator';

  @override
  String get profileDueDateCalculatorSubtitle =>
      'Review or update your pregnancy dates';

  @override
  String get profileSaveNew => 'Save profile';

  @override
  String get profileSaveChanges => 'Save changes';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get profileSaveError =>
      'Couldn’t save your profile. Please try again.';

  @override
  String get profileAvatarError =>
      'Couldn’t update your photo. Please try again.';

  @override
  String get profileDiscardTitle => 'Leave without saving?';

  @override
  String get profileDiscardMessage => 'Your changes haven’t been saved yet.';

  @override
  String get profileKeepEditing => 'Keep editing';

  @override
  String get profileLeave => 'Leave';

  @override
  String get profileSelectDate => 'Select a date';

  @override
  String get profilePregnancyUnavailable =>
      'Pregnancy information is currently unavailable.';

  @override
  String get profilePregnancyNotAdded =>
      'Your pregnancy information hasn’t been added yet.';

  @override
  String profilePregnancyProgress(int weeks, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks weeks',
      one: '$weeks week',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get profileDueDatePassed => 'Estimated due date has passed';

  @override
  String get profileEstimatedDueDate => 'Estimated due date';

  @override
  String get profileDatingSource => 'Dating source';

  @override
  String get profileDueDateDisclaimer =>
      'Your due date is an estimate. Your healthcare provider can confirm or update it.';

  @override
  String get profileDatingProviderConfirmed => 'Provider-confirmed';

  @override
  String get profileDatingLastPeriod => 'Last menstrual period';

  @override
  String get profileDatingConception => 'Conception date';

  @override
  String get profileDatingIvf => 'IVF transfer';

  @override
  String get profileDatingUltrasound => 'Ultrasound';

  @override
  String get profileDatingUserProvided => 'User-provided due date';

  @override
  String get profileDatingNotSpecified => 'Not specified';

  @override
  String get loginWelcomeTagline =>
      'Welcome back, let us take it one gentle step at a time';

  @override
  String get loginEmailLabel => 'E-mail';

  @override
  String get loginEmailHint => 'Email';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordHint => 'Password';

  @override
  String get loginEmailRequired => 'Email is required';

  @override
  String get loginEmailInvalid => 'Enter a valid email';

  @override
  String get loginPasswordRequired => 'Password is required';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginButton => 'Log In';

  @override
  String get loginNoAccount => 'Don\'t have an account? ';

  @override
  String get loginSignUp => 'Sign Up';

  @override
  String get authSharedTagline =>
      'A little more supported, every step of the way';

  @override
  String get signUpTagline => 'A little more supported, every step of the way';

  @override
  String get signUpNameRequired => 'First name is required';

  @override
  String get signUpEmailRequired => 'Email is required';

  @override
  String get signUpEmailInvalid => 'Enter a valid email';

  @override
  String get signUpPasswordRequired => 'Password is required';

  @override
  String get signUpPasswordMinLength => 'Must be at least 8 characters';

  @override
  String get signUpPasswordUppercase => 'Must contain an uppercase letter';

  @override
  String get signUpPasswordLowercase => 'Must contain a lowercase letter';

  @override
  String get signUpPasswordNumber => 'Must contain a number';

  @override
  String get signUpPasswordSpecial => 'Must contain a special character';

  @override
  String get signUpConfirmPasswordRequired => 'Please confirm your password';

  @override
  String get signUpPasswordsDoNotMatch => 'Passwords do not match';

  @override
  String get signUpTermsRequired =>
      'Please agree to the terms & conditions to continue';

  @override
  String get signUpFirstName => 'First Name';

  @override
  String get signUpFirstNameHint => 'Enter your first name';

  @override
  String get signUpEmailLabel => 'E-mail';

  @override
  String get signUpEmailHint => 'Email';

  @override
  String get signUpPasswordLabel => 'Password';

  @override
  String get signUpPasswordHint => 'Password';

  @override
  String get signUpRuleMinLength => 'At least 8 characters';

  @override
  String get signUpRuleUppercase => 'At least one uppercase letter';

  @override
  String get signUpRuleLowercase => 'At least one lowercase letter';

  @override
  String get signUpRuleNumber => 'At least one number';

  @override
  String get signUpRuleSpecial => 'At least one special character (!@#^&*?)';

  @override
  String get signUpConfirmPassword => 'Confirm Password';

  @override
  String get signUpTermsAgreement => 'I agree to terms & conditions';

  @override
  String get signUpButton => 'Sign Up';

  @override
  String get signUpAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get signUpLogin => 'Log In';

  @override
  String get forgotPasswordEmailRequired => 'Email is required';

  @override
  String get forgotPasswordEmailInvalid => 'Enter a valid email';

  @override
  String get forgotPasswordTitle => 'Forgot password?';

  @override
  String get forgotPasswordDescription =>
      'It happens. Enter the email address associated with your account and we will send you a link to reset your password.';

  @override
  String get forgotPasswordEmailLabel => 'E-mail';

  @override
  String get forgotPasswordEmailHint => 'Email';

  @override
  String get forgotPasswordSendButton => 'Send Reset Link';

  @override
  String get forgotPasswordBackToLogin => 'Back to Log In';

  @override
  String get resetEmailSentAgain => 'Reset email sent again.';

  @override
  String get resetEmailCheckTitle => 'Check your email';

  @override
  String get resetEmailSentDescription =>
      'We have sent a password reset link to:';

  @override
  String get resetEmailInstructions =>
      'Open the link in your email to continue resetting your password. If you cannot find it, check your spam or junk folder.';

  @override
  String get resetEmailBackToLogin => 'Back to Log In';

  @override
  String get resetEmailSending => 'Sending...';

  @override
  String get resetEmailResend => 'Resend email';

  @override
  String get newPasswordRequired => 'Password is required';

  @override
  String get newPasswordMinLength => 'Must be at least 8 characters';

  @override
  String get newPasswordUppercase => 'Must contain an uppercase letter';

  @override
  String get newPasswordLowercase => 'Must contain a lowercase letter';

  @override
  String get newPasswordNumber => 'Must contain a number';

  @override
  String get newPasswordSpecial => 'Must contain a special character';

  @override
  String get newPasswordConfirmRequired => 'Please confirm your password';

  @override
  String get newPasswordMismatch => 'Passwords do not match';

  @override
  String get newPasswordUpdatedMessage =>
      'Your password has been updated. Please log in.';

  @override
  String get newPasswordTitle => 'Create a new password';

  @override
  String get newPasswordDescription =>
      'Choose a new password for your account. Make sure it is secure and easy for you to remember.';

  @override
  String get newPasswordLabel => 'New Password';

  @override
  String get newPasswordRuleMinLength => 'At least 8 characters';

  @override
  String get newPasswordRuleUppercase => 'At least one uppercase letter';

  @override
  String get newPasswordRuleLowercase => 'At least one lowercase letter';

  @override
  String get newPasswordRuleNumber => 'At least one number';

  @override
  String get newPasswordRuleSpecial =>
      'At least one special character (!@#^&*?)';

  @override
  String get newPasswordConfirmLabel => 'Confirm Password';

  @override
  String get newPasswordUpdateButton => 'Update Password';

  @override
  String get onboardingPersonalTitle => 'Let\'s get to know you';

  @override
  String get onboardingPersonalSubtitle =>
      'First we\'d love to know a little about you. This helps make your Bloom experience feel more personal.';

  @override
  String get onboardingFirstName => 'First Name';

  @override
  String get onboardingFirstNameHint => 'Enter your first name';

  @override
  String get onboardingLocation => 'Location';

  @override
  String get onboardingBack => 'Back';

  @override
  String onboardingStep(int currentStep, int totalSteps) {
    return 'Step $currentStep of $totalSteps';
  }

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingFinish => 'Finish';

  @override
  String get onboardingSkipForNow => 'Skip for now';

  @override
  String get onboardingLoadError =>
      'We could not load your onboarding progress.';

  @override
  String get onboardingTryAgain => 'Try again';

  @override
  String get onboardingSaveProgressError => 'We could not save your progress.';

  @override
  String get onboardingSaveTryAgainError =>
      'We could not save your progress. Please try again.';

  @override
  String get onboardingErrorName => 'Please enter your name.';

  @override
  String get onboardingErrorCountry => 'Please select your country.';

  @override
  String get onboardingErrorState => 'Please select your state.';

  @override
  String get onboardingErrorCity => 'Please select your city.';

  @override
  String get onboardingErrorDatingMethod =>
      'Please select how your pregnancy is dated.';

  @override
  String get onboardingErrorLastPeriod =>
      'Please enter the first day of your last menstrual period.';

  @override
  String get onboardingErrorCycleRegularity =>
      'Please tell us whether your menstrual cycles are regular.';

  @override
  String get onboardingErrorCycleLength =>
      'Please enter a cycle length between 21 and 35 days.';

  @override
  String get onboardingErrorConceptionDate =>
      'Please enter your conception date.';

  @override
  String get onboardingErrorTransferDate =>
      'Please enter your embryo transfer date.';

  @override
  String get onboardingErrorEmbryoAge => 'Embryo age must be 3, 5 or 6 days.';

  @override
  String get onboardingErrorUltrasoundDate =>
      'Please enter your ultrasound date.';

  @override
  String get onboardingErrorGestationalWeeks =>
      'Please enter the gestational weeks from your scan.';

  @override
  String get onboardingErrorGestationalDays =>
      'Gestational days must be between 0 and 6.';

  @override
  String get onboardingErrorEstimatedDueDate =>
      'Please enter your estimated due date.';

  @override
  String get onboardingErrorConfirmedDueDate =>
      'Please enter the due date confirmed by your healthcare professional.';

  @override
  String get onboardingErrorCalculateDueDate =>
      'We could not calculate your estimated due date. Please check your information.';

  @override
  String get onboardingErrorCheckDating =>
      'Please check your pregnancy dating information.';

  @override
  String get onboardingPregnancyTitle => 'Let\'s get to know your pregnancy';

  @override
  String get onboardingPregnancySubtitle =>
      'This helps Bloom personalize your updates. Dates are estimates, and you can change them anytime.';

  @override
  String get onboardingDatingQuestion =>
      'How would you like to calculate your due date?';

  @override
  String get onboardingDatingLmp => 'Last menstrual period';

  @override
  String get onboardingDatingConception => 'Conception date';

  @override
  String get onboardingDatingIvf => 'IVF transfer';

  @override
  String get onboardingDatingUltrasound => 'Ultrasound';

  @override
  String get onboardingDatingKnownDueDate => 'I know my due date';

  @override
  String get onboardingDatingUnknown => 'I don\'t know';

  @override
  String get onboardingDatingProviderConfirmed =>
      'Confirmed by my healthcare provider';

  @override
  String get onboardingFirstDayLastPeriod =>
      'First day of last menstrual period';

  @override
  String get onboardingConceptionDate => 'Conception date';

  @override
  String get onboardingTransferDate => 'Transfer date';

  @override
  String get onboardingScanDate => 'Scan date';

  @override
  String get onboardingEstimatedDueDate => 'Estimated due date';

  @override
  String get onboardingProviderConfirmedDueDate =>
      'Provider-confirmed due date';

  @override
  String get onboardingSelectDate => 'Select a date';

  @override
  String get onboardingCyclesRegularQuestion =>
      'Are your menstrual cycles generally regular?';

  @override
  String get onboardingCyclesRegularYes => 'Yes, they are regular';

  @override
  String get onboardingCyclesRegularNo => 'No, they are irregular';

  @override
  String get onboardingCycleLengthQuestion =>
      'What is your usual cycle length?';

  @override
  String onboardingDays(int days) {
    return '$days days';
  }

  @override
  String get onboardingWeeks => 'Weeks';

  @override
  String onboardingWeeksShort(int weeks) {
    return '$weeks wks';
  }

  @override
  String get onboardingDaysLabel => 'Days';

  @override
  String get onboardingEmbryoAge => 'Embryo age';

  @override
  String onboardingEmbryoDay(int day) {
    return 'Day $day embryo';
  }

  @override
  String get onboardingUnknownDatingGuidance =>
      'No worries. You can continue without an estimated due date and add or confirm one with your healthcare provider later.';

  @override
  String get onboardingIrregularCycleGuidance =>
      'Because your cycles are irregular, an LMP-based due date may be less reliable. An early ultrasound or dating confirmed by your healthcare provider is recommended.';

  @override
  String get onboardingUnusualCycleGuidance =>
      'Your cycle length is outside the typical 21–35-day range. Bloom can use the length you provided, but please confirm your pregnancy dating with your healthcare provider.';

  @override
  String get onboardingDateCannotBeFuture =>
      'This date cannot be in the future.';

  @override
  String get onboardingDateTooOld =>
      'That date is too long ago for a current pregnancy.';

  @override
  String get onboardingInvalidGestationalWeeks =>
      'Gestational weeks must be between 0 and 40.';

  @override
  String get onboardingGestationalAgeTooHigh =>
      'Gestational age cannot exceed 40 weeks.';

  @override
  String get onboardingUserProvidedDueDateNote =>
      'Based on the due date you provided; not independently confirmed.';

  @override
  String get onboardingIrregularDatingNote =>
      'When cycles vary, a last-period date can be unreliable. A dating scan gives a more accurate date, and your midwife or doctor can confirm it.';

  @override
  String get onboardingConfidenceConfirmed => 'Provider confirmed';

  @override
  String get onboardingConfidenceNeedsConfirmation => 'Needs confirmation';

  @override
  String get onboardingConfidenceEstimated => 'Estimated';

  @override
  String onboardingGestationalAge(int weeks, int days, int trimester) {
    return '${weeks}w ${days}d • Trimester $trimester';
  }

  @override
  String get learnHowToUseBloom => 'How to use Bloom';

  @override
  String get learnLoadErrorTitle => 'Couldn’t load Learn';

  @override
  String get learnLoadErrorMessage => 'Please try again.';

  @override
  String get learnEmptyTitle => 'Nothing here yet';

  @override
  String get learnEmptyMessage => 'New guides and terms will appear here.';

  @override
  String get learnStartHere => 'START HERE';

  @override
  String learnNoResultsTitle(String query) {
    return 'Nothing found for “$query”';
  }

  @override
  String get learnNoResultsMessage =>
      'Try a shorter word, like “due date” or “scan”.';

  @override
  String get learnGuideTag => 'Guide';

  @override
  String get learnGlossaryTag => 'Glossary';

  @override
  String learnGuideCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guides',
      one: '1 guide',
    );
    return '$_temp0';
  }

  @override
  String learnGlossaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terms, A to Z',
      one: '1 term, A to Z',
    );
    return '$_temp0';
  }

  @override
  String learnResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String learnFeaturedGuide(String title) {
    return 'Featured guide: $title';
  }

  @override
  String get learnFootnote =>
      'Learn is here to help you understand Bloom and your pregnancy. It isn’t medical advice. Talk to your healthcare professional about anything that worries you.';

  @override
  String get lockWelcomeBack => 'Welcome back';

  @override
  String get lockSubtitle => 'Unlock Bloom to access your information.';

  @override
  String get lockUnlock => 'Unlock Bloom';

  @override
  String get lockBiometrics => 'Use biometrics';

  @override
  String get lockEnterPin => 'Enter your six-digit PIN.';

  @override
  String get lockWrongPin => 'That PIN is incorrect. Try again.';

  @override
  String get lockVerifyFailed => 'Couldn’t verify your PIN. Please try again.';

  @override
  String get lockForgotPin => 'Forgot PIN?';

  @override
  String get lockResetMessage => 'You’ll be signed out and your PIN removed. Sign in with your password to continue.';

  @override
  String get lockResetConfirm => 'Sign out and reset PIN';

  @override
  String get lockResetFailed => 'Couldn’t reset your PIN. Please try again.';
}
