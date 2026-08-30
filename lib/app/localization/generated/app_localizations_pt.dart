// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Kids Artist Studio';

  @override
  String get navStudio => 'Estúdio';

  @override
  String get navDraw => 'Desenhar';

  @override
  String get navColoring => 'Colorir';

  @override
  String get navLearn => 'Aprender';

  @override
  String get navGallery => 'Galeria';

  @override
  String get navSettings => 'Configurações';

  @override
  String get studioHeroTitle => 'Kids Artist Studio';

  @override
  String get studioHeroSubtitle => 'Vamos criar algo incrível!';

  @override
  String get studioHeroBody => 'Desenhe, aprenda e explore sua criatividade.';

  @override
  String get studioQuickActionsTitle => 'Ações rápidas';

  @override
  String get studioRecentWorkTitle => 'Trabalho recente';

  @override
  String get studioViewGallery => 'Ver galeria';

  @override
  String get studioEmptyStateTitle => 'Ainda não há obras de arte';

  @override
  String get studioEmptyStateSubtitle => 'Sua próxima grande obra começa aqui.';

  @override
  String get studioStartDrawing => 'Começar a desenhar';

  @override
  String get studioLoading => 'Carregando seu estúdio...';

  @override
  String get studioErrorTitle => 'Falha ao carregar estúdio';

  @override
  String get drawCreativeCanvas => 'Tela criativa';

  @override
  String get drawSectionCreate => 'CRIAR';

  @override
  String get drawSectionActions => 'AÇÕES';

  @override
  String get drawToolBrush => 'Pincel';

  @override
  String get drawToolEraser => 'Borracha';

  @override
  String get drawToolShapes => 'Formas';

  @override
  String get drawToolStamps => 'Carimbos';

  @override
  String get drawToolStickers => 'Adesivos';

  @override
  String get drawToolFill => 'Preencher';

  @override
  String get drawToolText => 'Texto';

  @override
  String get drawActionCanvas => 'Tela';

  @override
  String get drawActionUndo => 'Desfazer';

  @override
  String get drawActionRedo => 'Refazer';

  @override
  String get drawActionSave => 'Salvar';

  @override
  String get drawActionDelete => 'Excluir';

  @override
  String drawOptions(String tool) {
    return 'Opções de $tool';
  }

  @override
  String drawSelectedFeedback(String tool) {
    return '$tool selecionado';
  }

  @override
  String get drawSaveDialogTitle => 'Salvar alterações?';

  @override
  String get drawSaveDialogMessage =>
      'Deseja atualizar o desenho original ou criar uma nova cópia?';

  @override
  String get drawSaveDialogUpdate => 'Atualizar desenho';

  @override
  String get drawSaveDialogCreateCopy => 'Criar cópia';

  @override
  String get drawClearDialogTitle => 'Descartar desenho atual?';

  @override
  String get drawClearDialogMessage => 'Esta ação não pode ser desfeita.';

  @override
  String get drawClearDialogConfirm => 'Descartar';

  @override
  String get drawStatusSaving => 'Salvando...';

  @override
  String get drawStatusUnsaved => 'Não salvo';

  @override
  String get drawStatusSaved => 'Salvo';

  @override
  String get drawStatusError => 'Erro ao salvar';

  @override
  String get drawTextHint => 'Digite algo...';

  @override
  String get drawTextBold => 'Negrito';

  @override
  String get drawSizeSmall => 'Pequeno';

  @override
  String get drawSizeMedium => 'Médio';

  @override
  String get drawSizeLarge => 'Grande';

  @override
  String get drawSizeXLarge => 'Muito grande';

  @override
  String get drawCustomColorTitle => 'Cor personalizada';

  @override
  String get coloringTitle => 'Colorir';

  @override
  String get coloringPages => 'Desenhos para colorir';

  @override
  String get coloringChooseColor => 'Escolha uma cor';

  @override
  String get coloringReset => 'Redefinir';

  @override
  String get coloringErrorLoad => 'Erro ao carregar a página';

  @override
  String get coloringExit => 'Sair';

  @override
  String get coloringHeroBody => 'Escolha uma imagem para colorir!';

  @override
  String get coloringCategoryAll => 'Todos';

  @override
  String get coloringComingSoon => 'Mais aventuras de colorir em breve';

  @override
  String get coloringEmptyCategory => 'Esta categoria ainda não tem desenhos.';

  @override
  String get learnHeroTitle => 'Aprenda a desenhar';

  @override
  String get learnHeroSubtitle =>
      'Lições de desenho divertidas passo a passo para crianças!';

  @override
  String get learnSectionContinue => 'Continuar aprendendo';

  @override
  String get learnSectionYourLearning => 'Sua aprendizagem';

  @override
  String get learnSectionCategories => 'Escolha uma categoria';

  @override
  String get learnStatusCompleted => 'Concluído';

  @override
  String get learnStatusInProgress => 'Em progresso';

  @override
  String learnProgressStep(int current, int total) {
    return 'Passo $current de $total';
  }

  @override
  String get learnEmptyCategories => 'Nenhuma categoria encontrada';

  @override
  String get learnLoading => 'Carregando lições...';

  @override
  String get galleryTitle => 'Galeria';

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
  String get galleryEmptyTitle => 'Ainda não há obras';

  @override
  String get galleryEmptySubtitle => 'Suas criações salvas aparecerão aqui.';

  @override
  String get galleryCreateFirst => 'Criar primeiro desenho';

  @override
  String get galleryLoading => 'Carregando galeria...';

  @override
  String get galleryErrorTitle => 'Falha ao carregar galeria';

  @override
  String get galleryDeleteConfirmTitle => 'Excluir obra?';

  @override
  String get galleryDeleteConfirmMessage =>
      'Tem certeza de que deseja excluir esta obra? Isso não pode ser desfeito.';

  @override
  String get galleryDeleteConfirmAction => 'Excluir';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsSectionAppearance => 'Aparência';

  @override
  String get settingsSectionLanguage => 'Idioma';

  @override
  String get settingsSectionSound => 'Sons e vibração';

  @override
  String get settingsSectionData => 'Dados';

  @override
  String get settingsSectionInfo => 'Informações';

  @override
  String get settingsThemeTitle => 'Tema';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsLanguageTitle => 'Idioma';

  @override
  String get settingsLanguageSubtitle => 'Escolha seu idioma preferido';

  @override
  String get settingsSoundTitle => 'Efeitos sonores';

  @override
  String get settingsSoundSubtitle => 'Reproduzir sons fofos ao desenhar';

  @override
  String get settingsHapticsTitle => 'Feedback tátil';

  @override
  String get settingsHapticsSubtitle => 'Sinta as ferramentas enquanto desenha';

  @override
  String get settingsResetTitle => 'Redefinir todos os dados';

  @override
  String get settingsResetSubtitle => 'Restaurar padrões e limpar progresso';

  @override
  String get settingsResetDialogTitle => 'Redefinir configurações?';

  @override
  String get settingsResetDialogMessage =>
      'Isso restaurará todas as configurações para seus valores padrão. Suas obras não serão excluídas.';

  @override
  String get settingsResetConfirm => 'Redefinir';

  @override
  String get settingsResetSuccess => 'Configurações redefinidas com sucesso';

  @override
  String get settingsLoading => 'Carregando configurações...';

  @override
  String get settingsErrorTitle => 'Falha ao carregar';

  @override
  String get settingsErrorMessage => 'Algo deu errado';

  @override
  String get settingsErrorRetry => 'Repetir';

  @override
  String get settingsVersionTitle => 'Versão';

  @override
  String get settingsPlatformTitle => 'Plataforma';

  @override
  String get settingsSectionAbout => 'Sobre / Mais';

  @override
  String get settingsSimilarAppsTitle => 'Aplicativos semelhantes';

  @override
  String get settingsSimilarAppsSubtitle =>
      'Descubra outro aplicativo criativo para crianças.';

  @override
  String get settingsMoreAppsTitle => 'Mais aplicativos da MNC Developer';

  @override
  String get settingsMoreAppsSubtitle =>
      'Explore mais aplicativos do desenvolvedor.';

  @override
  String get settingsQuestionsTitle => 'Perguntas ou sugestões?';

  @override
  String get settingsQuestionsSubtitle => 'Gostaríamos muito de ouvir você.';

  @override
  String get rateUsTitle => 'Está gostando do Kids Artist Studio?';

  @override
  String get rateUsMessage =>
      'Esperamos que você esteja se divertindo criando! Se estiver gostando do aplicativo, adoraríamos saber o que você acha.';

  @override
  String get rateUsAction => 'Avaliar';

  @override
  String get rateUsNotNow => 'Agora não';

  @override
  String get rateUsSimilarApps => 'Aplicativos semelhantes';

  @override
  String get drawStickerLockedTitle => 'Figurinhas de Férias';

  @override
  String get drawStickerLockedMessage =>
      'Estas figurinhas estão bloqueadas no momento.';

  @override
  String get drawSaveDrawingTitle => 'Salvar seu desenho?';

  @override
  String get drawSaveChangesTitle => 'Salvar suas alterações?';

  @override
  String get drawUpdateAction => 'Atualizar';

  @override
  String get drawSaveAsNewAction => 'Salvar como novo';

  @override
  String get drawDiscardDrawingTitle => 'Descartar este desenho?';

  @override
  String get drawDiscardDrawingMessage => 'Suas alterações serão perdidas.';

  @override
  String get drawKeepEditing => 'Continuar desenhando';

  @override
  String get drawDiscard => 'Descartar';

  @override
  String get parentalGateTitle => 'Controle parental';

  @override
  String get parentalGateMessage =>
      'Por favor, resolva este problema matemático para continuar.';

  @override
  String parentalGateQuestion(int a, int b) {
    return 'Quanto é $a + $b?';
  }

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonReset => 'Redefinir';

  @override
  String get commonClear => 'Limpar';

  @override
  String get commonDone => 'Concluído';

  @override
  String get commonCreate => 'Criar';

  @override
  String get commonStart => 'Iniciar';

  @override
  String get commonFinish => 'Finalizar';

  @override
  String get commonRetry => 'Repetir';

  @override
  String get commonApply => 'Aplicar';

  @override
  String get commonDiscard => 'Descartar';

  @override
  String get commonErrorOccurred => 'Ocorreu um erro';

  @override
  String get commonTryAgain => 'Tente novamente!';

  @override
  String get commonCouldNotOpenLink => 'Não foi possível abrir o link';

  @override
  String get exportSave => 'Salvar imagem';

  @override
  String get exportShare => 'Compartilhar';

  @override
  String get exportSuccess => 'Imagem salva!';

  @override
  String get exportError => 'Falha na exportação';

  @override
  String get exitTitle => 'Sair do Kids Artist Studio?';

  @override
  String get exitMessage => 'Tem certeza de que deseja fechar o aplicativo?';

  @override
  String get exitStay => 'Ficar';

  @override
  String get exitAction => 'Sair';

  @override
  String get languageSystemDefault => 'Padrão do sistema';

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
  String get onboardingWelcomeTitle => 'Bem-vindo ao Kids Artist Studio!';

  @override
  String get onboardingWelcomeSubtitle =>
      'Um lugar lúdico para desenhar, colorir e aprender — feito para pequenos artistas curiosos.';

  @override
  String get onboardingCreateTitle => 'Vamos Criar!';

  @override
  String get onboardingCreateSubtitle =>
      'Use pincéis, cores, formas, adesivos e muito mais para transformar suas ideias em arte.';

  @override
  String get onboardingDrawTitle => 'Desenhe. Colora. Crie.';

  @override
  String get onboardingDrawSubtitle =>
      'Comece com uma tela em branco, explore ferramentas criativas e personalize cada imagem.';

  @override
  String get onboardingLearnTitle => 'Aprenda algo novo!';

  @override
  String get onboardingLearnSubtitle =>
      'Siga lições divertidas passo a passo e desenvolva suas habilidades de desenho.';

  @override
  String get onboardingFinishAction => 'Vamos Criar!';

  @override
  String get onboardingSkipAction => 'Pular';

  @override
  String get onboardingNextAction => 'Próximo';

  @override
  String get onboardingBackAction => 'Voltar';

  @override
  String get learnOverviewTitle => 'Visão geral da lição';

  @override
  String get learnDifficultyEasy => 'Fácil';

  @override
  String get learnDifficultyMedium => 'Médio';

  @override
  String get learnDifficultyAdvanced => 'Avançado';

  @override
  String learnDuration(int count) {
    return '$count min';
  }

  @override
  String learnStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passos',
      one: '1 passo',
    );
    return '$_temp0';
  }

  @override
  String get learnStatusNotStarted => 'Não iniciado';

  @override
  String get learnWhatYoullLearn => 'O que você vai aprender:';

  @override
  String get learnStartLesson => 'Começar lição';

  @override
  String get learnContinueLesson => 'Continuar lição';

  @override
  String get learnPracticeAgain => 'Praticar novamente';

  @override
  String get learnLoadingLessons => 'Buscando lições...';

  @override
  String get learnLoadingProgress => 'Carregando progresso...';

  @override
  String get learnLoadingDetails => 'Carregando detalhes...';

  @override
  String get learnErrorLoad => 'Erro ao carregar lições';

  @override
  String get learnErrorNotFound => 'Lição não encontrada';

  @override
  String get learnNoSteps => 'Nenhum passo encontrado para esta lição.';

  @override
  String get learnResuming => 'Retomando lição...';

  @override
  String get learnPreparing => 'Preparando lição...';

  @override
  String get learnExitTooltip => 'Sair da lição';

  @override
  String get learnNowYouTry => 'Agora é sua vez!';

  @override
  String get learnTryDrawingHint => 'Tente desenhar algo primeiro!';

  @override
  String get learnClearPracticeTooltip => 'Limpar prática';

  @override
  String get learnNextStep => 'Próximo passo';

  @override
  String get learnPreviousStep => 'Anterior';

  @override
  String get learnFinish => 'Finalizar';

  @override
  String get learnIllustrationSoon => 'Ilustração em breve';

  @override
  String get learnGreatJob => 'Bom trabalho!';

  @override
  String get learnYouFinished => 'Você terminou';

  @override
  String learnCompletionSummary(int current, int total) {
    return '✓ $current de $total passos concluídos.';
  }

  @override
  String get learnBackToLessons => 'Voltar para lições';

  @override
  String get learnCategory_animals => 'Animais';

  @override
  String get learnCategory_nature => 'Natureza';

  @override
  String get learnCategory_vehicles => 'Veículos';

  @override
  String get learnLesson_cat_title => 'Como desenhar um gato';

  @override
  String get learnLesson_cat_description =>
      'Aprenda como círculos, triângulos e linhas simples podem se tornar um gatinho amigável.';

  @override
  String get learnLesson_cat_step1_title => 'Desenhe a cabeça';

  @override
  String get learnLesson_cat_step1_instruction =>
      'Desenhe um círculo grande para a cabeça do gato.';

  @override
  String get learnLesson_cat_step1_tip =>
      'Tente fazer o mais redondo que conseguir!';

  @override
  String get learnLesson_cat_step1_practicePrompt => 'Adicione a cabeça!';

  @override
  String get learnLesson_cat_step2_title => 'Adicione as orelhas';

  @override
  String get learnLesson_cat_step2_instruction =>
      'Desenhe dois triângulos no topo da cabeça para as orelhas.';

  @override
  String get learnLesson_cat_step2_tip => 'Faça-as do mesmo tamanho!';

  @override
  String get learnLesson_cat_step2_practicePrompt => 'Adicione as orelhas!';

  @override
  String get learnLesson_cat_step3_title => 'Detalhes do rosto';

  @override
  String get learnLesson_cat_step3_instruction =>
      'Adicione dois círculos pequenos para os olhos, um triângulozinho para o nariz e uma linha curva para a boca.';

  @override
  String get learnLesson_cat_step3_practicePrompt => 'Desenhe o rosto!';

  @override
  String get learnLesson_cat_step4_title => 'Adicione o corpo';

  @override
  String get learnLesson_cat_step4_instruction =>
      'Desenhe um oval grande debaixo da cabeça para o corpo do gato.';

  @override
  String get learnLesson_cat_step4_practicePrompt => 'Tente o corpo!';

  @override
  String get learnLesson_cat_step5_title => 'Pernas e patinhas';

  @override
  String get learnLesson_cat_step5_instruction =>
      'Desenhe quatro ovais pequenos na parte de baixo do corpo para as pernas.';

  @override
  String get learnLesson_cat_step5_practicePrompt => 'Adicione as pernas!';

  @override
  String get learnLesson_cat_step6_title => 'Cauda e bigodes';

  @override
  String get learnLesson_cat_step6_instruction =>
      'Desenhe uma linha longa e curva para a cauda e os bigodes.';

  @override
  String get learnLesson_cat_step6_practicePrompt => 'Termine com a cauda!';

  @override
  String get learnLesson_dog_title => 'Como desenhar um cachorro';

  @override
  String get learnLesson_dog_description =>
      'Siga estes passos fáceis para desenhar um cachorrinho feliz com orelhas caídas.';

  @override
  String get learnLesson_dog_step1_title => 'Desenhe a cabeça';

  @override
  String get learnLesson_dog_step1_instruction =>
      'Desenhe um círculo para la cabeça do cachorrinho.';

  @override
  String get learnLesson_dog_step1_practicePrompt => 'Adicione a cabeça!';

  @override
  String get learnLesson_dog_step2_title => 'Orelhas caídas';

  @override
  String get learnLesson_dog_step2_instruction =>
      'Desenhe duas formas longas e arredondadas nos lados da cabeça.';

  @override
  String get learnLesson_dog_step2_practicePrompt => 'Adicione as orelhas!';

  @override
  String get learnLesson_dog_step3_title => 'Olhos e nariz';

  @override
  String get learnLesson_dog_step3_instruction =>
      'Desenhe dois círculos para os olhos e um oval maior para o nariz.';

  @override
  String get learnLesson_dog_step3_practicePrompt => 'Desenhe o rosto!';

  @override
  String get learnLesson_dog_step4_title => 'O corpo';

  @override
  String get learnLesson_dog_step4_instruction =>
      'Desenhe um oval maior preso à cabeça para o corpo.';

  @override
  String get learnLesson_dog_step4_practicePrompt => 'Tente o corpo!';

  @override
  String get learnLesson_dog_step5_title => 'Pernas e cauda';

  @override
  String get learnLesson_dog_step5_instruction =>
      'Adicione quatro pernas curtas e uma cauda pequena e feliz apontando para cima.';

  @override
  String get learnLesson_dog_step5_practicePrompt =>
      'Adicione as pernas e a cauda!';

  @override
  String get learnLesson_dog_step6_title => 'Toques finais';

  @override
  String get learnLesson_dog_step6_instruction =>
      'Adicione algumas manchas felizes e uma coleira bonitinha!';

  @override
  String get learnLesson_dog_step6_practicePrompt =>
      'Adicione as manchas e a coleira!';

  @override
  String get learnLesson_lion_title => 'Como desenhar um leão';

  @override
  String get learnLesson_lion_description =>
      'Descubra como desenhar o poderoso Rei da Selva com uma juba grande e corajosa.';

  @override
  String get learnLesson_lion_step1_title => 'Desenhe o rosto';

  @override
  String get learnLesson_lion_step1_instruction =>
      'Desenhe um círculo médio para o rosto do leão.';

  @override
  String get learnLesson_lion_step1_practicePrompt => 'Adicione o rosto!';

  @override
  String get learnLesson_lion_step2_title => 'A juba grande';

  @override
  String get learnLesson_lion_step2_instruction =>
      'Desenhe um círculo grande e ondulado em volta de todo o rosto.';

  @override
  String get learnLesson_lion_step2_practicePrompt => 'Adicione a juba!';

  @override
  String get learnLesson_lion_step3_title => 'Traços do leão';

  @override
  String get learnLesson_lion_step3_instruction =>
      'Adicione olhos e um nariz largo com um sorriso.';

  @override
  String get learnLesson_lion_step3_practicePrompt => 'Desenhe os traços!';

  @override
  String get learnLesson_lion_step4_title => 'Corpo poderoso';

  @override
  String get learnLesson_lion_step4_instruction =>
      'Desenhe um retângulo grande com cantos arredondados para o corpo do leão.';

  @override
  String get learnLesson_lion_step4_practicePrompt => 'Tente o corpo!';

  @override
  String get learnLesson_lion_step5_title => 'Pernas fortes e cauda';

  @override
  String get learnLesson_lion_step5_instruction =>
      'Adicione quatro pernas grossas e uma cauda.';

  @override
  String get learnLesson_lion_step5_practicePrompt =>
      'Adicione as pernas e a cauda!';

  @override
  String get learnLesson_elephant_title => 'Como desenhar um elefante';

  @override
  String get learnLesson_elephant_description =>
      'Aprenda a desenhar um elefante com suas famosas orelhas grandes e sua tromba longa e inquieta.';

  @override
  String get learnLesson_elephant_step1_title => 'A cabeça';

  @override
  String get learnLesson_elephant_step1_instruction =>
      'Desenhe um círculo grande para a cabeça.';

  @override
  String get learnLesson_elephant_step1_practicePrompt => 'Adicione a cabeça!';

  @override
  String get learnLesson_elephant_step2_title => 'Orelhas grandes';

  @override
  String get learnLesson_elephant_step2_instruction =>
      'Desenhe dois semicírculos bem grandes nos lados da cabeça.';

  @override
  String get learnLesson_elephant_step2_practicePrompt =>
      'Adicione as orelhas!';

  @override
  String get learnLesson_elephant_step3_title => 'Tromba longa';

  @override
  String get learnLesson_elephant_step3_instruction =>
      'Desenhe duas linhas longas e curvas descendo do meio do rosto.';

  @override
  String get learnLesson_elephant_step3_practicePrompt => 'Desenhe a tromba!';

  @override
  String get learnLesson_elephant_step4_title => 'Corpo enorme';

  @override
  String get learnLesson_elephant_step4_instruction =>
      'Desenhe um oval gigante para o corpo do elefante.';

  @override
  String get learnLesson_elephant_step4_practicePrompt => 'Tente o corpo!';

  @override
  String get learnLesson_elephant_step5_title => 'Pernas resistentes';

  @override
  String get learnLesson_elephant_step5_instruction =>
      'Adicione quatro pernas grandes para sustentar seu elefante.';

  @override
  String get learnLesson_elephant_step5_practicePrompt => 'Adicione as pernas!';

  @override
  String get learnLesson_elephant_step6_title => 'Cauda e olho';

  @override
  String get learnLesson_elephant_step6_instruction =>
      'Termine seu elefante com uma cauda pequena e um olho amigável.';

  @override
  String get learnLesson_elephant_step6_practicePrompt =>
      'Adicione a cauda e o olho!';

  @override
  String get learnLesson_tree_title => 'Como desenhar uma árvore';

  @override
  String get learnLesson_tree_description =>
      'Desenhe uma árvore alta e forte com um tronco grosso e muitas folhas.';

  @override
  String get learnLesson_tree_step1_title => 'O tronco';

  @override
  String get learnLesson_tree_step1_instruction =>
      'Desenhe duas linhas verticais altas para o tronco.';

  @override
  String get learnLesson_tree_step1_practicePrompt => 'Adicione o tronco!';

  @override
  String get learnLesson_tree_step2_title => 'Galhos principais';

  @override
  String get learnLesson_tree_step2_instruction =>
      'Desenhe algumas formas de \"V\" grandes no topo do tronco.';

  @override
  String get learnLesson_tree_step2_practicePrompt => 'Adicione os galhos!';

  @override
  String get learnLesson_tree_step3_title => 'Copa da árvore';

  @override
  String get learnLesson_tree_step3_instruction =>
      'Desenhe uma forma de nuvem grande e fofinha em volta de todos os galhos.';

  @override
  String get learnLesson_tree_step3_practicePrompt => 'Desenhe a copa!';

  @override
  String get learnLesson_tree_step4_title => 'Maçãs';

  @override
  String get learnLesson_tree_step4_instruction =>
      'Adicione algumas maçãs vermelhas e redondas à sua árvore!';

  @override
  String get learnLesson_tree_step4_practicePrompt => 'Adicione as maçãs!';

  @override
  String get learnLesson_flower_title => 'Como desenhar uma flor';

  @override
  String get learnLesson_flower_description =>
      'Crie uma linda flor desabrochando começando com apenas um círculo simples.';

  @override
  String get learnLesson_flower_step1_title => 'Centro da flor';

  @override
  String get learnLesson_flower_step1_instruction =>
      'Desenhe um círculo pequeno no meio da sua página.';

  @override
  String get learnLesson_flower_step1_practicePrompt => 'Desenhe o centro!';

  @override
  String get learnLesson_flower_step2_title => 'Pétalas';

  @override
  String get learnLesson_flower_step2_instruction =>
      'Desenhe pétalas em volta do círculo central.';

  @override
  String get learnLesson_flower_step2_practicePrompt => 'Adicione as pétalas!';

  @override
  String get learnLesson_flower_step3_title => 'Caule e folhas';

  @override
  String get learnLesson_flower_step3_instruction =>
      'Desenhe uma linha longa e fina para baixo e adicione folhas.';

  @override
  String get learnLesson_flower_step3_practicePrompt =>
      'Adicione o caule e as folhas!';

  @override
  String get learnLesson_flower_step4_title => 'Chão';

  @override
  String get learnLesson_flower_step4_instruction =>
      'Adicione um pouco de grama na parte de baixo para sua flor crescer.';

  @override
  String get learnLesson_flower_step4_practicePrompt => 'Desenhe o chão!';

  @override
  String get learnLesson_sun_lesson_title => 'Como desenhar o Sol';

  @override
  String get learnLesson_sun_lesson_description =>
      'Ilumine seu dia aprendendo a desenhar um sol brilhante e feliz.';

  @override
  String get learnLesson_sun_lesson_step1_title => 'Círculo solar';

  @override
  String get learnLesson_sun_lesson_step1_instruction =>
      'Desenhe um círculo perfeito no meio.';

  @override
  String get learnLesson_sun_lesson_step1_practicePrompt =>
      'Desenhe o círculo!';

  @override
  String get learnLesson_sun_lesson_step2_title => 'Raios de sol';

  @override
  String get learnLesson_sun_lesson_step2_instruction =>
      'Desenhe várias linhas retas apontando para fora do círculo.';

  @override
  String get learnLesson_sun_lesson_step2_practicePrompt =>
      'Adicione os raios!';

  @override
  String get learnLesson_sun_lesson_step3_title => 'Rosto feliz';

  @override
  String get learnLesson_sun_lesson_step3_instruction =>
      'Adicione dois olhos e um grande sorriso ao seu sol.';

  @override
  String get learnLesson_sun_lesson_step3_practicePrompt => 'Desenhe o rosto!';

  @override
  String get learnLesson_sun_lesson_step4_title => 'Nuvem companheira';

  @override
  String get learnLesson_sun_lesson_step4_instruction =>
      'Desenhe uma nuvem fofinha ao lado do seu sol feliz.';

  @override
  String get learnLesson_sun_lesson_step4_practicePrompt =>
      'Adicione uma nuvem!';

  @override
  String get learnLesson_car_lesson_title => 'Como desenhar um carro';

  @override
  String get learnLesson_car_lesson_description =>
      'De rodas a janelas, aprenda a desenhar um carro legal pronto para a estrada.';

  @override
  String get learnLesson_car_lesson_step1_title => 'Corpo principal';

  @override
  String get learnLesson_car_lesson_step1_instruction =>
      'Desenhe um retângulo longo para a parte de baixo do carro.';

  @override
  String get learnLesson_car_lesson_step1_practicePrompt => 'Desenhe o corpo!';

  @override
  String get learnLesson_car_lesson_step2_title => 'O teto';

  @override
  String get learnLesson_car_lesson_step2_instruction =>
      'Desenhe a parte de cima do carro.';

  @override
  String get learnLesson_car_lesson_step2_practicePrompt => 'Adicione o teto!';

  @override
  String get learnLesson_car_lesson_step3_title => 'Rodas';

  @override
  String get learnLesson_car_lesson_step3_instruction =>
      'Desenhe dois círculos na parte de baixo do carro.';

  @override
  String get learnLesson_car_lesson_step3_practicePrompt =>
      'Adicione as rodas!';

  @override
  String get learnLesson_car_lesson_step4_title => 'Detalhes';

  @override
  String get learnLesson_car_lesson_step4_instruction =>
      'Adicione uma janela grande e um farol brilhante!';

  @override
  String get learnLesson_car_lesson_step4_practicePrompt =>
      'Adicione os detalhes!';

  @override
  String get learnLesson_rocket_lesson_title => 'Como desenhar um foguete';

  @override
  String get learnLesson_rocket_lesson_description =>
      'Decolar! Aprenda a desenhar um foguete poderoso indo para as estrelas.';

  @override
  String get learnLesson_rocket_lesson_step1_title => 'Corpo do foguete';

  @override
  String get learnLesson_rocket_lesson_step1_instruction =>
      'Desenhe un retângulo alto e fino de pé.';

  @override
  String get learnLesson_rocket_lesson_step1_practicePrompt =>
      'Desenhe o corpo!';

  @override
  String get learnLesson_rocket_lesson_step2_title => 'Ponta e barbatanas';

  @override
  String get learnLesson_rocket_lesson_step2_instruction =>
      'Adicione o cone no topo e as barbatanas na parte de baixo.';

  @override
  String get learnLesson_rocket_lesson_step2_practicePrompt =>
      'Adicione a ponta e as barbatanas!';

  @override
  String get learnLesson_rocket_lesson_step3_title => 'Detalhes e fogo';

  @override
  String get learnLesson_rocket_lesson_step3_instruction =>
      'Adicione a janela e o fogo saindo do motor.';

  @override
  String get learnLesson_rocket_lesson_step3_practicePrompt =>
      'Adicione os detalhes!';

  @override
  String get learnLesson_rocket_lesson_step4_title => 'Estrelas';

  @override
  String get learnLesson_rocket_lesson_step4_instruction =>
      'Desenhe algumas estrelas brilhantes em volta do seu foguete!';

  @override
  String get learnLesson_rocket_lesson_step4_practicePrompt =>
      'Adicione estrelas!';

  @override
  String get learnLesson_boat_title => 'Como desenhar um barco';

  @override
  String get learnLesson_boat_description =>
      'Zarpe aprendendo a desenhar um veleiro clássico nas ondas do oceano.';

  @override
  String get learnLesson_boat_step1_title => 'O casco';

  @override
  String get learnLesson_boat_step1_instruction =>
      'Desenhe a parte de baixo do barco.';

  @override
  String get learnLesson_boat_step1_practicePrompt => 'Desenhe o casco!';

  @override
  String get learnLesson_boat_step2_title => 'O convés';

  @override
  String get learnLesson_boat_step2_instruction =>
      'Adicione a parte de cima plana do barco.';

  @override
  String get learnLesson_boat_step2_practicePrompt => 'Adicione o convés!';

  @override
  String get learnLesson_boat_step3_title => 'O mastro e a vela';

  @override
  String get learnLesson_boat_step3_instruction =>
      'Desenhe um mastro alto e uma vela grande.';

  @override
  String get learnLesson_boat_step3_practicePrompt =>
      'Adicione o mastro e a vela!';

  @override
  String get learnLesson_boat_step4_title => 'Detalhes e ondas';

  @override
  String get learnLesson_boat_step4_instruction =>
      'Adicione uma janela ao barco e algumas ondas na água!';

  @override
  String get learnLesson_boat_step4_practicePrompt => 'Adicione os detalhes!';

  @override
  String get learnLesson_monkey_title => 'Como desenhar um macaco';

  @override
  String get learnLesson_monkey_description =>
      'Desenhe um macaco brincalhão com orelhas grandes e uma cauda longa e enrolada.';

  @override
  String get learnLesson_monkey_step1_title => 'Desenhe a cabeça';

  @override
  String get learnLesson_monkey_step1_instruction =>
      'Desenhe um círculo grande para a cabeça do macaco.';

  @override
  String get learnLesson_monkey_step1_practicePrompt => 'Adicione a cabeça!';

  @override
  String get learnLesson_monkey_step2_title => 'Orelhas grandes';

  @override
  String get learnLesson_monkey_step2_instruction =>
      'Desenhe dois semicírculos grandes nos lados para as orelhas.';

  @override
  String get learnLesson_monkey_step2_practicePrompt => 'Adicione as orelhas!';

  @override
  String get learnLesson_monkey_step3_title => 'Formato do rosto';

  @override
  String get learnLesson_monkey_step3_instruction =>
      'Desenhe um formato de coração dentro do círculo para o rosto.';

  @override
  String get learnLesson_monkey_step3_practicePrompt =>
      'Desenhe o formato do rosto!';

  @override
  String get learnLesson_monkey_step4_title => 'Detalhes do rosto';

  @override
  String get learnLesson_monkey_step4_instruction =>
      'Adicione dois olhos e um nariz pequeno com um sorriso.';

  @override
  String get learnLesson_monkey_step4_practicePrompt => 'Desenhe o rosto!';

  @override
  String get learnLesson_monkey_step5_title => 'Corpo redondo';

  @override
  String get learnLesson_monkey_step5_instruction =>
      'Desenhe um oval grande debaixo da cabeça para a barriguinha do macaco.';

  @override
  String get learnLesson_monkey_step5_practicePrompt => 'Adicione o corpo!';

  @override
  String get learnLesson_monkey_step6_title => 'Cauda enrolada';

  @override
  String get learnLesson_monkey_step6_instruction =>
      'Termine com uma linha longa e enrolada para a cauda do macaco.';

  @override
  String get learnLesson_monkey_step6_practicePrompt => 'Adicione a cauda!';

  @override
  String get learnLesson_fish_title => 'Como desenhar um peixe';

  @override
  String get learnLesson_fish_description =>
      'Crie um peixe feliz nadando no mar com curvas simples.';

  @override
  String get learnLesson_fish_step1_title => 'Corpo do peixe';

  @override
  String get learnLesson_fish_step1_instruction =>
      'Desenhe um formato largo de bola de rúgbi para o corpo do peixe.';

  @override
  String get learnLesson_fish_step1_practicePrompt => 'Adicione o corpo!';

  @override
  String get learnLesson_fish_step2_title => 'Cauda que balança';

  @override
  String get learnLesson_fish_step2_instruction =>
      'Desenhe um triângulo atrás para uma cauda que balança.';

  @override
  String get learnLesson_fish_step2_practicePrompt => 'Adicione a cauda!';

  @override
  String get learnLesson_fish_step3_title => 'Barbatanas';

  @override
  String get learnLesson_fish_step3_instruction =>
      'Adicione dois triângulos pequenos em cima e embaixo para as barbatanas.';

  @override
  String get learnLesson_fish_step3_practicePrompt => 'Adicione as barbatanas!';

  @override
  String get learnLesson_fish_step4_title => 'Olho redondo';

  @override
  String get learnLesson_fish_step4_instruction =>
      'Adicione um círculozinho para o olho do peixe.';

  @override
  String get learnLesson_fish_step4_practicePrompt => 'Desenhe o olho!';

  @override
  String get learnLesson_fish_step5_title => 'Bolhas';

  @override
  String get learnLesson_fish_step5_instruction =>
      'Adicione algumas bolhas felizes na frente do seu peixe!';

  @override
  String get learnLesson_fish_step5_practicePrompt => 'Desenhe bolhas!';

  @override
  String get learnLesson_bird_title => 'Como desenhar um pássaro';

  @override
  String get learnLesson_bird_description =>
      'Aprenda a desenhar um passarinho fofo pousado e pronto para cantar.';

  @override
  String get learnLesson_bird_step1_title => 'Corpo do pássaro';

  @override
  String get learnLesson_bird_step1_instruction =>
      'Desenhe um oval bem redondo para o corpo do pássaro.';

  @override
  String get learnLesson_bird_step1_practicePrompt => 'Adicione o corpo!';

  @override
  String get learnLesson_bird_step2_title => 'Bico pontudo';

  @override
  String get learnLesson_bird_step2_instruction =>
      'Desenhe um triângulozinho de um lado para o bico.';

  @override
  String get learnLesson_bird_step2_practicePrompt => 'Adicione o bico!';

  @override
  String get learnLesson_bird_step3_title => 'Asa dobrada';

  @override
  String get learnLesson_bird_step3_instruction =>
      'Desenhe uma curva menor por dentro para a asa do pássaro.';

  @override
  String get learnLesson_bird_step3_practicePrompt => 'Desenhe a asa!';

  @override
  String get learnLesson_bird_step4_title => 'Cauda pequena';

  @override
  String get learnLesson_bird_step4_instruction =>
      'Adicione algumas linhas atrás para as penas da cauda.';

  @override
  String get learnLesson_bird_step4_practicePrompt => 'Adicione a cauda!';

  @override
  String get learnLesson_bird_step5_title => 'Pernas do pássaro';

  @override
  String get learnLesson_bird_step5_instruction =>
      'Termine com duas linhas pequenas para as pernas.';

  @override
  String get learnLesson_bird_step5_practicePrompt => 'Adicione as pernas!';

  @override
  String get learnLesson_bunny_title => 'Como desenhar um coelhinho';

  @override
  String get learnLesson_bunny_description =>
      'Desenhe um coelhinho macio com orelhas longas e uma cauda fofinha.';

  @override
  String get learnLesson_bunny_step1_title => 'Cabeça do coelho';

  @override
  String get learnLesson_bunny_step1_instruction =>
      'Desenhe um círculo médio para a cabeça do coelho.';

  @override
  String get learnLesson_bunny_step1_practicePrompt => 'Adicione a cabeça!';

  @override
  String get learnLesson_bunny_step2_title => 'Orelhas longas';

  @override
  String get learnLesson_bunny_step2_instruction =>
      'Desenhe dois ovais bem longos no topo para as orelhas.';

  @override
  String get learnLesson_bunny_step2_practicePrompt => 'Adicione as orelhas!';

  @override
  String get learnLesson_bunny_step3_title => 'Rosto do coelho';

  @override
  String get learnLesson_bunny_step3_instruction =>
      'Adicione olhos, um nariz pequeno e alguns bigodes!';

  @override
  String get learnLesson_bunny_step3_practicePrompt => 'Desenhe o rosto!';

  @override
  String get learnLesson_bunny_step4_title => 'Corpo grande';

  @override
  String get learnLesson_bunny_step4_instruction =>
      'Desenhe um oval maior preso à cabeça para o corpo do coelhinho.';

  @override
  String get learnLesson_bunny_step4_practicePrompt => 'Adicione o corpo!';

  @override
  String get learnLesson_bunny_step5_title => 'Cauda fofinha';

  @override
  String get learnLesson_bunny_step5_instruction =>
      'Termine com uma cauda pequena, redonda e fofinha!';

  @override
  String get learnLesson_bunny_step5_practicePrompt => 'Adicione a cauda!';

  @override
  String get learnLesson_frog_title => 'Como desenhar um sapo';

  @override
  String get learnLesson_frog_description =>
      'Desenhe um sapo feliz pronto para pular em uma lagoa.';

  @override
  String get learnLesson_frog_step1_title => 'Cabeça larga';

  @override
  String get learnLesson_frog_step1_instruction =>
      'Desenhe um oval largo para a cabeça do sapo.';

  @override
  String get learnLesson_frog_step1_practicePrompt => 'Adicione a cabeça!';

  @override
  String get learnLesson_frog_step2_title => 'Olhos esbugalhados';

  @override
  String get learnLesson_frog_step2_instruction =>
      'Desenhe dois círculos grandes no topo para os olhos curiosos.';

  @override
  String get learnLesson_frog_step2_practicePrompt => 'Adicione os olhos!';

  @override
  String get learnLesson_frog_step3_title => 'Boca larga';

  @override
  String get learnLesson_frog_step3_instruction =>
      'Desenhe uma linha curva grande e feliz para a boca.';

  @override
  String get learnLesson_frog_step3_practicePrompt => 'Desenhe la boca!';

  @override
  String get learnLesson_frog_step4_title => 'Pernas da frente';

  @override
  String get learnLesson_frog_step4_instruction =>
      'Desenhe duas pernas retas descendo da cabeça.';

  @override
  String get learnLesson_frog_step4_practicePrompt =>
      'Adicione as pernas da frente!';

  @override
  String get learnLesson_frog_step5_title => 'Pernas de pular';

  @override
  String get learnLesson_frog_step5_instruction =>
      'Termine com pernas de trás grandes e poderosas para pular!';

  @override
  String get learnLesson_frog_step5_practicePrompt =>
      'Adicione as pernas de trás!';

  @override
  String get learnLesson_ladybug_title => 'Como desenhar uma joaninha';

  @override
  String get learnLesson_ladybug_description =>
      'Desenhe uma joaninha fofa com suas famosas pintinhas da sorte.';

  @override
  String get learnLesson_ladybug_step1_title => 'Corpo redondo';

  @override
  String get learnLesson_ladybug_step1_instruction =>
      'Desenhe um círculo grande para o corpo da joaninha.';

  @override
  String get learnLesson_ladybug_step1_practicePrompt => 'Adicione o corpo!';

  @override
  String get learnLesson_ladybug_step2_title => 'Cabeça pequena';

  @override
  String get learnLesson_ladybug_step2_instruction =>
      'Desenhe um semicírculo pequeno no topo para a cabeça.';

  @override
  String get learnLesson_ladybug_step2_practicePrompt => 'Adicione la cabeça!';

  @override
  String get learnLesson_ladybug_step3_title => 'Linha do meio';

  @override
  String get learnLesson_ladybug_step3_instruction =>
      'Desenhe uma linha reta no meio para as asas.';

  @override
  String get learnLesson_ladybug_step3_practicePrompt => 'Desenhe a linha!';

  @override
  String get learnLesson_ladybug_step4_title => 'Pintinhas da sorte';

  @override
  String get learnLesson_ladybug_step4_instruction =>
      'Adicione alguns círculos pequenos nas asas para as pintinhas.';

  @override
  String get learnLesson_ladybug_step4_practicePrompt =>
      'Adicione as pintinhas!';

  @override
  String get learnLesson_ladybug_step5_title => 'Perninhas rastejantes';

  @override
  String get learnLesson_ladybug_step5_instruction =>
      'Termine com seis perninhas nos lados.';

  @override
  String get learnLesson_ladybug_step5_practicePrompt => 'Adicione as pernas!';

  @override
  String get learnLesson_cherries_title => 'Como desenhar cerejas';

  @override
  String get learnLesson_cherries_description =>
      'Desenhe um par de cerejas vermelhas doces penduradas em um cabinho.';

  @override
  String get learnLesson_cherries_step1_title => 'Dois círculos';

  @override
  String get learnLesson_cherries_step1_instruction =>
      'Desenhe dois círculos redondos um ao lado do outro.';

  @override
  String get learnLesson_cherries_step1_practicePrompt =>
      'Adicione as cerejas!';

  @override
  String get learnLesson_cherries_step2_title => 'Cabinhos longos';

  @override
  String get learnLesson_cherries_step2_instruction =>
      'Desenhe duas linhas longas que se encontram no topo.';

  @override
  String get learnLesson_cherries_step2_practicePrompt =>
      'Adicione os cabinhos!';

  @override
  String get learnLesson_cherries_step3_title => 'Folha grande';

  @override
  String get learnLesson_cherries_step3_instruction =>
      'Termine com uma folha verde no topo dos cabinhos.';

  @override
  String get learnLesson_cherries_step3_practicePrompt => 'Adicione a folha!';

  @override
  String get learnLesson_moon_title => 'Como desenhar a Lua';

  @override
  String get learnLesson_moon_description =>
      'Desenhe uma lua crescente pacífica vigiando a noite.';

  @override
  String get learnLesson_moon_step1_title => 'Formato de lua';

  @override
  String get learnLesson_moon_step1_instruction =>
      'Desenhe um formato de \"C\" grande para a lua.';

  @override
  String get learnLesson_moon_step1_practicePrompt => 'Adicione a lua!';

  @override
  String get learnLesson_moon_step2_title => 'Rosto dorminhoco';

  @override
  String get learnLesson_moon_step2_instruction =>
      'Adicione um olhinho e um sorriso gentil.';

  @override
  String get learnLesson_moon_step2_practicePrompt => 'Desenhe o rosto!';

  @override
  String get learnLesson_moon_step3_title => 'Estrelas brilhantes';

  @override
  String get learnLesson_moon_step3_instruction =>
      'Desenhe algumas estrelas minúsculas em volta da lua.';

  @override
  String get learnLesson_moon_step3_practicePrompt => 'Adicione as estrelas!';

  @override
  String get learnLesson_balloon_title => 'Como desenhar um balão';

  @override
  String get learnLesson_balloon_description =>
      'Desenhe um balão de ar quente colorido flutuando alto no céu.';

  @override
  String get learnLesson_balloon_step1_title => 'Balão grande';

  @override
  String get learnLesson_balloon_step1_instruction =>
      'Desenhe um formato grande de lâmpada de cabeça para baixo.';

  @override
  String get learnLesson_balloon_step1_practicePrompt => 'Adicione o balão!';

  @override
  String get learnLesson_balloon_step2_title => 'Linhas de conexão';

  @override
  String get learnLesson_balloon_step2_instruction =>
      'Desenhe quatro linhas descendo do balão.';

  @override
  String get learnLesson_balloon_step2_practicePrompt => 'Adicione as linhas!';

  @override
  String get learnLesson_balloon_step3_title => 'O cesto';

  @override
  String get learnLesson_balloon_step3_instruction =>
      'Desenhe um cesto quadrado na parte de baixo das linhas.';

  @override
  String get learnLesson_balloon_step3_practicePrompt => 'Adicione o cesto!';

  @override
  String get learnLesson_balloon_step4_title => 'Estampa do balão';

  @override
  String get learnLesson_balloon_step4_instruction =>
      'Termine com algumas listras ou estampas no balão.';

  @override
  String get learnLesson_balloon_step4_practicePrompt => 'Adicione estampas!';

  @override
  String get learnLesson_bicycle_title => 'Como desenhar uma bicicleta';

  @override
  String get learnLesson_bicycle_description =>
      'Aprenda a desenhar uma bicicleta com duas rodas redondas e um quadro forte.';

  @override
  String get learnLesson_bicycle_step1_title => 'Duas rodas';

  @override
  String get learnLesson_bicycle_step1_instruction =>
      'Desenhe dois círculos redondos para as rodas.';

  @override
  String get learnLesson_bicycle_step1_practicePrompt => 'Adicione as rodas!';

  @override
  String get learnLesson_bicycle_step2_title => 'O quadro';

  @override
  String get learnLesson_bicycle_step2_instruction =>
      'Desenhe triângulos conectando as rodas para o quadro.';

  @override
  String get learnLesson_bicycle_step2_practicePrompt => 'Adicione o quadro!';

  @override
  String get learnLesson_bicycle_step3_title => 'Guidão';

  @override
  String get learnLesson_bicycle_step3_instruction =>
      'Adicione um formato de T na frente para dirigir.';

  @override
  String get learnLesson_bicycle_step3_practicePrompt => 'Adicione o guidão!';

  @override
  String get learnLesson_bicycle_step4_title => 'O selim';

  @override
  String get learnLesson_bicycle_step4_instruction =>
      'Termine com um triângulozinho no topo para o selim.';

  @override
  String get learnLesson_bicycle_step4_practicePrompt => 'Adicione o selim!';
}
