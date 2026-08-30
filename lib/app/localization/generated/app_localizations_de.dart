// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Kids Artist Studio';

  @override
  String get navStudio => 'Studio';

  @override
  String get navDraw => 'Zeichnen';

  @override
  String get navColoring => 'Ausmalen';

  @override
  String get navLearn => 'Lernen';

  @override
  String get navGallery => 'Galerie';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get studioHeroTitle => 'Kids Artist Studio';

  @override
  String get studioHeroSubtitle => 'Lass uns etwas Tolles erschaffen!';

  @override
  String get studioHeroBody => 'Zeichne, lerne und entdecke deine Kreativität.';

  @override
  String get studioQuickActionsTitle => 'Schnellaktionen';

  @override
  String get studioRecentWorkTitle => 'Letzte Arbeiten';

  @override
  String get studioViewGallery => 'Galerie ansehen';

  @override
  String get studioEmptyStateTitle => 'Noch keine Meisterwerke';

  @override
  String get studioEmptyStateSubtitle =>
      'Dein nächstes großes Kunstwerk beginnt hier.';

  @override
  String get studioStartDrawing => 'Zeichnen starten';

  @override
  String get studioLoading => 'Dein Studio wird geladen...';

  @override
  String get studioErrorTitle => 'Studio laden fehlgeschlagen';

  @override
  String get drawCreativeCanvas => 'Kreative Leinwand';

  @override
  String get drawSectionCreate => 'ERSTELLEN';

  @override
  String get drawSectionActions => 'AKTIONEN';

  @override
  String get drawToolBrush => 'Pinsel';

  @override
  String get drawToolEraser => 'Radierer';

  @override
  String get drawToolShapes => 'Formen';

  @override
  String get drawToolStamps => 'Stempel';

  @override
  String get drawToolStickers => 'Aufkleber';

  @override
  String get drawToolFill => 'Füllen';

  @override
  String get drawToolText => 'Text';

  @override
  String get drawActionCanvas => 'Leinwand';

  @override
  String get drawActionUndo => 'Rückgängig';

  @override
  String get drawActionRedo => 'Wiederholen';

  @override
  String get drawActionSave => 'Speichern';

  @override
  String get drawActionDelete => 'Löschen';

  @override
  String drawOptions(String tool) {
    return '$tool-Optionen';
  }

  @override
  String drawSelectedFeedback(String tool) {
    return '$tool ausgewählt';
  }

  @override
  String get drawSaveDialogTitle => 'Änderungen speichern?';

  @override
  String get drawSaveDialogMessage =>
      'Möchtest du die Originalzeichnung aktualisieren oder eine neue Kopie erstellen?';

  @override
  String get drawSaveDialogUpdate => 'Zeichnung aktualisieren';

  @override
  String get drawSaveDialogCreateCopy => 'Kopie erstellen';

  @override
  String get drawClearDialogTitle => 'Aktuelle Zeichnung verwerfen?';

  @override
  String get drawClearDialogMessage =>
      'Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get drawClearDialogConfirm => 'Verwerfen';

  @override
  String get drawStatusSaving => 'Speichern...';

  @override
  String get drawStatusUnsaved => 'Nicht gespeichert';

  @override
  String get drawStatusSaved => 'Gespeichert';

  @override
  String get drawStatusError => 'Fehler beim Speichern';

  @override
  String get drawTextHint => 'Etwas eingeben...';

  @override
  String get drawTextBold => 'Fett';

  @override
  String get drawSizeSmall => 'Klein';

  @override
  String get drawSizeMedium => 'Mittel';

  @override
  String get drawSizeLarge => 'Groß';

  @override
  String get drawSizeXLarge => 'Extra groß';

  @override
  String get drawCustomColorTitle => 'Eigene Farbe';

  @override
  String get coloringTitle => 'Ausmalen';

  @override
  String get coloringPages => 'Ausmalbilder';

  @override
  String get coloringChooseColor => 'Farbe wählen';

  @override
  String get coloringReset => 'Zurücksetzen';

  @override
  String get coloringErrorLoad => 'Fehler beim Laden der Seite';

  @override
  String get coloringExit => 'Verlassen';

  @override
  String get coloringHeroBody => 'Wähle ein Bild zum Ausmalen!';

  @override
  String get coloringCategoryAll => 'Alle';

  @override
  String get coloringComingSoon => 'Weitere Ausmal-Abenteuer kommen bald';

  @override
  String get coloringEmptyCategory => 'Diese Kategorie hat noch keine Bilder.';

  @override
  String get learnHeroTitle => 'Zeichnen lernen';

  @override
  String get learnHeroSubtitle =>
      'Spaßige Schritt-für-Schritt-Lektionen für Kinder!';

  @override
  String get learnSectionContinue => 'Weiterlernen';

  @override
  String get learnSectionYourLearning => 'Dein Lernerfolg';

  @override
  String get learnSectionCategories => 'Kategorie wählen';

  @override
  String get learnStatusCompleted => 'Abgeschlossen';

  @override
  String get learnStatusInProgress => 'In Bearbeitung';

  @override
  String learnProgressStep(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get learnEmptyCategories => 'Keine Kategorien gefunden';

  @override
  String get learnLoading => 'Lektionen werden geladen...';

  @override
  String get galleryTitle => 'Galerie';

  @override
  String galleryArtworkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kunstwerke',
      one: '1 Kunstwerk',
    );
    return '$_temp0';
  }

  @override
  String get galleryEmptyTitle => 'Noch keine Kunstwerke';

  @override
  String get galleryEmptySubtitle =>
      'Deine gespeicherten Kreationen werden hier angezeigt.';

  @override
  String get galleryCreateFirst => 'Erste Zeichnung erstellen';

  @override
  String get galleryLoading => 'Galerie wird geladen...';

  @override
  String get galleryErrorTitle => 'Galerie laden fehlgeschlagen';

  @override
  String get galleryDeleteConfirmTitle => 'Kunstwerk löschen?';

  @override
  String get galleryDeleteConfirmMessage =>
      'Bist du sicher, dass du dieses Kunstwerk löschen möchtest? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get galleryDeleteConfirmAction => 'Löschen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsSectionAppearance => 'Aussehen';

  @override
  String get settingsSectionLanguage => 'Sprache';

  @override
  String get settingsSectionSound => 'Töne & Feedback';

  @override
  String get settingsSectionData => 'Daten';

  @override
  String get settingsSectionInfo => 'Informationen';

  @override
  String get settingsThemeTitle => 'Design';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsLanguageTitle => 'Sprache';

  @override
  String get settingsLanguageSubtitle => 'Wähle deine bevorzugte Sprache';

  @override
  String get settingsSoundTitle => 'Soundeffekte';

  @override
  String get settingsSoundSubtitle => 'Süße Töne beim Zeichnen abspielen';

  @override
  String get settingsHapticsTitle => 'Haptisches Feedback';

  @override
  String get settingsHapticsSubtitle => 'Spüre die Werkzeuge beim Zeichnen';

  @override
  String get settingsResetTitle => 'Alle Daten zurücksetzen';

  @override
  String get settingsResetSubtitle =>
      'Standards wiederherstellen und Fortschritt löschen';

  @override
  String get settingsResetDialogTitle => 'Einstellungen zurücksetzen?';

  @override
  String get settingsResetDialogMessage =>
      'Dies setzt alle Einstellungen auf ihre Standardwerte zurück. Deine Kunstwerke werden nicht gelöscht.';

  @override
  String get settingsResetConfirm => 'Zurücksetzen';

  @override
  String get settingsResetSuccess => 'Einstellungen erfolgreich zurückgesetzt';

  @override
  String get settingsLoading => 'Einstellungen werden geladen...';

  @override
  String get settingsErrorTitle => 'Laden fehlgeschlagen';

  @override
  String get settingsErrorMessage => 'Etwas ist schiefgelaufen';

  @override
  String get settingsErrorRetry => 'Wiederholen';

  @override
  String get settingsVersionTitle => 'Version';

  @override
  String get settingsPlatformTitle => 'Plattform';

  @override
  String get settingsSectionAbout => 'Über / Mehr';

  @override
  String get settingsSimilarAppsTitle => 'Ähnliche Apps';

  @override
  String get settingsSimilarAppsSubtitle =>
      'Entdecke eine weitere kreative App für Kinder.';

  @override
  String get settingsMoreAppsTitle => 'Weitere Apps von MNC Developer';

  @override
  String get settingsMoreAppsSubtitle =>
      'Entdecke weitere Apps des Entwicklers.';

  @override
  String get settingsQuestionsTitle => 'Fragen oder Anregungen?';

  @override
  String get settingsQuestionsSubtitle =>
      'Wir würden uns freuen, von dir zu hören.';

  @override
  String get rateUsTitle => 'Gefällt dir Kids Artist Studio?';

  @override
  String get rateUsMessage =>
      'Wir hoffen, du hast viel Spaß beim Erschaffen! Wenn dir die App gefällt, würden wir uns freuen, deine Meinung zu hören.';

  @override
  String get rateUsAction => 'Bewerten';

  @override
  String get rateUsNotNow => 'Nicht jetzt';

  @override
  String get rateUsSimilarApps => 'Ähnliche Apps';

  @override
  String get drawStickerLockedTitle => 'Ferien-Sticker';

  @override
  String get drawStickerLockedMessage =>
      'Diese Sticker sind zur Zeit gesperrt.';

  @override
  String get drawSaveDrawingTitle => 'Möchtest du dein Bild speichern?';

  @override
  String get drawSaveChangesTitle => 'Möchtest du deine Änderungen speichern?';

  @override
  String get drawUpdateAction => 'Aktualisieren';

  @override
  String get drawSaveAsNewAction => 'Als neu speichern';

  @override
  String get drawDiscardDrawingTitle => 'Dieses Bild löschen?';

  @override
  String get drawDiscardDrawingMessage => 'Deine Änderungen gehen verloren.';

  @override
  String get drawKeepEditing => 'Weiter malen';

  @override
  String get drawDiscard => 'Löschen';

  @override
  String get parentalGateTitle => 'Elternbereich';

  @override
  String get parentalGateMessage =>
      'Bitte löse diese Rechenaufgabe, um fortzufahren.';

  @override
  String parentalGateQuestion(int a, int b) {
    return 'Was ist $a + $b?';
  }

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonContinue => 'Weiter';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonReset => 'Zurücksetzen';

  @override
  String get commonClear => 'Leeren';

  @override
  String get commonDone => 'Fertig';

  @override
  String get commonCreate => 'Erstellen';

  @override
  String get commonStart => 'Starten';

  @override
  String get commonFinish => 'Beenden';

  @override
  String get commonRetry => 'Wiederholen';

  @override
  String get commonApply => 'Anwenden';

  @override
  String get commonDiscard => 'Verwerfen';

  @override
  String get commonErrorOccurred => 'Ein Fehler ist aufgetreten';

  @override
  String get commonTryAgain => 'Versuch es noch einmal!';

  @override
  String get commonCouldNotOpenLink => 'Link konnte nicht geöffnet werden';

  @override
  String get exportSave => 'Bild speichern';

  @override
  String get exportShare => 'Teilen';

  @override
  String get exportSuccess => 'Bild gespeichert!';

  @override
  String get exportError => 'Export fehlgeschlagen';

  @override
  String get exitTitle => 'Kids Artist Studio verlassen?';

  @override
  String get exitMessage =>
      'Bist du sicher, dass du die App schließen möchtest?';

  @override
  String get exitStay => 'Bleiben';

  @override
  String get exitAction => 'Verlassen';

  @override
  String get languageSystemDefault => 'Systemstandard';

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
  String get onboardingWelcomeTitle => 'Willkommen bei Kids Artist Studio!';

  @override
  String get onboardingWelcomeSubtitle =>
      'Ein spielerischer Ort zum Zeichnen, Malen und Lernen – gemacht für neugierige kleine Künstler.';

  @override
  String get onboardingCreateTitle => 'Lass uns was malen!';

  @override
  String get onboardingCreateSubtitle =>
      'Nutze Pinsel, Farben, Formen, Aufkleber und mehr, um deine Ideen in Kunst zu verwandeln.';

  @override
  String get onboardingDrawTitle => 'Malen. Zeichnen. Erschaffen.';

  @override
  String get onboardingDrawSubtitle =>
      'Beginne mit einer leeren Leinwand, entdecke kreative Werkzeuge und gestalte jedes Bild nach deinem Geschmack.';

  @override
  String get onboardingLearnTitle => 'Lerne etwas Neues!';

  @override
  String get onboardingLearnSubtitle =>
      'Folge tollen Schritt-für-Schritt-Lektionen und lerne spielend einfach zeichnen.';

  @override
  String get onboardingFinishAction => 'Lass uns anfangen!';

  @override
  String get onboardingSkipAction => 'Überspringen';

  @override
  String get onboardingNextAction => 'Weiter';

  @override
  String get onboardingBackAction => 'Zurück';

  @override
  String get learnOverviewTitle => 'Das lernst du heute';

  @override
  String get learnDifficultyEasy => 'Ganz einfach';

  @override
  String get learnDifficultyMedium => 'Mittel';

  @override
  String get learnDifficultyAdvanced => 'Für Profis';

  @override
  String learnDuration(int count) {
    return '$count Min.';
  }

  @override
  String learnStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schritte',
      one: '1 Schritt',
    );
    return '$_temp0';
  }

  @override
  String get learnStatusNotStarted => 'Noch nicht angefangen';

  @override
  String get learnWhatYoullLearn => 'Das wirst du lernen:';

  @override
  String get learnStartLesson => 'Lektion starten';

  @override
  String get learnContinueLesson => 'Weiter machen';

  @override
  String get learnPracticeAgain => 'Nochmal üben';

  @override
  String get learnLoadingLessons => 'Wir suchen die Lektionen...';

  @override
  String get learnLoadingProgress => 'Dein Fortschritt wird geladen...';

  @override
  String get learnLoadingDetails => 'Lektion wird geladen...';

  @override
  String get learnErrorLoad =>
      'Huch! Die Lektionen konnten nicht geladen werden.';

  @override
  String get learnErrorNotFound => 'Lektion nicht gefunden';

  @override
  String get learnNoSteps => 'In dieser Lektion gibt es noch keine Schritte.';

  @override
  String get learnResuming => 'Gleich geht\'s weiter...';

  @override
  String get learnPreparing => 'Gleich geht\'s los...';

  @override
  String get learnExitTooltip => 'Lektion verlassen';

  @override
  String get learnNowYouTry => 'Jetzt bist du dran!';

  @override
  String get learnTryDrawingHint => 'Versuch erst mal was zu malen!';

  @override
  String get learnClearPracticeTooltip => 'Übung löschen';

  @override
  String get learnNextStep => 'Weiter';

  @override
  String get learnPreviousStep => 'Zurück';

  @override
  String get learnFinish => 'Fertig';

  @override
  String get learnIllustrationSoon => 'Das Bild kommt bald!';

  @override
  String get learnGreatJob => 'Toll gemacht!';

  @override
  String get learnYouFinished => 'Du bist fertig!';

  @override
  String learnCompletionSummary(int current, int total) {
    return '✓ $current von $total Schritten geschafft.';
  }

  @override
  String get learnBackToLessons => 'Zurück zur Übersicht';

  @override
  String get learnCategory_animals => 'Tiere';

  @override
  String get learnCategory_nature => 'Natur';

  @override
  String get learnCategory_vehicles => 'Fahrzeuge';

  @override
  String get learnLesson_cat_title => 'Wie man eine Katze malt';

  @override
  String get learnLesson_cat_description =>
      'Lerne, wie aus einfachen Kreisen, Dreiecken und Linien eine freundliche Katze wird.';

  @override
  String get learnLesson_cat_step1_title => 'Mal den Kopf';

  @override
  String get learnLesson_cat_step1_instruction =>
      'Zeichne einen großen Kreis für den Kopf der Katze.';

  @override
  String get learnLesson_cat_step1_tip =>
      'Versuche, ihn so rund wie möglich zu machen!';

  @override
  String get learnLesson_cat_step1_practicePrompt => 'Mal den Kopf!';

  @override
  String get learnLesson_cat_step2_title => 'Mach die Ohren dazu';

  @override
  String get learnLesson_cat_step2_instruction =>
      'Zeichne zwei Dreiecke oben auf den Kopf für die Ohren.';

  @override
  String get learnLesson_cat_step2_tip => 'Mach sie gleich groß!';

  @override
  String get learnLesson_cat_step2_practicePrompt => 'Mal die Ohren!';

  @override
  String get learnLesson_cat_step3_title => 'Gesichtsdetails';

  @override
  String get learnLesson_cat_step3_instruction =>
      'Füge zwei kleine Kreise für die Augen, ein kleines Dreieck für die Nase und eine gebogene Linie für den Mund hinzu.';

  @override
  String get learnLesson_cat_step3_practicePrompt => 'Mal das Gesicht!';

  @override
  String get learnLesson_cat_step4_title => 'Mach den Körper dazu';

  @override
  String get learnLesson_cat_step4_instruction =>
      'Zeichne ein großes Oval unter den Kopf für den Körper der Katze.';

  @override
  String get learnLesson_cat_step4_practicePrompt => 'Jetzt den Körper!';

  @override
  String get learnLesson_cat_step5_title => 'Beine und Pfoten';

  @override
  String get learnLesson_cat_step5_instruction =>
      'Zeichne vier kleine Ovale unten an den Körper für die Beine.';

  @override
  String get learnLesson_cat_step5_practicePrompt => 'Mal die Beine!';

  @override
  String get learnLesson_cat_step6_title => 'Schwanz und Schnurrhaare';

  @override
  String get learnLesson_cat_step6_instruction =>
      'Zeichne eine lange gebogene Linie für den Schwanz und die Schnurrhaare.';

  @override
  String get learnLesson_cat_step6_practicePrompt =>
      'Und zum Schluss der Schwanz!';

  @override
  String get learnLesson_dog_title => 'Wie man einen Hund malt';

  @override
  String get learnLesson_dog_description =>
      'Folge diesen einfachen Schritten, um einen fröhlichen Welpen mit Schlappohren zu zeichnen.';

  @override
  String get learnLesson_dog_step1_title => 'Mal den Kopf';

  @override
  String get learnLesson_dog_step1_instruction =>
      'Zeichne einen Kreis für den Kopf des Welpen.';

  @override
  String get learnLesson_dog_step1_practicePrompt => 'Mal den Kopf!';

  @override
  String get learnLesson_dog_step2_title => 'Schlappohren';

  @override
  String get learnLesson_dog_step2_instruction =>
      'Zeichne zwei lange, abgerundete Formen an die Seiten des Kopfes.';

  @override
  String get learnLesson_dog_step2_practicePrompt => 'Mal die Ohren!';

  @override
  String get learnLesson_dog_step3_title => 'Augen und Nase';

  @override
  String get learnLesson_dog_step3_instruction =>
      'Zeichne zwei Kreise für die Augen und ein größeres Oval für die Nase.';

  @override
  String get learnLesson_dog_step3_practicePrompt => 'Mal das Gesicht!';

  @override
  String get learnLesson_dog_step4_title => 'Der Körper';

  @override
  String get learnLesson_dog_step4_instruction =>
      'Zeichne ein größeres Oval, das am Kopf befestigt ist, für den Körper.';

  @override
  String get learnLesson_dog_step4_practicePrompt => 'Jetzt den Körper!';

  @override
  String get learnLesson_dog_step5_title => 'Beine und Schwanz';

  @override
  String get learnLesson_dog_step5_instruction =>
      'Füge vier kurze Beine und einen fröhlichen kleinen Schwanz hinzu, der nach oben zeigt.';

  @override
  String get learnLesson_dog_step5_practicePrompt => 'Mal Beine und Schwanz!';

  @override
  String get learnLesson_dog_step6_title => 'Letzter Schliff';

  @override
  String get learnLesson_dog_step6_instruction =>
      'Füge ein paar fröhliche Punkte und ein hübsches Halsband hinzu!';

  @override
  String get learnLesson_dog_step6_practicePrompt =>
      'Jetzt die Punkte und das Halsband!';

  @override
  String get learnLesson_lion_title => 'Wie man einen Löwen malt';

  @override
  String get learnLesson_lion_description =>
      'Entdecke, wie man den mächtigen König der Löwen mit einer großen, mutigen Mähne zeichnet.';

  @override
  String get learnLesson_lion_step1_title => 'Mal das Gesicht';

  @override
  String get learnLesson_lion_step1_instruction =>
      'Zeichne einen mittleren Kreis für das Gesicht des Löwen.';

  @override
  String get learnLesson_lion_step1_practicePrompt => 'Mal das Gesicht!';

  @override
  String get learnLesson_lion_step2_title => 'Die große Mähne';

  @override
  String get learnLesson_lion_step2_instruction =>
      'Zeichne einen großen, welligen Kreis ganz um das Gesicht herum.';

  @override
  String get learnLesson_lion_step2_practicePrompt => 'Mal die Mähne!';

  @override
  String get learnLesson_lion_step3_title => 'Löwenmerkmale';

  @override
  String get learnLesson_lion_step3_instruction =>
      'Füge Augen und eine breite Nase mit einem Lächeln hinzu.';

  @override
  String get learnLesson_lion_step3_practicePrompt => 'Jetzt das Gesicht!';

  @override
  String get learnLesson_lion_step4_title => 'Mächtiger Körper';

  @override
  String get learnLesson_lion_step4_instruction =>
      'Zeichne ein großes Rechteck mit abgerundeten Ecken für den Körper des Löwen.';

  @override
  String get learnLesson_lion_step4_practicePrompt => 'Jetzt den Körper!';

  @override
  String get learnLesson_lion_step5_title => 'Starke Beine und Schwanz';

  @override
  String get learnLesson_lion_step5_instruction =>
      'Füge vier dicke Beine und einen Schwanz hinzu.';

  @override
  String get learnLesson_lion_step5_practicePrompt => 'Mal Beine und Schwanz!';

  @override
  String get learnLesson_elephant_title => 'Wie man einen Elefanten malt';

  @override
  String get learnLesson_elephant_description =>
      'Lerne einen Elefanten mit seinen berühmten großen Ohren und seinem langen, wackeligen Rüssel zu zeichnen.';

  @override
  String get learnLesson_elephant_step1_title => 'Der Kopf';

  @override
  String get learnLesson_elephant_step1_instruction =>
      'Zeichne einen großen Kreis für den Kopf.';

  @override
  String get learnLesson_elephant_step1_practicePrompt => 'Mal den Kopf!';

  @override
  String get learnLesson_elephant_step2_title => 'Große Ohren';

  @override
  String get learnLesson_elephant_step2_instruction =>
      'Zeichne zwei sehr große Halbkreise an die Seiten des Kopfes.';

  @override
  String get learnLesson_elephant_step2_practicePrompt => 'Mal die Ohren!';

  @override
  String get learnLesson_elephant_step3_title => 'Langer Rüssel';

  @override
  String get learnLesson_elephant_step3_instruction =>
      'Zeichne zwei lange, gebogene Linien, die aus der Mitte des Gesichts nach unten kommen.';

  @override
  String get learnLesson_elephant_step3_practicePrompt => 'Mal den Rüssel!';

  @override
  String get learnLesson_elephant_step4_title => 'Riesiger Körper';

  @override
  String get learnLesson_elephant_step4_instruction =>
      'Zeichne ein riesiges Oval für den Körper des Elefanten.';

  @override
  String get learnLesson_elephant_step4_practicePrompt => 'Jetzt den Körper!';

  @override
  String get learnLesson_elephant_step5_title => 'Stabile Beine';

  @override
  String get learnLesson_elephant_step5_instruction =>
      'Füge vier große Beine hinzu, um deinen Elefanten zu stützen.';

  @override
  String get learnLesson_elephant_step5_practicePrompt => 'Mal die Beine!';

  @override
  String get learnLesson_elephant_step6_title => 'Schwanz und Auge';

  @override
  String get learnLesson_elephant_step6_instruction =>
      'Mach deinen Elefanten mit einem kleinen Schwanz und einem freundlichen Auge fertig.';

  @override
  String get learnLesson_elephant_step6_practicePrompt =>
      'Jetzt Schwanz und Auge!';

  @override
  String get learnLesson_tree_title => 'Wie man einen Baum malt';

  @override
  String get learnLesson_tree_description =>
      'Zeichne einen hohen, starken Baum mit einem dicken Stamm und vielen Blättern.';

  @override
  String get learnLesson_tree_step1_title => 'Der Stamm';

  @override
  String get learnLesson_tree_step1_instruction =>
      'Zeichne zwei hohe vertikale Linien für den Stamm.';

  @override
  String get learnLesson_tree_step1_practicePrompt => 'Mal den Stamm!';

  @override
  String get learnLesson_tree_step2_title => 'Hauptäste';

  @override
  String get learnLesson_tree_step2_instruction =>
      'Zeichne ein paar große \"V\"-Formen oben am Stamm.';

  @override
  String get learnLesson_tree_step2_practicePrompt => 'Mal die Äste!';

  @override
  String get learnLesson_tree_step3_title => 'Baumkrone';

  @override
  String get learnLesson_tree_step3_instruction =>
      'Zeichne eine große, flauschige Wolkenform um alle Äste herum.';

  @override
  String get learnLesson_tree_step3_practicePrompt => 'Mal die Krone!';

  @override
  String get learnLesson_tree_step4_title => 'Äpfel';

  @override
  String get learnLesson_tree_step4_instruction =>
      'Füge deinem Baum ein paar runde rote Äpfel hinzu!';

  @override
  String get learnLesson_tree_step4_practicePrompt => 'Mal die Äpfel!';

  @override
  String get learnLesson_flower_title => 'Wie man eine Blume malt';

  @override
  String get learnLesson_flower_description =>
      'Erstelle eine wunderschöne blühende Blume, beginnend mit einem einfachen Kreis.';

  @override
  String get learnLesson_flower_step1_title => 'Blütenmitte';

  @override
  String get learnLesson_flower_step1_instruction =>
      'Zeichne einen kleinen Kreis in die Mitte deiner Seite.';

  @override
  String get learnLesson_flower_step1_practicePrompt => 'Mal die Mitte!';

  @override
  String get learnLesson_flower_step2_title => 'Blütenblätter';

  @override
  String get learnLesson_flower_step2_instruction =>
      'Zeichne Blütenblätter um den mittleren Kreis herum.';

  @override
  String get learnLesson_flower_step2_practicePrompt =>
      'Mal die Blütenblätter!';

  @override
  String get learnLesson_flower_step3_title => 'Stiel und Blätter';

  @override
  String get learnLesson_flower_step3_instruction =>
      'Zeichne eine lange, dünne Linie nach unten und füge Blätter hinzu.';

  @override
  String get learnLesson_flower_step3_practicePrompt =>
      'Mal Stiel und Blätter!';

  @override
  String get learnLesson_flower_step4_title => 'Boden';

  @override
  String get learnLesson_flower_step4_instruction =>
      'Füge unten etwas Gras hinzu, damit deine Blume wachsen kann.';

  @override
  String get learnLesson_flower_step4_practicePrompt => 'Mal den Boden!';

  @override
  String get learnLesson_sun_lesson_title => 'Wie man die Sonne malt';

  @override
  String get learnLesson_sun_lesson_description =>
      'Verschönere deinen Tag, indem du lernst, wie man eine strahlende, glückliche Sonne zeichnet.';

  @override
  String get learnLesson_sun_lesson_step1_title => 'Sonnenkreis';

  @override
  String get learnLesson_sun_lesson_step1_instruction =>
      'Zeichne einen perfekten Kreis in die Mitte.';

  @override
  String get learnLesson_sun_lesson_step1_practicePrompt => 'Mal den Kreis!';

  @override
  String get learnLesson_sun_lesson_step2_title => 'Sonnenstrahlen';

  @override
  String get learnLesson_sun_lesson_step2_instruction =>
      'Zeichne viele gerade Linien, die vom Kreis nach außen zeigen.';

  @override
  String get learnLesson_sun_lesson_step2_practicePrompt => 'Mal die Strahlen!';

  @override
  String get learnLesson_sun_lesson_step3_title => 'Fröhliches Gesicht';

  @override
  String get learnLesson_sun_lesson_step3_instruction =>
      'Füge deiner Sonne zwei Augen und ein großes Lächeln hinzu.';

  @override
  String get learnLesson_sun_lesson_step3_practicePrompt => 'Mal das Gesicht!';

  @override
  String get learnLesson_sun_lesson_step4_title => 'Wolkenbegleiter';

  @override
  String get learnLesson_sun_lesson_step4_instruction =>
      'Zeichne eine flauschige Wolke neben deine glückliche Sonne.';

  @override
  String get learnLesson_sun_lesson_step4_practicePrompt =>
      'Mal eine Wolke dazu!';

  @override
  String get learnLesson_car_lesson_title => 'Wie man ein Auto malt';

  @override
  String get learnLesson_car_lesson_description =>
      'Von Rädern bis zu Fenstern, lerne wie man ein cooles Auto zeichnet, das bereit für die Straße ist.';

  @override
  String get learnLesson_car_lesson_step1_title => 'Hauptkarosserie';

  @override
  String get learnLesson_car_lesson_step1_instruction =>
      'Zeichne ein langes Rechteck für den unteren Teil des Autos.';

  @override
  String get learnLesson_car_lesson_step1_practicePrompt => 'Mal das Auto!';

  @override
  String get learnLesson_car_lesson_step2_title => 'Das Dach';

  @override
  String get learnLesson_car_lesson_step2_instruction =>
      'Zeichne den oberen Teil des Autos.';

  @override
  String get learnLesson_car_lesson_step2_practicePrompt => 'Mal das Dach!';

  @override
  String get learnLesson_car_lesson_step3_title => 'Räder';

  @override
  String get learnLesson_car_lesson_step3_instruction =>
      'Zeichne zwei Kreise unten am Auto.';

  @override
  String get learnLesson_car_lesson_step3_practicePrompt => 'Mal die Räder!';

  @override
  String get learnLesson_car_lesson_step4_title => 'Details';

  @override
  String get learnLesson_car_lesson_step4_instruction =>
      'Füge ein großes Fenster und einen hellen Scheinwerfer hinzu!';

  @override
  String get learnLesson_car_lesson_step4_practicePrompt =>
      'Jetzt noch die Details!';

  @override
  String get learnLesson_rocket_lesson_title => 'Wie man eine Rakete malt';

  @override
  String get learnLesson_rocket_lesson_description =>
      'Abheben! Lerne, wie man ein mächtiges Raumschiff zeichnet, das zu den Sternen fliegt.';

  @override
  String get learnLesson_rocket_lesson_step1_title => 'Raketenkörper';

  @override
  String get learnLesson_rocket_lesson_step1_instruction =>
      'Zeichne ein hohes, dünnes Rechteck, das aufrecht steht.';

  @override
  String get learnLesson_rocket_lesson_step1_practicePrompt =>
      'Mal den Körper!';

  @override
  String get learnLesson_rocket_lesson_step2_title => 'Spitze und Flossen';

  @override
  String get learnLesson_rocket_lesson_step2_instruction =>
      'Füge den Kegel oben und die Flossen unten hinzu.';

  @override
  String get learnLesson_rocket_lesson_step2_practicePrompt =>
      'Mal Spitze und Flossen!';

  @override
  String get learnLesson_rocket_lesson_step3_title => 'Details und Feuer';

  @override
  String get learnLesson_rocket_lesson_step3_instruction =>
      'Füge das Fenster und das Feuer hinzu, das aus dem Triebwerk kommt.';

  @override
  String get learnLesson_rocket_lesson_step3_practicePrompt =>
      'Jetzt die Details!';

  @override
  String get learnLesson_rocket_lesson_step4_title => 'Sterne';

  @override
  String get learnLesson_rocket_lesson_step4_instruction =>
      'Zeichne ein paar helle Sterne um deine Rakete!';

  @override
  String get learnLesson_rocket_lesson_step4_practicePrompt =>
      'Mal ein paar Sterne dazu!';

  @override
  String get learnLesson_boat_title => 'Wie man ein Boot malt';

  @override
  String get learnLesson_boat_description =>
      'Setze Segel und lerne, wie man ein klassisches Segelboot auf den Meereswellen zeichnet.';

  @override
  String get learnLesson_boat_step1_title => 'Der Rumpf';

  @override
  String get learnLesson_boat_step1_instruction =>
      'Zeichne den unteren Teil des Bootes.';

  @override
  String get learnLesson_boat_step1_practicePrompt => 'Mal den Rumpf!';

  @override
  String get learnLesson_boat_step2_title => 'Das Deck';

  @override
  String get learnLesson_boat_step2_instruction =>
      'Füge den oberen flachen Teil des Bootes hinzu.';

  @override
  String get learnLesson_boat_step2_practicePrompt => 'Mal das Deck!';

  @override
  String get learnLesson_boat_step3_title => 'Mast und Segel';

  @override
  String get learnLesson_boat_step3_instruction =>
      'Zeichne einen hohen Mast und ein großes Segel.';

  @override
  String get learnLesson_boat_step3_practicePrompt => 'Mal Mast und Segel!';

  @override
  String get learnLesson_boat_step4_title => 'Details und Wellen';

  @override
  String get learnLesson_boat_step4_instruction =>
      'Füge ein Fenster am Boot und ein paar Wellen im Wasser hinzu!';

  @override
  String get learnLesson_boat_step4_practicePrompt => 'Jetzt noch die Details!';

  @override
  String get learnLesson_monkey_title => 'Wie man einen Affen malt';

  @override
  String get learnLesson_monkey_description =>
      'Zeichne einen verspielten Affen mit großen Ohren und einem langen, lockigen Schwanz.';

  @override
  String get learnLesson_monkey_step1_title => 'Mal den Kopf';

  @override
  String get learnLesson_monkey_step1_instruction =>
      'Zeichne einen großen Kreis für den Kopf des Affen.';

  @override
  String get learnLesson_monkey_step1_practicePrompt => 'Mal den Kopf!';

  @override
  String get learnLesson_monkey_step2_title => 'Große Ohren';

  @override
  String get learnLesson_monkey_step2_instruction =>
      'Zeichne zwei große Halbkreise an die Seiten für die Ohren.';

  @override
  String get learnLesson_monkey_step2_practicePrompt => 'Mal die Ohren!';

  @override
  String get learnLesson_monkey_step3_title => 'Gesichtsform';

  @override
  String get learnLesson_monkey_step3_instruction =>
      'Zeichne eine herzähnliche Form in den Kreis für das Gesicht.';

  @override
  String get learnLesson_monkey_step3_practicePrompt => 'Mal die Gesichtsform!';

  @override
  String get learnLesson_monkey_step4_title => 'Gesichtsdetails';

  @override
  String get learnLesson_monkey_step4_instruction =>
      'Füge zwei Augen und eine kleine Nase mit einem Lächeln hinzu.';

  @override
  String get learnLesson_monkey_step4_practicePrompt => 'Mal das Gesicht!';

  @override
  String get learnLesson_monkey_step5_title => 'Runder Körper';

  @override
  String get learnLesson_monkey_step5_instruction =>
      'Zeichne ein großes Oval unter den Kopf für den Bauch des Affen.';

  @override
  String get learnLesson_monkey_step5_practicePrompt => 'Mal den Körper!';

  @override
  String get learnLesson_monkey_step6_title => 'Lockiger Schwanz';

  @override
  String get learnLesson_monkey_step6_instruction =>
      'Zum Schluss ziehst du eine lange, lockige Linie für den Schwanz des Affen.';

  @override
  String get learnLesson_monkey_step6_practicePrompt =>
      'Jetzt noch der Schwanz!';

  @override
  String get learnLesson_fish_title => 'Wie man einen Fisch malt';

  @override
  String get learnLesson_fish_description =>
      'Erstelle einen glücklichen Fisch, der mit einfachen Kurven im Meer schwimmt.';

  @override
  String get learnLesson_fish_step1_title => 'Fischkörper';

  @override
  String get learnLesson_fish_step1_instruction =>
      'Zeichne eine breite, eiförmige Form für den Körper des Fisches.';

  @override
  String get learnLesson_fish_step1_practicePrompt => 'Mal den Körper!';

  @override
  String get learnLesson_fish_step2_title => 'Wackelschwanz';

  @override
  String get learnLesson_fish_step2_instruction =>
      'Zeichne ein Dreieck hinten für einen wackeligen Schwanz.';

  @override
  String get learnLesson_fish_step2_practicePrompt => 'Mal den Schwanz!';

  @override
  String get learnLesson_fish_step3_title => 'Flossen';

  @override
  String get learnLesson_fish_step3_instruction =>
      'Füge zwei kleine Dreiecke oben und unten für die Flossen hinzu.';

  @override
  String get learnLesson_fish_step3_practicePrompt => 'Mal die Flossen!';

  @override
  String get learnLesson_fish_step4_title => 'Rundes Auge';

  @override
  String get learnLesson_fish_step4_instruction =>
      'Füge einen kleinen Kreis für das Auge des Fisches hinzu.';

  @override
  String get learnLesson_fish_step4_practicePrompt => 'Mal das Auge!';

  @override
  String get learnLesson_fish_step5_title => 'Blasen';

  @override
  String get learnLesson_fish_step5_instruction =>
      'Füge ein paar fröhliche Blasen vor deinem Fisch hinzu!';

  @override
  String get learnLesson_fish_step5_practicePrompt =>
      'Mal ein paar Blasen dazu!';

  @override
  String get learnLesson_bird_title => 'Wie man einen Vogel malt';

  @override
  String get learnLesson_bird_description =>
      'Lerne, einen süßen kleinen Vogel zu zeichnen, der bereit ist zu singen.';

  @override
  String get learnLesson_bird_step1_title => 'Vogelkörper';

  @override
  String get learnLesson_bird_step1_instruction =>
      'Zeichne ein schönes rundes Oval für den Körper des Vogels.';

  @override
  String get learnLesson_bird_step1_practicePrompt => 'Mal den Körper!';

  @override
  String get learnLesson_bird_step2_title => 'Spitzer Schnabel';

  @override
  String get learnLesson_bird_step2_instruction =>
      'Zeichne ein kleines Dreieck an die Seite für den Schnabel.';

  @override
  String get learnLesson_bird_step2_practicePrompt => 'Mal den Schnabel!';

  @override
  String get learnLesson_bird_step3_title => 'Gefalteter Flügel';

  @override
  String get learnLesson_bird_step3_instruction =>
      'Zeichne eine kleinere Kurve nach innen für den Flügel des Vogels.';

  @override
  String get learnLesson_bird_step3_practicePrompt => 'Mal den Flügel!';

  @override
  String get learnLesson_bird_step4_title => 'Kleiner Schwanz';

  @override
  String get learnLesson_bird_step4_instruction =>
      'Füge hinten ein paar Linien für die Schwanzfedern hinzu.';

  @override
  String get learnLesson_bird_step4_practicePrompt => 'Mal den Schwanz!';

  @override
  String get learnLesson_bird_step5_title => 'Vogelbeine';

  @override
  String get learnLesson_bird_step5_instruction =>
      'Zum Schluss zeichnest du zwei kleine Linien für die Beine.';

  @override
  String get learnLesson_bird_step5_practicePrompt => 'Mal die Beine!';

  @override
  String get learnLesson_bunny_title => 'Wie man ein Häschen malt';

  @override
  String get learnLesson_bunny_description =>
      'Zeichne ein weiches Häschen mit langen Ohren und einem flauschigen Schwanz.';

  @override
  String get learnLesson_bunny_step1_title => 'Hasenkopf';

  @override
  String get learnLesson_bunny_step1_instruction =>
      'Zeichne einen mittleren Kreis für den Kopf des Hasen.';

  @override
  String get learnLesson_bunny_step1_practicePrompt => 'Mal den Kopf!';

  @override
  String get learnLesson_bunny_step2_title => 'Lange Ohren';

  @override
  String get learnLesson_bunny_step2_instruction =>
      'Zeichne zwei sehr lange Ovale oben drauf für die Ohren.';

  @override
  String get learnLesson_bunny_step2_practicePrompt => 'Mal die Ohren!';

  @override
  String get learnLesson_bunny_step3_title => 'Hasengesicht';

  @override
  String get learnLesson_bunny_step3_instruction =>
      'Füge Augen, eine kleine Nase und ein paar Schnurrhaare hinzu!';

  @override
  String get learnLesson_bunny_step3_practicePrompt => 'Mal das Gesicht!';

  @override
  String get learnLesson_bunny_step4_title => 'Großer Körper';

  @override
  String get learnLesson_bunny_step4_instruction =>
      'Zeichne ein größeres Oval, das am Kopf befestigt ist, für den Körper des Hasen.';

  @override
  String get learnLesson_bunny_step4_practicePrompt => 'Jetzt den Körper!';

  @override
  String get learnLesson_bunny_step5_title => 'Flauschiger Schwanz';

  @override
  String get learnLesson_bunny_step5_instruction =>
      'Zum Schluss fügst du einen kleinen, runden, flauschigen Schwanz hinzu!';

  @override
  String get learnLesson_bunny_step5_practicePrompt =>
      'Jetzt noch der Schwanz!';

  @override
  String get learnLesson_frog_title => 'Wie man einen Frosch malt';

  @override
  String get learnLesson_frog_description =>
      'Zeichne einen fröhlichen Frosch, der bereit ist, in einen Teich zu hüpfen.';

  @override
  String get learnLesson_frog_step1_title => 'Breiter Kopf';

  @override
  String get learnLesson_frog_step1_instruction =>
      'Zeichne ein breites Oval für den Kopf des Frosches.';

  @override
  String get learnLesson_frog_step1_practicePrompt => 'Mal den Kopf!';

  @override
  String get learnLesson_frog_step2_title => 'Kulleraugen';

  @override
  String get learnLesson_frog_step2_instruction =>
      'Zeichne zwei große Kreise oben drauf für die neugierigen Augen.';

  @override
  String get learnLesson_frog_step2_practicePrompt => 'Mal die Augen!';

  @override
  String get learnLesson_frog_step3_title => 'Breiter Mund';

  @override
  String get learnLesson_frog_step3_instruction =>
      'Zeichne eine große, fröhlich gebogene Linie für den Mund.';

  @override
  String get learnLesson_frog_step3_practicePrompt => 'Mal den Mund!';

  @override
  String get learnLesson_frog_step4_title => 'Vorderbeine';

  @override
  String get learnLesson_frog_step4_instruction =>
      'Zeichne zwei gerade Beine, die vom Kopf nach unten kommen.';

  @override
  String get learnLesson_frog_step4_practicePrompt => 'Mal die Vorderbeine!';

  @override
  String get learnLesson_frog_step5_title => 'Hüpfbeine';

  @override
  String get learnLesson_frog_step5_instruction =>
      'Mach mit großen, kräftigen Hinterbeinen zum Hüpfen fertig!';

  @override
  String get learnLesson_frog_step5_practicePrompt =>
      'Mal die Hinterbeine dazu!';

  @override
  String get learnLesson_ladybug_title => 'Wie man einen Marienkäfer malt';

  @override
  String get learnLesson_ladybug_description =>
      'Zeichne einen süßen kleinen Marienkäfer mit seinen berühmten Glückspunkten.';

  @override
  String get learnLesson_ladybug_step1_title => 'Runder Körper';

  @override
  String get learnLesson_ladybug_step1_instruction =>
      'Zeichne einen großen Kreis für den Körper des Marienkäfers.';

  @override
  String get learnLesson_ladybug_step1_practicePrompt => 'Mal den Körper!';

  @override
  String get learnLesson_ladybug_step2_title => 'Kleiner Kopf';

  @override
  String get learnLesson_ladybug_step2_instruction =>
      'Zeichne einen kleinen Halbkreis oben für den Kopf.';

  @override
  String get learnLesson_ladybug_step2_practicePrompt => 'Mal den Kopf!';

  @override
  String get learnLesson_ladybug_step3_title => 'Mittellinie';

  @override
  String get learnLesson_ladybug_step3_instruction =>
      'Zeichne eine gerade Linie durch die Mitte für die Flügel.';

  @override
  String get learnLesson_ladybug_step3_practicePrompt => 'Zieh die Linie!';

  @override
  String get learnLesson_ladybug_step4_title => 'Glückspunkte';

  @override
  String get learnLesson_ladybug_step4_instruction =>
      'Füge ein paar kleine Kreise auf den Flügeln für die Punkte hinzu.';

  @override
  String get learnLesson_ladybug_step4_practicePrompt => 'Mal die Punkte!';

  @override
  String get learnLesson_ladybug_step5_title => 'Krabbelbeine';

  @override
  String get learnLesson_ladybug_step5_instruction =>
      'Zum Schluss zeichnest du sechs kleine Beine an die Seiten.';

  @override
  String get learnLesson_ladybug_step5_practicePrompt => 'Mal die Beine dazu!';

  @override
  String get learnLesson_cherries_title => 'Wie man Kirschen malt';

  @override
  String get learnLesson_cherries_description =>
      'Zeichne ein Paar süße rote Kirschen, die an einem Stiel hängen.';

  @override
  String get learnLesson_cherries_step1_title => 'Zwei Kreise';

  @override
  String get learnLesson_cherries_step1_instruction =>
      'Zeichne zwei runde Kreise nebeneinander.';

  @override
  String get learnLesson_cherries_step1_practicePrompt => 'Mal die Kirschen!';

  @override
  String get learnLesson_cherries_step2_title => 'Lange Stiele';

  @override
  String get learnLesson_cherries_step2_instruction =>
      'Zeichne zwei lange Linien, die sich oben treffen.';

  @override
  String get learnLesson_cherries_step2_practicePrompt => 'Mal die Stiele!';

  @override
  String get learnLesson_cherries_step3_title => 'Großes Blatt';

  @override
  String get learnLesson_cherries_step3_instruction =>
      'Mach oben an den Stielen mit einem grünen Blatt fertig.';

  @override
  String get learnLesson_cherries_step3_practicePrompt => 'Mal das Blatt!';

  @override
  String get learnLesson_moon_title => 'Wie man den Mond malt';

  @override
  String get learnLesson_moon_description =>
      'Zeichne eine friedliche Mondsichel, die über die Nacht wacht.';

  @override
  String get learnLesson_moon_step1_title => 'Mondform';

  @override
  String get learnLesson_moon_step1_instruction =>
      'Zeichne eine große \"C\"-Form für den Mond.';

  @override
  String get learnLesson_moon_step1_practicePrompt => 'Mal den Mond!';

  @override
  String get learnLesson_moon_step2_title => 'Schlafendes Gesicht';

  @override
  String get learnLesson_moon_step2_instruction =>
      'Füge ein kleines Auge und ein sanftes Lächeln hinzu.';

  @override
  String get learnLesson_moon_step2_practicePrompt => 'Mal das Gesicht!';

  @override
  String get learnLesson_moon_step3_title => 'Funkelnde Sterne';

  @override
  String get learnLesson_moon_step3_instruction =>
      'Zeichne ein paar winzige Sterne um den Mond herum.';

  @override
  String get learnLesson_moon_step3_practicePrompt => 'Mal die Sterne dazu!';

  @override
  String get learnLesson_balloon_title => 'Wie man einen Ballon malt';

  @override
  String get learnLesson_balloon_description =>
      'Zeichne einen bunten Heißluftballon, der hoch am Himmel schwebt.';

  @override
  String get learnLesson_balloon_step1_title => 'Großer Ballon';

  @override
  String get learnLesson_balloon_step1_instruction =>
      'Zeichne eine große, umgedrehte Glühbirnenform.';

  @override
  String get learnLesson_balloon_step1_practicePrompt => 'Mal den Ballon!';

  @override
  String get learnLesson_balloon_step2_title => 'Verbindungslinien';

  @override
  String get learnLesson_balloon_step2_instruction =>
      'Zeichne vier Linien, die vom Ballon nach unten kommen.';

  @override
  String get learnLesson_balloon_step2_practicePrompt => 'Zieh die Linien!';

  @override
  String get learnLesson_balloon_step3_title => 'Der Korb';

  @override
  String get learnLesson_balloon_step3_instruction =>
      'Zeichne einen quadratischen Korb unten an die Linien.';

  @override
  String get learnLesson_balloon_step3_practicePrompt => 'Mal den Korb dazu!';

  @override
  String get learnLesson_balloon_step4_title => 'Ballonmuster';

  @override
  String get learnLesson_balloon_step4_instruction =>
      'Mach mit ein paar Streifen oder Mustern auf dem Ballon fertig.';

  @override
  String get learnLesson_balloon_step4_practicePrompt => 'Mal Muster dazu!';

  @override
  String get learnLesson_bicycle_title => 'Wie man ein Fahrrad malt';

  @override
  String get learnLesson_bicycle_description =>
      'Lerne, ein Fahrrad mit zwei runden Rädern und einem starken Rahmen zu zeichnen.';

  @override
  String get learnLesson_bicycle_step1_title => 'Zwei Räder';

  @override
  String get learnLesson_bicycle_step1_instruction =>
      'Zeichne zwei runde Kreise für die Räder.';

  @override
  String get learnLesson_bicycle_step1_practicePrompt => 'Mal die Räder!';

  @override
  String get learnLesson_bicycle_step2_title => 'Der Rahmen';

  @override
  String get learnLesson_bicycle_step2_instruction =>
      'Zeichne Dreiecke, die die Räder verbinden, für den Rahmen.';

  @override
  String get learnLesson_bicycle_step2_practicePrompt => 'Mal den Rahmen dazu!';

  @override
  String get learnLesson_bicycle_step3_title => 'Lenker';

  @override
  String get learnLesson_bicycle_step3_instruction =>
      'Füge vorne eine T-Form zum Lenken hinzu.';

  @override
  String get learnLesson_bicycle_step3_practicePrompt => 'Mal den Lenker!';

  @override
  String get learnLesson_bicycle_step4_title => 'Der Sattel';

  @override
  String get learnLesson_bicycle_step4_instruction =>
      'Mach oben mit einem kleinen Dreieck für den Sattel fertig.';

  @override
  String get learnLesson_bicycle_step4_practicePrompt => 'Mal den Sattel!';
}
