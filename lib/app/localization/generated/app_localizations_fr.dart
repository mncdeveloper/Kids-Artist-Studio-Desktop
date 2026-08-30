// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Kids Artist Studio';

  @override
  String get navStudio => 'Studio';

  @override
  String get navDraw => 'Dessiner';

  @override
  String get navColoring => 'Coloriage';

  @override
  String get navLearn => 'Apprendre';

  @override
  String get navGallery => 'Galerie';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get studioHeroTitle => 'Kids Artist Studio';

  @override
  String get studioHeroSubtitle => 'Créons quelque chose d\'incroyable !';

  @override
  String get studioHeroBody =>
      'Dessinez, apprenez et explorez votre créativité.';

  @override
  String get studioQuickActionsTitle => 'Actions rapides';

  @override
  String get studioRecentWorkTitle => 'Travaux récents';

  @override
  String get studioViewGallery => 'Voir la galerie';

  @override
  String get studioEmptyStateTitle => 'Pas encore de chefs-d\'œuvre';

  @override
  String get studioEmptyStateSubtitle =>
      'Votre prochaine grande œuvre commence ici.';

  @override
  String get studioStartDrawing => 'Commencer à dessiner';

  @override
  String get studioLoading => 'Chargement de votre studio...';

  @override
  String get studioErrorTitle => 'Échec du chargement du studio';

  @override
  String get drawCreativeCanvas => 'Toile créative';

  @override
  String get drawSectionCreate => 'CRÉER';

  @override
  String get drawSectionActions => 'ACTIONS';

  @override
  String get drawToolBrush => 'Pinceau';

  @override
  String get drawToolEraser => 'Gomme';

  @override
  String get drawToolShapes => 'Formes';

  @override
  String get drawToolStamps => 'Tampons';

  @override
  String get drawToolStickers => 'Autocollants';

  @override
  String get drawToolFill => 'Remplissage';

  @override
  String get drawToolText => 'Texte';

  @override
  String get drawActionCanvas => 'Toile';

  @override
  String get drawActionUndo => 'Annuler';

  @override
  String get drawActionRedo => 'Rétablir';

  @override
  String get drawActionSave => 'Enregistrer';

  @override
  String get drawActionDelete => 'Supprimer';

  @override
  String drawOptions(String tool) {
    return 'Options de $tool';
  }

  @override
  String drawSelectedFeedback(String tool) {
    return '$tool sélectionné';
  }

  @override
  String get drawSaveDialogTitle => 'Enregistrer les modifications ?';

  @override
  String get drawSaveDialogMessage =>
      'Voulez-vous mettre à jour le dessin original ou créer une nouvelle copie ?';

  @override
  String get drawSaveDialogUpdate => 'Mettre à jour le dessin';

  @override
  String get drawSaveDialogCreateCopy => 'Créer une copie';

  @override
  String get drawClearDialogTitle => 'Abandonner le dessin actuel ?';

  @override
  String get drawClearDialogMessage => 'Cette action est irréversible.';

  @override
  String get drawClearDialogConfirm => 'Abandonner';

  @override
  String get drawStatusSaving => 'Enregistrement...';

  @override
  String get drawStatusUnsaved => 'Non enregistré';

  @override
  String get drawStatusSaved => 'Enregistré';

  @override
  String get drawStatusError => 'Erreur d\'enregistrement';

  @override
  String get drawTextHint => 'Tapez quelque chose...';

  @override
  String get drawTextBold => 'Gras';

  @override
  String get drawSizeSmall => 'Petit';

  @override
  String get drawSizeMedium => 'Moyen';

  @override
  String get drawSizeLarge => 'Grand';

  @override
  String get drawSizeXLarge => 'Très grand';

  @override
  String get drawCustomColorTitle => 'Couleur personnalisée';

  @override
  String get coloringTitle => 'Coloriage';

  @override
  String get coloringPages => 'Pages de coloriage';

  @override
  String get coloringChooseColor => 'Choisissez une couleur';

  @override
  String get coloringReset => 'Réinitialiser';

  @override
  String get coloringErrorLoad => 'Erreur de chargement de la page';

  @override
  String get coloringExit => 'Quitter';

  @override
  String get coloringHeroBody => 'Choisis une image à colorier !';

  @override
  String get coloringCategoryAll => 'Tout';

  @override
  String get coloringComingSoon => 'Bientôt d\'autres aventures de coloriage';

  @override
  String get coloringEmptyCategory =>
      'Cette catégorie n\'a pas encore de pages.';

  @override
  String get learnHeroTitle => 'Apprendre à dessiner';

  @override
  String get learnHeroSubtitle =>
      'Des leçons de dessin amusantes pour les enfants !';

  @override
  String get learnSectionContinue => 'Continuer l\'apprentissage';

  @override
  String get learnSectionYourLearning => 'Votre apprentissage';

  @override
  String get learnSectionCategories => 'Choisir une catégorie';

  @override
  String get learnStatusCompleted => 'Terminé';

  @override
  String get learnStatusInProgress => 'En cours';

  @override
  String learnProgressStep(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get learnEmptyCategories => 'Aucune catégorie trouvée';

  @override
  String get learnLoading => 'Chargement des leçons...';

  @override
  String get galleryTitle => 'Galerie';

  @override
  String galleryArtworkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count œuvres',
      one: '1 œuvre',
    );
    return '$_temp0';
  }

  @override
  String get galleryEmptyTitle => 'Pas encore d\'œuvre';

  @override
  String get galleryEmptySubtitle =>
      'Vos créations enregistrées apparaîtront ici.';

  @override
  String get galleryCreateFirst => 'Créer le premier dessin';

  @override
  String get galleryLoading => 'Chargement de la galerie...';

  @override
  String get galleryErrorTitle => 'Échec du chargement de la galerie';

  @override
  String get galleryDeleteConfirmTitle => 'Supprimer l\'œuvre ?';

  @override
  String get galleryDeleteConfirmMessage =>
      'Êtes-vous sûr de vouloir supprimer cette œuvre ? Cette action est irréversible.';

  @override
  String get galleryDeleteConfirmAction => 'Supprimer';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsSectionLanguage => 'Langue';

  @override
  String get settingsSectionSound => 'Sons et retours';

  @override
  String get settingsSectionData => 'Données';

  @override
  String get settingsSectionInfo => 'Informations';

  @override
  String get settingsThemeTitle => 'Thème';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsLanguageTitle => 'Langue';

  @override
  String get settingsLanguageSubtitle => 'Choisissez votre langue préférée';

  @override
  String get settingsSoundTitle => 'Effets sonores';

  @override
  String get settingsSoundSubtitle => 'Jouer des sons mignons en dessinant';

  @override
  String get settingsHapticsTitle => 'Retour haptique';

  @override
  String get settingsHapticsSubtitle =>
      'Sentez les outils pendant que vous dessinez';

  @override
  String get settingsResetTitle => 'Réinitialiser toutes les données';

  @override
  String get settingsResetSubtitle =>
      'Restaurer les valeurs par défaut et effacer la progression';

  @override
  String get settingsResetDialogTitle => 'Réinitialiser les paramètres ?';

  @override
  String get settingsResetDialogMessage =>
      'Cela restaurera tous les paramètres à leurs valeurs par défaut. Vos œuvres ne seront pas supprimées.';

  @override
  String get settingsResetConfirm => 'Réinitialiser';

  @override
  String get settingsResetSuccess => 'Paramètres réinitialisés avec succès';

  @override
  String get settingsLoading => 'Chargement des paramètres...';

  @override
  String get settingsErrorTitle => 'Échec du chargement';

  @override
  String get settingsErrorMessage => 'Quelque chose s\'est mal passé';

  @override
  String get settingsErrorRetry => 'Réessayer';

  @override
  String get settingsVersionTitle => 'Version';

  @override
  String get settingsPlatformTitle => 'Plateforme';

  @override
  String get settingsSectionAbout => 'À propos / Plus';

  @override
  String get settingsSimilarAppsTitle => 'Applications similaires';

  @override
  String get settingsSimilarAppsSubtitle =>
      'Découvrez une autre application créative pour enfants.';

  @override
  String get settingsMoreAppsTitle => 'Plus d\'applications de MNC Developer';

  @override
  String get settingsMoreAppsSubtitle =>
      'Explorez d\'autres applications du développeur.';

  @override
  String get settingsQuestionsTitle => 'Questions ou suggestions ?';

  @override
  String get settingsQuestionsSubtitle =>
      'Nous aimerions avoir de vos nouvelles.';

  @override
  String get rateUsTitle => 'Vous aimez Kids Artist Studio ?';

  @override
  String get rateUsMessage =>
      'Nous espérons que vous vous amusez à créer ! Si vous appréciez l\'application, nous aimerions savoir ce que vous en pensez.';

  @override
  String get rateUsAction => 'Noter';

  @override
  String get rateUsNotNow => 'Plus tard';

  @override
  String get rateUsSimilarApps => 'Applications similaires';

  @override
  String get drawStickerLockedTitle => 'Autocollants de vacances';

  @override
  String get drawStickerLockedMessage =>
      'Ces autocollants sont actuellement verrouillés.';

  @override
  String get drawSaveDrawingTitle => 'Enregistrer ton dessin ?';

  @override
  String get drawSaveChangesTitle => 'Enregistrer tes modifications ?';

  @override
  String get drawUpdateAction => 'Mettre à jour';

  @override
  String get drawSaveAsNewAction => 'Enregistrer comme nouveau';

  @override
  String get drawDiscardDrawingTitle => 'Supprimer ce dessin ?';

  @override
  String get drawDiscardDrawingMessage => 'Tes modifications seront perdues.';

  @override
  String get drawKeepEditing => 'Continuer à dessiner';

  @override
  String get drawDiscard => 'Supprimer';

  @override
  String get parentalGateTitle => 'Contrôle parental';

  @override
  String get parentalGateMessage =>
      'Veuillez résoudre ce problème de mathématiques pour continuer.';

  @override
  String parentalGateQuestion(int a, int b) {
    return 'Combien font $a + $b ?';
  }

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonReset => 'Réinitialiser';

  @override
  String get commonClear => 'Effacer';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonCreate => 'Créer';

  @override
  String get commonStart => 'Commencer';

  @override
  String get commonFinish => 'Finir';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonApply => 'Appliquer';

  @override
  String get commonDiscard => 'Abandonner';

  @override
  String get commonErrorOccurred => 'Une erreur est survenue';

  @override
  String get commonTryAgain => 'Réessaie !';

  @override
  String get commonCouldNotOpenLink => 'Impossible d\'ouvrir le lien';

  @override
  String get exportSave => 'Enregistrer l\'image';

  @override
  String get exportShare => 'Partager';

  @override
  String get exportSuccess => 'Image enregistrée !';

  @override
  String get exportError => 'Échec de l\'exportation';

  @override
  String get exitTitle => 'Quitter Kids Artist Studio ?';

  @override
  String get exitMessage => 'Êtes-vous sûr de vouloir fermer l\'application ?';

  @override
  String get exitStay => 'Rester';

  @override
  String get exitAction => 'Quitter';

  @override
  String get languageSystemDefault => 'Par défaut du système';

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
  String get onboardingWelcomeTitle => 'Bienvenue sur Kids Artist Studio !';

  @override
  String get onboardingWelcomeSubtitle =>
      'Un endroit ludique pour dessiner, colorier et apprendre — conçu pour les petits artistes curieux.';

  @override
  String get onboardingCreateTitle => 'Créons !';

  @override
  String get onboardingCreateSubtitle =>
      'Utilise des pinceaux, des couleurs, des formes et des autocollants pour transformer tes idées en art.';

  @override
  String get onboardingDrawTitle => 'Dessine. Colorie. Crée.';

  @override
  String get onboardingDrawSubtitle =>
      'Commence avec une toile blanche, explore les outils créatifs et personnalise chaque image.';

  @override
  String get onboardingLearnTitle => 'Apprends quelque chose de nouveau !';

  @override
  String get onboardingLearnSubtitle =>
      'Suis des leçons amusantes étape par étape et développe tes talents de dessinateur.';

  @override
  String get onboardingFinishAction => 'C\'est parti !';

  @override
  String get onboardingSkipAction => 'Passer';

  @override
  String get onboardingNextAction => 'Suivant';

  @override
  String get onboardingBackAction => 'Retour';

  @override
  String get learnOverviewTitle => 'Aperçu de la leçon';

  @override
  String get learnDifficultyEasy => 'Facile';

  @override
  String get learnDifficultyMedium => 'Moyen';

  @override
  String get learnDifficultyAdvanced => 'Avancé';

  @override
  String learnDuration(int count) {
    return '$count min';
  }

  @override
  String learnStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '1 étape',
    );
    return '$_temp0';
  }

  @override
  String get learnStatusNotStarted => 'Pas encore commencé';

  @override
  String get learnWhatYoullLearn => 'Tu vas apprendre à :';

  @override
  String get learnStartLesson => 'Commencer la leçon';

  @override
  String get learnContinueLesson => 'Continuer la leçon';

  @override
  String get learnPracticeAgain => 'Recommencer';

  @override
  String get learnLoadingLessons => 'Chargement des leçons...';

  @override
  String get learnLoadingProgress => 'Chargement du progrès...';

  @override
  String get learnLoadingDetails => 'Chargement des détails...';

  @override
  String get learnErrorLoad => 'Erreur lors du chargement des leçons';

  @override
  String get learnErrorNotFound => 'Leçon introuvable';

  @override
  String get learnNoSteps => 'Aucune étape trouvée pour cette leçon.';

  @override
  String get learnResuming => 'Reprise de la leçon...';

  @override
  String get learnPreparing => 'Préparation de la leçon...';

  @override
  String get learnExitTooltip => 'Quitter la leçon';

  @override
  String get learnNowYouTry => 'À toi de jouer !';

  @override
  String get learnTryDrawingHint => 'Commence par dessiner quelque chose !';

  @override
  String get learnClearPracticeTooltip => 'Effacer l\'essai';

  @override
  String get learnNextStep => 'Étape suivante';

  @override
  String get learnPreviousStep => 'Précédent';

  @override
  String get learnFinish => 'Terminer';

  @override
  String get learnIllustrationSoon => 'Illustration bientôt disponible';

  @override
  String get learnGreatJob => 'Super travail !';

  @override
  String get learnYouFinished => 'Tu as terminé !';

  @override
  String learnCompletionSummary(int current, int total) {
    return '✓ $current étapes sur $total terminées.';
  }

  @override
  String get learnBackToLessons => 'Retour aux leçons';

  @override
  String get learnCategory_animals => 'Animaux';

  @override
  String get learnCategory_nature => 'Nature';

  @override
  String get learnCategory_vehicles => 'Véhicules';

  @override
  String get learnLesson_cat_title => 'Comment dessiner un chat';

  @override
  String get learnLesson_cat_description =>
      'Découvre comment des cercles, des triangles et des lignes toutes simples se transforment en un petit chat tout mignon.';

  @override
  String get learnLesson_cat_step1_title => 'Dessine la tête';

  @override
  String get learnLesson_cat_step1_instruction =>
      'Dessine un grand cercle pour la tête du chat.';

  @override
  String get learnLesson_cat_step1_tip => 'Essaie de le dessiner bien rond !';

  @override
  String get learnLesson_cat_step1_practicePrompt => 'Ajoute la tête !';

  @override
  String get learnLesson_cat_step2_title => 'Ajoute les oreilles';

  @override
  String get learnLesson_cat_step2_instruction =>
      'Dessine deux triangles sur le dessus de la tête pour les oreilles.';

  @override
  String get learnLesson_cat_step2_tip => 'Fais-les de la même taille !';

  @override
  String get learnLesson_cat_step2_practicePrompt => 'Ajoute les oreilles !';

  @override
  String get learnLesson_cat_step3_title => 'Détails du visage';

  @override
  String get learnLesson_cat_step3_instruction =>
      'Ajoute deux petits cercles pour les yeux, un petit triangle pour le nez et une ligne courbe pour la bouche.';

  @override
  String get learnLesson_cat_step3_practicePrompt =>
      'Dessine son petit visage !';

  @override
  String get learnLesson_cat_step4_title => 'Ajoute le corps';

  @override
  String get learnLesson_cat_step4_instruction =>
      'Dessine un grand ovale sous la tête pour le corps du chat.';

  @override
  String get learnLesson_cat_step4_practicePrompt => 'Essaie le corps !';

  @override
  String get learnLesson_cat_step5_title => 'Pattes et pattes';

  @override
  String get learnLesson_cat_step5_instruction =>
      'Dessine quatre petits ovales au bas du corps pour les pattes.';

  @override
  String get learnLesson_cat_step5_practicePrompt => 'Ajoute les pattes !';

  @override
  String get learnLesson_cat_step6_title => 'Queue et moustaches';

  @override
  String get learnLesson_cat_step6_instruction =>
      'Dessine une longue ligne courbe pour la queue et les moustaches.';

  @override
  String get learnLesson_cat_step6_practicePrompt => 'Termine avec la queue !';

  @override
  String get learnLesson_dog_title => 'Comment dessiner un chien';

  @override
  String get learnLesson_dog_description =>
      'Suis ces étapes toutes simples pour dessiner un petit chien joyeux avec de grandes oreilles tombantes.';

  @override
  String get learnLesson_dog_step1_title => 'Dessine la tête';

  @override
  String get learnLesson_dog_step1_instruction =>
      'Dessine un cercle pour la tête du chiot.';

  @override
  String get learnLesson_dog_step1_practicePrompt => 'Ajoute la tête !';

  @override
  String get learnLesson_dog_step2_title => 'Oreilles tombantes';

  @override
  String get learnLesson_dog_step2_instruction =>
      'Dessine deux formes longues et arrondies sur les côtés de la tête.';

  @override
  String get learnLesson_dog_step2_practicePrompt => 'Ajoute les oreilles !';

  @override
  String get learnLesson_dog_step3_title => 'Yeux et nez';

  @override
  String get learnLesson_dog_step3_instruction =>
      'Dessine deux cercles pour les yeux et un plus grand ovale pour le nez.';

  @override
  String get learnLesson_dog_step3_practicePrompt => 'Dessine son visage !';

  @override
  String get learnLesson_dog_step4_title => 'Le corps';

  @override
  String get learnLesson_dog_step4_instruction =>
      'Dessine un plus grand ovale attaché à la tête pour le corps.';

  @override
  String get learnLesson_dog_step4_practicePrompt => 'Essaie le corps !';

  @override
  String get learnLesson_dog_step5_title => 'Pattes et queue';

  @override
  String get learnLesson_dog_step5_instruction =>
      'Ajoute quatre pattes courtes et une petite queue joyeuse qui pointe vers le haut.';

  @override
  String get learnLesson_dog_step5_practicePrompt =>
      'Ajoute les pattes et la queue !';

  @override
  String get learnLesson_dog_step6_title => 'Touches finales';

  @override
  String get learnLesson_dog_step6_instruction =>
      'Ajoute quelques taches rigolotes et un beau collier !';

  @override
  String get learnLesson_dog_step6_practicePrompt =>
      'Ajoute les taches et le collier !';

  @override
  String get learnLesson_lion_title => 'Comment dessiner un lion';

  @override
  String get learnLesson_lion_description =>
      'Découvre comment dessiner le Roi de la Jungle avec sa magnifique crinière.';

  @override
  String get learnLesson_lion_step1_title => 'Dessine le visage';

  @override
  String get learnLesson_lion_step1_instruction =>
      'Dessine un cercle moyen pour le visage du lion.';

  @override
  String get learnLesson_lion_step1_practicePrompt => 'Ajoute le visage !';

  @override
  String get learnLesson_lion_step2_title => 'La grande crinière';

  @override
  String get learnLesson_lion_step2_instruction =>
      'Dessine un grand cercle ondulé tout autour du visage.';

  @override
  String get learnLesson_lion_step2_practicePrompt => 'Ajoute la crinière !';

  @override
  String get learnLesson_lion_step3_title => 'Traits du lion';

  @override
  String get learnLesson_lion_step3_instruction =>
      'Ajoute des yeux et un large nez avec un beau sourire.';

  @override
  String get learnLesson_lion_step3_practicePrompt => 'Dessine les traits !';

  @override
  String get learnLesson_lion_step4_title => 'Corps puissant';

  @override
  String get learnLesson_lion_step4_instruction =>
      'Dessine un grand rectangle aux coins arrondis pour le corps tout fort du lion.';

  @override
  String get learnLesson_lion_step4_practicePrompt => 'Essaie le corps !';

  @override
  String get learnLesson_lion_step5_title => 'Pattes fortes et queue';

  @override
  String get learnLesson_lion_step5_instruction =>
      'Ajoute quatre pattes épaisses et une queue.';

  @override
  String get learnLesson_lion_step5_practicePrompt =>
      'Ajoute les pattes et la queue !';

  @override
  String get learnLesson_elephant_title => 'Comment dessiner un éléphant';

  @override
  String get learnLesson_elephant_description =>
      'Apprends à dessiner un éléphant avec ses grandes oreilles et sa longue trompe rigolote.';

  @override
  String get learnLesson_elephant_step1_title => 'La tête';

  @override
  String get learnLesson_elephant_step1_instruction =>
      'Dessine un grand cercle pour la tête.';

  @override
  String get learnLesson_elephant_step1_practicePrompt => 'Ajoute la tête !';

  @override
  String get learnLesson_elephant_step2_title => 'Grandes oreilles';

  @override
  String get learnLesson_elephant_step2_instruction =>
      'Dessine deux très grands demi-cercles sur les côtés de la tête.';

  @override
  String get learnLesson_elephant_step2_practicePrompt =>
      'Ajoute les oreilles !';

  @override
  String get learnLesson_elephant_step3_title => 'Longue trompe';

  @override
  String get learnLesson_elephant_step3_instruction =>
      'Dessine deux longues lignes courbes qui descendent du milieu du visage.';

  @override
  String get learnLesson_elephant_step3_practicePrompt => 'Dessine la trompe !';

  @override
  String get learnLesson_elephant_step4_title => 'Corps énorme';

  @override
  String get learnLesson_elephant_step4_instruction =>
      'Dessine un ovale géant pour le corps de l\'éléphant.';

  @override
  String get learnLesson_elephant_step4_practicePrompt => 'Essaie le corps !';

  @override
  String get learnLesson_elephant_step5_title => 'Pattes solides';

  @override
  String get learnLesson_elephant_step5_instruction =>
      'Ajoute quatre grandes pattes pour soutenir ton éléphant.';

  @override
  String get learnLesson_elephant_step5_practicePrompt => 'Ajoute les pattes !';

  @override
  String get learnLesson_elephant_step6_title => 'Queue et œil';

  @override
  String get learnLesson_elephant_step6_instruction =>
      'Termine ton éléphant avec une petite queue et un œil amical.';

  @override
  String get learnLesson_elephant_step6_practicePrompt =>
      'Ajoute la queue et l\'œil !';

  @override
  String get learnLesson_tree_title => 'Comment dessiner un arbre';

  @override
  String get learnLesson_tree_description =>
      'Dessine un bel arbre tout vert avec un gros tronc et beaucoup de feuilles.';

  @override
  String get learnLesson_tree_step1_title => 'Le tronc';

  @override
  String get learnLesson_tree_step1_instruction =>
      'Dessine deux grandes lignes verticales pour le tronc.';

  @override
  String get learnLesson_tree_step1_practicePrompt => 'Ajoute le tronc !';

  @override
  String get learnLesson_tree_step2_title => 'Branches principales';

  @override
  String get learnLesson_tree_step2_instruction =>
      'Dessine quelques grandes formes en \"V\" au sommet du tronc.';

  @override
  String get learnLesson_tree_step2_practicePrompt => 'Ajoute les branches !';

  @override
  String get learnLesson_tree_step3_title => 'Cime de l\'arbre';

  @override
  String get learnLesson_tree_step3_instruction =>
      'Dessine une grande forme de nuage duveteux autour de toutes les branches.';

  @override
  String get learnLesson_tree_step3_practicePrompt =>
      'Dessine le haut de l\'arbre !';

  @override
  String get learnLesson_tree_step4_title => 'Pommes';

  @override
  String get learnLesson_tree_step4_instruction =>
      'Ajoute quelques pommes rouges et rondes à ton arbre !';

  @override
  String get learnLesson_tree_step4_practicePrompt => 'Ajoute les pommes !';

  @override
  String get learnLesson_flower_title => 'Comment dessiner une fleur';

  @override
  String get learnLesson_flower_description =>
      'Crée une jolie fleur en commençant par un simple cercle.';

  @override
  String get learnLesson_flower_step1_title => 'Cœur de la fleur';

  @override
  String get learnLesson_flower_step1_instruction =>
      'Dessine un petit cercle au milieu de ta page.';

  @override
  String get learnLesson_flower_step1_practicePrompt => 'Dessine le milieu !';

  @override
  String get learnLesson_flower_step2_title => 'Pétales';

  @override
  String get learnLesson_flower_step2_instruction =>
      'Dessine des pétales tout autour du cercle central.';

  @override
  String get learnLesson_flower_step2_practicePrompt => 'Ajoute les pétales !';

  @override
  String get learnLesson_flower_step3_title => 'Tige et feuilles';

  @override
  String get learnLesson_flower_step3_instruction =>
      'Dessine une longue ligne fine qui descende et ajoute des feuilles.';

  @override
  String get learnLesson_flower_step3_practicePrompt =>
      'Ajoute la tige et les feuilles !';

  @override
  String get learnLesson_flower_step4_title => 'Sol';

  @override
  String get learnLesson_flower_step4_instruction =>
      'Ajoute un peu d\'herbe en bas pour que ta fleur puisse pousser.';

  @override
  String get learnLesson_flower_step4_practicePrompt => 'Dessine le sol !';

  @override
  String get learnLesson_sun_lesson_title => 'Comment dessiner le Soleil';

  @override
  String get learnLesson_sun_lesson_description =>
      'Illumine ta journée en apprenant à dessiner un soleil tout joyeux.';

  @override
  String get learnLesson_sun_lesson_step1_title => 'Cercle solaire';

  @override
  String get learnLesson_sun_lesson_step1_instruction =>
      'Dessine un cercle parfait au milieu.';

  @override
  String get learnLesson_sun_lesson_step1_practicePrompt =>
      'Dessine le cercle !';

  @override
  String get learnLesson_sun_lesson_step2_title => 'Rayons de soleil';

  @override
  String get learnLesson_sun_lesson_step2_instruction =>
      'Dessine beaucoup de lignes droites partant du cercle.';

  @override
  String get learnLesson_sun_lesson_step2_practicePrompt =>
      'Ajoute les rayons !';

  @override
  String get learnLesson_sun_lesson_step3_title => 'Visage joyeux';

  @override
  String get learnLesson_sun_lesson_step3_instruction =>
      'Ajoute deux yeux et un grand sourire à ton soleil.';

  @override
  String get learnLesson_sun_lesson_step3_practicePrompt =>
      'Dessine son visage !';

  @override
  String get learnLesson_sun_lesson_step4_title => 'Nuage compagnon';

  @override
  String get learnLesson_sun_lesson_step4_instruction =>
      'Dessine un petit nuage duveteux à côté de ton soleil joyeux.';

  @override
  String get learnLesson_sun_lesson_step4_practicePrompt => 'Ajoute un nuage !';

  @override
  String get learnLesson_car_lesson_title => 'Comment dessiner une voiture';

  @override
  String get learnLesson_car_lesson_description =>
      'Des roues aux fenêtres, apprends à dessiner une voiture super cool prête à rouler.';

  @override
  String get learnLesson_car_lesson_step1_title => 'Corps principal';

  @override
  String get learnLesson_car_lesson_step1_instruction =>
      'Dessine un long rectangle pour le bas de la voiture.';

  @override
  String get learnLesson_car_lesson_step1_practicePrompt =>
      'Dessine le corps !';

  @override
  String get learnLesson_car_lesson_step2_title => 'Le toit';

  @override
  String get learnLesson_car_lesson_step2_instruction =>
      'Dessine la partie supérieure de la voiture.';

  @override
  String get learnLesson_car_lesson_step2_practicePrompt => 'Ajoute le toit !';

  @override
  String get learnLesson_car_lesson_step3_title => 'Roues';

  @override
  String get learnLesson_car_lesson_step3_instruction =>
      'Dessine deux cercles en bas de la voiture.';

  @override
  String get learnLesson_car_lesson_step3_practicePrompt =>
      'Ajoute les roues !';

  @override
  String get learnLesson_car_lesson_step4_title => 'Détails';

  @override
  String get learnLesson_car_lesson_step4_instruction =>
      'Ajoute une grande fenêtre et un phare tout brillant !';

  @override
  String get learnLesson_car_lesson_step4_practicePrompt =>
      'Ajoute les détails !';

  @override
  String get learnLesson_rocket_lesson_title => 'Comment dessiner une fusée';

  @override
  String get learnLesson_rocket_lesson_description =>
      'Décollage immédiat ! Apprends à dessiner une super fusée qui part vers les étoiles.';

  @override
  String get learnLesson_rocket_lesson_step1_title => 'Corps de la fusée';

  @override
  String get learnLesson_rocket_lesson_step1_instruction =>
      'Dessine un grand rectangle mince debout.';

  @override
  String get learnLesson_rocket_lesson_step1_practicePrompt =>
      'Dessine le corps !';

  @override
  String get learnLesson_rocket_lesson_step2_title => 'Nez et ailerons';

  @override
  String get learnLesson_rocket_lesson_step2_instruction =>
      'Ajoute la pointe sur le dessus et les ailerons en bas.';

  @override
  String get learnLesson_rocket_lesson_step2_practicePrompt =>
      'Ajoute la pointe et les ailerons !';

  @override
  String get learnLesson_rocket_lesson_step3_title => 'Détails et feu';

  @override
  String get learnLesson_rocket_lesson_step3_instruction =>
      'Ajoute la fenêtre et les flammes qui sortent du moteur.';

  @override
  String get learnLesson_rocket_lesson_step3_practicePrompt =>
      'Ajoute les détails !';

  @override
  String get learnLesson_rocket_lesson_step4_title => 'Étoiles';

  @override
  String get learnLesson_rocket_lesson_step4_instruction =>
      'Dessine quelques étoiles brillantes autour de ta fusée !';

  @override
  String get learnLesson_rocket_lesson_step4_practicePrompt =>
      'Ajoute des étoiles !';

  @override
  String get learnLesson_boat_title => 'Comment dessiner un bateau';

  @override
  String get learnLesson_boat_description =>
      'Prends le large en apprenant à dessiner un joli voilier sur les vagues de l\'océan.';

  @override
  String get learnLesson_boat_step1_title => 'La coque';

  @override
  String get learnLesson_boat_step1_instruction => 'Dessine le bas du bateau.';

  @override
  String get learnLesson_boat_step1_practicePrompt => 'Dessine le bas !';

  @override
  String get learnLesson_boat_step2_title => 'Le pont';

  @override
  String get learnLesson_boat_step2_instruction =>
      'Ajoute la partie supérieure plate du bateau.';

  @override
  String get learnLesson_boat_step2_practicePrompt => 'Ajoute le dessus !';

  @override
  String get learnLesson_boat_step3_title => 'Le mât et la voile';

  @override
  String get learnLesson_boat_step3_instruction =>
      'Dessine un grand mât et une grande voile.';

  @override
  String get learnLesson_boat_step3_practicePrompt =>
      'Ajoute le mât et la voile !';

  @override
  String get learnLesson_boat_step4_title => 'Détails et vagues';

  @override
  String get learnLesson_boat_step4_instruction =>
      'Ajoute une fenêtre au bateau et quelques vagues dans l\'eau !';

  @override
  String get learnLesson_boat_step4_practicePrompt => 'Ajoute les détails !';

  @override
  String get learnLesson_monkey_title => 'Comment dessiner un singe';

  @override
  String get learnLesson_monkey_description =>
      'Dessine un petit singe rigolo avec de grandes oreilles et une longue queue toute bouclée.';

  @override
  String get learnLesson_monkey_step1_title => 'Dessine la tête';

  @override
  String get learnLesson_monkey_step1_instruction =>
      'Dessine un grand cercle pour la tête du singe.';

  @override
  String get learnLesson_monkey_step1_practicePrompt => 'Ajoute la tête !';

  @override
  String get learnLesson_monkey_step2_title => 'Grandes oreilles';

  @override
  String get learnLesson_monkey_step2_instruction =>
      'Dessine deux grands demi-cercles sur les côtés pour les oreilles.';

  @override
  String get learnLesson_monkey_step2_practicePrompt => 'Ajoute les oreilles !';

  @override
  String get learnLesson_monkey_step3_title => 'Forme du visage';

  @override
  String get learnLesson_monkey_step3_instruction =>
      'Dessine une forme de cœur à l\'intérieur du cercle pour le visage.';

  @override
  String get learnLesson_monkey_step3_practicePrompt =>
      'Dessine la forme du visage !';

  @override
  String get learnLesson_monkey_step4_title => 'Détails du visage';

  @override
  String get learnLesson_monkey_step4_instruction =>
      'Ajoute deux yeux et un petit nez avec un beau sourire.';

  @override
  String get learnLesson_monkey_step4_practicePrompt => 'Dessine son visage !';

  @override
  String get learnLesson_monkey_step5_title => 'Gros bidon';

  @override
  String get learnLesson_monkey_step5_instruction =>
      'Dessine un grand ovale sous la tête pour le ventre du singe.';

  @override
  String get learnLesson_monkey_step5_practicePrompt => 'Ajoute le corps !';

  @override
  String get learnLesson_monkey_step6_title => 'Queue toute bouclée';

  @override
  String get learnLesson_monkey_step6_instruction =>
      'Termine avec une longue ligne bouclée pour la queue du singe.';

  @override
  String get learnLesson_monkey_step6_practicePrompt => 'Ajoute la queue !';

  @override
  String get learnLesson_fish_title => 'Comment dessiner un poisson';

  @override
  String get learnLesson_fish_description =>
      'Crée un petit poisson nageant dans la mer avec des courbes simples.';

  @override
  String get learnLesson_fish_step1_title => 'Corps de poisson';

  @override
  String get learnLesson_fish_step1_instruction =>
      'Dessine une forme ovale pour le corps du poisson.';

  @override
  String get learnLesson_fish_step1_practicePrompt => 'Ajoute le corps !';

  @override
  String get learnLesson_fish_step2_title => 'Queue qui frétille';

  @override
  String get learnLesson_fish_step2_instruction =>
      'Dessine un triangle à l\'arrière pour une queue qui frétille.';

  @override
  String get learnLesson_fish_step2_practicePrompt => 'Ajoute la queue !';

  @override
  String get learnLesson_fish_step3_title => 'Nageoires';

  @override
  String get learnLesson_fish_step3_instruction =>
      'Ajoute deux petits triangles en haut et en bas pour les nageoires.';

  @override
  String get learnLesson_fish_step3_practicePrompt => 'Ajoute les nageoires !';

  @override
  String get learnLesson_fish_step4_title => 'Œil rond';

  @override
  String get learnLesson_fish_step4_instruction =>
      'Ajoute un petit cercle pour l\'œil du poisson.';

  @override
  String get learnLesson_fish_step4_practicePrompt => 'Dessine l\'œil !';

  @override
  String get learnLesson_fish_step5_title => 'Bulles';

  @override
  String get learnLesson_fish_step5_instruction =>
      'Ajoute quelques petites bulles devant ton poisson !';

  @override
  String get learnLesson_fish_step5_practicePrompt => 'Dessine des bulles !';

  @override
  String get learnLesson_bird_title => 'Comment dessiner un oiseau';

  @override
  String get learnLesson_bird_description =>
      'Apprends à dessiner un petit oiseau tout mignon prêt à chanter une jolie chanson.';

  @override
  String get learnLesson_bird_step1_title => 'Corps d\'oiseau';

  @override
  String get learnLesson_bird_step1_instruction =>
      'Dessine un bel ovale bien rond pour le corps de l\'oiseau.';

  @override
  String get learnLesson_bird_step1_practicePrompt => 'Ajoute le corps !';

  @override
  String get learnLesson_bird_step2_title => 'Bec pointu';

  @override
  String get learnLesson_bird_step2_instruction =>
      'Dessine un petit triangle sur le côté pour le bec.';

  @override
  String get learnLesson_bird_step2_practicePrompt => 'Ajoute le bec !';

  @override
  String get learnLesson_bird_step3_title => 'Aile pliée';

  @override
  String get learnLesson_bird_step3_instruction =>
      'Dessine une courbe plus petite à l\'intérieur pour l\'aile de l\'oiseau.';

  @override
  String get learnLesson_bird_step3_practicePrompt => 'Dessine l\'aile !';

  @override
  String get learnLesson_bird_step4_title => 'Petite queue';

  @override
  String get learnLesson_bird_step4_instruction =>
      'Ajoute quelques lignes à l\'arrière pour les plumes de la queue.';

  @override
  String get learnLesson_bird_step4_practicePrompt => 'Ajoute la queue !';

  @override
  String get learnLesson_bird_step5_title => 'Pattes d\'oiseau';

  @override
  String get learnLesson_bird_step5_instruction =>
      'Termine avec deux petites lignes pour les pattes.';

  @override
  String get learnLesson_bird_step5_practicePrompt => 'Ajoute les pattes !';

  @override
  String get learnLesson_bunny_title => 'Comment dessiner un lapin';

  @override
  String get learnLesson_bunny_description =>
      'Dessine un petit lapin tout doux avec de longues oreilles et une petite queue en pompon.';

  @override
  String get learnLesson_bunny_step1_title => 'Tête de lapin';

  @override
  String get learnLesson_bunny_step1_instruction =>
      'Dessine un cercle moyen pour la tête du lapin.';

  @override
  String get learnLesson_bunny_step1_practicePrompt => 'Ajoute la tête !';

  @override
  String get learnLesson_bunny_step2_title => 'Longues oreilles';

  @override
  String get learnLesson_bunny_step2_instruction =>
      'Dessine deux très longs ovales sur le dessus pour les oreilles.';

  @override
  String get learnLesson_bunny_step2_practicePrompt => 'Ajoute les oreilles !';

  @override
  String get learnLesson_bunny_step3_title => 'Visage de lapin';

  @override
  String get learnLesson_bunny_step3_instruction =>
      'Ajoute les yeux, un petit nez et des moustaches !';

  @override
  String get learnLesson_bunny_step3_practicePrompt => 'Dessine son visage !';

  @override
  String get learnLesson_bunny_step4_title => 'Grand corps';

  @override
  String get learnLesson_bunny_step4_instruction =>
      'Dessine un plus grand ovale attaché à la tête pour le corps du lapin.';

  @override
  String get learnLesson_bunny_step4_practicePrompt => 'Ajoute le corps !';

  @override
  String get learnLesson_bunny_step5_title => 'Petite queue en pompon';

  @override
  String get learnLesson_bunny_step5_instruction =>
      'Termine avec une petite queue ronde et pomponnée !';

  @override
  String get learnLesson_bunny_step5_practicePrompt => 'Ajoute la queue !';

  @override
  String get learnLesson_frog_title => 'Comment dessiner une grenouille';

  @override
  String get learnLesson_frog_description =>
      'Dessine une grenouille joyeuse prête à sauter dans sa mare.';

  @override
  String get learnLesson_frog_step1_title => 'Grande tête';

  @override
  String get learnLesson_frog_step1_instruction =>
      'Dessine un ovale large pour la tête de la grenouille.';

  @override
  String get learnLesson_frog_step1_practicePrompt => 'Ajoute la tête !';

  @override
  String get learnLesson_frog_step2_title => 'Gros yeux rigolos';

  @override
  String get learnLesson_frog_step2_instruction =>
      'Dessine deux grands cercles sur le dessus pour les yeux qui regardent.';

  @override
  String get learnLesson_frog_step2_practicePrompt => 'Ajoute les yeux !';

  @override
  String get learnLesson_frog_step3_title => 'Grande bouche';

  @override
  String get learnLesson_frog_step3_instruction =>
      'Dessine une grande ligne courbe joyeuse pour la bouche.';

  @override
  String get learnLesson_frog_step3_practicePrompt => 'Dessine la bouche !';

  @override
  String get learnLesson_frog_step4_title => 'Pattes avant';

  @override
  String get learnLesson_frog_step4_instruction =>
      'Dessine deux pattes droites qui descendent de la tête.';

  @override
  String get learnLesson_frog_step4_practicePrompt =>
      'Ajoute les pattes avant !';

  @override
  String get learnLesson_frog_step5_title => 'Pattes pour sauter';

  @override
  String get learnLesson_frog_step5_instruction =>
      'Termine avec de grandes pattes arrière puissantes pour sauter !';

  @override
  String get learnLesson_frog_step5_practicePrompt =>
      'Ajoute les pattes arrière !';

  @override
  String get learnLesson_ladybug_title => 'Comment dessiner une coccinelle';

  @override
  String get learnLesson_ladybug_description =>
      'Dessine une jolie coccinelle avec ses petits points noirs porte-bonheur.';

  @override
  String get learnLesson_ladybug_step1_title => 'Corps rond';

  @override
  String get learnLesson_ladybug_step1_instruction =>
      'Dessine un grand cercle pour le corps de la coccinelle.';

  @override
  String get learnLesson_ladybug_step1_practicePrompt => 'Ajoute le corps !';

  @override
  String get learnLesson_ladybug_step2_title => 'Petite tête';

  @override
  String get learnLesson_ladybug_step2_instruction =>
      'Dessine un petit demi-cercle en haut pour la tête.';

  @override
  String get learnLesson_ladybug_step2_practicePrompt => 'Ajoute la tête !';

  @override
  String get learnLesson_ladybug_step3_title => 'Ligne du milieu';

  @override
  String get learnLesson_ladybug_step3_instruction =>
      'Dessine une ligne droite au milieu pour les ailes.';

  @override
  String get learnLesson_ladybug_step3_practicePrompt => 'Dessine la ligne !';

  @override
  String get learnLesson_ladybug_step4_title => 'Points noirs';

  @override
  String get learnLesson_ladybug_step4_instruction =>
      'Ajoute quelques petits cercles sur les ailes pour les points.';

  @override
  String get learnLesson_ladybug_step4_practicePrompt => 'Ajoute les points !';

  @override
  String get learnLesson_ladybug_step5_title => 'Petites pattes';

  @override
  String get learnLesson_ladybug_step5_instruction =>
      'Termine avec six petites pattes sur les côtés.';

  @override
  String get learnLesson_ladybug_step5_practicePrompt => 'Ajoute les pattes !';

  @override
  String get learnLesson_cherries_title => 'Comment dessiner des cerises';

  @override
  String get learnLesson_cherries_description =>
      'Dessine deux cerises toutes rouges suspendues à une tige.';

  @override
  String get learnLesson_cherries_step1_title => 'Deux petits cercles';

  @override
  String get learnLesson_cherries_step1_instruction =>
      'Dessine deux petits cercles bien ronds l\'un à côté de l\'autre.';

  @override
  String get learnLesson_cherries_step1_practicePrompt =>
      'Ajoute les cerises !';

  @override
  String get learnLesson_cherries_step2_title => 'Longues tiges';

  @override
  String get learnLesson_cherries_step2_instruction =>
      'Dessine deux longues lignes qui se rejoignent en haut.';

  @override
  String get learnLesson_cherries_step2_practicePrompt => 'Ajoute les tiges !';

  @override
  String get learnLesson_cherries_step3_title => 'Grande feuille';

  @override
  String get learnLesson_cherries_step3_instruction =>
      'Termine avec une feuille verte au sommet des tiges.';

  @override
  String get learnLesson_cherries_step3_practicePrompt => 'Ajoute la feuille !';

  @override
  String get learnLesson_moon_title => 'Comment dessiner la Lune';

  @override
  String get learnLesson_moon_description =>
      'Dessine un joli croissant de lune qui veille sur la nuit.';

  @override
  String get learnLesson_moon_step1_title => 'Forme de lune';

  @override
  String get learnLesson_moon_step1_instruction =>
      'Dessine une grande forme de \"C\" pour la lune.';

  @override
  String get learnLesson_moon_step1_practicePrompt => 'Ajoute la lune !';

  @override
  String get learnLesson_moon_step2_title => 'Visage qui fait dodo';

  @override
  String get learnLesson_moon_step2_instruction =>
      'Ajoute un petit œil et un doux sourire.';

  @override
  String get learnLesson_moon_step2_practicePrompt => 'Dessine son visage !';

  @override
  String get learnLesson_moon_step3_title => 'Étoiles scintillantes';

  @override
  String get learnLesson_moon_step3_instruction =>
      'Dessine quelques petites étoiles autour de la lune.';

  @override
  String get learnLesson_moon_step3_practicePrompt => 'Ajoute les étoiles !';

  @override
  String get learnLesson_balloon_title => 'Comment dessiner une montgolfière';

  @override
  String get learnLesson_balloon_description =>
      'Dessine une belle montgolfière colorée qui flotte haut dans le ciel.';

  @override
  String get learnLesson_balloon_step1_title => 'Gros ballon';

  @override
  String get learnLesson_balloon_step1_instruction =>
      'Dessine une grosse forme de poire à l\'envers.';

  @override
  String get learnLesson_balloon_step1_practicePrompt => 'Ajoute le ballon !';

  @override
  String get learnLesson_balloon_step2_title => 'Petites cordes';

  @override
  String get learnLesson_balloon_step2_instruction =>
      'Dessine quatre lignes qui descendent du ballon.';

  @override
  String get learnLesson_balloon_step2_practicePrompt => 'Ajoute les cordes !';

  @override
  String get learnLesson_balloon_step3_title => 'Le petit panier';

  @override
  String get learnLesson_balloon_step3_instruction =>
      'Dessine un petit panier carré au bas des cordes.';

  @override
  String get learnLesson_balloon_step3_practicePrompt => 'Ajoute le panier !';

  @override
  String get learnLesson_balloon_step4_title => 'Motifs du ballon';

  @override
  String get learnLesson_balloon_step4_instruction =>
      'Termine avec quelques rayures ou motifs sur le ballon.';

  @override
  String get learnLesson_balloon_step4_practicePrompt => 'Ajoute des motifs !';

  @override
  String get learnLesson_bicycle_title => 'Comment dessiner un vélo';

  @override
  String get learnLesson_bicycle_description =>
      'Apprends à dessiner un vélo avec deux roues bien rondes et un cadre tout fort.';

  @override
  String get learnLesson_bicycle_step1_title => 'Deux roues';

  @override
  String get learnLesson_bicycle_step1_instruction =>
      'Dessine deux cercles bien ronds pour les roues.';

  @override
  String get learnLesson_bicycle_step1_practicePrompt => 'Ajoute les roues !';

  @override
  String get learnLesson_bicycle_step2_title => 'Le cadre';

  @override
  String get learnLesson_bicycle_step2_instruction =>
      'Dessine des triangles qui relient les roues pour le cadre.';

  @override
  String get learnLesson_bicycle_step2_practicePrompt => 'Ajoute le cadre !';

  @override
  String get learnLesson_bicycle_step3_title => 'Le guidon';

  @override
  String get learnLesson_bicycle_step3_instruction =>
      'Ajoute une forme de T à l\'avant pour diriger.';

  @override
  String get learnLesson_bicycle_step3_practicePrompt => 'Ajoute le guidon !';

  @override
  String get learnLesson_bicycle_step4_title => 'La selle';

  @override
  String get learnLesson_bicycle_step4_instruction =>
      'Termine avec un petit triangle sur le dessus pour la selle.';

  @override
  String get learnLesson_bicycle_step4_practicePrompt => 'Ajoute la selle !';
}
