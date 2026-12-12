// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Assistant de voyage au Maroc';

  @override
  String get language => 'Langue';

  @override
  String get loginTitle => 'Bon retour';

  @override
  String get registerTitle => 'Créer votre compte';

  @override
  String get usernameOrEmail => 'Nom d’utilisateur ou e-mail';

  @override
  String get username => 'Nom d’utilisateur';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get login => 'Se connecter';

  @override
  String get register => 'Créer un compte';

  @override
  String get noAccount => 'Nouveau ici ? Créez un compte';

  @override
  String get hasAccount => 'Vous avez déjà un compte ? Connectez-vous';

  @override
  String get restoreSession => 'Restauration de votre session…';

  @override
  String get retry => 'Réessayer';

  @override
  String get continueToLogin => 'Continuer vers la connexion';

  @override
  String get chatHomeTitle => 'Assistant de voyage au Maroc';

  @override
  String get chatHomeBody =>
      'Votre compte est prêt. Le chat sera bientôt disponible ici.';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get adminTitle => 'Administration';

  @override
  String get validationUsername =>
      'Le nom doit contenir 3 à 50 caractères : lettres, chiffres, points, tirets bas ou tirets.';

  @override
  String get validationEmail => 'Saisissez une adresse e-mail valide.';

  @override
  String get validationPassword =>
      'Le mot de passe doit contenir 8 à 72 caractères.';

  @override
  String get failureValidation =>
      'Vérifiez les informations saisies et réessayez.';

  @override
  String get failureUnauthorized =>
      'Votre session est invalide. Veuillez vous reconnecter.';

  @override
  String get failureForbidden =>
      'Vous n’avez pas l’autorisation d’effectuer cette action.';

  @override
  String get failureNotFound => 'La ressource demandée est introuvable.';

  @override
  String get failureConflict =>
      'Cette demande est en conflit avec des données existantes.';

  @override
  String get failureNetwork =>
      'Connexion impossible. Vérifiez votre connexion et réessayez.';

  @override
  String get failureTimeout =>
      'La demande a pris trop de temps. Veuillez réessayer.';

  @override
  String get failureServer =>
      'Le service est temporairement indisponible. Veuillez réessayer.';

  @override
  String get failureUnknown => 'Une erreur s’est produite. Veuillez réessayer.';

  @override
  String get chatNew => 'Nouvelle discussion';

  @override
  String get chatHistory => 'Historique';

  @override
  String get chatWelcome => 'Posez une question pour découvrir le Maroc.';

  @override
  String get chatInputHint => 'Posez une question sur un voyage au Maroc…';

  @override
  String get chatSend => 'Envoyer le message';

  @override
  String get chatFilters => 'Filtres facultatifs';

  @override
  String get chatDestination => 'Destination (facultatif)';

  @override
  String get chatCategory => 'Catégorie (facultatif)';

  @override
  String get chatLanguage => 'Langue de réponse (facultatif)';

  @override
  String get chatThinking => 'Réflexion en cours…';

  @override
  String get chatSources => 'Sources';

  @override
  String get sourceDestination => 'Destination';

  @override
  String get sourceCategory => 'Catégorie';

  @override
  String get sourceScore => 'Score';

  @override
  String get openSource => 'Ouvrir la source';

  @override
  String get chatRetryNotice =>
      'Votre message a peut-être été enregistré sur le serveur même si aucune réponse n’a été générée.';

  @override
  String get chatRetry => 'Réessayer';

  @override
  String get chatReaskTitle => 'Le message est peut-être déjà enregistré';

  @override
  String get chatReaskBody =>
      'Le serveur a peut-être déjà enregistré cette question. Voulez-vous tout de même la renvoyer ?';

  @override
  String get chatReaskConfirm => 'Renvoyer';

  @override
  String get cancel => 'Annuler';

  @override
  String get feedbackPositive => 'Utile';

  @override
  String get feedbackNegative => 'Pas utile';

  @override
  String get feedbackComment =>
      'Commentaire (facultatif, 1000 caractères maximum)';

  @override
  String get feedbackSubmit => 'Envoyer l’avis';

  @override
  String get feedbackSent => 'Avis envoyé.';

  @override
  String get feedbackAlreadySubmitted =>
      'Un avis a déjà été envoyé pour cette réponse.';

  @override
  String get conversationsTitle => 'Historique des discussions';

  @override
  String get conversationsEmpty => 'Aucune discussion. Commencez-en une.';

  @override
  String get conversationsNew => 'Nouvelle discussion';

  @override
  String get conversationsRename => 'Renommer';

  @override
  String get conversationsDelete => 'Supprimer';

  @override
  String get conversationsDeleteConfirm =>
      'Supprimer cette discussion ? Cette action est irréversible.';

  @override
  String get conversationsSummarize => 'Résumer';

  @override
  String get conversationsSummary => 'Résumé de la discussion';

  @override
  String get conversationsSummaryEmpty => 'Aucun résumé disponible.';

  @override
  String get conversationsLoadError => 'Impossible de charger les discussions.';

  @override
  String get conversationsRetry => 'Réessayer';

  @override
  String get conversationsRenameTitle => 'Titre de la discussion';

  @override
  String get conversationsRenameInvalid =>
      'Saisissez un titre de 1 à 200 caractères.';

  @override
  String get moreOptions => 'Plus d’options';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileRoles => 'Rôles';

  @override
  String profileMemberSince(String date) {
    return 'Membre depuis le $date';
  }

  @override
  String get profileLogoutConfirmTitle => 'Se déconnecter ?';

  @override
  String get profileLogoutConfirmBody =>
      'Vous serez déconnecté de cet appareil.';

  @override
  String get profileLogoutServerWarning =>
      'Vous avez été déconnecté de cet appareil, mais le serveur n’a pas pu confirmer la déconnexion.';

  @override
  String get roleUser => 'Utilisateur';

  @override
  String get roleAdmin => 'Administrateur';

  @override
  String get themeMode => 'Apparence';

  @override
  String get themeSystem => 'Paramètre de l’appareil';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get failureOpenSource =>
      'Impossible d’ouvrir cette source. Veuillez réessayer.';

  @override
  String get adminPlaceholder =>
      'Les outils d’administration ne sont pas inclus dans cette phase.';

  @override
  String get adminDashboard => 'Tableau de bord';

  @override
  String get adminUsers => 'Utilisateurs';

  @override
  String get adminConversations => 'Discussions';

  @override
  String get adminFeedback => 'Avis';

  @override
  String get adminAnalytics => 'Analyses';

  @override
  String get adminSettings => 'Paramètres';

  @override
  String get adminDocuments => 'Documents';

  @override
  String get adminIngestion => 'Importation';

  @override
  String get adminSearch => 'Rechercher';

  @override
  String get adminRole => 'Rôle';

  @override
  String get adminEnabledFilter => 'État du compte';

  @override
  String get adminAll => 'Tous';

  @override
  String get adminEnabled => 'Activé';

  @override
  String get adminDisabled => 'Désactivé';

  @override
  String get adminApplyFilters => 'Appliquer les filtres';

  @override
  String get adminPrevious => 'Précédent';

  @override
  String get adminNext => 'Suivant';

  @override
  String adminPage(String page, String total) {
    return 'Page $page sur $total';
  }

  @override
  String get adminNoUsers => 'Aucun utilisateur ne correspond à ces filtres.';

  @override
  String get adminNoConversations =>
      'Aucune discussion ne correspond à ces filtres.';

  @override
  String get adminNoFeedback => 'Aucun avis n’a été envoyé.';

  @override
  String get adminNoDocuments => 'Aucun document ne correspond à ces filtres.';

  @override
  String get adminNoJobs => 'Aucune importation pour le moment.';

  @override
  String get adminNoMessages => 'Cette discussion ne contient aucun message.';

  @override
  String get adminUserDetails => 'Détails de l’utilisateur';

  @override
  String get adminUserId => 'ID utilisateur';

  @override
  String get adminCreatedAt => 'Créé le';

  @override
  String get adminLastLogin => 'Dernière connexion';

  @override
  String get adminConversationCount => 'Discussions';

  @override
  String get adminMessageCount => 'Messages';

  @override
  String get adminEnable => 'Activer le compte';

  @override
  String get adminDisable => 'Désactiver le compte';

  @override
  String get adminChangeRoles => 'Modifier les rôles';

  @override
  String get adminConfirmEnable => 'Activer ce compte utilisateur ?';

  @override
  String get adminConfirmDisable => 'Désactiver ce compte utilisateur ?';

  @override
  String get adminConfirmRoles => 'Enregistrer les rôles sélectionnés ?';

  @override
  String get adminSelfDisableBlocked =>
      'Vous ne pouvez pas désactiver votre propre compte.';

  @override
  String get adminSelfRoleBlocked =>
      'Vous ne pouvez pas retirer votre propre rôle administrateur.';

  @override
  String get adminAtLeastOneRole => 'Sélectionnez au moins un rôle.';

  @override
  String get adminUserUpdated => 'Utilisateur mis à jour.';

  @override
  String get adminFrom => 'Du';

  @override
  String get adminTo => 'Au';

  @override
  String get adminPickDate => 'Choisir une date';

  @override
  String get adminOpenMessages => 'Voir les messages';

  @override
  String get adminRating => 'Évaluation';

  @override
  String get adminComment => 'Commentaire';

  @override
  String get adminPositive => 'Positif';

  @override
  String get adminNegative => 'Négatif';

  @override
  String get adminTotalUsers => 'Nombre total d’utilisateurs';

  @override
  String get adminActiveUsers => 'Utilisateurs actifs';

  @override
  String get adminTotalConversations => 'Nombre total de discussions';

  @override
  String get adminTotalMessages => 'Nombre total de messages';

  @override
  String get adminIndexedDocuments => 'Documents indexés';

  @override
  String get adminIndexedChunks => 'Segments indexés';

  @override
  String get adminMessagesPerDay => 'Messages par jour';

  @override
  String get adminConversationsPerDay => 'Discussions par jour';

  @override
  String get adminJobsByStatus => 'Importations par état';

  @override
  String get adminPopularDestinations => 'Destinations populaires';

  @override
  String get adminFrequentQuestions => 'Questions fréquentes';

  @override
  String get adminLanguagesUsed => 'Langues utilisées';

  @override
  String get adminAiUsage => 'Utilisation de l’IA';

  @override
  String get adminOperation => 'Opération';

  @override
  String get adminModel => 'Modèle';

  @override
  String get adminRequests => 'Requêtes';

  @override
  String get adminReportedRequests => 'Requêtes signalées';

  @override
  String get adminInputTokens => 'Jetons d’entrée';

  @override
  String get adminOutputTokens => 'Jetons de sortie';

  @override
  String get adminTotalTokens => 'Total des jetons';

  @override
  String get adminAverageLatency => 'Latence moyenne des réponses';

  @override
  String get adminFailedRetrievals => 'Échecs de récupération';

  @override
  String get adminFailedGenerations => 'Échecs de génération';

  @override
  String get adminPositiveFeedback => 'Avis positifs';

  @override
  String get adminNegativeFeedback => 'Avis négatifs';

  @override
  String get adminGenerationModel => 'Modèle de génération';

  @override
  String get adminEmbeddingModel => 'Modèle d’intégration';

  @override
  String get adminEmbeddingDimensions => 'Dimensions d’intégration';

  @override
  String get adminRetrievalTopK => 'Nombre maximal de résultats';

  @override
  String get adminChunkTargetTokens => 'Jetons visés par segment';

  @override
  String get adminChunkMaximumTokens => 'Jetons maximum par segment';

  @override
  String get adminChunkOverlapTokens => 'Chevauchement des segments';

  @override
  String get adminSimilarityThreshold => 'Seuil de similarité';

  @override
  String get adminDestination => 'Destination';

  @override
  String get adminLanguage => 'Langue';

  @override
  String get adminCategory => 'Catégorie';

  @override
  String get adminDocumentType => 'Type de document';

  @override
  String get adminChunkCount => 'Segments';

  @override
  String get adminReindex => 'Réindexer';

  @override
  String get adminDelete => 'Supprimer';

  @override
  String get adminConfirmDeleteDocument =>
      'Supprimer ce document et ses segments indexés ?';

  @override
  String adminReindexComplete(String count) {
    return 'Réindexation terminée : $count segments indexés.';
  }

  @override
  String get adminPickJsonl => 'Sélectionner un fichier .jsonl';

  @override
  String get adminFileTypeInvalid => 'Choisissez un fichier .jsonl.';

  @override
  String get adminFileTooLarge =>
      'La taille du fichier ne doit pas dépasser 20 Mio.';

  @override
  String get adminUpload => 'Importer';

  @override
  String get adminUploadProgress => 'Importation du fichier';

  @override
  String get adminStatus => 'État';

  @override
  String get adminTotalDocuments => 'Nombre total de documents';

  @override
  String get adminProcessedDocuments => 'Traités';

  @override
  String get adminFailedDocuments => 'Échoués';

  @override
  String get adminErrorDetails => 'Détails des erreurs';

  @override
  String get adminRetryPolling => 'Réessayer la vérification';

  @override
  String get adminIngestionQueued => 'Importation prise en compte.';

  @override
  String get adminStatusPending => 'En attente';

  @override
  String get adminStatusProcessing => 'En cours';

  @override
  String get adminStatusCompleted => 'Terminé';

  @override
  String get adminStatusFailed => 'Échec';

  @override
  String get chatAssistant => 'Assistant';

  @override
  String get adminEmbeddingOperation => 'Vectorisation';

  @override
  String get adminGenerationOperation => 'Génération';

  @override
  String get adminSummarizationOperation => 'Résumé';

  @override
  String get adminPositiveFeedbackRatio => 'Proportion d’avis positifs';
}
