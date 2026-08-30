// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Kids Artist Studio';

  @override
  String get navStudio => 'Studio';

  @override
  String get navDraw => 'Draw';

  @override
  String get navColoring => 'Coloring';

  @override
  String get navLearn => 'Learn';

  @override
  String get navGallery => 'Gallery';

  @override
  String get navSettings => 'Settings';

  @override
  String get studioHeroTitle => 'Kids Artist Studio';

  @override
  String get studioHeroSubtitle => 'Let\'s Create Something Amazing!';

  @override
  String get studioHeroBody => 'Draw, learn and explore your creativity.';

  @override
  String get studioQuickActionsTitle => 'Quick Actions';

  @override
  String get studioRecentWorkTitle => 'Recent Work';

  @override
  String get studioViewGallery => 'View Gallery';

  @override
  String get studioEmptyStateTitle => 'No masterpieces yet';

  @override
  String get studioEmptyStateSubtitle => 'Your next great artwork starts here.';

  @override
  String get studioStartDrawing => 'Start Drawing';

  @override
  String get studioLoading => 'Loading your studio...';

  @override
  String get studioErrorTitle => 'Studio Load Failed';

  @override
  String get drawCreativeCanvas => 'Creative Canvas';

  @override
  String get drawSectionCreate => 'CREATE';

  @override
  String get drawSectionActions => 'ACTIONS';

  @override
  String get drawToolBrush => 'Brush';

  @override
  String get drawToolEraser => 'Eraser';

  @override
  String get drawToolShapes => 'Shapes';

  @override
  String get drawToolStamps => 'Stamps';

  @override
  String get drawToolStickers => 'Stickers';

  @override
  String get drawToolFill => 'Fill';

  @override
  String get drawToolText => 'Text';

  @override
  String get drawActionCanvas => 'Canvas';

  @override
  String get drawActionUndo => 'Undo';

  @override
  String get drawActionRedo => 'Redo';

  @override
  String get drawActionSave => 'Save';

  @override
  String get drawActionDelete => 'Delete';

  @override
  String drawOptions(String tool) {
    return '$tool Options';
  }

  @override
  String drawSelectedFeedback(String tool) {
    return '$tool Selected';
  }

  @override
  String get drawSaveDialogTitle => 'Save Changes?';

  @override
  String get drawSaveDialogMessage =>
      'Do you want to update the original drawing or create a new copy?';

  @override
  String get drawSaveDialogUpdate => 'Update Drawing';

  @override
  String get drawSaveDialogCreateCopy => 'Create Copy';

  @override
  String get drawClearDialogTitle => 'Discard current drawing?';

  @override
  String get drawClearDialogMessage => 'This action cannot be undone.';

  @override
  String get drawClearDialogConfirm => 'Discard';

  @override
  String get drawStatusSaving => 'Saving...';

  @override
  String get drawStatusUnsaved => 'Unsaved';

  @override
  String get drawStatusSaved => 'Saved';

  @override
  String get drawStatusError => 'Save Error';

  @override
  String get drawTextHint => 'Type something...';

  @override
  String get drawTextBold => 'Bold';

  @override
  String get drawSizeSmall => 'Small';

  @override
  String get drawSizeMedium => 'Medium';

  @override
  String get drawSizeLarge => 'Large';

  @override
  String get drawSizeXLarge => 'X-Large';

  @override
  String get drawCustomColorTitle => 'Custom Color';

  @override
  String get coloringTitle => 'Coloring';

  @override
  String get coloringPages => 'Coloring Pages';

  @override
  String get coloringChooseColor => 'Choose a Color';

  @override
  String get coloringReset => 'Reset';

  @override
  String get coloringErrorLoad => 'Error loading page';

  @override
  String get coloringExit => 'Exit';

  @override
  String get coloringHeroBody => 'Pick a picture to color!';

  @override
  String get coloringCategoryAll => 'All';

  @override
  String get coloringComingSoon => 'More coloring adventures coming soon';

  @override
  String get coloringEmptyCategory =>
      'This category doesn\'t have any pages yet.';

  @override
  String get learnHeroTitle => 'Learn to Draw';

  @override
  String get learnHeroSubtitle => 'Fun step-by-step drawing lessons for kids!';

  @override
  String get learnSectionContinue => 'Continue Learning';

  @override
  String get learnSectionYourLearning => 'Your Learning';

  @override
  String get learnSectionCategories => 'Choose a Category';

  @override
  String get learnStatusCompleted => 'Completed';

  @override
  String get learnStatusInProgress => 'In Progress';

  @override
  String learnProgressStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get learnEmptyCategories => 'No categories found';

  @override
  String get learnLoading => 'Loading lessons...';

  @override
  String get galleryTitle => 'Gallery';

  @override
  String galleryArtworkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artworks',
      one: '1 Artwork',
    );
    return '$_temp0';
  }

  @override
  String get galleryEmptyTitle => 'No artwork yet';

  @override
  String get galleryEmptySubtitle => 'Your saved creations will appear here.';

  @override
  String get galleryCreateFirst => 'Create First Drawing';

  @override
  String get galleryLoading => 'Loading gallery...';

  @override
  String get galleryErrorTitle => 'Gallery Load Failed';

  @override
  String get galleryDeleteConfirmTitle => 'Delete Artwork?';

  @override
  String get galleryDeleteConfirmMessage =>
      'Are you sure you want to delete this artwork? This cannot be undone.';

  @override
  String get galleryDeleteConfirmAction => 'Delete';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionLanguage => 'Language';

  @override
  String get settingsSectionSound => 'Sounds & Feedback';

  @override
  String get settingsSectionData => 'Data';

  @override
  String get settingsSectionInfo => 'Information';

  @override
  String get settingsThemeTitle => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get settingsLanguageSubtitle => 'Choose your preferred language';

  @override
  String get settingsSoundTitle => 'Sound Effects';

  @override
  String get settingsSoundSubtitle => 'Play cute sounds while drawing';

  @override
  String get settingsHapticsTitle => 'Haptic Feedback';

  @override
  String get settingsHapticsSubtitle => 'Feel the tools as you draw';

  @override
  String get settingsResetTitle => 'Reset All Data';

  @override
  String get settingsResetSubtitle => 'Restore defaults and clear progress';

  @override
  String get settingsResetDialogTitle => 'Reset Settings?';

  @override
  String get settingsResetDialogMessage =>
      'This will restore all settings to their default values. Your artwork will not be deleted.';

  @override
  String get settingsResetConfirm => 'Reset';

  @override
  String get settingsResetSuccess => 'Settings reset successfully';

  @override
  String get settingsLoading => 'Loading settings...';

  @override
  String get settingsErrorTitle => 'Load Failed';

  @override
  String get settingsErrorMessage => 'Something went wrong';

  @override
  String get settingsErrorRetry => 'Retry';

  @override
  String get settingsVersionTitle => 'Version';

  @override
  String get settingsPlatformTitle => 'Platform';

  @override
  String get settingsSectionAbout => 'About / More';

  @override
  String get settingsSimilarAppsTitle => 'Similar Apps';

  @override
  String get settingsSimilarAppsSubtitle =>
      'Discover another creative app for kids.';

  @override
  String get settingsMoreAppsTitle => 'More Apps from MNC Developer';

  @override
  String get settingsMoreAppsSubtitle =>
      'Explore more apps from the developer.';

  @override
  String get settingsQuestionsTitle => 'Questions or Suggestions?';

  @override
  String get settingsQuestionsSubtitle => 'We\'d love to hear from you.';

  @override
  String get rateUsTitle => 'Enjoying Kids Artist Studio?';

  @override
  String get rateUsMessage =>
      'We hope you\'re having fun creating! If you\'re enjoying the app, we\'d love to hear what you think.';

  @override
  String get rateUsAction => 'Rate Us';

  @override
  String get rateUsNotNow => 'Not Now';

  @override
  String get rateUsSimilarApps => 'Similar Apps';

  @override
  String get drawStickerLockedTitle => 'Holiday Stickers';

  @override
  String get drawStickerLockedMessage => 'These stickers are currently locked.';

  @override
  String get drawSaveDrawingTitle => 'Save your drawing?';

  @override
  String get drawSaveChangesTitle => 'Save your changes?';

  @override
  String get drawUpdateAction => 'Update';

  @override
  String get drawSaveAsNewAction => 'Save as New';

  @override
  String get drawDiscardDrawingTitle => 'Discard this drawing?';

  @override
  String get drawDiscardDrawingMessage => 'Your changes will be lost.';

  @override
  String get drawKeepEditing => 'Keep Editing';

  @override
  String get drawDiscard => 'Discard';

  @override
  String get parentalGateTitle => 'Parental Gate';

  @override
  String get parentalGateMessage =>
      'Please solve this math problem to continue.';

  @override
  String parentalGateQuestion(int a, int b) {
    return 'What is $a + $b?';
  }

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonClose => 'Close';

  @override
  String get commonBack => 'Back';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonReset => 'Reset';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonDone => 'Done';

  @override
  String get commonCreate => 'Create';

  @override
  String get commonStart => 'Start';

  @override
  String get commonFinish => 'Finish';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonApply => 'Apply';

  @override
  String get commonDiscard => 'Discard';

  @override
  String get commonErrorOccurred => 'An error occurred';

  @override
  String get commonTryAgain => 'Try again!';

  @override
  String get commonCouldNotOpenLink => 'Could not open link';

  @override
  String get exportSave => 'Save Image';

  @override
  String get exportShare => 'Share';

  @override
  String get exportSuccess => 'Image saved!';

  @override
  String get exportError => 'Export failed';

  @override
  String get exitTitle => 'Exit Kids Artist Studio?';

  @override
  String get exitMessage => 'Are you sure you want to close the app?';

  @override
  String get exitStay => 'Stay';

  @override
  String get exitAction => 'Exit';

  @override
  String get languageSystemDefault => 'System Default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Kids Artist Studio!';

  @override
  String get onboardingWelcomeSubtitle =>
      'A playful place to draw, color, and learn — made for curious little artists.';

  @override
  String get onboardingCreateTitle => 'Let\'s Create!';

  @override
  String get onboardingCreateSubtitle =>
      'Use brushes, colors, shapes, stickers, and more to turn your ideas into art.';

  @override
  String get onboardingDrawTitle => 'Draw. Color. Create.';

  @override
  String get onboardingDrawSubtitle =>
      'Start with a blank canvas, explore creative tools, and make every picture your own.';

  @override
  String get onboardingLearnTitle => 'Learn Something New!';

  @override
  String get onboardingLearnSubtitle =>
      'Follow fun lessons and build your drawing skills one happy line at a time.';

  @override
  String get onboardingFinishAction => 'Let\'s Create!';

  @override
  String get onboardingSkipAction => 'Skip';

  @override
  String get onboardingNextAction => 'Next';

  @override
  String get onboardingBackAction => 'Back';

  @override
  String get learnOverviewTitle => 'Lesson Overview';

  @override
  String get learnDifficultyEasy => 'Easy';

  @override
  String get learnDifficultyMedium => 'Medium';

  @override
  String get learnDifficultyAdvanced => 'Advanced';

  @override
  String learnDuration(int count) {
    return '$count mins';
  }

  @override
  String learnStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String get learnStatusNotStarted => 'Not Started';

  @override
  String get learnWhatYoullLearn => 'What you\'ll learn:';

  @override
  String get learnStartLesson => 'Start Lesson';

  @override
  String get learnContinueLesson => 'Continue Lesson';

  @override
  String get learnPracticeAgain => 'Practice Again';

  @override
  String get learnLoadingLessons => 'Fetching lessons...';

  @override
  String get learnLoadingProgress => 'Loading progress...';

  @override
  String get learnLoadingDetails => 'Loading lesson details...';

  @override
  String get learnErrorLoad => 'Error loading lessons';

  @override
  String get learnErrorNotFound => 'Lesson not found';

  @override
  String get learnNoSteps => 'No steps found for this lesson.';

  @override
  String get learnResuming => 'Resuming lesson...';

  @override
  String get learnPreparing => 'Preparing lesson...';

  @override
  String get learnExitTooltip => 'Exit Lesson';

  @override
  String get learnNowYouTry => 'Now You Try!';

  @override
  String get learnTryDrawingHint => 'Try drawing first!';

  @override
  String get learnClearPracticeTooltip => 'Clear Practice';

  @override
  String get learnNextStep => 'Next Step';

  @override
  String get learnPreviousStep => 'Previous';

  @override
  String get learnFinish => 'Finish';

  @override
  String get learnIllustrationSoon => 'Illustration coming soon';

  @override
  String get learnGreatJob => 'Great Job!';

  @override
  String get learnYouFinished => 'You finished';

  @override
  String learnCompletionSummary(int current, int total) {
    return '✓ $current of $total steps completed.';
  }

  @override
  String get learnBackToLessons => 'Back to Lessons';

  @override
  String get learnCategory_animals => 'Animals';

  @override
  String get learnCategory_nature => 'Nature';

  @override
  String get learnCategory_vehicles => 'Vehicles';

  @override
  String get learnLesson_cat_title => 'How to Draw a Cat';

  @override
  String get learnLesson_cat_description =>
      'Learn how simple circles, triangles and lines can become a friendly cat.';

  @override
  String get learnLesson_cat_step1_title => 'Draw the head';

  @override
  String get learnLesson_cat_step1_instruction =>
      'Draw a large circle for the cat\'s head.';

  @override
  String get learnLesson_cat_step1_tip => 'Try to make it as round as you can!';

  @override
  String get learnLesson_cat_step1_practicePrompt => 'Add the head!';

  @override
  String get learnLesson_cat_step2_title => 'Add the ears';

  @override
  String get learnLesson_cat_step2_instruction =>
      'Draw two triangles on top of the head for ears.';

  @override
  String get learnLesson_cat_step2_tip => 'Make them the same size!';

  @override
  String get learnLesson_cat_step2_practicePrompt => 'Add the ears!';

  @override
  String get learnLesson_cat_step3_title => 'Face details';

  @override
  String get learnLesson_cat_step3_instruction =>
      'Add two small circles for eyes, a little triangle for the nose, and a curved line for the mouth.';

  @override
  String get learnLesson_cat_step3_practicePrompt => 'Draw the face!';

  @override
  String get learnLesson_cat_step4_title => 'Add the body';

  @override
  String get learnLesson_cat_step4_instruction =>
      'Draw a large oval under the head for the cat\'s body.';

  @override
  String get learnLesson_cat_step4_practicePrompt => 'Try the body!';

  @override
  String get learnLesson_cat_step5_title => 'Legs and paws';

  @override
  String get learnLesson_cat_step5_instruction =>
      'Draw four small ovals at the bottom of the body for the legs.';

  @override
  String get learnLesson_cat_step5_practicePrompt => 'Add the legs!';

  @override
  String get learnLesson_cat_step6_title => 'Tail and whiskers';

  @override
  String get learnLesson_cat_step6_instruction =>
      'Draw a long curved line for the tail and whiskers.';

  @override
  String get learnLesson_cat_step6_practicePrompt => 'Finish with the tail!';

  @override
  String get learnLesson_dog_title => 'How to Draw a Dog';

  @override
  String get learnLesson_dog_description =>
      'Follow these easy steps to draw a happy, floppy-eared puppy.';

  @override
  String get learnLesson_dog_step1_title => 'Draw the head';

  @override
  String get learnLesson_dog_step1_instruction =>
      'Draw a circle for the puppy\'s head.';

  @override
  String get learnLesson_dog_step1_practicePrompt => 'Add the head!';

  @override
  String get learnLesson_dog_step2_title => 'Floppy ears';

  @override
  String get learnLesson_dog_step2_instruction =>
      'Draw two long, rounded shapes on the sides of the head.';

  @override
  String get learnLesson_dog_step2_practicePrompt => 'Add the ears!';

  @override
  String get learnLesson_dog_step3_title => 'Eyes and nose';

  @override
  String get learnLesson_dog_step3_instruction =>
      'Draw two circles for eyes and a bigger oval for the nose.';

  @override
  String get learnLesson_dog_step3_practicePrompt => 'Draw the face!';

  @override
  String get learnLesson_dog_step4_title => 'The body';

  @override
  String get learnLesson_dog_step4_instruction =>
      'Draw a larger oval attached to the head for the body.';

  @override
  String get learnLesson_dog_step4_practicePrompt => 'Try the body!';

  @override
  String get learnLesson_dog_step5_title => 'Legs and tail';

  @override
  String get learnLesson_dog_step5_instruction =>
      'Add four short legs and a happy little tail pointing up.';

  @override
  String get learnLesson_dog_step5_practicePrompt => 'Add the legs and tail!';

  @override
  String get learnLesson_dog_step6_title => 'Finishing touches';

  @override
  String get learnLesson_dog_step6_instruction =>
      'Add some happy spots and a cute collar!';

  @override
  String get learnLesson_dog_step6_practicePrompt =>
      'Add the spots and collar!';

  @override
  String get learnLesson_lion_title => 'How to Draw a Lion';

  @override
  String get learnLesson_lion_description =>
      'Discover how to draw the mighty King of the Jungle with a big, brave mane.';

  @override
  String get learnLesson_lion_step1_title => 'Draw the face';

  @override
  String get learnLesson_lion_step1_instruction =>
      'Draw a medium circle for the lion\'s face.';

  @override
  String get learnLesson_lion_step1_practicePrompt => 'Add the face!';

  @override
  String get learnLesson_lion_step2_title => 'The big mane';

  @override
  String get learnLesson_lion_step2_instruction =>
      'Draw a large, wavy circle all the way around the face.';

  @override
  String get learnLesson_lion_step2_practicePrompt => 'Add the mane!';

  @override
  String get learnLesson_lion_step3_title => 'Lion features';

  @override
  String get learnLesson_lion_step3_instruction =>
      'Add eyes and a wide nose with a smile.';

  @override
  String get learnLesson_lion_step3_practicePrompt => 'Draw the features!';

  @override
  String get learnLesson_lion_step4_title => 'Mighty body';

  @override
  String get learnLesson_lion_step4_instruction =>
      'Draw a large rectangle with rounded corners for the lion\'s body.';

  @override
  String get learnLesson_lion_step4_practicePrompt => 'Try the body!';

  @override
  String get learnLesson_lion_step5_title => 'Strong legs and tail';

  @override
  String get learnLesson_lion_step5_instruction =>
      'Add four thick legs and a tail.';

  @override
  String get learnLesson_lion_step5_practicePrompt => 'Add the legs and tail!';

  @override
  String get learnLesson_elephant_title => 'How to Draw an Elephant';

  @override
  String get learnLesson_elephant_description =>
      'Learn to draw an elephant with its famous big ears and long, wiggly trunk.';

  @override
  String get learnLesson_elephant_step1_title => 'The head';

  @override
  String get learnLesson_elephant_step1_instruction =>
      'Draw a large circle for the head.';

  @override
  String get learnLesson_elephant_step1_practicePrompt => 'Add the head!';

  @override
  String get learnLesson_elephant_step2_title => 'Big ears';

  @override
  String get learnLesson_elephant_step2_instruction =>
      'Draw two very large half-circles on the sides of the head.';

  @override
  String get learnLesson_elephant_step2_practicePrompt => 'Add the ears!';

  @override
  String get learnLesson_elephant_step3_title => 'Long trunk';

  @override
  String get learnLesson_elephant_step3_instruction =>
      'Draw two long, curved lines coming down from the middle of the face.';

  @override
  String get learnLesson_elephant_step3_practicePrompt => 'Draw the trunk!';

  @override
  String get learnLesson_elephant_step4_title => 'Huge body';

  @override
  String get learnLesson_elephant_step4_instruction =>
      'Draw a giant oval for the elephant\'s body.';

  @override
  String get learnLesson_elephant_step4_practicePrompt => 'Try the body!';

  @override
  String get learnLesson_elephant_step5_title => 'Sturdy legs';

  @override
  String get learnLesson_elephant_step5_instruction =>
      'Add four big legs to support your elephant.';

  @override
  String get learnLesson_elephant_step5_practicePrompt => 'Add the legs!';

  @override
  String get learnLesson_elephant_step6_title => 'Tail and eye';

  @override
  String get learnLesson_elephant_step6_instruction =>
      'Finish your elephant with a small tail and a friendly eye.';

  @override
  String get learnLesson_elephant_step6_practicePrompt =>
      'Add the tail and eye!';

  @override
  String get learnLesson_tree_title => 'How to Draw a Tree';

  @override
  String get learnLesson_tree_description =>
      'Draw a tall, strong tree with a thick trunk and many leaves.';

  @override
  String get learnLesson_tree_step1_title => 'The trunk';

  @override
  String get learnLesson_tree_step1_instruction =>
      'Draw two tall vertical lines for the trunk.';

  @override
  String get learnLesson_tree_step1_practicePrompt => 'Add the trunk!';

  @override
  String get learnLesson_tree_step2_title => 'Main branches';

  @override
  String get learnLesson_tree_step2_instruction =>
      'Draw a few large \"V\" shapes at the top of the trunk.';

  @override
  String get learnLesson_tree_step2_practicePrompt => 'Add the branches!';

  @override
  String get learnLesson_tree_step3_title => 'Tree crown';

  @override
  String get learnLesson_tree_step3_instruction =>
      'Draw a large, fluffy cloud shape around all the branches.';

  @override
  String get learnLesson_tree_step3_practicePrompt => 'Draw the crown!';

  @override
  String get learnLesson_tree_step4_title => 'Apples';

  @override
  String get learnLesson_tree_step4_instruction =>
      'Add some round red apples to your tree!';

  @override
  String get learnLesson_tree_step4_practicePrompt => 'Add the apples!';

  @override
  String get learnLesson_flower_title => 'How to Draw a Flower';

  @override
  String get learnLesson_flower_description =>
      'Create a beautiful blooming flower starting with just a simple circle.';

  @override
  String get learnLesson_flower_step1_title => 'Flower center';

  @override
  String get learnLesson_flower_step1_instruction =>
      'Draw a small circle in the middle of your page.';

  @override
  String get learnLesson_flower_step1_practicePrompt => 'Draw the center!';

  @override
  String get learnLesson_flower_step2_title => 'Petals';

  @override
  String get learnLesson_flower_step2_instruction =>
      'Draw petals all around the center circle.';

  @override
  String get learnLesson_flower_step2_practicePrompt => 'Add the petals!';

  @override
  String get learnLesson_flower_step3_title => 'Stem and leaves';

  @override
  String get learnLesson_flower_step3_instruction =>
      'Draw a long, thin line going down and add leaves.';

  @override
  String get learnLesson_flower_step3_practicePrompt =>
      'Add the stem and leaves!';

  @override
  String get learnLesson_flower_step4_title => 'Ground';

  @override
  String get learnLesson_flower_step4_instruction =>
      'Add some grass at the bottom for your flower to grow on.';

  @override
  String get learnLesson_flower_step4_practicePrompt => 'Draw the ground!';

  @override
  String get learnLesson_sun_lesson_title => 'How to Draw the Sun';

  @override
  String get learnLesson_sun_lesson_description =>
      'Brighten your day by learning how to draw a shining, happy sun.';

  @override
  String get learnLesson_sun_lesson_step1_title => 'Sun circle';

  @override
  String get learnLesson_sun_lesson_step1_instruction =>
      'Draw a perfect circle in the middle.';

  @override
  String get learnLesson_sun_lesson_step1_practicePrompt => 'Draw the circle!';

  @override
  String get learnLesson_sun_lesson_step2_title => 'Sun rays';

  @override
  String get learnLesson_sun_lesson_step2_instruction =>
      'Draw many straight lines pointing out from the circle.';

  @override
  String get learnLesson_sun_lesson_step2_practicePrompt => 'Add the rays!';

  @override
  String get learnLesson_sun_lesson_step3_title => 'Happy face';

  @override
  String get learnLesson_sun_lesson_step3_instruction =>
      'Add two eyes and a big smile to your sun.';

  @override
  String get learnLesson_sun_lesson_step3_practicePrompt => 'Draw the face!';

  @override
  String get learnLesson_sun_lesson_step4_title => 'Cloud companion';

  @override
  String get learnLesson_sun_lesson_step4_instruction =>
      'Draw a fluffy cloud next to your happy sun.';

  @override
  String get learnLesson_sun_lesson_step4_practicePrompt => 'Add a cloud!';

  @override
  String get learnLesson_car_lesson_title => 'How to Draw a Car';

  @override
  String get learnLesson_car_lesson_description =>
      'From wheels to windows, learn how to draw a cool car ready for the road.';

  @override
  String get learnLesson_car_lesson_step1_title => 'Main body';

  @override
  String get learnLesson_car_lesson_step1_instruction =>
      'Draw a long rectangle for the bottom of the car.';

  @override
  String get learnLesson_car_lesson_step1_practicePrompt => 'Draw the body!';

  @override
  String get learnLesson_car_lesson_step2_title => 'The roof';

  @override
  String get learnLesson_car_lesson_step2_instruction =>
      'Draw the upper part of the car.';

  @override
  String get learnLesson_car_lesson_step2_practicePrompt => 'Add the roof!';

  @override
  String get learnLesson_car_lesson_step3_title => 'Wheels';

  @override
  String get learnLesson_car_lesson_step3_instruction =>
      'Draw two circles at the bottom of the car.';

  @override
  String get learnLesson_car_lesson_step3_practicePrompt => 'Add the wheels!';

  @override
  String get learnLesson_car_lesson_step4_title => 'Details';

  @override
  String get learnLesson_car_lesson_step4_instruction =>
      'Add a large window and a bright headlight!';

  @override
  String get learnLesson_car_lesson_step4_practicePrompt => 'Add the details!';

  @override
  String get learnLesson_rocket_lesson_title => 'How to Draw a Rocket';

  @override
  String get learnLesson_rocket_lesson_description =>
      'Blast off! Learn to draw a powerful rocket ship heading for the stars.';

  @override
  String get learnLesson_rocket_lesson_step1_title => 'Rocket body';

  @override
  String get learnLesson_rocket_lesson_step1_instruction =>
      'Draw a tall, thin rectangle standing up.';

  @override
  String get learnLesson_rocket_lesson_step1_practicePrompt => 'Draw the body!';

  @override
  String get learnLesson_rocket_lesson_step2_title => 'Nose and fins';

  @override
  String get learnLesson_rocket_lesson_step2_instruction =>
      'Add the cone on top and the fins at the bottom.';

  @override
  String get learnLesson_rocket_lesson_step2_practicePrompt =>
      'Add the nose and fins!';

  @override
  String get learnLesson_rocket_lesson_step3_title => 'Details and fire';

  @override
  String get learnLesson_rocket_lesson_step3_instruction =>
      'Add the window and the fire coming out of the engine.';

  @override
  String get learnLesson_rocket_lesson_step3_practicePrompt =>
      'Add the details!';

  @override
  String get learnLesson_rocket_lesson_step4_title => 'Stars';

  @override
  String get learnLesson_rocket_lesson_step4_instruction =>
      'Draw some bright stars around your rocket!';

  @override
  String get learnLesson_rocket_lesson_step4_practicePrompt =>
      'Add some stars!';

  @override
  String get learnLesson_boat_title => 'How to Draw a Boat';

  @override
  String get learnLesson_boat_description =>
      'Set sail by learning how to draw a classic sailboat on the ocean waves.';

  @override
  String get learnLesson_boat_step1_title => 'The hull';

  @override
  String get learnLesson_boat_step1_instruction =>
      'Draw the bottom of the boat.';

  @override
  String get learnLesson_boat_step1_practicePrompt => 'Draw the hull!';

  @override
  String get learnLesson_boat_step2_title => 'The deck';

  @override
  String get learnLesson_boat_step2_instruction =>
      'Add the top flat part of the boat.';

  @override
  String get learnLesson_boat_step2_practicePrompt => 'Add the deck!';

  @override
  String get learnLesson_boat_step3_title => 'The mast and sail';

  @override
  String get learnLesson_boat_step3_instruction =>
      'Draw a tall mast and a big sail.';

  @override
  String get learnLesson_boat_step3_practicePrompt => 'Add the mast and sail!';

  @override
  String get learnLesson_boat_step4_title => 'Details and waves';

  @override
  String get learnLesson_boat_step4_instruction =>
      'Add a window to the boat and some waves in the water!';

  @override
  String get learnLesson_boat_step4_practicePrompt => 'Add the details!';

  @override
  String get learnLesson_monkey_title => 'How to Draw a Monkey';

  @override
  String get learnLesson_monkey_description =>
      'Draw a playful monkey with big ears and a long, curly tail.';

  @override
  String get learnLesson_monkey_step1_title => 'Draw the head';

  @override
  String get learnLesson_monkey_step1_instruction =>
      'Draw a large circle for the monkey\'s head.';

  @override
  String get learnLesson_monkey_step1_practicePrompt => 'Add the head!';

  @override
  String get learnLesson_monkey_step2_title => 'Big ears';

  @override
  String get learnLesson_monkey_step2_instruction =>
      'Draw two large semi-circles on the sides for ears.';

  @override
  String get learnLesson_monkey_step2_practicePrompt => 'Add the ears!';

  @override
  String get learnLesson_monkey_step3_title => 'Face shape';

  @override
  String get learnLesson_monkey_step3_instruction =>
      'Draw a heart-like shape inside the circle for the face.';

  @override
  String get learnLesson_monkey_step3_practicePrompt => 'Draw the face shape!';

  @override
  String get learnLesson_monkey_step4_title => 'Face details';

  @override
  String get learnLesson_monkey_step4_instruction =>
      'Add two eyes and a little nose with a smile.';

  @override
  String get learnLesson_monkey_step4_practicePrompt => 'Draw the face!';

  @override
  String get learnLesson_monkey_step5_title => 'Round body';

  @override
  String get learnLesson_monkey_step5_instruction =>
      'Draw a large oval under the head for the monkey\'s tummy.';

  @override
  String get learnLesson_monkey_step5_practicePrompt => 'Add the body!';

  @override
  String get learnLesson_monkey_step6_title => 'Curly tail';

  @override
  String get learnLesson_monkey_step6_instruction =>
      'Finish with a long, curly line for the monkey\'s tail.';

  @override
  String get learnLesson_monkey_step6_practicePrompt => 'Add the tail!';

  @override
  String get learnLesson_fish_title => 'How to Draw a Fish';

  @override
  String get learnLesson_fish_description =>
      'Create a happy fish swimming in the sea with simple curves.';

  @override
  String get learnLesson_fish_step1_title => 'Fishy body';

  @override
  String get learnLesson_fish_step1_instruction =>
      'Draw a wide, football shape for the fish\'s body.';

  @override
  String get learnLesson_fish_step1_practicePrompt => 'Add the body!';

  @override
  String get learnLesson_fish_step2_title => 'Swishy tail';

  @override
  String get learnLesson_fish_step2_instruction =>
      'Draw a triangle at the back for a swishy tail.';

  @override
  String get learnLesson_fish_step2_practicePrompt => 'Add the tail!';

  @override
  String get learnLesson_fish_step3_title => 'Fins';

  @override
  String get learnLesson_fish_step3_instruction =>
      'Add two small triangles on the top and bottom for fins.';

  @override
  String get learnLesson_fish_step3_practicePrompt => 'Add the fins!';

  @override
  String get learnLesson_fish_step4_title => 'Round eye';

  @override
  String get learnLesson_fish_step4_instruction =>
      'Add a little circle for the fish\'s eye.';

  @override
  String get learnLesson_fish_step4_practicePrompt => 'Draw the eye!';

  @override
  String get learnLesson_fish_step5_title => 'Bubbles';

  @override
  String get learnLesson_fish_step5_instruction =>
      'Add some happy bubbles in front of your fish!';

  @override
  String get learnLesson_fish_step5_practicePrompt => 'Draw some bubbles!';

  @override
  String get learnLesson_bird_title => 'How to Draw a Bird';

  @override
  String get learnLesson_bird_description =>
      'Learn to draw a cute little bird perched and ready to sing.';

  @override
  String get learnLesson_bird_step1_title => 'Bird body';

  @override
  String get learnLesson_bird_step1_instruction =>
      'Draw a nice round oval for the bird\'s body.';

  @override
  String get learnLesson_bird_step1_practicePrompt => 'Add the body!';

  @override
  String get learnLesson_bird_step2_title => 'Pointy beak';

  @override
  String get learnLesson_bird_step2_instruction =>
      'Draw a little triangle on the side for the beak.';

  @override
  String get learnLesson_bird_step2_practicePrompt => 'Add the beak!';

  @override
  String get learnLesson_bird_step3_title => 'Folded wing';

  @override
  String get learnLesson_bird_step3_instruction =>
      'Draw a smaller curve inside for the bird\'s wing.';

  @override
  String get learnLesson_bird_step3_practicePrompt => 'Draw the wing!';

  @override
  String get learnLesson_bird_step4_title => 'Little tail';

  @override
  String get learnLesson_bird_step4_instruction =>
      'Add a few lines at the back for the tail feathers.';

  @override
  String get learnLesson_bird_step4_practicePrompt => 'Add the tail!';

  @override
  String get learnLesson_bird_step5_title => 'Birdy legs';

  @override
  String get learnLesson_bird_step5_instruction =>
      'Finish with two little lines for legs.';

  @override
  String get learnLesson_bird_step5_practicePrompt => 'Add the legs!';

  @override
  String get learnLesson_bunny_title => 'How to Draw a Bunny';

  @override
  String get learnLesson_bunny_description =>
      'Draw a soft bunny with long ears and a fluffy tail.';

  @override
  String get learnLesson_bunny_step1_title => 'Bunny head';

  @override
  String get learnLesson_bunny_step1_instruction =>
      'Draw a medium circle for the bunny\'s head.';

  @override
  String get learnLesson_bunny_step1_practicePrompt => 'Add the head!';

  @override
  String get learnLesson_bunny_step2_title => 'Long ears';

  @override
  String get learnLesson_bunny_step2_instruction =>
      'Draw two very long ovals on top for ears.';

  @override
  String get learnLesson_bunny_step2_practicePrompt => 'Add the ears!';

  @override
  String get learnLesson_bunny_step3_title => 'Bunny face';

  @override
  String get learnLesson_bunny_step3_instruction =>
      'Add eyes, a little nose, and some whiskers!';

  @override
  String get learnLesson_bunny_step3_practicePrompt => 'Draw the face!';

  @override
  String get learnLesson_bunny_step4_title => 'Big body';

  @override
  String get learnLesson_bunny_step4_instruction =>
      'Draw a larger oval attached to the head for the bunny\'s body.';

  @override
  String get learnLesson_bunny_step4_practicePrompt => 'Add the body!';

  @override
  String get learnLesson_bunny_step5_title => 'Fluffy tail';

  @override
  String get learnLesson_bunny_step5_instruction =>
      'Finish with a small, round fluffy tail!';

  @override
  String get learnLesson_bunny_step5_practicePrompt => 'Add the tail!';

  @override
  String get learnLesson_frog_title => 'How to Draw a Frog';

  @override
  String get learnLesson_frog_description =>
      'Draw a happy frog ready to hop into a pond.';

  @override
  String get learnLesson_frog_step1_title => 'Wide head';

  @override
  String get learnLesson_frog_step1_instruction =>
      'Draw a wide oval for the frog\'s head.';

  @override
  String get learnLesson_frog_step1_practicePrompt => 'Add the head!';

  @override
  String get learnLesson_frog_step2_title => 'Bumpy eyes';

  @override
  String get learnLesson_frog_step2_instruction =>
      'Draw two big circles on top for peeking eyes.';

  @override
  String get learnLesson_frog_step2_practicePrompt => 'Add the eyes!';

  @override
  String get learnLesson_frog_step3_title => 'Wide mouth';

  @override
  String get learnLesson_frog_step3_instruction =>
      'Draw a big, happy curved line for the mouth.';

  @override
  String get learnLesson_frog_step3_practicePrompt => 'Draw the mouth!';

  @override
  String get learnLesson_frog_step4_title => 'Front legs';

  @override
  String get learnLesson_frog_step4_instruction =>
      'Draw two straight legs coming down from the head.';

  @override
  String get learnLesson_frog_step4_practicePrompt => 'Add front legs!';

  @override
  String get learnLesson_frog_step5_title => 'Hopping legs';

  @override
  String get learnLesson_frog_step5_instruction =>
      'Finish with big, powerful back legs for hopping!';

  @override
  String get learnLesson_frog_step5_practicePrompt => 'Add back legs!';

  @override
  String get learnLesson_ladybug_title => 'How to Draw a Ladybug';

  @override
  String get learnLesson_ladybug_description =>
      'Draw a cute little ladybug with its famous lucky spots.';

  @override
  String get learnLesson_ladybug_step1_title => 'Round body';

  @override
  String get learnLesson_ladybug_step1_instruction =>
      'Draw a large circle for the ladybug\'s body.';

  @override
  String get learnLesson_ladybug_step1_practicePrompt => 'Add the body!';

  @override
  String get learnLesson_ladybug_step2_title => 'Little head';

  @override
  String get learnLesson_ladybug_step2_instruction =>
      'Draw a small semi-circle at the top for the head.';

  @override
  String get learnLesson_ladybug_step2_practicePrompt => 'Add the head!';

  @override
  String get learnLesson_ladybug_step3_title => 'Middle line';

  @override
  String get learnLesson_ladybug_step3_instruction =>
      'Draw a straight line down the middle for the wings.';

  @override
  String get learnLesson_ladybug_step3_practicePrompt => 'Draw the line!';

  @override
  String get learnLesson_ladybug_step4_title => 'Lucky spots';

  @override
  String get learnLesson_ladybug_step4_instruction =>
      'Add some small circles on the wings for spots.';

  @override
  String get learnLesson_ladybug_step4_practicePrompt => 'Add the spots!';

  @override
  String get learnLesson_ladybug_step5_title => 'Crawly legs';

  @override
  String get learnLesson_ladybug_step5_instruction =>
      'Finish with six little legs on the sides.';

  @override
  String get learnLesson_ladybug_step5_practicePrompt => 'Add the legs!';

  @override
  String get learnLesson_cherries_title => 'How to Draw Cherries';

  @override
  String get learnLesson_cherries_description =>
      'Draw a pair of sweet red cherries hanging from a stem.';

  @override
  String get learnLesson_cherries_step1_title => 'Two circles';

  @override
  String get learnLesson_cherries_step1_instruction =>
      'Draw two round circles next to each other.';

  @override
  String get learnLesson_cherries_step1_practicePrompt => 'Add the cherries!';

  @override
  String get learnLesson_cherries_step2_title => 'Long stems';

  @override
  String get learnLesson_cherries_step2_instruction =>
      'Draw two long lines that meet at the top.';

  @override
  String get learnLesson_cherries_step2_practicePrompt => 'Add the stems!';

  @override
  String get learnLesson_cherries_step3_title => 'Big leaf';

  @override
  String get learnLesson_cherries_step3_instruction =>
      'Finish with a green leaf at the top of the stems.';

  @override
  String get learnLesson_cherries_step3_practicePrompt => 'Add the leaf!';

  @override
  String get learnLesson_moon_title => 'How to Draw the Moon';

  @override
  String get learnLesson_moon_description =>
      'Draw a peaceful crescent moon watching over the night.';

  @override
  String get learnLesson_moon_step1_title => 'Moon shape';

  @override
  String get learnLesson_moon_step1_instruction =>
      'Draw a large \"C\" shape for the moon.';

  @override
  String get learnLesson_moon_step1_practicePrompt => 'Add the moon!';

  @override
  String get learnLesson_moon_step2_title => 'Sleeping face';

  @override
  String get learnLesson_moon_step2_instruction =>
      'Add a little eye and a gentle smile.';

  @override
  String get learnLesson_moon_step2_practicePrompt => 'Draw the face!';

  @override
  String get learnLesson_moon_step3_title => 'Twinkling stars';

  @override
  String get learnLesson_moon_step3_instruction =>
      'Draw some tiny stars around the moon.';

  @override
  String get learnLesson_moon_step3_practicePrompt => 'Add the stars!';

  @override
  String get learnLesson_balloon_title => 'How to Draw a Balloon';

  @override
  String get learnLesson_balloon_description =>
      'Draw a colorful hot air balloon floating high in the sky.';

  @override
  String get learnLesson_balloon_step1_title => 'Large balloon';

  @override
  String get learnLesson_balloon_step1_instruction =>
      'Draw a big, upside-down lightbulb shape.';

  @override
  String get learnLesson_balloon_step1_practicePrompt => 'Add the balloon!';

  @override
  String get learnLesson_balloon_step2_title => 'Connecting lines';

  @override
  String get learnLesson_balloon_step2_instruction =>
      'Draw four lines coming down from the balloon.';

  @override
  String get learnLesson_balloon_step2_practicePrompt => 'Add the lines!';

  @override
  String get learnLesson_balloon_step3_title => 'The basket';

  @override
  String get learnLesson_balloon_step3_instruction =>
      'Draw a square basket at the bottom of the lines.';

  @override
  String get learnLesson_balloon_step3_practicePrompt => 'Add the basket!';

  @override
  String get learnLesson_balloon_step4_title => 'Balloon pattern';

  @override
  String get learnLesson_balloon_step4_instruction =>
      'Finish with some stripes or patterns on the balloon.';

  @override
  String get learnLesson_balloon_step4_practicePrompt => 'Add patterns!';

  @override
  String get learnLesson_bicycle_title => 'How to Draw a Bicycle';

  @override
  String get learnLesson_bicycle_description =>
      'Learn to draw a bicycle with two round wheels and a strong frame.';

  @override
  String get learnLesson_bicycle_step1_title => 'Two wheels';

  @override
  String get learnLesson_bicycle_step1_instruction =>
      'Draw two round circles for the wheels.';

  @override
  String get learnLesson_bicycle_step1_practicePrompt => 'Add the wheels!';

  @override
  String get learnLesson_bicycle_step2_title => 'The frame';

  @override
  String get learnLesson_bicycle_step2_instruction =>
      'Draw triangles connecting the wheels for the frame.';

  @override
  String get learnLesson_bicycle_step2_practicePrompt => 'Add the frame!';

  @override
  String get learnLesson_bicycle_step3_title => 'Handlebars';

  @override
  String get learnLesson_bicycle_step3_instruction =>
      'Add a T-shape at the front for steering.';

  @override
  String get learnLesson_bicycle_step3_practicePrompt => 'Add handlebars!';

  @override
  String get learnLesson_bicycle_step4_title => 'The seat';

  @override
  String get learnLesson_bicycle_step4_instruction =>
      'Finish with a small triangle on top for the seat.';

  @override
  String get learnLesson_bicycle_step4_practicePrompt => 'Add the seat!';
}
