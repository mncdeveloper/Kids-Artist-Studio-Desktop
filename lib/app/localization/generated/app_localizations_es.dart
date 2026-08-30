// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Kids Artist Studio';

  @override
  String get navStudio => 'Estudio';

  @override
  String get navDraw => 'Dibujar';

  @override
  String get navColoring => 'Colorear';

  @override
  String get navLearn => 'Aprender';

  @override
  String get navGallery => 'Galería';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get studioHeroTitle => 'Kids Artist Studio';

  @override
  String get studioHeroSubtitle => '¡Vamos a crear algo increíble!';

  @override
  String get studioHeroBody => 'Dibuja, aprende y explora tu creatividad.';

  @override
  String get studioQuickActionsTitle => 'Acciones rápidas';

  @override
  String get studioRecentWorkTitle => 'Trabajo reciente';

  @override
  String get studioViewGallery => 'Ver galería';

  @override
  String get studioEmptyStateTitle => 'Aún no hay obras maestras';

  @override
  String get studioEmptyStateSubtitle => 'Tu próxima gran obra comienza aquí.';

  @override
  String get studioStartDrawing => 'Empezar a dibujar';

  @override
  String get studioLoading => 'Cargando tu estudio...';

  @override
  String get studioErrorTitle => 'Error al cargar el estudio';

  @override
  String get drawCreativeCanvas => 'Lienzo creativo';

  @override
  String get drawSectionCreate => 'CREAR';

  @override
  String get drawSectionActions => 'ACCIONES';

  @override
  String get drawToolBrush => 'Pincel';

  @override
  String get drawToolEraser => 'Borrador';

  @override
  String get drawToolShapes => 'Formas';

  @override
  String get drawToolStamps => 'Sellos';

  @override
  String get drawToolStickers => 'Pegatinas';

  @override
  String get drawToolFill => 'Relleno';

  @override
  String get drawToolText => 'Texto';

  @override
  String get drawActionCanvas => 'Lienzo';

  @override
  String get drawActionUndo => 'Deshacer';

  @override
  String get drawActionRedo => 'Rehacer';

  @override
  String get drawActionSave => 'Guardar';

  @override
  String get drawActionDelete => 'Eliminar';

  @override
  String drawOptions(String tool) {
    return 'Opciones de $tool';
  }

  @override
  String drawSelectedFeedback(String tool) {
    return '$tool seleccionado';
  }

  @override
  String get drawSaveDialogTitle => '¿Guardar cambios?';

  @override
  String get drawSaveDialogMessage =>
      '¿Quieres actualizar el dibujo original o crear una copia nueva?';

  @override
  String get drawSaveDialogUpdate => 'Actualizar dibujo';

  @override
  String get drawSaveDialogCreateCopy => 'Crear copia';

  @override
  String get drawClearDialogTitle => '¿Borrar dibujo actual?';

  @override
  String get drawClearDialogMessage => 'Esta acción no se puede deshacer.';

  @override
  String get drawClearDialogConfirm => 'Descartar';

  @override
  String get drawStatusSaving => 'Guardando...';

  @override
  String get drawStatusUnsaved => 'Sin guardar';

  @override
  String get drawStatusSaved => 'Guardado';

  @override
  String get drawStatusError => 'Error al guardar';

  @override
  String get drawTextHint => 'Escribe algo...';

  @override
  String get drawTextBold => 'Negrita';

  @override
  String get drawSizeSmall => 'Pequeño';

  @override
  String get drawSizeMedium => 'Mediano';

  @override
  String get drawSizeLarge => 'Grande';

  @override
  String get drawSizeXLarge => 'Muy grande';

  @override
  String get drawCustomColorTitle => 'Color personalizado';

  @override
  String get coloringTitle => 'Colorear';

  @override
  String get coloringPages => 'Dibujos para colorear';

  @override
  String get coloringChooseColor => 'Elige un color';

  @override
  String get coloringReset => 'Restablecer';

  @override
  String get coloringErrorLoad => 'Error al cargar la página';

  @override
  String get coloringExit => 'Salir';

  @override
  String get coloringHeroBody => '¡Elige un dibujo para colorear!';

  @override
  String get coloringCategoryAll => 'Todos';

  @override
  String get coloringComingSoon => 'Más aventuras para colorear próximamente';

  @override
  String get coloringEmptyCategory => 'Esta categoría aún no tiene dibujos.';

  @override
  String get learnHeroTitle => 'Aprende a dibujar';

  @override
  String get learnHeroSubtitle =>
      '¡Divertidas lecciones paso a paso para niños!';

  @override
  String get learnSectionContinue => 'Continuar aprendiendo';

  @override
  String get learnSectionYourLearning => 'Tu aprendizaje';

  @override
  String get learnSectionCategories => 'Elige una categoría';

  @override
  String get learnStatusCompleted => 'Completado';

  @override
  String get learnStatusInProgress => 'En curso';

  @override
  String learnProgressStep(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get learnEmptyCategories => 'No se encontraron categorías';

  @override
  String get learnLoading => 'Cargando lecciones...';

  @override
  String get galleryTitle => 'Galería';

  @override
  String galleryArtworkCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obras',
      one: '1 obra',
    );
    return '$_temp0';
  }

  @override
  String get galleryEmptyTitle => 'Aún no hay obras';

  @override
  String get galleryEmptySubtitle =>
      'Tus creaciones guardadas aparecerán aquí.';

  @override
  String get galleryCreateFirst => 'Crear primer dibujo';

  @override
  String get galleryLoading => 'Cargando galería...';

  @override
  String get galleryErrorTitle => 'Error al cargar la galería';

  @override
  String get galleryDeleteConfirmTitle => '¿Eliminar obra?';

  @override
  String get galleryDeleteConfirmMessage =>
      '¿Estás seguro de que quieres eliminar esta obra? Esto no se puede deshacer.';

  @override
  String get galleryDeleteConfirmAction => 'Eliminar';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsSectionLanguage => 'Idioma';

  @override
  String get settingsSectionSound => 'Sonido y vibración';

  @override
  String get settingsSectionData => 'Datos';

  @override
  String get settingsSectionInfo => 'Información';

  @override
  String get settingsThemeTitle => 'Tema';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsLanguageTitle => 'Idioma';

  @override
  String get settingsLanguageSubtitle => 'Elige tu idioma preferido';

  @override
  String get settingsSoundTitle => 'Efectos de sonido';

  @override
  String get settingsSoundSubtitle =>
      'Reproducir sonidos divertidos al dibujar';

  @override
  String get settingsHapticsTitle => 'Respuesta háptica';

  @override
  String get settingsHapticsSubtitle =>
      'Siente las herramientas mientras dibujas';

  @override
  String get settingsResetTitle => 'Restablecer todos los datos';

  @override
  String get settingsResetSubtitle =>
      'Restaurar valores predeterminados y borrar progreso';

  @override
  String get settingsResetDialogTitle => '¿Restablecer ajustes?';

  @override
  String get settingsResetDialogMessage =>
      'Esto restablecerá todos los ajustes a sus valores predeterminados. Tus obras no se borrarán.';

  @override
  String get settingsResetConfirm => 'Restablecer';

  @override
  String get settingsResetSuccess => 'Ajustes restablecidos con éxito';

  @override
  String get settingsLoading => 'Cargando ajustes...';

  @override
  String get settingsErrorTitle => 'Error de carga';

  @override
  String get settingsErrorMessage => 'Algo salió mal';

  @override
  String get settingsErrorRetry => 'Reintentar';

  @override
  String get settingsVersionTitle => 'Versión';

  @override
  String get settingsPlatformTitle => 'Plataforma';

  @override
  String get settingsSectionAbout => 'Acerca de / Más';

  @override
  String get settingsSimilarAppsTitle => 'Aplicaciones similares';

  @override
  String get settingsSimilarAppsSubtitle =>
      'Descubre otra aplicación creativa para niños.';

  @override
  String get settingsMoreAppsTitle => 'Más aplicaciones de MNC Developer';

  @override
  String get settingsMoreAppsSubtitle =>
      'Explora más aplicaciones del desarrollador.';

  @override
  String get settingsQuestionsTitle => '¿Preguntas o sugerencias?';

  @override
  String get settingsQuestionsSubtitle => 'Nos encantaría saber de ti.';

  @override
  String get rateUsTitle => '¿Te gusta Kids Artist Studio?';

  @override
  String get rateUsMessage =>
      '¡Esperamos que te diviertas creando! Si estás disfrutando de la aplicación, nos encantaría saber tu opinión.';

  @override
  String get rateUsAction => 'Valorar';

  @override
  String get rateUsNotNow => 'Ahora no';

  @override
  String get rateUsSimilarApps => 'Aplicaciones similares';

  @override
  String get drawStickerLockedTitle => 'Pegatinas de vacaciones';

  @override
  String get drawStickerLockedMessage =>
      'Estas pegatinas están bloqueadas por ahora.';

  @override
  String get drawSaveDrawingTitle => '¿Quieres guardar tu dibujo?';

  @override
  String get drawSaveChangesTitle => '¿Quieres guardar tus cambios?';

  @override
  String get drawUpdateAction => 'Actualizar';

  @override
  String get drawSaveAsNewAction => 'Guardar como nuevo';

  @override
  String get drawDiscardDrawingTitle => '¿Quieres borrar este dibujo?';

  @override
  String get drawDiscardDrawingMessage => 'Tus cambios se perderán.';

  @override
  String get drawKeepEditing => 'Seguir dibujando';

  @override
  String get drawDiscard => 'Borrar';

  @override
  String get parentalGateTitle => 'Control parental';

  @override
  String get parentalGateMessage =>
      'Por favor, resuelve este problema matemático para continuar.';

  @override
  String parentalGateQuestion(int a, int b) {
    return '¿Cuánto es $a + $b?';
  }

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonReset => 'Restablecer';

  @override
  String get commonClear => 'Limpiar';

  @override
  String get commonDone => 'Hecho';

  @override
  String get commonCreate => 'Crear';

  @override
  String get commonStart => 'Empezar';

  @override
  String get commonFinish => 'Terminar';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonApply => 'Aplicar';

  @override
  String get commonDiscard => 'Descartar';

  @override
  String get commonErrorOccurred => 'Ocurrió un error';

  @override
  String get commonTryAgain => '¡Inténtalo de nuevo!';

  @override
  String get commonCouldNotOpenLink => 'No se pudo abrir el enlace';

  @override
  String get exportSave => 'Guardar imagen';

  @override
  String get exportShare => 'Compartir';

  @override
  String get exportSuccess => '¡Imagen guardada!';

  @override
  String get exportError => 'Error de exportación';

  @override
  String get exitTitle => '¿Salir de Kids Artist Studio?';

  @override
  String get exitMessage =>
      '¿Estás seguro de que quieres cerrar la aplicación?';

  @override
  String get exitStay => 'Quedarse';

  @override
  String get exitAction => 'Salir';

  @override
  String get languageSystemDefault => 'Predeterminado del sistema';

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
  String get onboardingWelcomeTitle => '¡Bienvenido a Kids Artist Studio!';

  @override
  String get onboardingWelcomeSubtitle =>
      'Un lugar divertido para dibujar, colorear y aprender, hecho para pequeños artistas curiosos.';

  @override
  String get onboardingCreateTitle => '¡Vamos a crear!';

  @override
  String get onboardingCreateSubtitle =>
      'Usa pinceles, colores, formas, pegatinas y más para convertir tus ideas en arte.';

  @override
  String get onboardingDrawTitle => 'Dibuja. Colorea. Crea.';

  @override
  String get onboardingDrawSubtitle =>
      'Empieza con un lienzo en blanco, explora herramientas creativas y personaliza cada imagen.';

  @override
  String get onboardingLearnTitle => '¡Aprende algo nuevo!';

  @override
  String get onboardingLearnSubtitle =>
      'Sigue lecciones divertidas paso a paso y mejora tus habilidades de dibujo poco a poco.';

  @override
  String get onboardingFinishAction => '¡Vamos a crear!';

  @override
  String get onboardingSkipAction => 'Saltar';

  @override
  String get onboardingNextAction => 'Siguiente';

  @override
  String get onboardingBackAction => 'Atrás';

  @override
  String get learnOverviewTitle => 'Resumen de la lección';

  @override
  String get learnDifficultyEasy => 'Fácil';

  @override
  String get learnDifficultyMedium => 'Intermedio';

  @override
  String get learnDifficultyAdvanced => 'Avanzado';

  @override
  String learnDuration(int count) {
    return '$count min';
  }

  @override
  String learnStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pasos',
      one: '1 paso',
    );
    return '$_temp0';
  }

  @override
  String get learnStatusNotStarted => 'No empezado';

  @override
  String get learnWhatYoullLearn => 'Qué aprenderás:';

  @override
  String get learnStartLesson => 'Empezar lección';

  @override
  String get learnContinueLesson => 'Continuar lección';

  @override
  String get learnPracticeAgain => 'Practicar de nuevo';

  @override
  String get learnLoadingLessons => 'Buscando lecciones...';

  @override
  String get learnLoadingProgress => 'Cargando progreso...';

  @override
  String get learnLoadingDetails => 'Cargando detalles de la lección...';

  @override
  String get learnErrorLoad => 'Error al cargar las lecciones';

  @override
  String get learnErrorNotFound => 'Lección no encontrada';

  @override
  String get learnNoSteps => 'No se encontraron pasos para esta lección.';

  @override
  String get learnResuming => 'Reanudando lección...';

  @override
  String get learnPreparing => 'Preparando lección...';

  @override
  String get learnExitTooltip => 'Salir de la lección';

  @override
  String get learnNowYouTry => '¡Ahora te toca a ti!';

  @override
  String get learnTryDrawingHint => '¡Intenta dibujar algo primero!';

  @override
  String get learnClearPracticeTooltip => 'Limpiar práctica';

  @override
  String get learnNextStep => 'Siguiente paso';

  @override
  String get learnPreviousStep => 'Anterior';

  @override
  String get learnFinish => 'Terminar';

  @override
  String get learnIllustrationSoon => 'Ilustración próximamente';

  @override
  String get learnGreatJob => '¡Buen trabajo!';

  @override
  String get learnYouFinished => 'Has terminado';

  @override
  String learnCompletionSummary(int current, int total) {
    return '✓ $current de $total pasos completados.';
  }

  @override
  String get learnBackToLessons => 'Volver a las lecciones';

  @override
  String get learnCategory_animals => 'Animales';

  @override
  String get learnCategory_nature => 'Naturaleza';

  @override
  String get learnCategory_vehicles => 'Vehículos';

  @override
  String get learnLesson_cat_title => 'Cómo dibujar un gato';

  @override
  String get learnLesson_cat_description =>
      'Aprende cómo simples círculos, triángulos y líneas pueden convertirse en un gatito amigable.';

  @override
  String get learnLesson_cat_step1_title => 'Dibuja la cabeza';

  @override
  String get learnLesson_cat_step1_instruction =>
      'Dibuja un círculo grande para la cabeza del gato.';

  @override
  String get learnLesson_cat_step1_tip =>
      '¡Intenta que sea lo más redondo posible!';

  @override
  String get learnLesson_cat_step1_practicePrompt => '¡Añade la cabeza!';

  @override
  String get learnLesson_cat_step2_title => 'Añade las orejas';

  @override
  String get learnLesson_cat_step2_instruction =>
      'Dibuja dos triángulos encima de la cabeza para las orejas.';

  @override
  String get learnLesson_cat_step2_tip => '¡Hazlas del mismo tamaño!';

  @override
  String get learnLesson_cat_step2_practicePrompt => '¡Añade las orejas!';

  @override
  String get learnLesson_cat_step3_title => 'Detalles de la cara';

  @override
  String get learnLesson_cat_step3_instruction =>
      'Añade dos círculos pequeños para los ojos, un triangulito para la nariz y una línea curva para la boca.';

  @override
  String get learnLesson_cat_step3_practicePrompt => '¡Dibuja la cara!';

  @override
  String get learnLesson_cat_step4_title => 'Añade el cuerpo';

  @override
  String get learnLesson_cat_step4_instruction =>
      'Dibuja un óvalo grande debajo de la cabeza para el cuerpo del gato.';

  @override
  String get learnLesson_cat_step4_practicePrompt => '¡Prueba el cuerpo!';

  @override
  String get learnLesson_cat_step5_title => 'Piernas y patitas';

  @override
  String get learnLesson_cat_step5_instruction =>
      'Dibuja cuatro óvalos pequeños en la parte inferior del cuerpo para las piernas.';

  @override
  String get learnLesson_cat_step5_practicePrompt => '¡Añade las piernas!';

  @override
  String get learnLesson_cat_step6_title => 'Cola y bigotes';

  @override
  String get learnLesson_cat_step6_instruction =>
      'Dibuja una línea larga y curva para la cola y los bigotes.';

  @override
  String get learnLesson_cat_step6_practicePrompt => '¡Termina con la cola!';

  @override
  String get learnLesson_dog_title => 'Cómo dibujar un perro';

  @override
  String get learnLesson_dog_description =>
      'Sigue estos sencillos pasos para dibujar un perrito feliz con orejas caídas.';

  @override
  String get learnLesson_dog_step1_title => 'Dibuja la cabeza';

  @override
  String get learnLesson_dog_step1_instruction =>
      'Dibuja un círculo para la cabeza del perrito.';

  @override
  String get learnLesson_dog_step1_practicePrompt => '¡Añade la cabeza!';

  @override
  String get learnLesson_dog_step2_title => 'Orejas caídas';

  @override
  String get learnLesson_dog_step2_instruction =>
      'Dibuja dos formas largas y redondeadas a los lados de la cabeza.';

  @override
  String get learnLesson_dog_step2_practicePrompt => '¡Añade las orejas!';

  @override
  String get learnLesson_dog_step3_title => 'Ojos y nariz';

  @override
  String get learnLesson_dog_step3_instruction =>
      'Dibuja dos círculos para los ojos y un óvalo más grande para la nariz.';

  @override
  String get learnLesson_dog_step3_practicePrompt => '¡Dibuja la cara!';

  @override
  String get learnLesson_dog_step4_title => 'El cuerpo';

  @override
  String get learnLesson_dog_step4_instruction =>
      'Dibuja un óvalo más grande unido a la cabeza para el cuerpo.';

  @override
  String get learnLesson_dog_step4_practicePrompt => '¡Prueba el cuerpo!';

  @override
  String get learnLesson_dog_step5_title => 'Patas y cola';

  @override
  String get learnLesson_dog_step5_instruction =>
      'Añade cuatro patas cortas y una cola pequeña y feliz apuntando hacia arriba.';

  @override
  String get learnLesson_dog_step5_practicePrompt =>
      '¡Añade las patas y la cola!';

  @override
  String get learnLesson_dog_step6_title => 'Toques finales';

  @override
  String get learnLesson_dog_step6_instruction =>
      '¡Añade algunas manchas felices y un collar bonito!';

  @override
  String get learnLesson_dog_step6_practicePrompt =>
      '¡Añade las manchas y el collar!';

  @override
  String get learnLesson_lion_title => 'Cómo dibujar un león';

  @override
  String get learnLesson_lion_description =>
      'Descubre cómo dibujar al poderoso Rey de la Selva con una gran melena valiente.';

  @override
  String get learnLesson_lion_step1_title => 'Dibuja la cara';

  @override
  String get learnLesson_lion_step1_instruction =>
      'Dibuja un círculo mediano para la cara del león.';

  @override
  String get learnLesson_lion_step1_practicePrompt => '¡Añade la cara!';

  @override
  String get learnLesson_lion_step2_title => 'La gran melena';

  @override
  String get learnLesson_lion_step2_instruction =>
      'Dibuja un círculo grande y ondulado alrededor de la cara.';

  @override
  String get learnLesson_lion_step2_practicePrompt => '¡Añade la melena!';

  @override
  String get learnLesson_lion_step3_title => 'Rasgos de león';

  @override
  String get learnLesson_lion_step3_instruction =>
      'Añade ojos y una nariz ancha con una sonrisa.';

  @override
  String get learnLesson_lion_step3_practicePrompt => '¡Dibuja los rasgos!';

  @override
  String get learnLesson_lion_step4_title => 'Cuerpo poderoso';

  @override
  String get learnLesson_lion_step4_instruction =>
      'Dibuja un rectángulo grande con esquinas redondeadas para el cuerpo del león.';

  @override
  String get learnLesson_lion_step4_practicePrompt => '¡Prueba el cuerpo!';

  @override
  String get learnLesson_lion_step5_title => 'Patas fuertes y cola';

  @override
  String get learnLesson_lion_step5_instruction =>
      'Añade cuatro patas gruesas y una cola.';

  @override
  String get learnLesson_lion_step5_practicePrompt =>
      '¡Añade las patas y la cola!';

  @override
  String get learnLesson_elephant_title => 'Cómo dibujar un elefante';

  @override
  String get learnLesson_elephant_description =>
      'Aprende a dibujar un elefante con sus famosas orejas grandes y su trompa larga y movediza.';

  @override
  String get learnLesson_elephant_step1_title => 'La cabeza';

  @override
  String get learnLesson_elephant_step1_instruction =>
      'Dibuja un círculo grande para la cabeza.';

  @override
  String get learnLesson_elephant_step1_practicePrompt => '¡Añade la cabeza!';

  @override
  String get learnLesson_elephant_step2_title => 'Orejas grandes';

  @override
  String get learnLesson_elephant_step2_instruction =>
      'Dibuja dos semicírculos muy grandes a los lados de la cabeza.';

  @override
  String get learnLesson_elephant_step2_practicePrompt => '¡Añade las orejas!';

  @override
  String get learnLesson_elephant_step3_title => 'Trompa larga';

  @override
  String get learnLesson_elephant_step3_instruction =>
      'Dibuja dos líneas largas y curvas que bajen desde el centro de la cara.';

  @override
  String get learnLesson_elephant_step3_practicePrompt => '¡Dibuja la trompa!';

  @override
  String get learnLesson_elephant_step4_title => 'Cuerpo enorme';

  @override
  String get learnLesson_elephant_step4_instruction =>
      'Dibuja un óvalo gigante para el cuerpo del elefante.';

  @override
  String get learnLesson_elephant_step4_practicePrompt => '¡Prueba el cuerpo!';

  @override
  String get learnLesson_elephant_step5_title => 'Patas robustas';

  @override
  String get learnLesson_elephant_step5_instruction =>
      'Añade cuatro patas grandes para sostener a tu elefante.';

  @override
  String get learnLesson_elephant_step5_practicePrompt => '¡Añade las patas!';

  @override
  String get learnLesson_elephant_step6_title => 'Cola y ojo';

  @override
  String get learnLesson_elephant_step6_instruction =>
      'Termina tu elefante con una cola pequeña y un ojo amigable.';

  @override
  String get learnLesson_elephant_step6_practicePrompt =>
      '¡Añade la cola y el ojo!';

  @override
  String get learnLesson_tree_title => 'Cómo dibujar un árbol';

  @override
  String get learnLesson_tree_description =>
      'Dibuja un árbol alto y fuerte con un tronco grueso y muchas hojas.';

  @override
  String get learnLesson_tree_step1_title => 'El tronco';

  @override
  String get learnLesson_tree_step1_instruction =>
      'Dibuja dos líneas verticales altas para el tronco.';

  @override
  String get learnLesson_tree_step1_practicePrompt => '¡Añade el tronco!';

  @override
  String get learnLesson_tree_step2_title => 'Ramas principales';

  @override
  String get learnLesson_tree_step2_instruction =>
      'Dibuja unas cuantas formas de \"V\" grandes en la parte superior del tronco.';

  @override
  String get learnLesson_tree_step2_practicePrompt => '¡Añade las ramas!';

  @override
  String get learnLesson_tree_step3_title => 'Copa del árbol';

  @override
  String get learnLesson_tree_step3_instruction =>
      'Dibuja una forma de nube grande y esponjosa alrededor de todas las ramas.';

  @override
  String get learnLesson_tree_step3_practicePrompt => '¡Dibuja la copa!';

  @override
  String get learnLesson_tree_step4_title => 'Manzanas';

  @override
  String get learnLesson_tree_step4_instruction =>
      '¡Añade algunas manzanas rojas y redondas a tu árbol!';

  @override
  String get learnLesson_tree_step4_practicePrompt => '¡Añade las manzanas!';

  @override
  String get learnLesson_flower_title => 'Cómo dibujar una flor';

  @override
  String get learnLesson_flower_description =>
      'Crea una hermosa flor en flor empezando con solo un círculo simple.';

  @override
  String get learnLesson_flower_step1_title => 'Centro de la flor';

  @override
  String get learnLesson_flower_step1_instruction =>
      'Dibuja un círculo pequeño en medio de tu página.';

  @override
  String get learnLesson_flower_step1_practicePrompt => '¡Dibuja el centro!';

  @override
  String get learnLesson_flower_step2_title => 'Pétalos';

  @override
  String get learnLesson_flower_step2_instruction =>
      'Dibuja pétalos alrededor del círculo central.';

  @override
  String get learnLesson_flower_step2_practicePrompt => '¡Añade los pétalos!';

  @override
  String get learnLesson_flower_step3_title => 'Tallo y hojas';

  @override
  String get learnLesson_flower_step3_instruction =>
      'Dibuja una línea larga y fina hacia abajo y añade hojas.';

  @override
  String get learnLesson_flower_step3_practicePrompt =>
      '¡Añade el tallo y las hojas!';

  @override
  String get learnLesson_flower_step4_title => 'Suelo';

  @override
  String get learnLesson_flower_step4_instruction =>
      'Añade algo de hierba en la parte inferior para que tu flor crezca.';

  @override
  String get learnLesson_flower_step4_practicePrompt => '¡Dibuja el suelo!';

  @override
  String get learnLesson_sun_lesson_title => 'Cómo dibujar el Sol';

  @override
  String get learnLesson_sun_lesson_description =>
      'Alegra tu día aprendiendo a dibujar un sol radiante y feliz.';

  @override
  String get learnLesson_sun_lesson_step1_title => 'Círculo solar';

  @override
  String get learnLesson_sun_lesson_step1_instruction =>
      'Dibuja un círculo perfecto en el centro.';

  @override
  String get learnLesson_sun_lesson_step1_practicePrompt =>
      '¡Dibuja el círculo!';

  @override
  String get learnLesson_sun_lesson_step2_title => 'Rayos de sol';

  @override
  String get learnLesson_sun_lesson_step2_instruction =>
      'Dibuja muchas líneas rectas que salgan del círculo.';

  @override
  String get learnLesson_sun_lesson_step2_practicePrompt => '¡Añade los rayos!';

  @override
  String get learnLesson_sun_lesson_step3_title => 'Cara feliz';

  @override
  String get learnLesson_sun_lesson_step3_instruction =>
      'Añade dos ojos y una gran sonrisa a tu sol.';

  @override
  String get learnLesson_sun_lesson_step3_practicePrompt => '¡Dibuja la cara!';

  @override
  String get learnLesson_sun_lesson_step4_title => 'Compañera nube';

  @override
  String get learnLesson_sun_lesson_step4_instruction =>
      'Dibuja una nube esponjosa al lado de tu sol feliz.';

  @override
  String get learnLesson_sun_lesson_step4_practicePrompt => '¡Añade una nube!';

  @override
  String get learnLesson_car_lesson_title => 'Cómo dibujar un coche';

  @override
  String get learnLesson_car_lesson_description =>
      'Desde las ruedas hasta las ventanas, aprende a dibujar un coche genial listo para la carretera.';

  @override
  String get learnLesson_car_lesson_step1_title => 'Cuerpo principal';

  @override
  String get learnLesson_car_lesson_step1_instruction =>
      'Dibuja un rectángulo largo para la parte inferior del coche.';

  @override
  String get learnLesson_car_lesson_step1_practicePrompt =>
      '¡Dibuja el cuerpo!';

  @override
  String get learnLesson_car_lesson_step2_title => 'El techo';

  @override
  String get learnLesson_car_lesson_step2_instruction =>
      'Dibuja la parte superior del coche.';

  @override
  String get learnLesson_car_lesson_step2_practicePrompt => '¡Añade el techo!';

  @override
  String get learnLesson_car_lesson_step3_title => 'Ruedas';

  @override
  String get learnLesson_car_lesson_step3_instruction =>
      'Dibuja dos círculos en la parte inferior del coche.';

  @override
  String get learnLesson_car_lesson_step3_practicePrompt =>
      '¡Añade las ruedas!';

  @override
  String get learnLesson_car_lesson_step4_title => 'Detalles';

  @override
  String get learnLesson_car_lesson_step4_instruction =>
      '¡Añade una ventana grande y un faro brillante!';

  @override
  String get learnLesson_car_lesson_step4_practicePrompt =>
      '¡Añade los detalles!';

  @override
  String get learnLesson_rocket_lesson_title => 'Cómo dibujar un cohete';

  @override
  String get learnLesson_rocket_lesson_description =>
      '¡Despegue! Aprende a dibujar una poderosa nave espacial que se dirige a las estrellas.';

  @override
  String get learnLesson_rocket_lesson_step1_title => 'Cuerpo del cohete';

  @override
  String get learnLesson_rocket_lesson_step1_instruction =>
      'Dibuja un rectángulo alto y delgado de pie.';

  @override
  String get learnLesson_rocket_lesson_step1_practicePrompt =>
      '¡Dibuja el cuerpo!';

  @override
  String get learnLesson_rocket_lesson_step2_title => 'Punta y alerones';

  @override
  String get learnLesson_rocket_lesson_step2_instruction =>
      'Añade el cono en la parte superior y los alerones en la parte inferior.';

  @override
  String get learnLesson_rocket_lesson_step2_practicePrompt =>
      '¡Añade la punta y los alerones!';

  @override
  String get learnLesson_rocket_lesson_step3_title => 'Detalles y fuego';

  @override
  String get learnLesson_rocket_lesson_step3_instruction =>
      'Añade la ventana y el fuego que sale del motor.';

  @override
  String get learnLesson_rocket_lesson_step3_practicePrompt =>
      '¡Añade los detalles!';

  @override
  String get learnLesson_rocket_lesson_step4_title => 'Estrellas';

  @override
  String get learnLesson_rocket_lesson_step4_instruction =>
      '¡Dibuja algunas estrellas brillantes alrededor de tu cohete!';

  @override
  String get learnLesson_rocket_lesson_step4_practicePrompt =>
      '¡Añade algunas estrellas!';

  @override
  String get learnLesson_boat_title => 'Cómo dibujar un barco';

  @override
  String get learnLesson_boat_description =>
      'Zarpa aprendiendo a dibujar un velero clásico sobre las olas del océano.';

  @override
  String get learnLesson_boat_step1_title => 'El casco';

  @override
  String get learnLesson_boat_step1_instruction =>
      'Dibuja la parte inferior del barco.';

  @override
  String get learnLesson_boat_step1_practicePrompt => '¡Dibuja el casco!';

  @override
  String get learnLesson_boat_step2_title => 'La cubierta';

  @override
  String get learnLesson_boat_step2_instruction =>
      'Añade la parte superior plana del barco.';

  @override
  String get learnLesson_boat_step2_practicePrompt => '¡Añade la cubierta!';

  @override
  String get learnLesson_boat_step3_title => 'El mástil y la vela';

  @override
  String get learnLesson_boat_step3_instruction =>
      'Dibuja un mástil alto y una vela grande.';

  @override
  String get learnLesson_boat_step3_practicePrompt =>
      '¡Añade el mástil y la vela!';

  @override
  String get learnLesson_boat_step4_title => 'Detalles y olas';

  @override
  String get learnLesson_boat_step4_instruction =>
      '¡Añade una ventana al barco y algunas olas en el agua!';

  @override
  String get learnLesson_boat_step4_practicePrompt => '¡Añade los detalles!';

  @override
  String get learnLesson_monkey_title => 'Cómo dibujar un mono';

  @override
  String get learnLesson_monkey_description =>
      'Dibuja un mono juguetón con orejas grandes y una cola larga y rizada.';

  @override
  String get learnLesson_monkey_step1_title => 'Dibuja la cabeza';

  @override
  String get learnLesson_monkey_step1_instruction =>
      'Dibuja un círculo grande para la cabeza del mono.';

  @override
  String get learnLesson_monkey_step1_practicePrompt => '¡Añade la cabeza!';

  @override
  String get learnLesson_monkey_step2_title => 'Orejas grandes';

  @override
  String get learnLesson_monkey_step2_instruction =>
      'Dibuja dos semicírculos grandes a los lados para las orejas.';

  @override
  String get learnLesson_monkey_step2_practicePrompt => '¡Añade las orejas!';

  @override
  String get learnLesson_monkey_step3_title => 'Forma de la cara';

  @override
  String get learnLesson_monkey_step3_instruction =>
      'Dibuja una forma parecida a un corazón dentro del círculo para la cara.';

  @override
  String get learnLesson_monkey_step3_practicePrompt =>
      '¡Dibuja la forma de la cara!';

  @override
  String get learnLesson_monkey_step4_title => 'Detalles de la cara';

  @override
  String get learnLesson_monkey_step4_instruction =>
      'Añade dos ojos y una naricita con una sonrisa.';

  @override
  String get learnLesson_monkey_step4_practicePrompt => '¡Dibuja la cara!';

  @override
  String get learnLesson_monkey_step5_title => 'Cuerpo redondo';

  @override
  String get learnLesson_monkey_step5_instruction =>
      'Dibuja un óvalo grande debajo de la cabeza para la barriga del mono.';

  @override
  String get learnLesson_monkey_step5_practicePrompt => '¡Añade el cuerpo!';

  @override
  String get learnLesson_monkey_step6_title => 'Cola rizada';

  @override
  String get learnLesson_monkey_step6_instruction =>
      'Termina con una línea larga y rizada para la cola del mono.';

  @override
  String get learnLesson_monkey_step6_practicePrompt => '¡Añade la cola!';

  @override
  String get learnLesson_fish_title => 'Cómo dibujar un pez';

  @override
  String get learnLesson_fish_description =>
      'Crea un pez feliz nadando en el mar con curvas simples.';

  @override
  String get learnLesson_fish_step1_title => 'Cuerpo de pez';

  @override
  String get learnLesson_fish_step1_instruction =>
      'Dibuja una forma ancha de balón de rugby para el cuerpo del pez.';

  @override
  String get learnLesson_fish_step1_practicePrompt => '¡Añade el cuerpo!';

  @override
  String get learnLesson_fish_step2_title => 'Cola movediza';

  @override
  String get learnLesson_fish_step2_instruction =>
      'Dibuja un triángulo en la parte de atrás para una cola movediza.';

  @override
  String get learnLesson_fish_step2_practicePrompt => '¡Añade la cola!';

  @override
  String get learnLesson_fish_step3_title => 'Aletas';

  @override
  String get learnLesson_fish_step3_instruction =>
      'Añade dos triángulos pequeños en la parte superior e inferior para las aletas.';

  @override
  String get learnLesson_fish_step3_practicePrompt => '¡Añade las aletas!';

  @override
  String get learnLesson_fish_step4_title => 'Ojo redondo';

  @override
  String get learnLesson_fish_step4_instruction =>
      'Añade un circulito para el ojo del pez.';

  @override
  String get learnLesson_fish_step4_practicePrompt => '¡Dibuja el ojo!';

  @override
  String get learnLesson_fish_step5_title => 'Burbujas';

  @override
  String get learnLesson_fish_step5_instruction =>
      '¡Añade algunas burbujas felices delante de tu pez!';

  @override
  String get learnLesson_fish_step5_practicePrompt =>
      '¡Dibuja algunas burbujas!';

  @override
  String get learnLesson_bird_title => 'Cómo dibujar un pájaro';

  @override
  String get learnLesson_bird_description =>
      'Aprende a dibujar un pajarito lindo posado y listo para cantar.';

  @override
  String get learnLesson_bird_step1_title => 'Cuerpo de pájaro';

  @override
  String get learnLesson_bird_step1_instruction =>
      'Dibuja un óvalo redondo para el cuerpo del pájaro.';

  @override
  String get learnLesson_bird_step1_practicePrompt => '¡Añade el cuerpo!';

  @override
  String get learnLesson_bird_step2_title => 'Pico puntiagudo';

  @override
  String get learnLesson_bird_step2_instruction =>
      'Dibuja un pequeño triángulo a un lado para el pico.';

  @override
  String get learnLesson_bird_step2_practicePrompt => '¡Añade el pico!';

  @override
  String get learnLesson_bird_step3_title => 'Ala plegada';

  @override
  String get learnLesson_bird_step3_instruction =>
      'Dibuja una curva más pequeña dentro para el ala del pájaro.';

  @override
  String get learnLesson_bird_step3_practicePrompt => '¡Dibuja el ala!';

  @override
  String get learnLesson_bird_step4_title => 'Cola pequeña';

  @override
  String get learnLesson_bird_step4_instruction =>
      'Añade unas líneas en la parte de atrás para las plumas de la cola.';

  @override
  String get learnLesson_bird_step4_practicePrompt => '¡Añade la cola!';

  @override
  String get learnLesson_bird_step5_title => 'Patas de pájaro';

  @override
  String get learnLesson_bird_step5_instruction =>
      'Termina con dos líneas pequeñas para las patas.';

  @override
  String get learnLesson_bird_step5_practicePrompt => '¡Añade las patas!';

  @override
  String get learnLesson_bunny_title => 'Cómo dibujar un conejito';

  @override
  String get learnLesson_bunny_description =>
      'Dibuja un conejito suave con orejas largas y una cola esponjosa.';

  @override
  String get learnLesson_bunny_step1_title => 'Cabeza de conejito';

  @override
  String get learnLesson_bunny_step1_instruction =>
      'Dibuja un círculo mediano para la cabeza del conejito.';

  @override
  String get learnLesson_bunny_step1_practicePrompt => '¡Añade la cabeza!';

  @override
  String get learnLesson_bunny_step2_title => 'Orejas largas';

  @override
  String get learnLesson_bunny_step2_instruction =>
      'Dibuja dos óvalos muy largos en la parte superior para las orejas.';

  @override
  String get learnLesson_bunny_step2_practicePrompt => '¡Añade las orejas!';

  @override
  String get learnLesson_bunny_step3_title => 'Cara de conejito';

  @override
  String get learnLesson_bunny_step3_instruction =>
      '¡Añade ojos, una naricita y algunos bigotes!';

  @override
  String get learnLesson_bunny_step3_practicePrompt => '¡Dibuja la cara!';

  @override
  String get learnLesson_bunny_step4_title => 'Cuerpo grande';

  @override
  String get learnLesson_bunny_step4_instruction =>
      'Dibuja un óvalo más grande unido a la cabeza para el cuerpo del conejito.';

  @override
  String get learnLesson_bunny_step4_practicePrompt => '¡Añade el cuerpo!';

  @override
  String get learnLesson_bunny_step5_title => 'Cola esponjosa';

  @override
  String get learnLesson_bunny_step5_instruction =>
      '¡Termina con una cola pequeña, redonda y esponjosa!';

  @override
  String get learnLesson_bunny_step5_practicePrompt => '¡Añade la cola!';

  @override
  String get learnLesson_frog_title => 'Cómo dibujar una rana';

  @override
  String get learnLesson_frog_description =>
      'Dibuja una rana feliz lista para saltar a un estanque.';

  @override
  String get learnLesson_frog_step1_title => 'Cabeza ancha';

  @override
  String get learnLesson_frog_step1_instruction =>
      'Dibuja un óvalo ancho para la cabeza de la rana.';

  @override
  String get learnLesson_frog_step1_practicePrompt => '¡Añade la cabeza!';

  @override
  String get learnLesson_frog_step2_title => 'Ojos saltones';

  @override
  String get learnLesson_frog_step2_instruction =>
      'Dibuja dos círculos grandes en la parte superior para los ojos curiosos.';

  @override
  String get learnLesson_frog_step2_practicePrompt => '¡Añade los ojos!';

  @override
  String get learnLesson_frog_step3_title => 'Boca ancha';

  @override
  String get learnLesson_frog_step3_instruction =>
      'Dibuja una gran línea curva feliz para la boca.';

  @override
  String get learnLesson_frog_step3_practicePrompt => '¡Dibuja la boca!';

  @override
  String get learnLesson_frog_step4_title => 'Patas delanteras';

  @override
  String get learnLesson_frog_step4_instruction =>
      'Dibuja dos patas rectas que bajen de la cabeza.';

  @override
  String get learnLesson_frog_step4_practicePrompt =>
      '¡Añade las patas delanteras!';

  @override
  String get learnLesson_frog_step5_title => 'Patas saltarinas';

  @override
  String get learnLesson_frog_step5_instruction =>
      '¡Termina con unas patas traseras grandes y potentes para saltar!';

  @override
  String get learnLesson_frog_step5_practicePrompt =>
      '¡Añade las patas traseras!';

  @override
  String get learnLesson_ladybug_title => 'Cómo dibujar una mariquita';

  @override
  String get learnLesson_ladybug_description =>
      'Dibuja una mariquita linda con sus famosas manchas de la suerte.';

  @override
  String get learnLesson_ladybug_step1_title => 'Cuerpo redondo';

  @override
  String get learnLesson_ladybug_step1_instruction =>
      'Dibuja un círculo grande para el cuerpo de la mariquita.';

  @override
  String get learnLesson_ladybug_step1_practicePrompt => '¡Añade el cuerpo!';

  @override
  String get learnLesson_ladybug_step2_title => 'Cabeza pequeña';

  @override
  String get learnLesson_ladybug_step2_instruction =>
      'Dibuja un semicírculo pequeño en la parte superior para la cabeza.';

  @override
  String get learnLesson_ladybug_step2_practicePrompt => '¡Añade la cabeza!';

  @override
  String get learnLesson_ladybug_step3_title => 'Línea central';

  @override
  String get learnLesson_ladybug_step3_instruction =>
      'Dibuja una línea recta por el medio para las alas.';

  @override
  String get learnLesson_ladybug_step3_practicePrompt => '¡Dibuja la línea!';

  @override
  String get learnLesson_ladybug_step4_title => 'Manchas de la suerte';

  @override
  String get learnLesson_ladybug_step4_instruction =>
      'Añade algunos círculos pequeños en las alas para las manchas.';

  @override
  String get learnLesson_ladybug_step4_practicePrompt => '¡Añade las manchas!';

  @override
  String get learnLesson_ladybug_step5_title => 'Patas gateadoras';

  @override
  String get learnLesson_ladybug_step5_instruction =>
      'Termina con seis patitas a los lados.';

  @override
  String get learnLesson_ladybug_step5_practicePrompt => '¡Añade las patas!';

  @override
  String get learnLesson_cherries_title => 'Cómo dibujar cerezas';

  @override
  String get learnLesson_cherries_description =>
      'Dibuja un par de dulces cerezas rojas colgando de un tallo.';

  @override
  String get learnLesson_cherries_step1_title => 'Dos círculos';

  @override
  String get learnLesson_cherries_step1_instruction =>
      'Dibuja dos círculos redondos uno al lado del otro.';

  @override
  String get learnLesson_cherries_step1_practicePrompt => '¡Añade las cerezas!';

  @override
  String get learnLesson_cherries_step2_title => 'Tallos largos';

  @override
  String get learnLesson_cherries_step2_instruction =>
      'Dibuja dos líneas largas que se junten en la parte superior.';

  @override
  String get learnLesson_cherries_step2_practicePrompt => '¡Añade los tallos!';

  @override
  String get learnLesson_cherries_step3_title => 'Hoja grande';

  @override
  String get learnLesson_cherries_step3_instruction =>
      'Termina con una hoja verde en la parte superior de los tallos.';

  @override
  String get learnLesson_cherries_step3_practicePrompt => '¡Añade la hoja!';

  @override
  String get learnLesson_moon_title => 'Cómo dibujar la Luna';

  @override
  String get learnLesson_moon_description =>
      'Dibuja una luna creciente pacífica vigilando la noche.';

  @override
  String get learnLesson_moon_step1_title => 'Forma de luna';

  @override
  String get learnLesson_moon_step1_instruction =>
      'Dibuja una forma de \"C\" grande para la luna.';

  @override
  String get learnLesson_moon_step1_practicePrompt => '¡Añade la luna!';

  @override
  String get learnLesson_moon_step2_title => 'Cara durmiente';

  @override
  String get learnLesson_moon_step2_instruction =>
      'Añade un ojito y una sonrisa suave.';

  @override
  String get learnLesson_moon_step2_practicePrompt => '¡Dibuja la cara!';

  @override
  String get learnLesson_moon_step3_title => 'Estrellas centelleantes';

  @override
  String get learnLesson_moon_step3_instruction =>
      'Dibuja algunas estrellas diminutas alrededor de la luna.';

  @override
  String get learnLesson_moon_step3_practicePrompt => '¡Añade las estrellas!';

  @override
  String get learnLesson_balloon_title => 'Cómo dibujar un globo';

  @override
  String get learnLesson_balloon_description =>
      'Dibuja un colorido globo aerostático flotando alto en el cielo.';

  @override
  String get learnLesson_balloon_step1_title => 'Globo grande';

  @override
  String get learnLesson_balloon_step1_instruction =>
      'Dibuja una forma de bombilla grande y al revés.';

  @override
  String get learnLesson_balloon_step1_practicePrompt => '¡Añade el globo!';

  @override
  String get learnLesson_balloon_step2_title => 'Líneas de conexión';

  @override
  String get learnLesson_balloon_step2_instruction =>
      'Dibuja cuatro líneas que bajen del globo.';

  @override
  String get learnLesson_balloon_step2_practicePrompt => '¡Añade las líneas!';

  @override
  String get learnLesson_balloon_step3_title => 'La cesta';

  @override
  String get learnLesson_balloon_step3_instruction =>
      'Dibuja una cesta cuadrada en la parte inferior de las líneas.';

  @override
  String get learnLesson_balloon_step3_practicePrompt => '¡Añade la cesta!';

  @override
  String get learnLesson_balloon_step4_title => 'Patrón del globo';

  @override
  String get learnLesson_balloon_step4_instruction =>
      'Termina con algunas rayas o patrones en el globo.';

  @override
  String get learnLesson_balloon_step4_practicePrompt => '¡Añade patrones!';

  @override
  String get learnLesson_bicycle_title => 'Cómo dibujar una bicicleta';

  @override
  String get learnLesson_bicycle_description =>
      'Aprende a dibujar una bicicleta con dos ruedas redondas y un cuadro fuerte.';

  @override
  String get learnLesson_bicycle_step1_title => 'Dos ruedas';

  @override
  String get learnLesson_bicycle_step1_instruction =>
      'Dibuja dos círculos redondos para las ruedas.';

  @override
  String get learnLesson_bicycle_step1_practicePrompt => '¡Añade las ruedas!';

  @override
  String get learnLesson_bicycle_step2_title => 'El cuadro';

  @override
  String get learnLesson_bicycle_step2_instruction =>
      'Dibuja triángulos que conecten las ruedas para el cuadro.';

  @override
  String get learnLesson_bicycle_step2_practicePrompt => '¡Añade el cuadro!';

  @override
  String get learnLesson_bicycle_step3_title => 'Manillar';

  @override
  String get learnLesson_bicycle_step3_instruction =>
      'Añade una forma de T en la parte delantera para dirigir.';

  @override
  String get learnLesson_bicycle_step3_practicePrompt => '¡Añade el manillar!';

  @override
  String get learnLesson_bicycle_step4_title => 'El sillín';

  @override
  String get learnLesson_bicycle_step4_instruction =>
      'Termina con un pequeño triángulo en la parte superior para el sillín.';

  @override
  String get learnLesson_bicycle_step4_practicePrompt => '¡Añade el sillín!';
}
