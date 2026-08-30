import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pt.dart';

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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('pt')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Kids Artist Studio'**
  String get appName;

  /// No description provided for @navStudio.
  ///
  /// In en, this message translates to:
  /// **'Studio'**
  String get navStudio;

  /// No description provided for @navDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get navDraw;

  /// No description provided for @navColoring.
  ///
  /// In en, this message translates to:
  /// **'Coloring'**
  String get navColoring;

  /// No description provided for @navLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get navLearn;

  /// No description provided for @navGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get navGallery;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @studioHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Kids Artist Studio'**
  String get studioHeroTitle;

  /// No description provided for @studioHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Create Something Amazing!'**
  String get studioHeroSubtitle;

  /// No description provided for @studioHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Draw, learn and explore your creativity.'**
  String get studioHeroBody;

  /// No description provided for @studioQuickActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get studioQuickActionsTitle;

  /// No description provided for @studioRecentWorkTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Work'**
  String get studioRecentWorkTitle;

  /// No description provided for @studioViewGallery.
  ///
  /// In en, this message translates to:
  /// **'View Gallery'**
  String get studioViewGallery;

  /// No description provided for @studioEmptyStateTitle.
  ///
  /// In en, this message translates to:
  /// **'No masterpieces yet'**
  String get studioEmptyStateTitle;

  /// No description provided for @studioEmptyStateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your next great artwork starts here.'**
  String get studioEmptyStateSubtitle;

  /// No description provided for @studioStartDrawing.
  ///
  /// In en, this message translates to:
  /// **'Start Drawing'**
  String get studioStartDrawing;

  /// No description provided for @studioLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your studio...'**
  String get studioLoading;

  /// No description provided for @studioErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Studio Load Failed'**
  String get studioErrorTitle;

  /// No description provided for @drawCreativeCanvas.
  ///
  /// In en, this message translates to:
  /// **'Creative Canvas'**
  String get drawCreativeCanvas;

  /// No description provided for @drawSectionCreate.
  ///
  /// In en, this message translates to:
  /// **'CREATE'**
  String get drawSectionCreate;

  /// No description provided for @drawSectionActions.
  ///
  /// In en, this message translates to:
  /// **'ACTIONS'**
  String get drawSectionActions;

  /// No description provided for @drawToolBrush.
  ///
  /// In en, this message translates to:
  /// **'Brush'**
  String get drawToolBrush;

  /// No description provided for @drawToolEraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get drawToolEraser;

  /// No description provided for @drawToolShapes.
  ///
  /// In en, this message translates to:
  /// **'Shapes'**
  String get drawToolShapes;

  /// No description provided for @drawToolStamps.
  ///
  /// In en, this message translates to:
  /// **'Stamps'**
  String get drawToolStamps;

  /// No description provided for @drawToolStickers.
  ///
  /// In en, this message translates to:
  /// **'Stickers'**
  String get drawToolStickers;

  /// No description provided for @drawToolFill.
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get drawToolFill;

  /// No description provided for @drawToolText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get drawToolText;

  /// No description provided for @drawActionCanvas.
  ///
  /// In en, this message translates to:
  /// **'Canvas'**
  String get drawActionCanvas;

  /// No description provided for @drawActionUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get drawActionUndo;

  /// No description provided for @drawActionRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get drawActionRedo;

  /// No description provided for @drawActionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get drawActionSave;

  /// No description provided for @drawActionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get drawActionDelete;

  /// No description provided for @drawOptions.
  ///
  /// In en, this message translates to:
  /// **'{tool} Options'**
  String drawOptions(String tool);

  /// No description provided for @drawSelectedFeedback.
  ///
  /// In en, this message translates to:
  /// **'{tool} Selected'**
  String drawSelectedFeedback(String tool);

  /// No description provided for @drawSaveDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Changes?'**
  String get drawSaveDialogTitle;

  /// No description provided for @drawSaveDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to update the original drawing or create a new copy?'**
  String get drawSaveDialogMessage;

  /// No description provided for @drawSaveDialogUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update Drawing'**
  String get drawSaveDialogUpdate;

  /// No description provided for @drawSaveDialogCreateCopy.
  ///
  /// In en, this message translates to:
  /// **'Create Copy'**
  String get drawSaveDialogCreateCopy;

  /// No description provided for @drawClearDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard current drawing?'**
  String get drawClearDialogTitle;

  /// No description provided for @drawClearDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get drawClearDialogMessage;

  /// No description provided for @drawClearDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get drawClearDialogConfirm;

  /// No description provided for @drawStatusSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get drawStatusSaving;

  /// No description provided for @drawStatusUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Unsaved'**
  String get drawStatusUnsaved;

  /// No description provided for @drawStatusSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get drawStatusSaved;

  /// No description provided for @drawStatusError.
  ///
  /// In en, this message translates to:
  /// **'Save Error'**
  String get drawStatusError;

  /// No description provided for @drawTextHint.
  ///
  /// In en, this message translates to:
  /// **'Type something...'**
  String get drawTextHint;

  /// No description provided for @drawTextBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get drawTextBold;

  /// No description provided for @drawSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get drawSizeSmall;

  /// No description provided for @drawSizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get drawSizeMedium;

  /// No description provided for @drawSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get drawSizeLarge;

  /// No description provided for @drawSizeXLarge.
  ///
  /// In en, this message translates to:
  /// **'X-Large'**
  String get drawSizeXLarge;

  /// No description provided for @drawCustomColorTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Color'**
  String get drawCustomColorTitle;

  /// No description provided for @coloringTitle.
  ///
  /// In en, this message translates to:
  /// **'Coloring'**
  String get coloringTitle;

  /// No description provided for @coloringPages.
  ///
  /// In en, this message translates to:
  /// **'Coloring Pages'**
  String get coloringPages;

  /// No description provided for @coloringChooseColor.
  ///
  /// In en, this message translates to:
  /// **'Choose a Color'**
  String get coloringChooseColor;

  /// No description provided for @coloringReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get coloringReset;

  /// No description provided for @coloringErrorLoad.
  ///
  /// In en, this message translates to:
  /// **'Error loading page'**
  String get coloringErrorLoad;

  /// No description provided for @coloringExit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get coloringExit;

  /// No description provided for @coloringHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a picture to color!'**
  String get coloringHeroBody;

  /// No description provided for @coloringCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get coloringCategoryAll;

  /// No description provided for @coloringComingSoon.
  ///
  /// In en, this message translates to:
  /// **'More coloring adventures coming soon'**
  String get coloringComingSoon;

  /// No description provided for @coloringEmptyCategory.
  ///
  /// In en, this message translates to:
  /// **'This category doesn\'t have any pages yet.'**
  String get coloringEmptyCategory;

  /// No description provided for @learnHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn to Draw'**
  String get learnHeroTitle;

  /// No description provided for @learnHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fun step-by-step drawing lessons for kids!'**
  String get learnHeroSubtitle;

  /// No description provided for @learnSectionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue Learning'**
  String get learnSectionContinue;

  /// No description provided for @learnSectionYourLearning.
  ///
  /// In en, this message translates to:
  /// **'Your Learning'**
  String get learnSectionYourLearning;

  /// No description provided for @learnSectionCategories.
  ///
  /// In en, this message translates to:
  /// **'Choose a Category'**
  String get learnSectionCategories;

  /// No description provided for @learnStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get learnStatusCompleted;

  /// No description provided for @learnStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get learnStatusInProgress;

  /// No description provided for @learnProgressStep.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String learnProgressStep(int current, int total);

  /// No description provided for @learnEmptyCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories found'**
  String get learnEmptyCategories;

  /// No description provided for @learnLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading lessons...'**
  String get learnLoading;

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get galleryTitle;

  /// No description provided for @galleryArtworkCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Artwork} other{{count} Artworks}}'**
  String galleryArtworkCount(int count);

  /// No description provided for @galleryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No artwork yet'**
  String get galleryEmptyTitle;

  /// No description provided for @galleryEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your saved creations will appear here.'**
  String get galleryEmptySubtitle;

  /// No description provided for @galleryCreateFirst.
  ///
  /// In en, this message translates to:
  /// **'Create First Drawing'**
  String get galleryCreateFirst;

  /// No description provided for @galleryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading gallery...'**
  String get galleryLoading;

  /// No description provided for @galleryErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Gallery Load Failed'**
  String get galleryErrorTitle;

  /// No description provided for @galleryDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Artwork?'**
  String get galleryDeleteConfirmTitle;

  /// No description provided for @galleryDeleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this artwork? This cannot be undone.'**
  String get galleryDeleteConfirmMessage;

  /// No description provided for @galleryDeleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get galleryDeleteConfirmAction;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsSectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsSectionLanguage;

  /// No description provided for @settingsSectionSound.
  ///
  /// In en, this message translates to:
  /// **'Sounds & Feedback'**
  String get settingsSectionSound;

  /// No description provided for @settingsSectionData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settingsSectionData;

  /// No description provided for @settingsSectionInfo.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get settingsSectionInfo;

  /// No description provided for @settingsThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeTitle;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageTitle;

  /// No description provided for @settingsLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language'**
  String get settingsLanguageSubtitle;

  /// No description provided for @settingsSoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Sound Effects'**
  String get settingsSoundTitle;

  /// No description provided for @settingsSoundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play cute sounds while drawing'**
  String get settingsSoundSubtitle;

  /// No description provided for @settingsHapticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Haptic Feedback'**
  String get settingsHapticsTitle;

  /// No description provided for @settingsHapticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Feel the tools as you draw'**
  String get settingsHapticsSubtitle;

  /// No description provided for @settingsResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset All Data'**
  String get settingsResetTitle;

  /// No description provided for @settingsResetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore defaults and clear progress'**
  String get settingsResetSubtitle;

  /// No description provided for @settingsResetDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Settings?'**
  String get settingsResetDialogTitle;

  /// No description provided for @settingsResetDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'This will restore all settings to their default values. Your artwork will not be deleted.'**
  String get settingsResetDialogMessage;

  /// No description provided for @settingsResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get settingsResetConfirm;

  /// No description provided for @settingsResetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Settings reset successfully'**
  String get settingsResetSuccess;

  /// No description provided for @settingsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading settings...'**
  String get settingsLoading;

  /// No description provided for @settingsErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Load Failed'**
  String get settingsErrorTitle;

  /// No description provided for @settingsErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get settingsErrorMessage;

  /// No description provided for @settingsErrorRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get settingsErrorRetry;

  /// No description provided for @settingsVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersionTitle;

  /// No description provided for @settingsPlatformTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get settingsPlatformTitle;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About / More'**
  String get settingsSectionAbout;

  /// No description provided for @settingsSimilarAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'Similar Apps'**
  String get settingsSimilarAppsTitle;

  /// No description provided for @settingsSimilarAppsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover another creative app for kids.'**
  String get settingsSimilarAppsSubtitle;

  /// No description provided for @settingsMoreAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'More Apps from MNC Developer'**
  String get settingsMoreAppsTitle;

  /// No description provided for @settingsMoreAppsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore more apps from the developer.'**
  String get settingsMoreAppsSubtitle;

  /// No description provided for @settingsQuestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Questions or Suggestions?'**
  String get settingsQuestionsTitle;

  /// No description provided for @settingsQuestionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'d love to hear from you.'**
  String get settingsQuestionsSubtitle;

  /// No description provided for @rateUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Kids Artist Studio?'**
  String get rateUsTitle;

  /// No description provided for @rateUsMessage.
  ///
  /// In en, this message translates to:
  /// **'We hope you\'re having fun creating! If you\'re enjoying the app, we\'d love to hear what you think.'**
  String get rateUsMessage;

  /// No description provided for @rateUsAction.
  ///
  /// In en, this message translates to:
  /// **'Rate Us'**
  String get rateUsAction;

  /// No description provided for @rateUsNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get rateUsNotNow;

  /// No description provided for @rateUsSimilarApps.
  ///
  /// In en, this message translates to:
  /// **'Similar Apps'**
  String get rateUsSimilarApps;

  /// No description provided for @drawStickerLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Holiday Stickers'**
  String get drawStickerLockedTitle;

  /// No description provided for @drawStickerLockedMessage.
  ///
  /// In en, this message translates to:
  /// **'These stickers are currently locked.'**
  String get drawStickerLockedMessage;

  /// No description provided for @drawSaveDrawingTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your drawing?'**
  String get drawSaveDrawingTitle;

  /// No description provided for @drawSaveChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your changes?'**
  String get drawSaveChangesTitle;

  /// No description provided for @drawUpdateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get drawUpdateAction;

  /// No description provided for @drawSaveAsNewAction.
  ///
  /// In en, this message translates to:
  /// **'Save as New'**
  String get drawSaveAsNewAction;

  /// No description provided for @drawDiscardDrawingTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this drawing?'**
  String get drawDiscardDrawingTitle;

  /// No description provided for @drawDiscardDrawingMessage.
  ///
  /// In en, this message translates to:
  /// **'Your changes will be lost.'**
  String get drawDiscardDrawingMessage;

  /// No description provided for @drawKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep Editing'**
  String get drawKeepEditing;

  /// No description provided for @drawDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get drawDiscard;

  /// No description provided for @parentalGateTitle.
  ///
  /// In en, this message translates to:
  /// **'Parental Gate'**
  String get parentalGateTitle;

  /// No description provided for @parentalGateMessage.
  ///
  /// In en, this message translates to:
  /// **'Please solve this math problem to continue.'**
  String get parentalGateMessage;

  /// No description provided for @parentalGateQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is {a} + {b}?'**
  String parentalGateQuestion(int a, int b);

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get commonReset;

  /// No description provided for @commonClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get commonCreate;

  /// No description provided for @commonStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get commonStart;

  /// No description provided for @commonFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get commonFinish;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get commonApply;

  /// No description provided for @commonDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get commonDiscard;

  /// No description provided for @commonErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get commonErrorOccurred;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again!'**
  String get commonTryAgain;

  /// No description provided for @commonCouldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open link'**
  String get commonCouldNotOpenLink;

  /// No description provided for @exportSave.
  ///
  /// In en, this message translates to:
  /// **'Save Image'**
  String get exportSave;

  /// No description provided for @exportShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get exportShare;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Image saved!'**
  String get exportSuccess;

  /// No description provided for @exportError.
  ///
  /// In en, this message translates to:
  /// **'Export failed'**
  String get exportError;

  /// No description provided for @exitTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit Kids Artist Studio?'**
  String get exitTitle;

  /// No description provided for @exitMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to close the app?'**
  String get exitMessage;

  /// No description provided for @exitStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get exitStay;

  /// No description provided for @exitAction.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exitAction;

  /// No description provided for @languageSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get languageSystemDefault;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageGerman.
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get languageGerman;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;

  /// No description provided for @languagePortuguese.
  ///
  /// In en, this message translates to:
  /// **'Português'**
  String get languagePortuguese;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Kids Artist Studio!'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A playful place to draw, color, and learn — made for curious little artists.'**
  String get onboardingWelcomeSubtitle;

  /// No description provided for @onboardingCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Create!'**
  String get onboardingCreateTitle;

  /// No description provided for @onboardingCreateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use brushes, colors, shapes, stickers, and more to turn your ideas into art.'**
  String get onboardingCreateSubtitle;

  /// No description provided for @onboardingDrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Draw. Color. Create.'**
  String get onboardingDrawTitle;

  /// No description provided for @onboardingDrawSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start with a blank canvas, explore creative tools, and make every picture your own.'**
  String get onboardingDrawSubtitle;

  /// No description provided for @onboardingLearnTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn Something New!'**
  String get onboardingLearnTitle;

  /// No description provided for @onboardingLearnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Follow fun lessons and build your drawing skills one happy line at a time.'**
  String get onboardingLearnSubtitle;

  /// No description provided for @onboardingFinishAction.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Create!'**
  String get onboardingFinishAction;

  /// No description provided for @onboardingSkipAction.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkipAction;

  /// No description provided for @onboardingNextAction.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNextAction;

  /// No description provided for @onboardingBackAction.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBackAction;

  /// No description provided for @learnOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Lesson Overview'**
  String get learnOverviewTitle;

  /// No description provided for @learnDifficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get learnDifficultyEasy;

  /// No description provided for @learnDifficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get learnDifficultyMedium;

  /// No description provided for @learnDifficultyAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get learnDifficultyAdvanced;

  /// No description provided for @learnDuration.
  ///
  /// In en, this message translates to:
  /// **'{count} mins'**
  String learnDuration(int count);

  /// No description provided for @learnStepCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 step} other{{count} steps}}'**
  String learnStepCount(int count);

  /// No description provided for @learnStatusNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not Started'**
  String get learnStatusNotStarted;

  /// No description provided for @learnWhatYoullLearn.
  ///
  /// In en, this message translates to:
  /// **'What you\'ll learn:'**
  String get learnWhatYoullLearn;

  /// No description provided for @learnStartLesson.
  ///
  /// In en, this message translates to:
  /// **'Start Lesson'**
  String get learnStartLesson;

  /// No description provided for @learnContinueLesson.
  ///
  /// In en, this message translates to:
  /// **'Continue Lesson'**
  String get learnContinueLesson;

  /// No description provided for @learnPracticeAgain.
  ///
  /// In en, this message translates to:
  /// **'Practice Again'**
  String get learnPracticeAgain;

  /// No description provided for @learnLoadingLessons.
  ///
  /// In en, this message translates to:
  /// **'Fetching lessons...'**
  String get learnLoadingLessons;

  /// No description provided for @learnLoadingProgress.
  ///
  /// In en, this message translates to:
  /// **'Loading progress...'**
  String get learnLoadingProgress;

  /// No description provided for @learnLoadingDetails.
  ///
  /// In en, this message translates to:
  /// **'Loading lesson details...'**
  String get learnLoadingDetails;

  /// No description provided for @learnErrorLoad.
  ///
  /// In en, this message translates to:
  /// **'Error loading lessons'**
  String get learnErrorLoad;

  /// No description provided for @learnErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Lesson not found'**
  String get learnErrorNotFound;

  /// No description provided for @learnNoSteps.
  ///
  /// In en, this message translates to:
  /// **'No steps found for this lesson.'**
  String get learnNoSteps;

  /// No description provided for @learnResuming.
  ///
  /// In en, this message translates to:
  /// **'Resuming lesson...'**
  String get learnResuming;

  /// No description provided for @learnPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing lesson...'**
  String get learnPreparing;

  /// No description provided for @learnExitTooltip.
  ///
  /// In en, this message translates to:
  /// **'Exit Lesson'**
  String get learnExitTooltip;

  /// No description provided for @learnNowYouTry.
  ///
  /// In en, this message translates to:
  /// **'Now You Try!'**
  String get learnNowYouTry;

  /// No description provided for @learnTryDrawingHint.
  ///
  /// In en, this message translates to:
  /// **'Try drawing first!'**
  String get learnTryDrawingHint;

  /// No description provided for @learnClearPracticeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear Practice'**
  String get learnClearPracticeTooltip;

  /// No description provided for @learnNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next Step'**
  String get learnNextStep;

  /// No description provided for @learnPreviousStep.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get learnPreviousStep;

  /// No description provided for @learnFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get learnFinish;

  /// No description provided for @learnIllustrationSoon.
  ///
  /// In en, this message translates to:
  /// **'Illustration coming soon'**
  String get learnIllustrationSoon;

  /// No description provided for @learnGreatJob.
  ///
  /// In en, this message translates to:
  /// **'Great Job!'**
  String get learnGreatJob;

  /// No description provided for @learnYouFinished.
  ///
  /// In en, this message translates to:
  /// **'You finished'**
  String get learnYouFinished;

  /// No description provided for @learnCompletionSummary.
  ///
  /// In en, this message translates to:
  /// **'✓ {current} of {total} steps completed.'**
  String learnCompletionSummary(int current, int total);

  /// No description provided for @learnBackToLessons.
  ///
  /// In en, this message translates to:
  /// **'Back to Lessons'**
  String get learnBackToLessons;

  /// No description provided for @learnCategory_animals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get learnCategory_animals;

  /// No description provided for @learnCategory_nature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get learnCategory_nature;

  /// No description provided for @learnCategory_vehicles.
  ///
  /// In en, this message translates to:
  /// **'Vehicles'**
  String get learnCategory_vehicles;

  /// No description provided for @learnLesson_cat_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Cat'**
  String get learnLesson_cat_title;

  /// No description provided for @learnLesson_cat_description.
  ///
  /// In en, this message translates to:
  /// **'Learn how simple circles, triangles and lines can become a friendly cat.'**
  String get learnLesson_cat_description;

  /// No description provided for @learnLesson_cat_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Draw the head'**
  String get learnLesson_cat_step1_title;

  /// No description provided for @learnLesson_cat_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large circle for the cat\'s head.'**
  String get learnLesson_cat_step1_instruction;

  /// No description provided for @learnLesson_cat_step1_tip.
  ///
  /// In en, this message translates to:
  /// **'Try to make it as round as you can!'**
  String get learnLesson_cat_step1_tip;

  /// No description provided for @learnLesson_cat_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the head!'**
  String get learnLesson_cat_step1_practicePrompt;

  /// No description provided for @learnLesson_cat_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Add the ears'**
  String get learnLesson_cat_step2_title;

  /// No description provided for @learnLesson_cat_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two triangles on top of the head for ears.'**
  String get learnLesson_cat_step2_instruction;

  /// No description provided for @learnLesson_cat_step2_tip.
  ///
  /// In en, this message translates to:
  /// **'Make them the same size!'**
  String get learnLesson_cat_step2_tip;

  /// No description provided for @learnLesson_cat_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the ears!'**
  String get learnLesson_cat_step2_practicePrompt;

  /// No description provided for @learnLesson_cat_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Face details'**
  String get learnLesson_cat_step3_title;

  /// No description provided for @learnLesson_cat_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add two small circles for eyes, a little triangle for the nose, and a curved line for the mouth.'**
  String get learnLesson_cat_step3_instruction;

  /// No description provided for @learnLesson_cat_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the face!'**
  String get learnLesson_cat_step3_practicePrompt;

  /// No description provided for @learnLesson_cat_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Add the body'**
  String get learnLesson_cat_step4_title;

  /// No description provided for @learnLesson_cat_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large oval under the head for the cat\'s body.'**
  String get learnLesson_cat_step4_instruction;

  /// No description provided for @learnLesson_cat_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Try the body!'**
  String get learnLesson_cat_step4_practicePrompt;

  /// No description provided for @learnLesson_cat_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Legs and paws'**
  String get learnLesson_cat_step5_title;

  /// No description provided for @learnLesson_cat_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw four small ovals at the bottom of the body for the legs.'**
  String get learnLesson_cat_step5_instruction;

  /// No description provided for @learnLesson_cat_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the legs!'**
  String get learnLesson_cat_step5_practicePrompt;

  /// No description provided for @learnLesson_cat_step6_title.
  ///
  /// In en, this message translates to:
  /// **'Tail and whiskers'**
  String get learnLesson_cat_step6_title;

  /// No description provided for @learnLesson_cat_step6_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a long curved line for the tail and whiskers.'**
  String get learnLesson_cat_step6_instruction;

  /// No description provided for @learnLesson_cat_step6_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Finish with the tail!'**
  String get learnLesson_cat_step6_practicePrompt;

  /// No description provided for @learnLesson_dog_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Dog'**
  String get learnLesson_dog_title;

  /// No description provided for @learnLesson_dog_description.
  ///
  /// In en, this message translates to:
  /// **'Follow these easy steps to draw a happy, floppy-eared puppy.'**
  String get learnLesson_dog_description;

  /// No description provided for @learnLesson_dog_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Draw the head'**
  String get learnLesson_dog_step1_title;

  /// No description provided for @learnLesson_dog_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a circle for the puppy\'s head.'**
  String get learnLesson_dog_step1_instruction;

  /// No description provided for @learnLesson_dog_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the head!'**
  String get learnLesson_dog_step1_practicePrompt;

  /// No description provided for @learnLesson_dog_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Floppy ears'**
  String get learnLesson_dog_step2_title;

  /// No description provided for @learnLesson_dog_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two long, rounded shapes on the sides of the head.'**
  String get learnLesson_dog_step2_instruction;

  /// No description provided for @learnLesson_dog_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the ears!'**
  String get learnLesson_dog_step2_practicePrompt;

  /// No description provided for @learnLesson_dog_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Eyes and nose'**
  String get learnLesson_dog_step3_title;

  /// No description provided for @learnLesson_dog_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two circles for eyes and a bigger oval for the nose.'**
  String get learnLesson_dog_step3_instruction;

  /// No description provided for @learnLesson_dog_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the face!'**
  String get learnLesson_dog_step3_practicePrompt;

  /// No description provided for @learnLesson_dog_step4_title.
  ///
  /// In en, this message translates to:
  /// **'The body'**
  String get learnLesson_dog_step4_title;

  /// No description provided for @learnLesson_dog_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a larger oval attached to the head for the body.'**
  String get learnLesson_dog_step4_instruction;

  /// No description provided for @learnLesson_dog_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Try the body!'**
  String get learnLesson_dog_step4_practicePrompt;

  /// No description provided for @learnLesson_dog_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Legs and tail'**
  String get learnLesson_dog_step5_title;

  /// No description provided for @learnLesson_dog_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add four short legs and a happy little tail pointing up.'**
  String get learnLesson_dog_step5_instruction;

  /// No description provided for @learnLesson_dog_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the legs and tail!'**
  String get learnLesson_dog_step5_practicePrompt;

  /// No description provided for @learnLesson_dog_step6_title.
  ///
  /// In en, this message translates to:
  /// **'Finishing touches'**
  String get learnLesson_dog_step6_title;

  /// No description provided for @learnLesson_dog_step6_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add some happy spots and a cute collar!'**
  String get learnLesson_dog_step6_instruction;

  /// No description provided for @learnLesson_dog_step6_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the spots and collar!'**
  String get learnLesson_dog_step6_practicePrompt;

  /// No description provided for @learnLesson_lion_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Lion'**
  String get learnLesson_lion_title;

  /// No description provided for @learnLesson_lion_description.
  ///
  /// In en, this message translates to:
  /// **'Discover how to draw the mighty King of the Jungle with a big, brave mane.'**
  String get learnLesson_lion_description;

  /// No description provided for @learnLesson_lion_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Draw the face'**
  String get learnLesson_lion_step1_title;

  /// No description provided for @learnLesson_lion_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a medium circle for the lion\'s face.'**
  String get learnLesson_lion_step1_instruction;

  /// No description provided for @learnLesson_lion_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the face!'**
  String get learnLesson_lion_step1_practicePrompt;

  /// No description provided for @learnLesson_lion_step2_title.
  ///
  /// In en, this message translates to:
  /// **'The big mane'**
  String get learnLesson_lion_step2_title;

  /// No description provided for @learnLesson_lion_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large, wavy circle all the way around the face.'**
  String get learnLesson_lion_step2_instruction;

  /// No description provided for @learnLesson_lion_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the mane!'**
  String get learnLesson_lion_step2_practicePrompt;

  /// No description provided for @learnLesson_lion_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Lion features'**
  String get learnLesson_lion_step3_title;

  /// No description provided for @learnLesson_lion_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add eyes and a wide nose with a smile.'**
  String get learnLesson_lion_step3_instruction;

  /// No description provided for @learnLesson_lion_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the features!'**
  String get learnLesson_lion_step3_practicePrompt;

  /// No description provided for @learnLesson_lion_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Mighty body'**
  String get learnLesson_lion_step4_title;

  /// No description provided for @learnLesson_lion_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large rectangle with rounded corners for the lion\'s body.'**
  String get learnLesson_lion_step4_instruction;

  /// No description provided for @learnLesson_lion_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Try the body!'**
  String get learnLesson_lion_step4_practicePrompt;

  /// No description provided for @learnLesson_lion_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Strong legs and tail'**
  String get learnLesson_lion_step5_title;

  /// No description provided for @learnLesson_lion_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add four thick legs and a tail.'**
  String get learnLesson_lion_step5_instruction;

  /// No description provided for @learnLesson_lion_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the legs and tail!'**
  String get learnLesson_lion_step5_practicePrompt;

  /// No description provided for @learnLesson_elephant_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw an Elephant'**
  String get learnLesson_elephant_title;

  /// No description provided for @learnLesson_elephant_description.
  ///
  /// In en, this message translates to:
  /// **'Learn to draw an elephant with its famous big ears and long, wiggly trunk.'**
  String get learnLesson_elephant_description;

  /// No description provided for @learnLesson_elephant_step1_title.
  ///
  /// In en, this message translates to:
  /// **'The head'**
  String get learnLesson_elephant_step1_title;

  /// No description provided for @learnLesson_elephant_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large circle for the head.'**
  String get learnLesson_elephant_step1_instruction;

  /// No description provided for @learnLesson_elephant_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the head!'**
  String get learnLesson_elephant_step1_practicePrompt;

  /// No description provided for @learnLesson_elephant_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Big ears'**
  String get learnLesson_elephant_step2_title;

  /// No description provided for @learnLesson_elephant_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two very large half-circles on the sides of the head.'**
  String get learnLesson_elephant_step2_instruction;

  /// No description provided for @learnLesson_elephant_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the ears!'**
  String get learnLesson_elephant_step2_practicePrompt;

  /// No description provided for @learnLesson_elephant_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Long trunk'**
  String get learnLesson_elephant_step3_title;

  /// No description provided for @learnLesson_elephant_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two long, curved lines coming down from the middle of the face.'**
  String get learnLesson_elephant_step3_instruction;

  /// No description provided for @learnLesson_elephant_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the trunk!'**
  String get learnLesson_elephant_step3_practicePrompt;

  /// No description provided for @learnLesson_elephant_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Huge body'**
  String get learnLesson_elephant_step4_title;

  /// No description provided for @learnLesson_elephant_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a giant oval for the elephant\'s body.'**
  String get learnLesson_elephant_step4_instruction;

  /// No description provided for @learnLesson_elephant_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Try the body!'**
  String get learnLesson_elephant_step4_practicePrompt;

  /// No description provided for @learnLesson_elephant_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Sturdy legs'**
  String get learnLesson_elephant_step5_title;

  /// No description provided for @learnLesson_elephant_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add four big legs to support your elephant.'**
  String get learnLesson_elephant_step5_instruction;

  /// No description provided for @learnLesson_elephant_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the legs!'**
  String get learnLesson_elephant_step5_practicePrompt;

  /// No description provided for @learnLesson_elephant_step6_title.
  ///
  /// In en, this message translates to:
  /// **'Tail and eye'**
  String get learnLesson_elephant_step6_title;

  /// No description provided for @learnLesson_elephant_step6_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish your elephant with a small tail and a friendly eye.'**
  String get learnLesson_elephant_step6_instruction;

  /// No description provided for @learnLesson_elephant_step6_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the tail and eye!'**
  String get learnLesson_elephant_step6_practicePrompt;

  /// No description provided for @learnLesson_tree_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Tree'**
  String get learnLesson_tree_title;

  /// No description provided for @learnLesson_tree_description.
  ///
  /// In en, this message translates to:
  /// **'Draw a tall, strong tree with a thick trunk and many leaves.'**
  String get learnLesson_tree_description;

  /// No description provided for @learnLesson_tree_step1_title.
  ///
  /// In en, this message translates to:
  /// **'The trunk'**
  String get learnLesson_tree_step1_title;

  /// No description provided for @learnLesson_tree_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two tall vertical lines for the trunk.'**
  String get learnLesson_tree_step1_instruction;

  /// No description provided for @learnLesson_tree_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the trunk!'**
  String get learnLesson_tree_step1_practicePrompt;

  /// No description provided for @learnLesson_tree_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Main branches'**
  String get learnLesson_tree_step2_title;

  /// No description provided for @learnLesson_tree_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a few large \"V\" shapes at the top of the trunk.'**
  String get learnLesson_tree_step2_instruction;

  /// No description provided for @learnLesson_tree_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the branches!'**
  String get learnLesson_tree_step2_practicePrompt;

  /// No description provided for @learnLesson_tree_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Tree crown'**
  String get learnLesson_tree_step3_title;

  /// No description provided for @learnLesson_tree_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large, fluffy cloud shape around all the branches.'**
  String get learnLesson_tree_step3_instruction;

  /// No description provided for @learnLesson_tree_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the crown!'**
  String get learnLesson_tree_step3_practicePrompt;

  /// No description provided for @learnLesson_tree_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Apples'**
  String get learnLesson_tree_step4_title;

  /// No description provided for @learnLesson_tree_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add some round red apples to your tree!'**
  String get learnLesson_tree_step4_instruction;

  /// No description provided for @learnLesson_tree_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the apples!'**
  String get learnLesson_tree_step4_practicePrompt;

  /// No description provided for @learnLesson_flower_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Flower'**
  String get learnLesson_flower_title;

  /// No description provided for @learnLesson_flower_description.
  ///
  /// In en, this message translates to:
  /// **'Create a beautiful blooming flower starting with just a simple circle.'**
  String get learnLesson_flower_description;

  /// No description provided for @learnLesson_flower_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Flower center'**
  String get learnLesson_flower_step1_title;

  /// No description provided for @learnLesson_flower_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a small circle in the middle of your page.'**
  String get learnLesson_flower_step1_instruction;

  /// No description provided for @learnLesson_flower_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the center!'**
  String get learnLesson_flower_step1_practicePrompt;

  /// No description provided for @learnLesson_flower_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Petals'**
  String get learnLesson_flower_step2_title;

  /// No description provided for @learnLesson_flower_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw petals all around the center circle.'**
  String get learnLesson_flower_step2_instruction;

  /// No description provided for @learnLesson_flower_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the petals!'**
  String get learnLesson_flower_step2_practicePrompt;

  /// No description provided for @learnLesson_flower_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Stem and leaves'**
  String get learnLesson_flower_step3_title;

  /// No description provided for @learnLesson_flower_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a long, thin line going down and add leaves.'**
  String get learnLesson_flower_step3_instruction;

  /// No description provided for @learnLesson_flower_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the stem and leaves!'**
  String get learnLesson_flower_step3_practicePrompt;

  /// No description provided for @learnLesson_flower_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Ground'**
  String get learnLesson_flower_step4_title;

  /// No description provided for @learnLesson_flower_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add some grass at the bottom for your flower to grow on.'**
  String get learnLesson_flower_step4_instruction;

  /// No description provided for @learnLesson_flower_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the ground!'**
  String get learnLesson_flower_step4_practicePrompt;

  /// No description provided for @learnLesson_sun_lesson_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw the Sun'**
  String get learnLesson_sun_lesson_title;

  /// No description provided for @learnLesson_sun_lesson_description.
  ///
  /// In en, this message translates to:
  /// **'Brighten your day by learning how to draw a shining, happy sun.'**
  String get learnLesson_sun_lesson_description;

  /// No description provided for @learnLesson_sun_lesson_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Sun circle'**
  String get learnLesson_sun_lesson_step1_title;

  /// No description provided for @learnLesson_sun_lesson_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a perfect circle in the middle.'**
  String get learnLesson_sun_lesson_step1_instruction;

  /// No description provided for @learnLesson_sun_lesson_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the circle!'**
  String get learnLesson_sun_lesson_step1_practicePrompt;

  /// No description provided for @learnLesson_sun_lesson_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Sun rays'**
  String get learnLesson_sun_lesson_step2_title;

  /// No description provided for @learnLesson_sun_lesson_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw many straight lines pointing out from the circle.'**
  String get learnLesson_sun_lesson_step2_instruction;

  /// No description provided for @learnLesson_sun_lesson_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the rays!'**
  String get learnLesson_sun_lesson_step2_practicePrompt;

  /// No description provided for @learnLesson_sun_lesson_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Happy face'**
  String get learnLesson_sun_lesson_step3_title;

  /// No description provided for @learnLesson_sun_lesson_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add two eyes and a big smile to your sun.'**
  String get learnLesson_sun_lesson_step3_instruction;

  /// No description provided for @learnLesson_sun_lesson_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the face!'**
  String get learnLesson_sun_lesson_step3_practicePrompt;

  /// No description provided for @learnLesson_sun_lesson_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Cloud companion'**
  String get learnLesson_sun_lesson_step4_title;

  /// No description provided for @learnLesson_sun_lesson_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a fluffy cloud next to your happy sun.'**
  String get learnLesson_sun_lesson_step4_instruction;

  /// No description provided for @learnLesson_sun_lesson_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add a cloud!'**
  String get learnLesson_sun_lesson_step4_practicePrompt;

  /// No description provided for @learnLesson_car_lesson_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Car'**
  String get learnLesson_car_lesson_title;

  /// No description provided for @learnLesson_car_lesson_description.
  ///
  /// In en, this message translates to:
  /// **'From wheels to windows, learn how to draw a cool car ready for the road.'**
  String get learnLesson_car_lesson_description;

  /// No description provided for @learnLesson_car_lesson_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Main body'**
  String get learnLesson_car_lesson_step1_title;

  /// No description provided for @learnLesson_car_lesson_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a long rectangle for the bottom of the car.'**
  String get learnLesson_car_lesson_step1_instruction;

  /// No description provided for @learnLesson_car_lesson_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the body!'**
  String get learnLesson_car_lesson_step1_practicePrompt;

  /// No description provided for @learnLesson_car_lesson_step2_title.
  ///
  /// In en, this message translates to:
  /// **'The roof'**
  String get learnLesson_car_lesson_step2_title;

  /// No description provided for @learnLesson_car_lesson_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw the upper part of the car.'**
  String get learnLesson_car_lesson_step2_instruction;

  /// No description provided for @learnLesson_car_lesson_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the roof!'**
  String get learnLesson_car_lesson_step2_practicePrompt;

  /// No description provided for @learnLesson_car_lesson_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Wheels'**
  String get learnLesson_car_lesson_step3_title;

  /// No description provided for @learnLesson_car_lesson_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two circles at the bottom of the car.'**
  String get learnLesson_car_lesson_step3_instruction;

  /// No description provided for @learnLesson_car_lesson_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the wheels!'**
  String get learnLesson_car_lesson_step3_practicePrompt;

  /// No description provided for @learnLesson_car_lesson_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get learnLesson_car_lesson_step4_title;

  /// No description provided for @learnLesson_car_lesson_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add a large window and a bright headlight!'**
  String get learnLesson_car_lesson_step4_instruction;

  /// No description provided for @learnLesson_car_lesson_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the details!'**
  String get learnLesson_car_lesson_step4_practicePrompt;

  /// No description provided for @learnLesson_rocket_lesson_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Rocket'**
  String get learnLesson_rocket_lesson_title;

  /// No description provided for @learnLesson_rocket_lesson_description.
  ///
  /// In en, this message translates to:
  /// **'Blast off! Learn to draw a powerful rocket ship heading for the stars.'**
  String get learnLesson_rocket_lesson_description;

  /// No description provided for @learnLesson_rocket_lesson_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Rocket body'**
  String get learnLesson_rocket_lesson_step1_title;

  /// No description provided for @learnLesson_rocket_lesson_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a tall, thin rectangle standing up.'**
  String get learnLesson_rocket_lesson_step1_instruction;

  /// No description provided for @learnLesson_rocket_lesson_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the body!'**
  String get learnLesson_rocket_lesson_step1_practicePrompt;

  /// No description provided for @learnLesson_rocket_lesson_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Nose and fins'**
  String get learnLesson_rocket_lesson_step2_title;

  /// No description provided for @learnLesson_rocket_lesson_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add the cone on top and the fins at the bottom.'**
  String get learnLesson_rocket_lesson_step2_instruction;

  /// No description provided for @learnLesson_rocket_lesson_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the nose and fins!'**
  String get learnLesson_rocket_lesson_step2_practicePrompt;

  /// No description provided for @learnLesson_rocket_lesson_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Details and fire'**
  String get learnLesson_rocket_lesson_step3_title;

  /// No description provided for @learnLesson_rocket_lesson_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add the window and the fire coming out of the engine.'**
  String get learnLesson_rocket_lesson_step3_instruction;

  /// No description provided for @learnLesson_rocket_lesson_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the details!'**
  String get learnLesson_rocket_lesson_step3_practicePrompt;

  /// No description provided for @learnLesson_rocket_lesson_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get learnLesson_rocket_lesson_step4_title;

  /// No description provided for @learnLesson_rocket_lesson_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw some bright stars around your rocket!'**
  String get learnLesson_rocket_lesson_step4_instruction;

  /// No description provided for @learnLesson_rocket_lesson_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add some stars!'**
  String get learnLesson_rocket_lesson_step4_practicePrompt;

  /// No description provided for @learnLesson_boat_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Boat'**
  String get learnLesson_boat_title;

  /// No description provided for @learnLesson_boat_description.
  ///
  /// In en, this message translates to:
  /// **'Set sail by learning how to draw a classic sailboat on the ocean waves.'**
  String get learnLesson_boat_description;

  /// No description provided for @learnLesson_boat_step1_title.
  ///
  /// In en, this message translates to:
  /// **'The hull'**
  String get learnLesson_boat_step1_title;

  /// No description provided for @learnLesson_boat_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw the bottom of the boat.'**
  String get learnLesson_boat_step1_instruction;

  /// No description provided for @learnLesson_boat_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the hull!'**
  String get learnLesson_boat_step1_practicePrompt;

  /// No description provided for @learnLesson_boat_step2_title.
  ///
  /// In en, this message translates to:
  /// **'The deck'**
  String get learnLesson_boat_step2_title;

  /// No description provided for @learnLesson_boat_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add the top flat part of the boat.'**
  String get learnLesson_boat_step2_instruction;

  /// No description provided for @learnLesson_boat_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the deck!'**
  String get learnLesson_boat_step2_practicePrompt;

  /// No description provided for @learnLesson_boat_step3_title.
  ///
  /// In en, this message translates to:
  /// **'The mast and sail'**
  String get learnLesson_boat_step3_title;

  /// No description provided for @learnLesson_boat_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a tall mast and a big sail.'**
  String get learnLesson_boat_step3_instruction;

  /// No description provided for @learnLesson_boat_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the mast and sail!'**
  String get learnLesson_boat_step3_practicePrompt;

  /// No description provided for @learnLesson_boat_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Details and waves'**
  String get learnLesson_boat_step4_title;

  /// No description provided for @learnLesson_boat_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add a window to the boat and some waves in the water!'**
  String get learnLesson_boat_step4_instruction;

  /// No description provided for @learnLesson_boat_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the details!'**
  String get learnLesson_boat_step4_practicePrompt;

  /// No description provided for @learnLesson_monkey_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Monkey'**
  String get learnLesson_monkey_title;

  /// No description provided for @learnLesson_monkey_description.
  ///
  /// In en, this message translates to:
  /// **'Draw a playful monkey with big ears and a long, curly tail.'**
  String get learnLesson_monkey_description;

  /// No description provided for @learnLesson_monkey_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Draw the head'**
  String get learnLesson_monkey_step1_title;

  /// No description provided for @learnLesson_monkey_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large circle for the monkey\'s head.'**
  String get learnLesson_monkey_step1_instruction;

  /// No description provided for @learnLesson_monkey_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the head!'**
  String get learnLesson_monkey_step1_practicePrompt;

  /// No description provided for @learnLesson_monkey_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Big ears'**
  String get learnLesson_monkey_step2_title;

  /// No description provided for @learnLesson_monkey_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two large semi-circles on the sides for ears.'**
  String get learnLesson_monkey_step2_instruction;

  /// No description provided for @learnLesson_monkey_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the ears!'**
  String get learnLesson_monkey_step2_practicePrompt;

  /// No description provided for @learnLesson_monkey_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Face shape'**
  String get learnLesson_monkey_step3_title;

  /// No description provided for @learnLesson_monkey_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a heart-like shape inside the circle for the face.'**
  String get learnLesson_monkey_step3_instruction;

  /// No description provided for @learnLesson_monkey_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the face shape!'**
  String get learnLesson_monkey_step3_practicePrompt;

  /// No description provided for @learnLesson_monkey_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Face details'**
  String get learnLesson_monkey_step4_title;

  /// No description provided for @learnLesson_monkey_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add two eyes and a little nose with a smile.'**
  String get learnLesson_monkey_step4_instruction;

  /// No description provided for @learnLesson_monkey_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the face!'**
  String get learnLesson_monkey_step4_practicePrompt;

  /// No description provided for @learnLesson_monkey_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Round body'**
  String get learnLesson_monkey_step5_title;

  /// No description provided for @learnLesson_monkey_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large oval under the head for the monkey\'s tummy.'**
  String get learnLesson_monkey_step5_instruction;

  /// No description provided for @learnLesson_monkey_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the body!'**
  String get learnLesson_monkey_step5_practicePrompt;

  /// No description provided for @learnLesson_monkey_step6_title.
  ///
  /// In en, this message translates to:
  /// **'Curly tail'**
  String get learnLesson_monkey_step6_title;

  /// No description provided for @learnLesson_monkey_step6_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish with a long, curly line for the monkey\'s tail.'**
  String get learnLesson_monkey_step6_instruction;

  /// No description provided for @learnLesson_monkey_step6_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the tail!'**
  String get learnLesson_monkey_step6_practicePrompt;

  /// No description provided for @learnLesson_fish_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Fish'**
  String get learnLesson_fish_title;

  /// No description provided for @learnLesson_fish_description.
  ///
  /// In en, this message translates to:
  /// **'Create a happy fish swimming in the sea with simple curves.'**
  String get learnLesson_fish_description;

  /// No description provided for @learnLesson_fish_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Fishy body'**
  String get learnLesson_fish_step1_title;

  /// No description provided for @learnLesson_fish_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a wide, football shape for the fish\'s body.'**
  String get learnLesson_fish_step1_instruction;

  /// No description provided for @learnLesson_fish_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the body!'**
  String get learnLesson_fish_step1_practicePrompt;

  /// No description provided for @learnLesson_fish_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Swishy tail'**
  String get learnLesson_fish_step2_title;

  /// No description provided for @learnLesson_fish_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a triangle at the back for a swishy tail.'**
  String get learnLesson_fish_step2_instruction;

  /// No description provided for @learnLesson_fish_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the tail!'**
  String get learnLesson_fish_step2_practicePrompt;

  /// No description provided for @learnLesson_fish_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Fins'**
  String get learnLesson_fish_step3_title;

  /// No description provided for @learnLesson_fish_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add two small triangles on the top and bottom for fins.'**
  String get learnLesson_fish_step3_instruction;

  /// No description provided for @learnLesson_fish_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the fins!'**
  String get learnLesson_fish_step3_practicePrompt;

  /// No description provided for @learnLesson_fish_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Round eye'**
  String get learnLesson_fish_step4_title;

  /// No description provided for @learnLesson_fish_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add a little circle for the fish\'s eye.'**
  String get learnLesson_fish_step4_instruction;

  /// No description provided for @learnLesson_fish_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the eye!'**
  String get learnLesson_fish_step4_practicePrompt;

  /// No description provided for @learnLesson_fish_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Bubbles'**
  String get learnLesson_fish_step5_title;

  /// No description provided for @learnLesson_fish_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add some happy bubbles in front of your fish!'**
  String get learnLesson_fish_step5_instruction;

  /// No description provided for @learnLesson_fish_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw some bubbles!'**
  String get learnLesson_fish_step5_practicePrompt;

  /// No description provided for @learnLesson_bird_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Bird'**
  String get learnLesson_bird_title;

  /// No description provided for @learnLesson_bird_description.
  ///
  /// In en, this message translates to:
  /// **'Learn to draw a cute little bird perched and ready to sing.'**
  String get learnLesson_bird_description;

  /// No description provided for @learnLesson_bird_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Bird body'**
  String get learnLesson_bird_step1_title;

  /// No description provided for @learnLesson_bird_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a nice round oval for the bird\'s body.'**
  String get learnLesson_bird_step1_instruction;

  /// No description provided for @learnLesson_bird_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the body!'**
  String get learnLesson_bird_step1_practicePrompt;

  /// No description provided for @learnLesson_bird_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Pointy beak'**
  String get learnLesson_bird_step2_title;

  /// No description provided for @learnLesson_bird_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a little triangle on the side for the beak.'**
  String get learnLesson_bird_step2_instruction;

  /// No description provided for @learnLesson_bird_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the beak!'**
  String get learnLesson_bird_step2_practicePrompt;

  /// No description provided for @learnLesson_bird_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Folded wing'**
  String get learnLesson_bird_step3_title;

  /// No description provided for @learnLesson_bird_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a smaller curve inside for the bird\'s wing.'**
  String get learnLesson_bird_step3_instruction;

  /// No description provided for @learnLesson_bird_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the wing!'**
  String get learnLesson_bird_step3_practicePrompt;

  /// No description provided for @learnLesson_bird_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Little tail'**
  String get learnLesson_bird_step4_title;

  /// No description provided for @learnLesson_bird_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add a few lines at the back for the tail feathers.'**
  String get learnLesson_bird_step4_instruction;

  /// No description provided for @learnLesson_bird_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the tail!'**
  String get learnLesson_bird_step4_practicePrompt;

  /// No description provided for @learnLesson_bird_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Birdy legs'**
  String get learnLesson_bird_step5_title;

  /// No description provided for @learnLesson_bird_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish with two little lines for legs.'**
  String get learnLesson_bird_step5_instruction;

  /// No description provided for @learnLesson_bird_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the legs!'**
  String get learnLesson_bird_step5_practicePrompt;

  /// No description provided for @learnLesson_bunny_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Bunny'**
  String get learnLesson_bunny_title;

  /// No description provided for @learnLesson_bunny_description.
  ///
  /// In en, this message translates to:
  /// **'Draw a soft bunny with long ears and a fluffy tail.'**
  String get learnLesson_bunny_description;

  /// No description provided for @learnLesson_bunny_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Bunny head'**
  String get learnLesson_bunny_step1_title;

  /// No description provided for @learnLesson_bunny_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a medium circle for the bunny\'s head.'**
  String get learnLesson_bunny_step1_instruction;

  /// No description provided for @learnLesson_bunny_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the head!'**
  String get learnLesson_bunny_step1_practicePrompt;

  /// No description provided for @learnLesson_bunny_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Long ears'**
  String get learnLesson_bunny_step2_title;

  /// No description provided for @learnLesson_bunny_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two very long ovals on top for ears.'**
  String get learnLesson_bunny_step2_instruction;

  /// No description provided for @learnLesson_bunny_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the ears!'**
  String get learnLesson_bunny_step2_practicePrompt;

  /// No description provided for @learnLesson_bunny_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Bunny face'**
  String get learnLesson_bunny_step3_title;

  /// No description provided for @learnLesson_bunny_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add eyes, a little nose, and some whiskers!'**
  String get learnLesson_bunny_step3_instruction;

  /// No description provided for @learnLesson_bunny_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the face!'**
  String get learnLesson_bunny_step3_practicePrompt;

  /// No description provided for @learnLesson_bunny_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Big body'**
  String get learnLesson_bunny_step4_title;

  /// No description provided for @learnLesson_bunny_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a larger oval attached to the head for the bunny\'s body.'**
  String get learnLesson_bunny_step4_instruction;

  /// No description provided for @learnLesson_bunny_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the body!'**
  String get learnLesson_bunny_step4_practicePrompt;

  /// No description provided for @learnLesson_bunny_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Fluffy tail'**
  String get learnLesson_bunny_step5_title;

  /// No description provided for @learnLesson_bunny_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish with a small, round fluffy tail!'**
  String get learnLesson_bunny_step5_instruction;

  /// No description provided for @learnLesson_bunny_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the tail!'**
  String get learnLesson_bunny_step5_practicePrompt;

  /// No description provided for @learnLesson_frog_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Frog'**
  String get learnLesson_frog_title;

  /// No description provided for @learnLesson_frog_description.
  ///
  /// In en, this message translates to:
  /// **'Draw a happy frog ready to hop into a pond.'**
  String get learnLesson_frog_description;

  /// No description provided for @learnLesson_frog_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Wide head'**
  String get learnLesson_frog_step1_title;

  /// No description provided for @learnLesson_frog_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a wide oval for the frog\'s head.'**
  String get learnLesson_frog_step1_instruction;

  /// No description provided for @learnLesson_frog_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the head!'**
  String get learnLesson_frog_step1_practicePrompt;

  /// No description provided for @learnLesson_frog_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Bumpy eyes'**
  String get learnLesson_frog_step2_title;

  /// No description provided for @learnLesson_frog_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two big circles on top for peeking eyes.'**
  String get learnLesson_frog_step2_instruction;

  /// No description provided for @learnLesson_frog_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the eyes!'**
  String get learnLesson_frog_step2_practicePrompt;

  /// No description provided for @learnLesson_frog_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Wide mouth'**
  String get learnLesson_frog_step3_title;

  /// No description provided for @learnLesson_frog_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a big, happy curved line for the mouth.'**
  String get learnLesson_frog_step3_instruction;

  /// No description provided for @learnLesson_frog_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the mouth!'**
  String get learnLesson_frog_step3_practicePrompt;

  /// No description provided for @learnLesson_frog_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Front legs'**
  String get learnLesson_frog_step4_title;

  /// No description provided for @learnLesson_frog_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two straight legs coming down from the head.'**
  String get learnLesson_frog_step4_instruction;

  /// No description provided for @learnLesson_frog_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add front legs!'**
  String get learnLesson_frog_step4_practicePrompt;

  /// No description provided for @learnLesson_frog_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Hopping legs'**
  String get learnLesson_frog_step5_title;

  /// No description provided for @learnLesson_frog_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish with big, powerful back legs for hopping!'**
  String get learnLesson_frog_step5_instruction;

  /// No description provided for @learnLesson_frog_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add back legs!'**
  String get learnLesson_frog_step5_practicePrompt;

  /// No description provided for @learnLesson_ladybug_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Ladybug'**
  String get learnLesson_ladybug_title;

  /// No description provided for @learnLesson_ladybug_description.
  ///
  /// In en, this message translates to:
  /// **'Draw a cute little ladybug with its famous lucky spots.'**
  String get learnLesson_ladybug_description;

  /// No description provided for @learnLesson_ladybug_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Round body'**
  String get learnLesson_ladybug_step1_title;

  /// No description provided for @learnLesson_ladybug_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large circle for the ladybug\'s body.'**
  String get learnLesson_ladybug_step1_instruction;

  /// No description provided for @learnLesson_ladybug_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the body!'**
  String get learnLesson_ladybug_step1_practicePrompt;

  /// No description provided for @learnLesson_ladybug_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Little head'**
  String get learnLesson_ladybug_step2_title;

  /// No description provided for @learnLesson_ladybug_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a small semi-circle at the top for the head.'**
  String get learnLesson_ladybug_step2_instruction;

  /// No description provided for @learnLesson_ladybug_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the head!'**
  String get learnLesson_ladybug_step2_practicePrompt;

  /// No description provided for @learnLesson_ladybug_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Middle line'**
  String get learnLesson_ladybug_step3_title;

  /// No description provided for @learnLesson_ladybug_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a straight line down the middle for the wings.'**
  String get learnLesson_ladybug_step3_instruction;

  /// No description provided for @learnLesson_ladybug_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the line!'**
  String get learnLesson_ladybug_step3_practicePrompt;

  /// No description provided for @learnLesson_ladybug_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Lucky spots'**
  String get learnLesson_ladybug_step4_title;

  /// No description provided for @learnLesson_ladybug_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add some small circles on the wings for spots.'**
  String get learnLesson_ladybug_step4_instruction;

  /// No description provided for @learnLesson_ladybug_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the spots!'**
  String get learnLesson_ladybug_step4_practicePrompt;

  /// No description provided for @learnLesson_ladybug_step5_title.
  ///
  /// In en, this message translates to:
  /// **'Crawly legs'**
  String get learnLesson_ladybug_step5_title;

  /// No description provided for @learnLesson_ladybug_step5_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish with six little legs on the sides.'**
  String get learnLesson_ladybug_step5_instruction;

  /// No description provided for @learnLesson_ladybug_step5_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the legs!'**
  String get learnLesson_ladybug_step5_practicePrompt;

  /// No description provided for @learnLesson_cherries_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw Cherries'**
  String get learnLesson_cherries_title;

  /// No description provided for @learnLesson_cherries_description.
  ///
  /// In en, this message translates to:
  /// **'Draw a pair of sweet red cherries hanging from a stem.'**
  String get learnLesson_cherries_description;

  /// No description provided for @learnLesson_cherries_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Two circles'**
  String get learnLesson_cherries_step1_title;

  /// No description provided for @learnLesson_cherries_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two round circles next to each other.'**
  String get learnLesson_cherries_step1_instruction;

  /// No description provided for @learnLesson_cherries_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the cherries!'**
  String get learnLesson_cherries_step1_practicePrompt;

  /// No description provided for @learnLesson_cherries_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Long stems'**
  String get learnLesson_cherries_step2_title;

  /// No description provided for @learnLesson_cherries_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two long lines that meet at the top.'**
  String get learnLesson_cherries_step2_instruction;

  /// No description provided for @learnLesson_cherries_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the stems!'**
  String get learnLesson_cherries_step2_practicePrompt;

  /// No description provided for @learnLesson_cherries_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Big leaf'**
  String get learnLesson_cherries_step3_title;

  /// No description provided for @learnLesson_cherries_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish with a green leaf at the top of the stems.'**
  String get learnLesson_cherries_step3_instruction;

  /// No description provided for @learnLesson_cherries_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the leaf!'**
  String get learnLesson_cherries_step3_practicePrompt;

  /// No description provided for @learnLesson_moon_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw the Moon'**
  String get learnLesson_moon_title;

  /// No description provided for @learnLesson_moon_description.
  ///
  /// In en, this message translates to:
  /// **'Draw a peaceful crescent moon watching over the night.'**
  String get learnLesson_moon_description;

  /// No description provided for @learnLesson_moon_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Moon shape'**
  String get learnLesson_moon_step1_title;

  /// No description provided for @learnLesson_moon_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a large \"C\" shape for the moon.'**
  String get learnLesson_moon_step1_instruction;

  /// No description provided for @learnLesson_moon_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the moon!'**
  String get learnLesson_moon_step1_practicePrompt;

  /// No description provided for @learnLesson_moon_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Sleeping face'**
  String get learnLesson_moon_step2_title;

  /// No description provided for @learnLesson_moon_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add a little eye and a gentle smile.'**
  String get learnLesson_moon_step2_instruction;

  /// No description provided for @learnLesson_moon_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Draw the face!'**
  String get learnLesson_moon_step2_practicePrompt;

  /// No description provided for @learnLesson_moon_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Twinkling stars'**
  String get learnLesson_moon_step3_title;

  /// No description provided for @learnLesson_moon_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw some tiny stars around the moon.'**
  String get learnLesson_moon_step3_instruction;

  /// No description provided for @learnLesson_moon_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the stars!'**
  String get learnLesson_moon_step3_practicePrompt;

  /// No description provided for @learnLesson_balloon_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Balloon'**
  String get learnLesson_balloon_title;

  /// No description provided for @learnLesson_balloon_description.
  ///
  /// In en, this message translates to:
  /// **'Draw a colorful hot air balloon floating high in the sky.'**
  String get learnLesson_balloon_description;

  /// No description provided for @learnLesson_balloon_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Large balloon'**
  String get learnLesson_balloon_step1_title;

  /// No description provided for @learnLesson_balloon_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a big, upside-down lightbulb shape.'**
  String get learnLesson_balloon_step1_instruction;

  /// No description provided for @learnLesson_balloon_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the balloon!'**
  String get learnLesson_balloon_step1_practicePrompt;

  /// No description provided for @learnLesson_balloon_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Connecting lines'**
  String get learnLesson_balloon_step2_title;

  /// No description provided for @learnLesson_balloon_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw four lines coming down from the balloon.'**
  String get learnLesson_balloon_step2_instruction;

  /// No description provided for @learnLesson_balloon_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the lines!'**
  String get learnLesson_balloon_step2_practicePrompt;

  /// No description provided for @learnLesson_balloon_step3_title.
  ///
  /// In en, this message translates to:
  /// **'The basket'**
  String get learnLesson_balloon_step3_title;

  /// No description provided for @learnLesson_balloon_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw a square basket at the bottom of the lines.'**
  String get learnLesson_balloon_step3_instruction;

  /// No description provided for @learnLesson_balloon_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the basket!'**
  String get learnLesson_balloon_step3_practicePrompt;

  /// No description provided for @learnLesson_balloon_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Balloon pattern'**
  String get learnLesson_balloon_step4_title;

  /// No description provided for @learnLesson_balloon_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish with some stripes or patterns on the balloon.'**
  String get learnLesson_balloon_step4_instruction;

  /// No description provided for @learnLesson_balloon_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add patterns!'**
  String get learnLesson_balloon_step4_practicePrompt;

  /// No description provided for @learnLesson_bicycle_title.
  ///
  /// In en, this message translates to:
  /// **'How to Draw a Bicycle'**
  String get learnLesson_bicycle_title;

  /// No description provided for @learnLesson_bicycle_description.
  ///
  /// In en, this message translates to:
  /// **'Learn to draw a bicycle with two round wheels and a strong frame.'**
  String get learnLesson_bicycle_description;

  /// No description provided for @learnLesson_bicycle_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Two wheels'**
  String get learnLesson_bicycle_step1_title;

  /// No description provided for @learnLesson_bicycle_step1_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw two round circles for the wheels.'**
  String get learnLesson_bicycle_step1_instruction;

  /// No description provided for @learnLesson_bicycle_step1_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the wheels!'**
  String get learnLesson_bicycle_step1_practicePrompt;

  /// No description provided for @learnLesson_bicycle_step2_title.
  ///
  /// In en, this message translates to:
  /// **'The frame'**
  String get learnLesson_bicycle_step2_title;

  /// No description provided for @learnLesson_bicycle_step2_instruction.
  ///
  /// In en, this message translates to:
  /// **'Draw triangles connecting the wheels for the frame.'**
  String get learnLesson_bicycle_step2_instruction;

  /// No description provided for @learnLesson_bicycle_step2_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the frame!'**
  String get learnLesson_bicycle_step2_practicePrompt;

  /// No description provided for @learnLesson_bicycle_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Handlebars'**
  String get learnLesson_bicycle_step3_title;

  /// No description provided for @learnLesson_bicycle_step3_instruction.
  ///
  /// In en, this message translates to:
  /// **'Add a T-shape at the front for steering.'**
  String get learnLesson_bicycle_step3_instruction;

  /// No description provided for @learnLesson_bicycle_step3_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add handlebars!'**
  String get learnLesson_bicycle_step3_practicePrompt;

  /// No description provided for @learnLesson_bicycle_step4_title.
  ///
  /// In en, this message translates to:
  /// **'The seat'**
  String get learnLesson_bicycle_step4_title;

  /// No description provided for @learnLesson_bicycle_step4_instruction.
  ///
  /// In en, this message translates to:
  /// **'Finish with a small triangle on top for the seat.'**
  String get learnLesson_bicycle_step4_instruction;

  /// No description provided for @learnLesson_bicycle_step4_practicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Add the seat!'**
  String get learnLesson_bicycle_step4_practicePrompt;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'pt'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
