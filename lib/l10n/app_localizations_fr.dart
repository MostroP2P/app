// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Mostro';

  @override
  String get loading => 'Chargement…';

  @override
  String get actionFailedAnnouncement => 'Action échouée';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get done => 'Terminé';

  @override
  String get skip => 'Passer';

  @override
  String get chatTimestampYesterday => 'Hier';

  @override
  String get disputesEmptyState => 'Vos litiges apparaîtront ici';

  @override
  String get disputeAttachFile => 'Joindre un fichier';

  @override
  String get disputeWriteMessageHint => 'Écrire un message…';

  @override
  String get disputeSend => 'Envoyer';

  @override
  String get orderDispute => 'Litige sur l\'ordre';

  @override
  String get disputeSolverAssigned =>
      'Un médiateur a pris en charge votre litige. Il vous contactera ici sous peu.';

  @override
  String get disputeChatClosed => 'Ce litige a été résolu. Le chat est fermé.';

  @override
  String get messageCopied => 'Copié';

  @override
  String get disputeLoadError =>
      'Impossible de charger les litiges. Veuillez réessayer.';

  @override
  String get disputeSolverNotAssigned =>
      'Aucun médiateur n\'a encore pris ce litige. Vous pourrez écrire dès qu\'un médiateur l\'aura pris.';

  @override
  String get disputeNotFound => 'Litige introuvable.';

  @override
  String get disputeNotFoundForOrder => 'Aucun litige trouvé pour cet ordre.';

  @override
  String get disputeResolved => 'Résolu';

  @override
  String get disputeSuccessfullyCompleted => 'Terminé avec succès';

  @override
  String get disputeCoopCancelMessage =>
      'L\'ordre a été annulé d\'un commun accord. Aucun fonds n\'a été transféré.';

  @override
  String orderLabel(String orderId) {
    return 'Ordre $orderId';
  }

  @override
  String get disputeStatusClosed => 'Fermé';

  @override
  String disputeWith(String role, String counterparty) {
    return 'Litige avec $role : $counterparty';
  }

  @override
  String get seller => 'Vendeur';

  @override
  String get buyer => 'Acheteur';

  @override
  String get disputeStatusInitiated => 'Initié';

  @override
  String get disputeStatusInProgress => 'En cours';

  @override
  String get disputeStatusResolved => 'Résolu';

  @override
  String get disputeInProgress =>
      'Ce litige est actuellement en cours. Un médiateur examine votre cas.';

  @override
  String get disputeInstruction1 =>
      'Attendez qu\'un médiateur prenne en charge votre litige. Une fois qu\'il est là, partagez toute preuve pertinente pour aider à clarifier la situation.';

  @override
  String get disputeInstruction2 =>
      'La décision finale sera prise sur la base des preuves présentées.';

  @override
  String get disputeInstruction3 =>
      'Si vous ne répondez pas, le système supposera que vous ne voulez pas coopérer et vous pourriez perdre le litige.';

  @override
  String disputeOpenedByYouAgainstSeller(String counterparty) {
    return 'Vous avez ouvert ce litige contre le vendeur $counterparty, veuillez lire attentivement ci-dessous :';
  }

  @override
  String disputeOpenedByYouAgainstBuyer(String counterparty) {
    return 'Vous avez ouvert ce litige contre l\'acheteur $counterparty, veuillez lire attentivement ci-dessous :';
  }

  @override
  String get disputeWaitingForAdmin =>
      'En attente de l\'attribution d\'un médiateur';

  @override
  String get disputeLostFundsToBuyer =>
      'Le médiateur a tranché le litige en faveur de l\'acheteur. Les sats ont été libérés à l\'acheteur.';

  @override
  String get disputeLostFundsToSeller =>
      'Le médiateur a annulé l\'ordre et rendu les sats au vendeur. Vous n\'avez pas reçu les sats.';

  @override
  String get walkthroughWelcomeTitle => 'Bitcoin en P2P, sans KYC';

  @override
  String get walkthroughWelcomeBody1 =>
      'Mostro est un exchange pair-à-pair qui vous permet d\'échanger du Bitcoin contre n\'importe quelle devise, avec le moyen de paiement de votre choix, sans KYC et sans communiquer vos données à qui que ce soit.';

  @override
  String get walkthroughWelcomeBody2 =>
      'Il est construit sur Nostr, ce qui le rend résistant à la censure. Personne ne peut vous empêcher d\'échanger.';

  @override
  String get walkthroughPrivacyTitle => 'Confidentialité par défaut';

  @override
  String get walkthroughPrivacyBody1 =>
      'Mostro génère une nouvelle identité pour chaque transaction : impossible de relier vos transactions entre elles.';

  @override
  String get walkthroughPrivacyBody2 =>
      'Vous pouvez aussi décider de votre niveau de confidentialité :';

  @override
  String get walkthroughReputationModeName => 'Mode réputation';

  @override
  String get walkthroughReputationModeBody =>
      'Les autres voient vos transactions réussies et votre niveau de confiance.';

  @override
  String get walkthroughFullPrivacyModeName => 'Mode confidentialité totale';

  @override
  String get walkthroughFullPrivacyModeBody =>
      'Aucune réputation n\'est construite, mais votre activité reste totalement anonyme.';

  @override
  String get walkthroughPrivacyFooter =>
      'Changez de mode à tout moment depuis l\'écran Compte. C\'est aussi là que vous devriez sauvegarder vos mots secrets : ils sont le seul moyen de récupérer votre compte.';

  @override
  String get walkthroughHeldTitle => 'Sécurité à chaque étape';

  @override
  String get walkthroughHeldBody1 =>
      'Les sats du vendeur restent bloqués jusqu\'à la fin de la transaction. Cela protège les deux parties.';

  @override
  String get walkthroughHeldBody2 =>
      'L\'application est aussi conçue pour être intuitive et simple pour tous les utilisateurs.';

  @override
  String get walkthroughChatTitle => 'Chat entièrement chiffré';

  @override
  String get walkthroughChatBody1 =>
      'Chaque transaction a son propre chat privé, chiffré de bout en bout. Seuls vous et votre contrepartie pouvez le lire, sauf si l\'un de vous partage sa clé.';

  @override
  String get walkthroughChatBody2 =>
      'En cas de litige, partager cette clé avec un médiateur lui permet de lire le chat et de vous aider à le régler.';

  @override
  String get walkthroughTakeTitle => 'Prendre un ordre';

  @override
  String get walkthroughTakeBody1 =>
      'Parcourez le carnet d\'ordres, choisissez un ordre qui vous convient et suivez la transaction étape par étape.';

  @override
  String get walkthroughTakeBody2 =>
      'Vous pourrez consulter le profil de votre contrepartie, discuter en toute sécurité et finaliser la transaction facilement.';

  @override
  String get walkthroughMakeTitle =>
      'Vous ne trouvez pas ce qu\'il vous faut ?';

  @override
  String get walkthroughMakeBody1 =>
      'Vous pouvez aussi créer votre propre ordre et attendre que quelqu\'un le prenne.';

  @override
  String get walkthroughMakeBody2 =>
      'Définissez le montant et votre moyen de paiement préféré. Mostro s\'occupe du reste.';

  @override
  String get walkthroughNext => 'Suivant';

  @override
  String walkthroughStepCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String walkthroughStepSemantics(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get tabBuyBtc => 'Acheter BTC';

  @override
  String get tabSellBtc => 'Vendre BTC';

  @override
  String get filterButtonLabel => 'Filtrer';

  @override
  String filtersActiveCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filtres actifs',
      one: '1 filtre actif',
    );
    return '$_temp0';
  }

  @override
  String get noOrdersAvailable => 'Aucun ordre disponible';

  @override
  String get justNow => 'à l\'instant';

  @override
  String minutesAgo(int m) {
    return 'il y a $m min';
  }

  @override
  String hoursAgo(int h) {
    return 'il y a ${h}h';
  }

  @override
  String daysAgo(int d) {
    return 'il y a ${d}j';
  }

  @override
  String get invoiceRejected =>
      'Le nœud a refusé cette facture. Vérifiez son montant et son expiration et ajoutez-en une nouvelle.';

  @override
  String get invoiceCopied => 'Facture copiée';

  @override
  String get submitButtonLabel => 'Soumettre';

  @override
  String get orderAlreadyTaken => 'Cet ordre a déjà été pris';

  @override
  String get nodeProtocolUnsupported =>
      'Ce nœud Mostro utilise une version du protocole que cette application ne prend pas en charge. Choisissez un autre nœud dans les Paramètres ou vérifiez si une mise à jour de l\'application est disponible';

  @override
  String get nodeCapabilitiesUnknown =>
      'Vérification en cours des capacités du nœud Mostro sélectionné. Réessayez dans un instant';

  @override
  String get tradeOnOtherNode =>
      'Cette transaction appartient à un autre nœud Mostro. Passez sur ce nœud pour la poursuivre';

  @override
  String get mostroMaintenanceMode =>
      'Le nœud Mostro auquel vous êtes connecté est en maintenance. Réessayez plus tard ou connectez-vous à un autre nœud Mostro dans les Paramètres';

  @override
  String get storageUnavailable =>
      'L\'application ne peut pas créer ni prendre d\'ordres tant que sa base de données locale est indisponible. Redémarrez l\'application et réessayez';

  @override
  String get rangeOrderWithSats =>
      'Un ordre à fourchette ne peut pas avoir de montant fixe en sats : il est coté au prix du marché lors de sa prise.';

  @override
  String get orderIdCopied => 'ID d\'ordre copié';

  @override
  String get comingSoonMessage => 'Bientôt disponible';

  @override
  String get tradeStatusCompleted => 'Terminé';

  @override
  String get tradeStatusCancelled => 'Annulé';

  @override
  String get tradeStatusDisputed => 'En litige';

  @override
  String get accountScreenTitle => 'Compte';

  @override
  String get secretWordsTitle => 'Mots secrets';

  @override
  String get privacyCardTitle => 'Confidentialité';

  @override
  String get reputationMode => 'Mode réputation';

  @override
  String get reputationModeSubtitle =>
      'Vos transactions comptent pour votre réputation publique';

  @override
  String get fullPrivacyMode => 'Mode confidentialité totale';

  @override
  String get fullPrivacyModeSubtitle =>
      'Chaque transaction utilise une nouvelle identité, sans réputation';

  @override
  String get generateNewUserButton => 'Générer un nouvel utilisateur';

  @override
  String get importMostroUserButton => 'Importer un utilisateur Mostro';

  @override
  String get generateNewUserDialogTitle => 'Générer un nouvel utilisateur ?';

  @override
  String get generateNewUserDialogContent =>
      'Cela créera une toute nouvelle identité. Vos mots secrets actuels ne fonctionneront plus — assurez-vous de les avoir sauvegardés avant de continuer.';

  @override
  String get continueButtonLabel => 'Continuer';

  @override
  String get importMnemonicDialogTitle => 'Importer les mots secrets';

  @override
  String get importMnemonicHintText => 'Entrez vos 12 mots secrets';

  @override
  String get importButtonLabel => 'Importer';

  @override
  String get refreshUserDialogTitle => 'Actualiser l\'utilisateur ?';

  @override
  String get refreshUserDialogContent =>
      'Cela va récupérer à nouveau vos transactions et ordres depuis l\'instance Mostro. Utilisez cette option si vous pensez que vos données sont désynchronisées ou si des ordres manquent.';

  @override
  String get hideButtonLabel => 'Masquer';

  @override
  String get showWordsButton => 'Afficher les mots';

  @override
  String get settingsScreenTitle => 'Paramètres';

  @override
  String get languageSettingTitle => 'Langue';

  @override
  String get appearanceSettingTitle => 'Apparence';

  @override
  String get appearanceDialogTitle => 'Apparence';

  @override
  String get fiatCurrencyUnset => 'Non configurée';

  @override
  String get lightningAddressSettingTitle => 'Adresse Lightning';

  @override
  String get nwcWalletSettingTitle => 'Portefeuille NWC';

  @override
  String get relaysSettingTitle => 'Relais';

  @override
  String get pushNotificationsSettingTitle => 'Notifications push';

  @override
  String get logReportSettingTitle => 'Rapport de logs';

  @override
  String get mostroNodeSettingTitle => 'Nœud Mostro';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeSystemDefault => 'Par défaut du système';

  @override
  String get lightningAddressDialogTitle => 'Adresse Lightning';

  @override
  String get lightningAddressHintText => 'utilisateur@domaine.com';

  @override
  String get invalidLightningAddressFormat =>
      'Doit être au format utilisateur@domaine';

  @override
  String get clearButtonLabel => 'Effacer';

  @override
  String get saveButtonLabel => 'Enregistrer';

  @override
  String get scanQrCodeTitle => 'Scanner le code QR';

  @override
  String get selectLanguageTitle => 'Sélectionner la langue';

  @override
  String get selectCurrencyDialogTitle => 'Sélectionner la devise';

  @override
  String get addRelayDialogTitle => 'Ajouter un relais';

  @override
  String get addButtonLabel => 'Ajouter';

  @override
  String get relayHintText => 'wss://relay.example.com';

  @override
  String get relayErrorMustStartWithWss => 'Doit commencer par wss://';

  @override
  String get relayErrorUrlTooShort => 'L\'URL est trop courte';

  @override
  String get relayErrorDuplicate => 'Le relais est déjà dans la liste';

  @override
  String get pasteQrCodeHeading => 'Coller le contenu du code QR';

  @override
  String get pasteButtonLabel => 'Coller';

  @override
  String get clipboardEmptyError => 'Le presse-papiers est vide';

  @override
  String get enterValueError => 'Veuillez entrer une valeur';

  @override
  String get trustedBadgeLabel => 'De confiance';

  @override
  String get confirmButtonLabel => 'Confirmer';

  @override
  String get selectMostroNode => 'Choisir un nœud';

  @override
  String get addCustomNode => 'Ajouter votre propre nœud';

  @override
  String get nodePubkeyFieldLabel => 'Clé publique';

  @override
  String get nodePubkeyFieldHint => 'Hex de 64 caractères ou npub…';

  @override
  String get nodeNameOptionalLabel => 'Nom (facultatif)';

  @override
  String get invalidPubkeyFormat =>
      'Entrez une clé publique valide (hex de 64 caractères ou npub)';

  @override
  String get privateKeyNotAllowed =>
      'Ceci est une clé privée — ne la partagez jamais. Entrez la clé publique du nœud';

  @override
  String get nodeAlreadyExists => 'Ce nœud est déjà dans la liste';

  @override
  String get nodeAddedSuccess => 'Nœud ajouté';

  @override
  String nodeSwitchedSuccess(String nodeName) {
    return 'Vous utilisez maintenant $nodeName';
  }

  @override
  String get errorSwitchingNode => 'Échec du changement de nœud';

  @override
  String get cannotRemoveActiveNode =>
      'Le nœud actif ne peut pas être supprimé — passez d\'abord à un autre nœud';

  @override
  String get deleteCustomNodeTitle => 'Supprimer le nœud';

  @override
  String get deleteCustomNodeMessage =>
      'Supprimer ce nœud personnalisé de votre liste ?';

  @override
  String get deleteCustomNodeConfirm => 'Supprimer';

  @override
  String get nodeRemovedSuccess => 'Nœud supprimé';

  @override
  String get nodeStorageUnavailable =>
      'La base de données locale n\'est pas prête. Redémarrez l\'application et réessayez';

  @override
  String nodeSelectorSubtitle(String code) {
    return 'Ordres et devises en $code, votre devise';
  }

  @override
  String get nodeSelectorSubtitleNoCurrency => 'Ordres ouverts sur chaque nœud';

  @override
  String nodeMissingCurrencyChip(String code) {
    return 'SANS $code';
  }

  @override
  String get nodeOrdersNowLabel => 'ordres en cours';

  @override
  String get nodeNoOrdersLabel => 'aucun ordre';

  @override
  String nodeOrdersInCurrency(int count, String code) {
    return '· $count en $code';
  }

  @override
  String get nodeFeeLabel => 'frais';

  @override
  String get nodeFeeTooltip =>
      'Mostro répartit les frais entre les deux parties.';

  @override
  String get nodePerTradeLabel => 'par transaction';

  @override
  String get nodeCustodyLightning => 'Garde Lightning';

  @override
  String nodeCustodyCashu(String mint) {
    return 'Garde Cashu · $mint';
  }

  @override
  String get nodeCustodyUnknown => 'Garde —';

  @override
  String nodeBondPct(String pct) {
    return 'Dépôt $pct %';
  }

  @override
  String get nodeBondNone => 'Sans dépôt';

  @override
  String nodeStatusOnline(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ordres',
      one: '1 ordre',
    );
    return 'En ligne · $_temp0';
  }

  @override
  String get nodeStatusNoUsefulOrders => 'Aucun ordre dans vos devises';

  @override
  String nodeStatusUnreachable(String ago) {
    return 'Ne répond pas · dernier signal $ago';
  }

  @override
  String get nodeStatusUnreachableNoSignal => 'Ne répond pas';

  @override
  String get nodeChoiceSubtitle =>
      'Sélectionnez le nœud Mostro sur lequel vous voulez échanger';

  @override
  String get nodeOperatorDisclaimer =>
      'L\'équipe de développement de Mostro n\'est pas responsable de l\'utilisation que font les opérateurs de nœuds de la plateforme. Chaque opérateur contrôle son propre nœud Mostro et est seul responsable de ses actions. En utilisant Mostro, vous acceptez l\'entière responsabilité de vos transactions et reconnaissez que l\'équipe de développement n\'a aucun contrôle sur les opérateurs de nœuds individuels.';

  @override
  String get nodeChoiceConfirm => 'Utiliser ce nœud';

  @override
  String get nodeChoiceSaveFailed =>
      'Impossible d\'enregistrer votre choix. Réessayez.';

  @override
  String get nodeVerifyKeyWarning =>
      'Vérifiez la clé auprès de l\'opérateur. Un faux nœud peut voir vos ordres.';

  @override
  String get nodeInvalidPubkeyShort => 'Ce n\'est pas une clé publique valide.';

  @override
  String get nodeNameFieldHint => 'Mostro local';

  @override
  String get nodePubkeyCopied => 'Clé copiée';

  @override
  String get nodeNotSelectableOffline => 'Ce nœud ne répond pas';

  @override
  String get nodeStatsLoading => 'Chargement des données du nœud';

  @override
  String get nodeSwitchConfirmTitle => 'Changer de nœud ?';

  @override
  String nodeSwitchConfirmBody(String currentNode, String newNode) {
    return 'Vous avez une transaction en cours sur $currentNode. Elle y reste ; le carnet affichera désormais $newNode.';
  }

  @override
  String get nodeSwitchConfirmAction => 'Changer de nœud';

  @override
  String get nodeTradesCheckFailed =>
      'Impossible de vérifier vos transactions. Réessayez.';

  @override
  String get notificationsScreenTitle => 'Notifications';

  @override
  String get markAllAsReadMenuItem => 'Tout marquer comme lu';

  @override
  String get clearAllMenuItem => 'Tout effacer';

  @override
  String get youMustBackUpYourAccount => 'Vous devez sauvegarder votre compte';

  @override
  String get tapToViewAndSaveSecretWords =>
      'Appuyez pour afficher et sauvegarder vos mots secrets.';

  @override
  String get noNotifications => 'Aucune notification';

  @override
  String get markAsRead => 'Marquer comme lu';

  @override
  String get deleteNotificationLabel => 'Supprimer';

  @override
  String get rateScreenHeader => 'NOTER';

  @override
  String get successfulOrder => 'Ordre réussi';

  @override
  String get closeRatingButton => 'FERMER';

  @override
  String get aboutScreenTitle => 'À propos';

  @override
  String get linkCopiedToClipboard => 'Lien copié dans le presse-papiers';

  @override
  String get pubkeyLabel => 'Clé publique';

  @override
  String get relaysLabel => 'Relais';

  @override
  String get footerTagline => 'Open source. Non dépositaire. Privé.';

  @override
  String get drawerTitle => 'Mostro';

  @override
  String get drawerTagline => 'Échange P2P';

  @override
  String get drawerStageBadge => 'Beta';

  @override
  String drawerVersion(String version) {
    return 'Version $version';
  }

  @override
  String get drawerAccountMenuItem => 'Compte';

  @override
  String get drawerSettingsMenuItem => 'Paramètres';

  @override
  String get drawerAboutMenuItem => 'À propos';

  @override
  String get navOrderBook => 'Carnet d\'ordres';

  @override
  String get navMyTrades => 'Mes transactions';

  @override
  String get navChat => 'Chat';

  @override
  String get loadingOrders => 'Chargement des ordres…';

  @override
  String get errorLoadingOrders =>
      'Impossible de charger les ordres. Vérifiez votre connexion.';

  @override
  String get retry => 'Réessayer';

  @override
  String disableRelayLabel(String url) {
    return 'Désactiver le relais $url';
  }

  @override
  String enableRelayLabel(String url) {
    return 'Activer le relais $url';
  }

  @override
  String get removeRelayTooltip => 'Supprimer le relais';

  @override
  String get relayAddFailed => 'Échec de l\'ajout du relais';

  @override
  String get relayRemoveFailed => 'Échec de la suppression du relais';

  @override
  String get backupRitualSecondFailureMessage =>
      'C\'est encore incorrect. Veuillez vérifier et sauvegarder vos mots secrets, puis recommencer la vérification depuis le début.';

  @override
  String get cancelTradeDialogTitle => 'Annuler la transaction ?';

  @override
  String get cancelTradeDialogContent =>
      'Vous allez demander une annulation coopérative. La contrepartie doit également accepter pour que la transaction soit entièrement annulée.';

  @override
  String get cancelTradeDialogContentNotStarted =>
      'La transaction n\'a pas encore commencé, elle est donc annulée immédiatement. La contrepartie n\'a pas besoin d\'accepter.';

  @override
  String get cancelTradeDialogContentMaybeStarted =>
      'Si la transaction n\'a pas encore commencé, elle est annulée immédiatement. Si elle a déjà commencé, la contrepartie doit également accepter.';

  @override
  String get noButtonLabel => 'Non';

  @override
  String get yesButtonLabel => 'Oui';

  @override
  String get yesCancelButtonLabel => 'Oui, annuler';

  @override
  String get cancelRequestSent => 'Demande d\'annulation envoyée';

  @override
  String get cancelRequestFailed =>
      'Échec de l\'annulation. Veuillez réessayer.';

  @override
  String get tradeCardCancelRequestedByMeTitle => 'Annulation demandée';

  @override
  String get tradeCardCancelRequestedByMeMessage =>
      'Vous avez demandé l\'annulation de cette transaction. Elle reste ouverte jusqu\'à ce que la contrepartie annule aussi. Sans réponse de sa part, vous pouvez ouvrir un litige.';

  @override
  String get tradeCardCancelRequestedByPeerTitle =>
      'La contrepartie veut annuler';

  @override
  String get tradeCardCancelRequestedByPeerMessage =>
      'Elle a demandé l\'annulation de cette transaction. Acceptez pour y mettre fin sans mouvement de fonds, ou poursuivez la transaction.';

  @override
  String get tradeCancelRequestedByMeNotice =>
      'Vous avez demandé l\'annulation de cette transaction. Elle reste ouverte jusqu\'à ce que la contrepartie annule aussi. Sans réponse de sa part, vous pouvez ouvrir un litige.';

  @override
  String get tradeCancelRequestedByPeerNotice =>
      'La contrepartie a demandé l\'annulation de cette transaction. Acceptez pour y mettre fin sans mouvement de fonds, ou poursuivez la transaction.';

  @override
  String get acceptCancelButton => 'Accepter l\'annulation';

  @override
  String get cancelTradeDialogContentAccept =>
      'La contrepartie a demandé l\'annulation. Annuler maintenant met fin à la transaction pour vous deux, sans mouvement de fonds.';

  @override
  String get fiatSentFailed =>
      'Échec de la confirmation du paiement. Veuillez réessayer.';

  @override
  String get releaseFailed => 'Échec de la libération. Veuillez réessayer.';

  @override
  String get releasePendingLabel => 'Libération… en attente du nœud';

  @override
  String get releaseSentNotice =>
      'Libération envoyée. Le nœud peut mettre jusqu\'à une minute à la confirmer.';

  @override
  String get releaseUnconfirmedNotice =>
      'Le nœud n\'a pas encore confirmé la libération. Si l\'ordre ne se met pas à jour, vous pouvez libérer à nouveau.';

  @override
  String get cancelTradeButton => 'Annuler la transaction';

  @override
  String get payHoldInvoiceButton => 'Payer la facture';

  @override
  String get openDisputeButton => 'Ouvrir un litige';

  @override
  String get releaseSatsButton => 'Libérer les sats';

  @override
  String get confirmReleaseSatsButton => 'Confirmer et libérer les sats';

  @override
  String get shareOrderButton => 'Partager l\'ordre';

  @override
  String get orderPillYouAreSelling => 'VOUS VENDEZ';

  @override
  String get orderPillYouAreBuying => 'VOUS ACHETEZ';

  @override
  String get myOrderSellTitle => 'Votre ordre de vente';

  @override
  String get myOrderBuyTitle => 'Votre ordre d\'achat';

  @override
  String get cancelOrderFailed =>
      'Échec de l\'annulation de l\'ordre. Veuillez réessayer.';

  @override
  String get closeButtonLabel => 'Fermer';

  @override
  String get copyButtonLabel => 'Copier';

  @override
  String get orderStatusWaitingForTaker => 'En attente d\'un preneur';

  @override
  String get orderStatusInProgress => 'En cours';

  @override
  String get orderStatusExpired => 'Expiré';

  @override
  String get copyOrderIdTooltip => 'Copier l\'ID de l\'ordre';

  @override
  String get orderNotFoundTitle => 'Ordre introuvable';

  @override
  String get orderNotFoundMessage => 'Cet ordre n\'est plus disponible.';

  @override
  String get orderCancelledSuccess => 'Ordre annulé avec succès.';

  @override
  String get aboutDocumentationTitle => 'Documentation';

  @override
  String get aboutMostroNodeTitle => 'Nœud Mostro';

  @override
  String get aboutVersionLabel => 'Version';

  @override
  String get aboutCommitHashLabel => 'Hash du commit';

  @override
  String get aboutLicenseLabel => 'Licence';

  @override
  String get aboutLicenseName => 'AGPLv3+';

  @override
  String get aboutGithubRepoName => 'MostroP2P/app';

  @override
  String get aboutCopiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get aboutLicenseDialogTitle =>
      'Licence publique générale Affero GNU v3';

  @override
  String get aboutNodeLoadingText => 'Chargement des informations du nœud…';

  @override
  String get aboutNodeUnavailable => 'Informations du nœud indisponibles';

  @override
  String get aboutNodeRetry => 'Réessayer';

  @override
  String get aboutLightningNetworkSection => 'Réseau Lightning';

  @override
  String get aboutFiatCurrenciesLabel => 'Devises fiat';

  @override
  String get aboutPriceSourceLabel => 'Source';

  @override
  String get aboutPriceSection => 'Prix';

  @override
  String get aboutPriceSourcesFootnote =>
      'Les sources de prix sont les fournisseurs des taux que le nœud publie en ce moment ; un fournisseur en panne ou écarté n\'apparaît pas.';

  @override
  String get aboutMostroVersionLabel => 'Version Mostro';

  @override
  String get aboutMostroCommitLabel => 'Commit Mostro';

  @override
  String get aboutHoldInvoiceExpLabel => 'Expiration de la facture de retenue';

  @override
  String get aboutHoldInvoiceCltvLabel => 'CLTV de la facture de retenue';

  @override
  String get aboutInvoiceExpWindowLabel => 'Fenêtre d\'expiration de facture';

  @override
  String get aboutProofOfWorkLabel => 'Preuve de travail';

  @override
  String get aboutMaxOrdersPerResponseLabel => 'Max ordres/réponse';

  @override
  String get aboutLndVersionLabel => 'Version LND';

  @override
  String get aboutSupportedChainsLabel => 'Chaînes supportées';

  @override
  String get aboutSupportedNetworksLabel => 'Réseaux supportés';

  @override
  String get aboutSatoshisSuffix => 'Satoshis';

  @override
  String get aboutBlocksSuffix => 'blocs';

  @override
  String get aboutFiatCurrenciesAll => 'Toutes';

  @override
  String get aboutAntiAbuseBondSection => 'Dépôt anti-abus';

  @override
  String get aboutBondEnabledValue => 'Activé';

  @override
  String get aboutBondDisabledValue => 'Désactivé';

  @override
  String get aboutBondUnsupportedValue => 'Non pris en charge';

  @override
  String get aboutBondStatusLabel => 'État du dépôt';

  @override
  String get aboutBondAppliesToLabel => 'S\'applique à';

  @override
  String get aboutBondAppliesToTakers => 'Preneurs';

  @override
  String get aboutBondAppliesToMakers => 'Créateurs';

  @override
  String get aboutBondAppliesToBoth => 'Créateurs et preneurs';

  @override
  String get aboutBondAmountLabel => 'Montant du dépôt';

  @override
  String get aboutBondBaseAmountLabel => 'Dépôt minimal';

  @override
  String get aboutBondNodeShareLabel => 'Part du nœud en cas de saisie';

  @override
  String get aboutBondSlashOnTimeoutLabel => 'Saisie en cas de délai dépassé';

  @override
  String get aboutBondClaimWindowLabel => 'Délai de réclamation du paiement';

  @override
  String aboutBondClaimWindowValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jours',
      one: '$countString jour',
    );
    return '$_temp0';
  }

  @override
  String get openDisputeFailed =>
      'Impossible d\'ouvrir le litige. Veuillez réessayer.';

  @override
  String get openDisputeTitle => 'Ouvrir un litige';

  @override
  String get openDisputeConfirmation =>
      'Êtes-vous sûr de vouloir ouvrir un litige ? Cela transmet la transaction à un médiateur et ne peut pas être annulé.';

  @override
  String get disputeAlreadyOpen =>
      'Un litige est déjà ouvert pour cette transaction.';

  @override
  String get tradeNotDisputable =>
      'Un litige ne peut être ouvert qu\'une fois les fonds bloqués pour cette transaction.';

  @override
  String get tradeWaitingInvoiceBuyerInstruction =>
      'Soumettez votre facture Lightning pour que le vendeur puisse bloquer les fonds.';

  @override
  String get tradeWaitingInvoiceSellerInstruction =>
      'En attente de la facture Lightning de l\'acheteur.';

  @override
  String get tradeWaitingPaymentSellerInstruction =>
      'Payez la facture pour bloquer les fonds et démarrer la transaction.';

  @override
  String get tradeLoadError =>
      'Une erreur s\'est produite lors du chargement de la transaction.';

  @override
  String get tradeWaitingForHoldInvoice => 'En attente de la facture…';

  @override
  String get shareButtonLabel => 'Partager';

  @override
  String get shareFailed => 'Impossible de partager la facture';

  @override
  String get waitingForPaymentConfirmation =>
      'En attente de la confirmation du paiement…';

  @override
  String get orderNoLongerActive => 'Cet ordre n\'est plus actif';

  @override
  String get tradeNoLongerYours =>
      'Vous ne participez plus à cette transaction';

  @override
  String get sessionTimeoutMessage =>
      'Aucune réponse reçue, vérifiez votre connexion et réessayez plus tard';

  @override
  String get noRelayAcceptedMessage =>
      'Aucun relais n\'a accepté votre message. Vérifiez vos relais dans les Paramètres et réessayez';

  @override
  String get noIdentityFoundMessage =>
      'Aucun utilisateur n\'est chargé. Ouvrez le compte pour savoir quoi faire.';

  @override
  String get failedToLoadSecretWordsMessage =>
      'Vos mots secrets n\'ont pas pu être lus sur cet appareil. Fermez l\'application et rouvrez-la.';

  @override
  String get privacyModesInfoTitle => 'Modes de confidentialité';

  @override
  String get privacyModesInfoContent =>
      'Le mode réputation permet aux autres de voir vos transactions réussies.\n\nLe mode confidentialité totale garde votre activité complètement anonyme — aucune réputation n\'est construite.';

  @override
  String get failedToGenerateIdentityMessage =>
      'L\'utilisateur n\'a pas pu être généré. Consultez les journaux dans les paramètres pour en connaître la cause.';

  @override
  String get pendingWipeBannerTitle =>
      'Les données de l\'utilisateur précédent sont toujours sur cet appareil';

  @override
  String get pendingWipeBannerBody =>
      'La suppression de l\'identité précédente n\'a pas pu effacer ses transactions et ses discussions de cet appareil. L\'application réessaiera à la prochaine création ou importation d\'un nouvel utilisateur.';

  @override
  String get pendingWipeBlockedMessage =>
      'Les données de l\'utilisateur précédent n\'ont pas pu être effacées de cet appareil : le nouvel utilisateur n\'a donc pas été configuré et votre utilisateur actuel a été conservé. Veuillez réessayer.';

  @override
  String get wipeNotRecordedMessage =>
      'L\'utilisateur actuel n\'a pas pu être supprimé en toute sécurité : rien n\'a donc été modifié. Veuillez réessayer.';

  @override
  String get identitySwapStorageUnavailableMessage =>
      'Le stockage de l\'appareil n\'est pas disponible pour le moment : l\'utilisateur actuel a donc été conservé et rien n\'a été modifié. Redémarrez l\'application et réessayez.';

  @override
  String get identitySwapPreviousNotReloadedMessage =>
      'Le nouvel utilisateur n\'a pas été configuré, et l\'utilisateur actuel n\'a pas pu être entièrement restauré. Redémarrez l\'application pour le recharger.';

  @override
  String get invalidMnemonicMessage =>
      'Mots secrets invalides. Veuillez vérifier vos mots et réessayer.';

  @override
  String get enterValidMnemonicError => 'Entrez vos 12 mots secrets.';

  @override
  String get orderBookRefreshedMessage => 'Carnet d\'ordres actualisé';

  @override
  String get refreshFailedMessage => 'Échec de l\'actualisation';

  @override
  String get refreshButtonLabel => 'Actualiser';

  @override
  String get okButtonLabel => 'OK';

  @override
  String get moreInformationTooltip => 'Plus d\'informations';

  @override
  String get backedUpBadgeLabel => 'Sauvegardés';

  @override
  String get backupBannerTitle => 'Sécurisez votre réputation';

  @override
  String get backupBannerSubtitle =>
      'Sauvegardez vos 12 mots — cela prend 60 secondes.';

  @override
  String get failedToSaveBackupStatusMessage =>
      'Échec de l\'enregistrement de l\'état de la sauvegarde. Veuillez réessayer.';

  @override
  String get backupRitualStep1Title => 'Étape 1 sur 3 · Notez vos mots';

  @override
  String get backupRitualStep2Title => 'Étape 2 sur 3 · Vérifier';

  @override
  String get backupRitualStep3Title => 'Étape 3 sur 3 · Terminé';

  @override
  String get backupRitualWarningTitle => 'Notez-les sur papier. ';

  @override
  String get backupRitualWarningBody =>
      'Ne les stockez pas dans des photos, des captures d\'écran ou le cloud — quiconque possède ces 12 mots peut voler votre réputation.';

  @override
  String get wordsHiddenOnLeaveNote =>
      'Ils seront masqués quand vous quitterez cet écran';

  @override
  String get wroteThemDownVerifyButton => 'Je les ai notés — vérifier';

  @override
  String get tapCorrectWordsTitle => 'Appuyez sur les mots corrects';

  @override
  String get verifyInstructionsBody =>
      'Nous en demandons 3 au hasard. Si vous les trouvez, nous savons qu\'ils sont bien notés.';

  @override
  String optionsForWordLabel(int number) {
    return 'OPTIONS POUR LE MOT #$number';
  }

  @override
  String get wrongPickMessage =>
      'Pas tout à fait — vérifiez votre papier et réessayez.';

  @override
  String get allWordsCorrectMessage => 'Les 3 mots sont corrects';

  @override
  String get reviewWordsButton => 'Voir les mots';

  @override
  String get accountBackedUpTitle => 'Votre compte est sauvegardé';

  @override
  String get accountBackedUpBody =>
      'Votre réputation est en sécurité. Si vous perdez un jour votre téléphone, restaurez votre compte avec vos 12 mots.';

  @override
  String wordNumberLabel(int number) {
    return 'Mot #$number';
  }

  @override
  String get backupTriggerBody =>
      'Votre réputation réside dans une clé que vous seul détenez. Si vous perdez votre téléphone, vous perdez cette réputation — ';

  @override
  String get backupTriggerBodyHighlight => 'sauvegardez-la en 60 secondes.';

  @override
  String get backupStepWriteDown => 'Notez vos 12 mots sur papier';

  @override
  String get backupStepVerifyRandom =>
      'Nous en demandons 3 au hasard pour confirmer';

  @override
  String get backupStepSecured => 'Terminé — votre compte est sécurisé';

  @override
  String get backupNowButton => 'Sauvegarder maintenant';

  @override
  String get backupLaterButton => 'Je le ferai plus tard';

  @override
  String get nwcConnectionFailedMessage =>
      'La connexion a échoué. Veuillez vérifier votre URI NWC et réessayer.';

  @override
  String get clipboardInvalidNwcUriMessage =>
      'Le presse-papiers ne contient pas d\'URI NWC valide.';

  @override
  String get scanQrButtonLabel => 'Scanner QR';

  @override
  String get connectButtonLabel => 'Connecter';

  @override
  String get walletDisconnectedMessage => 'Portefeuille déconnecté';

  @override
  String get relayLabel => 'Relais';

  @override
  String get disconnectButtonLabel => 'Déconnecter';

  @override
  String relaysMoreSuffix(int count) {
    return '(+$count de plus)';
  }

  @override
  String get chooseNotificationEventsSubtitle =>
      'Choisissez quels événements affichent une notification dans l\'app.';

  @override
  String get notifTradeUpdatesTitle => 'Mises à jour des transactions';

  @override
  String get notifTradeUpdatesSubtitle =>
      'Changements de statut de vos transactions actives';

  @override
  String get notifNewMessagesTitle => 'Nouveaux messages';

  @override
  String get notifNewMessagesSubtitle => 'Messages de votre contrepartie';

  @override
  String get notifPaymentAlertsTitle => 'Alertes de paiement';

  @override
  String get notifPaymentAlertsSubtitle =>
      'Confirmations et échecs de paiements Lightning';

  @override
  String get notifDisputeUpdatesTitle => 'Mises à jour des litiges';

  @override
  String get notifDisputeUpdatesSubtitle =>
      'Actions des médiateurs et résolutions de litiges';

  @override
  String get notifAnnouncementsTitle => 'Annonces';

  @override
  String get notifAnnouncementsSubtitle =>
      'Versions, pannes et changements de relais, signés par le projet Mostro';

  @override
  String get announcementsGroupSubtitle =>
      'Les annonces sont lues depuis les relais et jamais répondues : rien vous concernant n\'est envoyé.';

  @override
  String get announcementLevelInfo => 'Annonce';

  @override
  String get announcementLevelWarning => 'Avis';

  @override
  String get announcementLevelCritical => 'Mise à jour de sécurité';

  @override
  String get announcementOpenLink => 'Ouvrir le lien';

  @override
  String get notificationsBellCritical =>
      'Notifications, une mise à jour de sécurité non lue';

  @override
  String get notificationsBellUpdateAvailable =>
      'Notifications, une nouvelle version de l\'application est disponible';

  @override
  String updateBannerTitle(String version) {
    return 'Nouvelle version de l\'application disponible : $version';
  }

  @override
  String get updateBannerSubtitle => 'Touchez pour mettre à jour.';

  @override
  String updateDialogTitle(String version) {
    return 'Mettre à jour l\'application vers la version $version';
  }

  @override
  String updateDialogBody(String installed) {
    return 'Vous avez la version $installed installée.';
  }

  @override
  String get updateOpenZapstore => 'Ouvrir dans Zapstore';

  @override
  String get updateDownloadApk => 'Télécharger l\'APK';

  @override
  String get updateOpenReleasePage => 'Voir la version sur GitHub';

  @override
  String get updateNotNow => 'Plus tard';

  @override
  String get updateLinkFailed => 'Impossible d\'ouvrir le lien.';

  @override
  String get searchCurrenciesHint => 'Rechercher des devises…';

  @override
  String get noCurrenciesFoundMessage => 'Aucune devise trouvée';

  @override
  String get shareLogsTooltip => 'Partager les journaux';

  @override
  String get noLogsToShareTooltip => 'Aucun journal à partager';

  @override
  String get noLogEntriesMessage => 'Aucune entrée de journal';

  @override
  String get failedToShareLogsMessage => 'Échec du partage des journaux';

  @override
  String get logReportShareHeading => 'Rapport de journaux Mostro';

  @override
  String get tradeFilterAll => 'Tous';

  @override
  String get tradeFilterPending => 'En attente';

  @override
  String get tradeFilterWaitingInvoice => 'En attente de facture';

  @override
  String get tradeFilterWaitingPayment => 'En attente de paiement';

  @override
  String get tradeFilterActive => 'Actif';

  @override
  String get tradeFilterFiatSent => 'Fiat envoyé';

  @override
  String get tradeFilterSuccess => 'Réussi';

  @override
  String get tradeFilterCanceled => 'Annulé';

  @override
  String get tradeFilterDispute => 'Litige';

  @override
  String get menuTooltip => 'Menu';

  @override
  String get noTradesTitle => 'Aucune transaction';

  @override
  String get noTradesSubtitle =>
      'Vos transactions actives et terminées apparaîtront ici.';

  @override
  String get couldNotLoadTradesMessage =>
      'Impossible de charger les transactions';

  @override
  String get sellingBitcoin => 'Vente de Bitcoin';

  @override
  String get buyingBitcoin => 'Achat de Bitcoin';

  @override
  String get tradeInstructionActiveBuyer =>
      'Une fois l\'argent envoyé, marquez-le ci-dessous. N\'ouvrez un litige que si le vendeur cesse de répondre.';

  @override
  String get tradeInstructionFiatSentBuyer =>
      'Paiement marqué comme envoyé. En attente que le vendeur confirme la réception et libère vos sats.';

  @override
  String get tradeInstructionActiveSeller =>
      'Contactez l\'acheteur avec les instructions de paiement via le chat ci-dessus.';

  @override
  String get tradeInstructionFiatSentSeller =>
      'L\'acheteur a confirmé avoir envoyé le paiement. Une fois la réception vérifiée, libérez les sats.';

  @override
  String get tradeInstructionDisputed =>
      'Un médiateur de litige a été assigné. Il vous contactera via l\'application.';

  @override
  String get tradeInstructionPending =>
      'Votre ordre est publié et attend qu\'une contrepartie le prenne. Vous pouvez l\'annuler à tout moment.';

  @override
  String get tradeInstructionCancelled =>
      'Cette transaction a été annulée. Aucun fonds n\'a été échangé.';

  @override
  String get tradeInstructionInProgress => 'Transaction en cours.';

  @override
  String get theAgreedAmount => 'le montant convenu';

  @override
  String get tradeHeadlinePending =>
      'En attente que quelqu\'un prenne votre ordre';

  @override
  String get tradeHeadlineInProgress =>
      'La transaction est en cours de préparation';

  @override
  String get tradeHeadlineWaitingInvoiceBuyer =>
      'Partagez une facture Lightning pour recevoir vos sats';

  @override
  String get tradeHeadlineWaitingInvoiceSeller =>
      'En attente que l\'acheteur partage une facture';

  @override
  String get tradeHeadlineWaitingPaymentBuyer =>
      'En attente que le vendeur bloque les sats';

  @override
  String get tradeHeadlineWaitingPaymentSeller =>
      'Payez la facture pour bloquer les sats';

  @override
  String tradeHeadlineActiveBuyer(String amount) {
    return 'Envoyez $amount au vendeur';
  }

  @override
  String tradeHeadlineActiveSeller(String amount) {
    return 'En attente que l\'acheteur envoie $amount';
  }

  @override
  String get tradeHeadlineFiatSentBuyer =>
      'En attente que le vendeur libère vos sats';

  @override
  String tradeHeadlineFiatSentSeller(String amount) {
    return 'Confirmez que vous avez reçu $amount';
  }

  @override
  String get tradeHeadlineDisputed => 'Litige en cours';

  @override
  String get tradeHeadlineCancelled => 'Ordre annulé';

  @override
  String get tradeHeadlineLoading => 'Chargement de la transaction…';

  @override
  String get tradeTimerPendingConsequence =>
      'S\'il expire, l\'ordre est retiré du carnet. Cela n\'affectera pas votre réputation.';

  @override
  String get tradeTimerExpiryBackToBook =>
      'S\'il expire, l\'ordre retourne au carnet.';

  @override
  String get tradeTimerExpiryCancelled => 'S\'il expire, l\'ordre est annulé.';

  @override
  String get tradeTimerEscrowCancels =>
      'Temps approximatif. S\'il expire, Mostro annule la transaction.';

  @override
  String get tradeTimerEscrowDisputes =>
      'Temps approximatif. S\'il expire, Mostro ouvre un litige.';

  @override
  String get tradeTimerEscrowCancellingBuyer =>
      'Mostro est sur le point d\'annuler la transaction et de rendre les sats au vendeur.';

  @override
  String get tradeTimerEscrowCancellingSeller =>
      'Mostro est sur le point d\'annuler la transaction. Vos sats restent dans votre portefeuille.';

  @override
  String get tradeTimerEscrowDisputing =>
      'Un litige est sur le point d\'être ouvert.';

  @override
  String get tradeStepOrderTaken => 'Ordre pris';

  @override
  String get tradeStepWaitingTaker => 'En attente d\'un preneur';

  @override
  String get tradeStepInvoiceBuyer => 'Le vendeur bloque les sats';

  @override
  String get tradeStepInvoiceSeller => 'Vous bloquez les sats';

  @override
  String get tradeStepFiatBuyer => 'Vous envoyez le paiement';

  @override
  String get tradeStepFiatSeller => 'L\'acheteur envoie le paiement';

  @override
  String get tradeStepReleaseBuyer => 'Le vendeur libère vos sats';

  @override
  String get tradeStepReleaseSeller => 'Vous confirmez et libérez les sats';

  @override
  String get tradeStepPayoutBuyer => 'Mostro vous envoie vos sats';

  @override
  String get tradeStepRate => 'Vous notez la transaction';

  @override
  String tradeCreatedAtLabel(String date) {
    return 'créé $date';
  }

  @override
  String stepIndicator(int current, int total) {
    return 'ÉTAPE $current SUR $total';
  }

  @override
  String get addLightningInvoiceButton => 'Ajouter une facture Lightning';

  @override
  String get viewDisputeButton => 'Voir le litige';

  @override
  String get yourTradeTimelineTitle => 'VOTRE TRANSACTION';

  @override
  String get messageSendFailed =>
      'Échec de l\'envoi du message. Veuillez réessayer.';

  @override
  String get invalidTradeId => 'ID de transaction invalide';

  @override
  String get selectForDetailsHint => 'Sélectionnez ℹ ou 👤\npour les détails';

  @override
  String noMessagesYet(String handle) {
    return 'Pas encore de messages.\nDites bonjour à $handle !';
  }

  @override
  String get exchangeInfoTooltip => 'Infos sur la transaction';

  @override
  String get userInfoTooltip => 'Infos utilisateur';

  @override
  String chattingWith(String handle) {
    return 'Vous discutez avec $handle';
  }

  @override
  String get unknownPeerHandle => 'Inconnu';

  @override
  String get messagesTab => 'Messages';

  @override
  String get disputesTab => 'Litiges';

  @override
  String get tradeInformationTitle => 'Informations sur la transaction';

  @override
  String get orderIdLabel => 'ID de l\'ordre';

  @override
  String get fiatAmountLabel => 'Montant fiat';

  @override
  String get satsAmountLabel => 'Montant en sats';

  @override
  String get peerReputationUnavailable =>
      'La réputation de cet utilisateur n\'est pas disponible';

  @override
  String get statusLabel => 'Statut';

  @override
  String get paymentMethodLabel => 'Moyen de paiement';

  @override
  String get createdLabel => 'Créé';

  @override
  String get userInformationTitle => 'Informations utilisateur';

  @override
  String get fileTypeVideo => 'Vidéo';

  @override
  String get fileTypeImage => 'Image';

  @override
  String get fileTypeArchive => 'Archive';

  @override
  String get fileTypeFile => 'Fichier';

  @override
  String buyingSatsAmount(String sats) {
    return 'Achat de $sats sats';
  }

  @override
  String sellingSatsAmount(String sats) {
    return 'Vente de $sats sats';
  }

  @override
  String get viewOrderLink => 'Voir l\'ordre';

  @override
  String timeLeftLabel(String time) {
    return '$time restant';
  }

  @override
  String get invoiceNoLongerExpected =>
      'Cet ordre n\'attend plus de facture. Mise à jour de son statut…';

  @override
  String get invoicePayoutInFlight =>
      'Le nœud est encore en train de payer ta facture précédente. Si ce paiement échoue, il t\'en demandera une nouvelle.';

  @override
  String get invoiceAwaitingNode =>
      'Envoyée. Le nœud n\'a pas encore répondu ; vous serez redirigé vers la transaction dès qu\'il le fera.';

  @override
  String get invoiceAwaitingNodeLong =>
      'Toujours pas de réponse du nœud. Si la transaction n\'avance pas, renvoyez-la.';

  @override
  String get invoiceSubmitInFlight =>
      'Une facture pour cet ordre est déjà en cours d\'envoi. Attendez la réponse.';

  @override
  String get waitingForTradeAmount =>
      'En attente du montant de la transaction — veuillez réessayer sous peu.';

  @override
  String get fetchingTradeAmount =>
      'Récupération du montant de la transaction…';

  @override
  String get enterInvoiceManually => 'Saisir la facture manuellement';

  @override
  String get rangeAmountTakeAction => 'Prendre l\'ordre';

  @override
  String orderAmountOutOfRange(int min, int max) {
    return 'Le montant doit être compris entre $min et $max sats pour ce nœud Mostro';
  }

  @override
  String orderCurrencyNotAccepted(String currency) {
    return 'Ce nœud Mostro n\'accepte pas $currency. Choisissez une autre devise';
  }

  @override
  String orderAmountOutOfRangeFiat(int min, int max, String currency) {
    return 'Le montant doit être compris entre $min et $max $currency pour ce nœud Mostro';
  }

  @override
  String get priceTypeMarket => 'Marché';

  @override
  String get priceTypeFixed => 'Fixe';

  @override
  String get priceTypeInfoTooltip => 'Infos sur le type de prix';

  @override
  String get premiumSectionLabel => 'Prime';

  @override
  String get fixedPriceRangeNotAvailable =>
      'Le prix fixe n\'est pas disponible pour les ordres à fourchette. Désactivez la fourchette pour utiliser un prix fixe.';

  @override
  String get priceTypesDialogTitle => 'Types de prix';

  @override
  String get priceTypesDialogContent =>
      'Prix du marché : votre ordre suit le taux du marché, avec la prime ou la remise que vous fixez.\n\nPrix fixe : vous fixez le montant exact en sats ; il ne suit pas le marché.';

  @override
  String get newOrderTitle => 'Nouvel ordre';

  @override
  String get amountSectionSell => 'Combien vous recevez';

  @override
  String get amountSectionBuy => 'Combien vous payez';

  @override
  String get amountModeSingle => 'Unique';

  @override
  String get amountModeRange => 'Fourchette';

  @override
  String get amountMinLabel => 'Minimum';

  @override
  String get amountMaxLabel => 'Maximum';

  @override
  String paymentMethodsChosenCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sélectionnés',
      one: '1 sélectionné',
      zero: 'aucun sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodAdd => 'Ajouter';

  @override
  String get paymentMethodSearchHint => 'Rechercher un moyen';

  @override
  String get customPaymentMethodLabel => 'Moyen de paiement personnalisé';

  @override
  String get priceSectionTitle => 'Prix';

  @override
  String premiumSellAbove(String premium) {
    return 'Vous vendez $premium % au-dessus du prix du marché';
  }

  @override
  String premiumSellBelow(String premium) {
    return 'Vous vendez $premium % sous le marché';
  }

  @override
  String premiumBuyBelow(String premium) {
    return 'Vous payez $premium % de moins que le marché';
  }

  @override
  String premiumBuyAbove(String premium) {
    return 'Vous payez $premium % de plus';
  }

  @override
  String get premiumExactMarket => 'Prix du marché exact';

  @override
  String get fixedPriceNote =>
      'À prix fixe, l\'ordre ne suit pas le marché : le montant en sats reste tel que vous l\'écrivez.';

  @override
  String get fixedSatsLabelSell => 'Sats que vous vendez';

  @override
  String get fixedSatsLabelBuy => 'Sats que vous achetez';

  @override
  String get previewHintNoAmount =>
      'Saisissez un montant et vous verrez ici à quoi ressemble l\'ordre.';

  @override
  String previewSellMarket(String amount, String premium, String active) {
    return 'Vous vendez des BTC pour $amount au prix du marché $premium$active';
  }

  @override
  String previewSellMarketExact(String amount, String active) {
    return 'Vous vendez des BTC pour $amount au prix du marché$active';
  }

  @override
  String previewBuyMarket(String amount, String premium, String active) {
    return 'Vous achetez des BTC pour $amount au prix du marché $premium$active';
  }

  @override
  String previewBuyMarketExact(String amount, String active) {
    return 'Vous achetez des BTC pour $amount au prix du marché$active';
  }

  @override
  String previewSellFixed(String sats, String amount, String active) {
    return 'Vous vendez $sats pour $amount à prix fixe$active';
  }

  @override
  String previewBuyFixed(String sats, String amount, String active) {
    return 'Vous achetez $sats pour $amount à prix fixe$active';
  }

  @override
  String previewActiveSuffix(String hours) {
    return ' · actif $hours';
  }

  @override
  String get publishOrder => 'Publier l\'ordre';

  @override
  String removePaymentMethod(String method) {
    return 'Retirer $method';
  }

  @override
  String get satsUnitLabel => 'sats';

  @override
  String satsAmount(String amount) {
    return '$amount sats';
  }

  @override
  String durationHours(int hours) {
    return '$hours h';
  }

  @override
  String get paymentMethodsLabel => 'Moyens de paiement';

  @override
  String get customPaymentMethodHint => 'Moyen de paiement personnalisé…';

  @override
  String amountRangeError(String min, String max) {
    return 'Le montant doit être entre $min et $max';
  }

  @override
  String get enterAmountTitle => 'Saisir le montant';

  @override
  String minMaxRangeLabel(String min, String max, String currency) {
    return 'Min : $min – Max : $max $currency';
  }

  @override
  String get ratingFailed => 'Échec de l\'évaluation. Veuillez réessayer.';

  @override
  String get submitUppercaseButton => 'ENVOYER';

  @override
  String selectStarTooltip(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sélectionner $countString étoiles',
      one: 'Sélectionner 1 étoile',
    );
    return '$_temp0';
  }

  @override
  String get disputeDetailsTitle => 'Détails du litige';

  @override
  String get disputeIdLabel => 'ID du litige';

  @override
  String disputeReasonLabel(String reason) {
    return 'Raison : $reason';
  }

  @override
  String get solverLabel => 'Médiateur';

  @override
  String get serberoLabel => 'Serbero';

  @override
  String get disputeSerberoAssigned =>
      'Serbero, un assistant automatique, vous aide avec votre litige. Il vous posera quelques questions ici et transmettra le dossier à une personne si nécessaire.';

  @override
  String get disputeSolverTookOver => 'Un médiateur a repris votre litige.';

  @override
  String get disputeScreenTitle => 'Litige';

  @override
  String get filtersDialogTitle => 'Filtres';

  @override
  String get resetButton => 'Réinitialiser';

  @override
  String get currencyLabel => 'Devise';

  @override
  String get ratingLabel => 'Note';

  @override
  String get applyButton => 'Appliquer';

  @override
  String get successLabel => 'Succès';

  @override
  String get copyButton => 'Copier';

  @override
  String get shareButton => 'Partager';

  @override
  String sendSatsToAddress(String sats) {
    return 'Envoyez $sats sats à :';
  }

  @override
  String get changeButton => 'Modifier';

  @override
  String get unableToOpenNotification =>
      'Impossible d\'ouvrir les détails de la notification.';

  @override
  String get reasonBestPremium => 'Meilleure prime';

  @override
  String get reasonMostReputable => 'Plus réputé';

  @override
  String get marketPriceCaption => 'Prix du marché';

  @override
  String get sortNewest => 'Plus récents';

  @override
  String ordersCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ordres',
      one: '$countString ordre',
    );
    return '$_temp0';
  }

  @override
  String get sortBestPremium => 'Meilleure prime';

  @override
  String get sortBestReputation => 'Meilleure réputation';

  @override
  String get sortSheetTitle => 'Trier par';

  @override
  String get orderCardPremiumCaption => 'prime';

  @override
  String get orderCardPriceCaption => 'prix';

  @override
  String orderFixedAmount(String sats) {
    return 'Montant fixe · pour $sats';
  }

  @override
  String get reputationNew => 'Nouveau';

  @override
  String get bottomNavBook => 'Carnet';

  @override
  String get bottomNavTrades => 'Transactions';

  @override
  String get fabDismissHint => 'Touchez à l\'extérieur pour fermer';

  @override
  String get addOrderFabLabel => 'Créer un ordre';

  @override
  String get ordersEmptyHint =>
      'Les nouveaux ordres apparaissent ici dès leur publication.';

  @override
  String get ordersEmptyFilteredHint =>
      'Aucun ordre ne correspond à vos filtres.';

  @override
  String get clearFiltersButton => 'Effacer les filtres';

  @override
  String get hideEarlierEvents => 'Masquer les événements précédents';

  @override
  String viewEarlierEvents(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voir $countString événements précédents',
      one: 'Voir 1 événement précédent',
    );
    return '$_temp0';
  }

  @override
  String get goToTrade => 'Aller à la transaction';

  @override
  String get disputeWord => 'Litige';

  @override
  String get tradeWord => 'Transaction';

  @override
  String get notifSectionRecent => 'Récentes';

  @override
  String notificationDeletedSnack(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString notifications supprimées',
      one: 'Notification supprimée',
    );
    return '$_temp0';
  }

  @override
  String get notificationDeletedUndo => 'Annuler';

  @override
  String get payingStatus => 'Paiement…';

  @override
  String get payWithWalletButton => 'Payer avec le portefeuille';

  @override
  String get nwcPayFailedInsufficientBalance =>
      'Votre portefeuille n\'a pas pu payer : solde insuffisant. Payez cette facture depuis un autre portefeuille ou annulez la transaction.';

  @override
  String get nwcPayFailedQuotaExceeded =>
      'Votre portefeuille n\'a pas pu payer : la limite de dépenses de cette connexion est atteinte. Payez cette facture depuis un autre portefeuille ou annulez la transaction.';

  @override
  String get nwcPayFailedRestricted =>
      'Votre portefeuille a refusé ce paiement : la connexion n\'est pas autorisée à l\'effectuer. Payez cette facture depuis un autre portefeuille ou annulez la transaction.';

  @override
  String get nwcPayFailedPaymentFailed =>
      'Votre portefeuille a tenté de payer, mais le paiement a échoué. Payez cette facture depuis un autre portefeuille ou annulez la transaction.';

  @override
  String get nwcPayFailedTimeout =>
      'Votre portefeuille n\'a pas répondu à temps. Vérifiez le paiement dans celui-ci avant de payer cette facture depuis un autre portefeuille, ou annulez la transaction.';

  @override
  String get nwcPayFailedOther =>
      'Votre portefeuille n\'a pas confirmé ce paiement. Vérifiez-le dans celui-ci avant de payer cette facture depuis un autre portefeuille, ou annulez la transaction.';

  @override
  String get generatingInvoiceNwc => 'Génération de la facture via NWC…';

  @override
  String get unableToGenerateInvoice =>
      'Impossible de générer la facture automatiquement';

  @override
  String get avatarIconLabel => 'Icône d\'avatar';

  @override
  String get disputeDescResolvedBuyerFavour =>
      'Litige résolu en faveur de l\'acheteur';

  @override
  String get disputeDescResolvedYourFavour => 'Litige résolu en votre faveur';

  @override
  String get disputeDescResolvedSellerFavour =>
      'Litige résolu en faveur du vendeur';

  @override
  String get disputeDescCooperativeCancel => 'Ordre annulé d\'un commun accord';

  @override
  String get disputeDescResolved => 'Litige résolu';

  @override
  String get disputeDescYouOpened => 'Vous avez ouvert ce litige';

  @override
  String get disputeDescCounterpartOpened =>
      'La contrepartie a ouvert ce litige';

  @override
  String get notificationsBellNoUnread =>
      'Notifications, aucune notification non lue';

  @override
  String get notificationsBellBackupActive =>
      'Notifications, rappel de sauvegarde actif';

  @override
  String notificationsBellUnread(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $countString non lues',
      one: 'Notifications, 1 non lue',
    );
    return '$_temp0';
  }

  @override
  String drawerBadgeNewCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nouveaux',
      one: '1 nouveau',
    );
    return '$_temp0';
  }

  @override
  String get bondSlashedViewPolicy => 'Voir la politique';

  @override
  String get bondSlashedViewTrade => 'Voir la transaction';

  @override
  String bondSlashedTradeNoticeDispute(String sats) {
    return 'Le nœud a confisqué votre dépôt de $sats sats dans ce litige.';
  }

  @override
  String bondSlashedTradeNoticeTimeout(String sats) {
    return 'Le nœud a confisqué votre dépôt de $sats sats après l\'expiration d\'une étape.';
  }

  @override
  String get bondSlashedTitle => 'Dépôt confisqué';

  @override
  String bondSlashedMessageTimeout(String amount, String orderId) {
    return 'Votre dépôt anti-abus de $amount sats pour l\'ordre $orderId a été confisqué après l\'expiration du délai d\'attente. Le statut de votre ordre est inchangé.';
  }

  @override
  String bondSlashedMessageDispute(String amount, String orderId) {
    return 'Votre dépôt anti-abus de $amount sats pour l\'ordre $orderId a été confisqué après la résolution d\'un litige. Le statut de votre ordre est inchangé.';
  }

  @override
  String get bondSlashedCauseTimeout => 'Délai d\'attente expiré';

  @override
  String get bondSlashedCauseDispute => 'Résolution du litige';

  @override
  String get bondSlashedDetailOrder => 'Ordre';

  @override
  String get bondSlashedDetailAmount => 'Montant du dépôt';

  @override
  String get bondSlashedDetailCause => 'Cause';

  @override
  String get bondSlashedDetailFiat => 'Fiat';

  @override
  String get bondSlashedDetailPaymentMethod => 'Moyen de paiement';

  @override
  String aboutDaysValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jours',
      one: '$countString jour',
    );
    return '$_temp0';
  }

  @override
  String get aboutCashuEscrowSection => 'Séquestre Cashu';

  @override
  String get aboutCashuMintUrlLabel => 'Mint';

  @override
  String get aboutCashuLocktimeLabel => 'Délai de blocage du séquestre';

  @override
  String get aboutCashuSettlementMarginLabel => 'Marge de règlement';

  @override
  String get escrowModeLightning => 'Lightning';

  @override
  String get escrowModeCashu => 'Cashu';

  @override
  String get escrowModeUnknown => 'Non annoncé';

  @override
  String get settingsEscrowOverrideTitle =>
      'Backend de séquestre (développeur)';

  @override
  String get settingsEscrowOverrideSubtitle =>
      'Testez Cashu avec un nœud qui ne l\'annonce pas encore. Builds de débogage uniquement.';

  @override
  String get settingsForceCashuLabel => 'Forcer le séquestre Cashu';

  @override
  String get settingsCashuMintOverrideLabel => 'URL de mint alternative';

  @override
  String get settingsCashuMintOverrideApply => 'Appliquer';

  @override
  String get settingsCashuMintOverrideInvalid =>
      'Ce n\'est pas une URL de mint valide. Utilisez http ou https avec un hôte.';

  @override
  String settingsEscrowEffectiveMode(String mode) {
    return 'Backend effectif : $mode';
  }

  @override
  String settingsEscrowEffectiveMint(String mint) {
    return 'Mint effectif : $mint';
  }

  @override
  String get settingsEscrowCashuUnavailable =>
      'Cashu ne peut pas fonctionner sans mint : configurez-en un ci-dessous.';

  @override
  String get tradeStatusPayoutPending => 'Paiement en attente';

  @override
  String get tradeHeadlinePayoutPending => 'En attente de vos sats';

  @override
  String get tradeInstructionPayoutPending =>
      'Le vendeur a libéré vos sats et Mostro vous les envoie. Si le paiement échoue, vous pouvez ajouter une nouvelle facture Lightning.';

  @override
  String get tradeScreenTitle => 'Votre transaction';

  @override
  String get tradeChipWaiting => 'EN ATTENTE';

  @override
  String get tradeChipActive => 'ACTIVE';

  @override
  String get tradeChipYourTurn => 'À VOUS';

  @override
  String get tradeChipDispute => 'LITIGE';

  @override
  String get tradeChatLockedNote =>
      'Pas encore de chat : tant que la transaction n\'est pas active, aucune des deux parties ne sait qui est l\'autre.';

  @override
  String get tradeChatEncrypted => 'Chiffré de bout en bout';

  @override
  String get tradeChatClosed => 'Conversation fermée · voir les messages';

  @override
  String get tradeChatWithBuyer => 'Discuter avec l\'acheteur';

  @override
  String get tradeChatWithSeller => 'Discuter avec le vendeur';

  @override
  String get tradeChatWithCounterpart => 'Discuter avec votre contrepartie';

  @override
  String tradeChatNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nouveaux messages',
      one: '1 nouveau message',
    );
    return '$_temp0';
  }

  @override
  String get tradeChatOpen => 'Ouvrir';

  @override
  String get tradeChatClosedAnnouncement =>
      'La conversation est fermée. Vous pouvez toujours lire ses messages';

  @override
  String get tradeBodyWaitingPaymentBuyer =>
      'Le vendeur paie la facture. Une fois les sats bloqués, ce sera à vous de payer.';

  @override
  String tradeBodyActiveSeller(String method) {
    return 'Transmettez vos coordonnées $method dans le chat ci-dessus.';
  }

  @override
  String tradeBodyActiveBuyer(String method) {
    return 'Par $method, avec les coordonnées reçues dans le chat. Une fois envoyé, indiquez-le ci-dessous.';
  }

  @override
  String tradeBodyFiatSentSeller(String method) {
    return 'L\'acheteur a marqué le paiement comme envoyé. Vérifiez votre compte $method avant de libérer.';
  }

  @override
  String tradeBodyActiveBuyerStablecoin(String method) {
    return 'Envoyez-le sur $method, à l\'adresse reçue dans le chat : sur un autre réseau, il peut être perdu. Collez ensuite l\'ID de transaction dans le chat (c\'est votre preuve en cas de litige) et indiquez-le ci-dessous.';
  }

  @override
  String tradeBodyActiveSellerStablecoin(String method) {
    return 'Transmettez votre adresse $method dans le chat ci-dessus.';
  }

  @override
  String tradeBodyFiatSentSellerStablecoin(String method) {
    return 'L\'acheteur a marqué le paiement comme envoyé. Avant de libérer, vérifiez qu\'il est arrivé à votre adresse $method, avec l\'ID de transaction du chat.';
  }

  @override
  String tradeBodyActiveBuyerBtcPegged(String method) {
    return 'Envoyez-le sur $method, à l\'adresse reçue dans le chat, avec des frais suffisants pour une confirmation rapide : le vendeur ne libère qu\'une fois la transaction confirmée. Collez ensuite l\'ID de transaction dans le chat (c\'est votre preuve en cas de litige) et indiquez-le ci-dessous.';
  }

  @override
  String tradeBodyActiveBuyerLiquid(String method) {
    return 'Envoyez-le sur $method, à l\'adresse reçue dans le chat. Collez ensuite dans le chat le lien de transaction non masqué : Liquid cache le montant, et le lien le montre au vendeur et, en cas de litige, au médiateur. Indiquez-le ci-dessous.';
  }

  @override
  String tradeBodyFiatSentSellerBtcPegged(String method) {
    return 'L\'acheteur a marqué le paiement comme envoyé. Ne libérez qu\'une fois la transaction confirmée sur $method : vérifiez-la avec l\'ID de transaction du chat.';
  }

  @override
  String tradeBodyFiatSentSellerLiquid(String method) {
    return 'L\'acheteur a marqué le paiement comme envoyé. Ne libérez qu\'une fois la transaction confirmée sur $method : vérifiez le montant avec le lien non masqué du chat.';
  }

  @override
  String get tradeReleaseIrreversible =>
      'La libération des sats est irréversible.';

  @override
  String get tradeTimerYouHave => 'Il vous reste';

  @override
  String get tradeTimerTheyHave => 'Il lui reste';

  @override
  String get tradeTimerOrderHas => 'Temps restant';

  @override
  String get tradeRoleBuyer => 'Acheteur';

  @override
  String get tradeRoleSeller => 'Vendeur';

  @override
  String get tradeFiatSentAction => 'J\'ai envoyé le paiement';

  @override
  String get tradeCloseAction => 'Fermer';

  @override
  String get tradeSendRatingAction => 'Envoyer la note';

  @override
  String get tradeCompletedTitle => 'Transaction terminée';

  @override
  String tradeRatedCounterpart(String alias, String score) {
    return 'Vous avez noté $alias $score';
  }

  @override
  String get tradeIdLabel => 'ID';

  @override
  String tradeCreatedTodayLabel(String time) {
    return 'créé aujourd\'hui à $time';
  }

  @override
  String get releaseSheetTitle => 'Libérer les sats ?';

  @override
  String get releaseSheetBody =>
      'C\'est irréversible. Ne libérez que si l\'argent est déjà sur votre compte.';

  @override
  String get releaseSheetConfirm => 'Oui, libérer';

  @override
  String get releaseSheetBack => 'Retour';

  @override
  String get orderSideChipSell => 'Vous vendez du BTC';

  @override
  String get orderSideChipBuy => 'Vous achetez du BTC';

  @override
  String orderDetailMarketPremium(String premium) {
    return 'Prix du marché · $premium de prime';
  }

  @override
  String myOrderWaitingNote(String ago) {
    return 'Publié $ago. Nous vous préviendrons dès que quelqu\'un le prendra : vous pouvez fermer cet écran.';
  }

  @override
  String get orderStatusTakenWaitingInvoice =>
      'Pris · en attente de la facture';

  @override
  String get orderStatusTakenWaitingPayment => 'Pris · en attente du paiement';

  @override
  String get orderDetailCreatedLabel => 'Créé';

  @override
  String get orderDetailIdLabel => 'ID';

  @override
  String paymentMethodsMore(String first, int count) {
    return '$first +$count';
  }

  @override
  String get paymentMethodsSheetTitle => 'Moyens de paiement';

  @override
  String get cancelOrderSheetTitle => 'Annuler l\'ordre ?';

  @override
  String get cancelOrderSheetBody =>
      'Il est retiré du carnet d\'ordres et cela ne peut pas être annulé.';

  @override
  String get goBackButtonLabel => 'Retour';

  @override
  String get takeOrderYouPay => 'Vous payez';

  @override
  String get takeOrderYouReceive => 'Vous recevez';

  @override
  String get takeOrderYouSend => 'Vous envoyez';

  @override
  String takeOrderSatsFrom(String sats) {
    return 'à partir de $sats';
  }

  @override
  String takeOrderMarketFooter(String premium) {
    return 'Prix du marché · $premium de prime. Le montant final est fixé à la prise.';
  }

  @override
  String takeOrderFixedFooterSeller(String sats) {
    return 'Montant fixe · le vendeur demande $sats';
  }

  @override
  String takeOrderFixedFooterBuyer(String sats) {
    return 'Montant fixe · l\'acheteur propose $sats';
  }

  @override
  String get counterpartySeller => 'Vendeur';

  @override
  String get counterpartyBuyer => 'Acheteur';

  @override
  String get takeOrderPayWithLabel => 'Vous payez avec';

  @override
  String get takeOrderPaidWithLabel => 'On vous paie avec';

  @override
  String get takeOrderPublishedLabel => 'Publié';

  @override
  String get takeOrderNoteBuyer =>
      'Quand vous le prenez, le vendeur bloque les sats dans Mostro. Vous ne payez qu\'une fois qu\'ils sont bloqués.';

  @override
  String get takeOrderNoteSeller =>
      'Quand vous le prenez, vous bloquez les sats dans Mostro. L\'acheteur paie ensuite.';

  @override
  String get takeOrderButton => 'Prendre l\'ordre';

  @override
  String get takeOrderTaking => 'Prise en cours…';

  @override
  String get takeOrderUnavailable => 'Plus disponible';

  @override
  String get takeOrderFailed => 'Impossible de prendre l\'ordre. Réessayez.';

  @override
  String get takeOrderClosed => 'Fermé';

  @override
  String get easterEggWhitepaper =>
      '31 octobre 2008 : neuf pages, la permission de personne. Joyeux Halloween.';

  @override
  String get easterEggGenesis =>
      'The Times 03/Jan/2009 Chancellor on brink of second bailout for banks';

  @override
  String get easterEggPizzaDay =>
      '22 mai 2010 : 10 000 BTC pour deux pizzas. On espère qu\'elles étaient bonnes.';

  @override
  String get easterEggAdvent =>
      'Le sapin est prêt et le carnet d\'ordres reste ouvert. Noël approche !';

  @override
  String get easterEggChristmas =>
      'Joyeux Noël ! De pair à pair, de Mostro pour toi.';

  @override
  String get easterEggChristmastide =>
      'Joyeuses fêtes ! Entre Noël et le Nouvel An, le carnet d\'ordres reste ouvert.';

  @override
  String get easterEggNewYear =>
      'Bonne année ! Une nouvelle année d\'échanges sans la permission de personne.';

  @override
  String get settingsGroupApp => 'Application';

  @override
  String get settingsGroupPayments => 'Paiements';

  @override
  String get settingsGroupNetwork => 'Réseau';

  @override
  String get settingsGroupHelp => 'Aide';

  @override
  String get fiatCurrencySettingTitle => 'Devise fiat';

  @override
  String notificationsEnabledOfTotal(int count, int total) {
    return '$count sur $total';
  }

  @override
  String get notificationsAllOff => 'Désactivées';

  @override
  String get lightningAddressUnset => 'Non configurée';

  @override
  String get nwcWalletNotConnected => 'Non connecté';

  @override
  String relaysConnectedOfTotal(int connected, int total) {
    return '$connected sur $total connectés';
  }

  @override
  String get relaysSummaryHealthy =>
      'Vous recevez ordres et messages normalement';

  @override
  String get relaysSummaryAtRisk =>
      'Vous risquez de ne plus voir les nouveaux ordres';

  @override
  String get relayStatusConnected => 'Connecté';

  @override
  String get relayStatusOffline => 'Pas de connexion';

  @override
  String get addRelayButtonLabel => 'Ajouter un relais';

  @override
  String get relaysFootnote =>
      'Les relais transportent vos ordres et vos messages. Avec moins de deux connectés, vous risquez de ne plus voir les nouveaux ordres.';

  @override
  String get lastRelayBlockedMessage =>
      'Gardez au moins un relais actif : sans relais, vous ne pouvez ni voir ni publier d\'ordres.';

  @override
  String get nwcExplainerTitle => 'Connecter votre portefeuille';

  @override
  String get nwcExplainerSubtitle => 'Avec Nostr Wallet Connect';

  @override
  String get nwcExplainerBody =>
      'Mostro encaissera et paiera les factures de vos transactions depuis ce portefeuille, sans que vous ayez à copier une facture à la main.';

  @override
  String get nwcUriFieldLabel => 'URI de connexion';

  @override
  String get nwcUriPlaceholder => 'nostr+walletconnect://…';

  @override
  String get nwcStorageFootnote =>
      'L\'URI est stockée uniquement sur cet appareil et n\'est jamais publiée sur Nostr.';

  @override
  String get walletConnectedMessage => 'Portefeuille connecté';

  @override
  String get nwcConnectedStatus => 'Connecté';

  @override
  String nwcBalanceSats(String sats) {
    return '$sats sats';
  }

  @override
  String get notificationsSystemDenied =>
      'Les notifications sont désactivées dans les réglages du système.';

  @override
  String get openSystemSettingsAction => 'Ouvrir les réglages';

  @override
  String get notificationsPermissionNotAsked =>
      'Ce navigateur n\'est pas encore autorisé à afficher des notifications.';

  @override
  String get allowNotificationsAction => 'Autoriser les notifications';

  @override
  String get notificationsPrivacyFootnote =>
      'Les notifications ne contiennent ni montants ni contreparties. Un push passe par les serveurs de Google ou d\'Apple et signale seulement qu\'il y a quelque chose à voir.';

  @override
  String get pushMasterToggleTitle => 'Notifications push';

  @override
  String get pushMasterToggleSubtitle =>
      'Réveille l\'app quand une mise à jour de transaction ou un message arrive. La notification elle-même ne contient rien.';

  @override
  String get pushWebStopsWithTab =>
      'S\'arrête 30 à 48 h après la dernière ouverture de Mostro dans cet onglet';

  @override
  String get pushStatusOff =>
      'Désactivées : rien n\'est enregistré auprès du serveur push';

  @override
  String pushStatusCleanupPending(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Désactivées — suppression de $countString inscriptions push en attente',
      one: 'Désactivées — suppression de 1 inscription push en attente',
    );
    return '$_temp0';
  }

  @override
  String get pushStatusNoToken => 'En attente du jeton push de cet appareil';

  @override
  String get pushStatusIdle =>
      'Activées : aucune transaction ouverte à enregistrer';

  @override
  String pushStatusRegistered(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistré pour $countString transactions',
      one: 'Enregistré pour 1 transaction',
    );
    return '$_temp0';
  }

  @override
  String pushStatusLastRegistered(String ago) {
    return 'dernier enregistrement $ago';
  }

  @override
  String get pushStatusUnreachable =>
      'Serveur push injoignable : nouvelle tentative';

  @override
  String get pushStatusNodeRefused =>
      'Ce nœud Mostro n\'est pas accepté par le serveur push';

  @override
  String get pushStatusRateLimited =>
      'Limite de requêtes push atteinte : nouvelle tentative sous peu';

  @override
  String get pushUnsupportedPlatform =>
      'Les notifications push ne sont pas disponibles sur cette plateforme';

  @override
  String get pushToggleSaveFailed =>
      'Impossible de modifier les notifications push';

  @override
  String get pushNewMessageBody => 'Vous avez un nouveau message';

  @override
  String get notificationPrefSaveFailed =>
      'Impossible d\'enregistrer cette préférence';

  @override
  String get logsScreenTitle => 'Journaux';

  @override
  String get logFilterAll => 'Tous';

  @override
  String get logFilterRelays => 'Relais';

  @override
  String get logFilterOrders => 'Ordres';

  @override
  String get logFilterPayments => 'Paiements';

  @override
  String get verboseLoggingTitle => 'Journalisation détaillée';

  @override
  String get verboseLoggingSubtitle => 'Plus de détail, plus de consommation';

  @override
  String get newLogsChipLabel => 'Nouvelles entrées';

  @override
  String get noLogsForFilter => 'Aucune entrée pour ce filtre';

  @override
  String get aboutAppSection => 'Application';

  @override
  String get aboutSourceCodeLabel => 'Code source';

  @override
  String get aboutUserGuideLabel => 'Guide utilisateur';

  @override
  String get aboutTechnicalDocsLabel => 'Documentation technique';

  @override
  String get aboutLanguageSpanish => 'Espagnol';

  @override
  String get aboutLanguageEnglish => 'Anglais';

  @override
  String get aboutConnectedNodeTitle => 'Nœud connecté';

  @override
  String get aboutMinOrderCell => 'Ordre min.';

  @override
  String get aboutMaxOrderCell => 'Ordre max.';

  @override
  String get aboutFeeCell => 'Frais';

  @override
  String aboutFeeValue(String value) {
    return '$value %';
  }

  @override
  String get aboutNodeDepositNone => 'Non';

  @override
  String aboutNodeDepositFloor(String amount) {
    return 'min. $amount sats';
  }

  @override
  String get aboutDepositCell => 'Dépôt';

  @override
  String get aboutCurrenciesCell => 'Devises';

  @override
  String get aboutOrderExpiryCell => 'Expiration';

  @override
  String get aboutNodeTechnicalDataRow => 'Données techniques du nœud';

  @override
  String aboutFieldCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString champs',
      one: '$countString champ',
    );
    return '$_temp0';
  }

  @override
  String get aboutTechnicalDataTitle => 'Données techniques';

  @override
  String get aboutPublicKeyLabel => 'Clé publique';

  @override
  String get aboutOrderExpiryLabel => 'Expiration de l\'ordre';

  @override
  String get aboutWaitingTimeoutLabel => 'Délai d\'attente';

  @override
  String aboutHoursShort(int count) {
    return '$count h';
  }

  @override
  String aboutSecondsShort(int count) {
    return '$count s';
  }

  @override
  String get aboutAliasLabel => 'Alias';

  @override
  String get aboutNodePublicKeyLabel => 'Clé publique du nœud';

  @override
  String get aboutNodeUriLabel => 'URI du nœud';

  @override
  String get aboutCommitLabel => 'Commit';

  @override
  String get aboutChainNetworkLabel => 'Chaîne et réseau';

  @override
  String get aboutTechnicalFootnote =>
      'Ces données identifient le nœud avec lequel vous échangez. Utiles pour le support ou pour le vérifier avant d\'envoyer des fonds.';

  @override
  String get aboutCopyAllData => 'Copier toutes les données';

  @override
  String get tradesGroupNeedsAction => 'Action requise';

  @override
  String get tradesGroupInProgress => 'En cours';

  @override
  String get tradesGroupClosed => 'Terminées';

  @override
  String get tradesDirectionSell => 'Vous vendez';

  @override
  String get tradesDirectionBondClaim => 'Réclamation de dépôt';

  @override
  String get tradesDirectionBuy => 'Vous achetez';

  @override
  String tradesCounterpartyTo(String handle) {
    return 'à $handle';
  }

  @override
  String tradesCounterpartyFrom(String handle) {
    return 'à $handle';
  }

  @override
  String get tradeListChipYourTurn => 'À vous';

  @override
  String get tradeListChipPublished => 'Publié';

  @override
  String get tradeListChipInProgress => 'En cours';

  @override
  String get tradeListChipWaitingInvoice => 'En attente de facture';

  @override
  String get tradeListChipWaitingPayment => 'En attente de paiement';

  @override
  String get tradeListChipWaitingSats => 'En attente des sats';

  @override
  String get tradeListChipDispute => 'En litige';

  @override
  String get tradeListChipCompleted => 'Terminée';

  @override
  String get tradeListChipCancelled => 'Annulée';

  @override
  String get tradeListChipExpired => 'Expiré';

  @override
  String get tradeVerbAddInvoice => 'Ajouter la facture';

  @override
  String get tradeVerbPayBond => 'Payer le dépôt';

  @override
  String get tradeHeadlineWaitingBond => 'Bloquez votre dépôt pour continuer';

  @override
  String get tradeInstructionWaitingBond =>
      'Payez le dépôt pour obtenir cet ordre. D\'ici là, il reste ouvert, et il revient à qui paie son dépôt en premier. Le dépôt est bloqué, pas dépensé : il est libéré quand la transaction se termine ou est annulée, et vous ne pouvez le perdre que si vous manquez le délai d\'une étape ou perdez un litige.';

  @override
  String get tradeInstructionWaitingMakerBond =>
      'Payez le dépôt pour publier votre ordre. D\'ici là, personne ne le voit. Le dépôt est bloqué, pas dépensé : il est libéré quand l\'ordre se termine ou est annulé, et vous ne pouvez le perdre que si vous manquez le délai d\'une étape ou perdez un litige.';

  @override
  String get takeOrderBondNotice =>
      'Ce nœud demande à qui prend l\'ordre de bloquer d\'abord un dépôt remboursable ; il revient quand la transaction se termine honnêtement.';

  @override
  String takeOrderBondNoticeEstimate(String sats) {
    return 'Ce nœud demande à qui prend l\'ordre de bloquer d\'abord un dépôt remboursable de ≈ $sats sats ; il revient quand la transaction se termine honnêtement.';
  }

  @override
  String get tradeVerbPayInvoice => 'Payer la facture';

  @override
  String get tradeVerbSendPayment => 'Envoyer le paiement';

  @override
  String get tradeVerbReleaseSats => 'Libérer les sats';

  @override
  String get tradeVerbRate => 'Évaluer';

  @override
  String get tradeListFilterAll => 'Toutes';

  @override
  String get tradeListFilterActive => 'Actives';

  @override
  String get tradeListFilterCompleted => 'Terminées';

  @override
  String get tradeListFilterCancelled => 'Annulées';

  @override
  String get tradeListFilterTitle => 'Afficher les transactions';

  @override
  String get relativeTimeNow => 'maintenant';

  @override
  String relativeTimeMinutes(int count) {
    return 'il y a $count min';
  }

  @override
  String relativeTimeHours(int count) {
    return 'il y a $count h';
  }

  @override
  String get relativeTimeYesterday => 'hier';

  @override
  String satsFigureEstimate(String sats) {
    return '≈ $sats sats';
  }

  @override
  String satsFigureExact(String sats) {
    return '$sats sats';
  }

  @override
  String get chatGroupActive => 'Transactions actives';

  @override
  String chatContextSellActive(String amount, String currency) {
    return 'Vous vendez $amount $currency';
  }

  @override
  String chatContextBuyActive(String amount, String currency) {
    return 'Vous achetez $amount $currency';
  }

  @override
  String chatContextSellClosed(String amount, String currency) {
    return 'Vous avez vendu $amount $currency';
  }

  @override
  String chatContextBuyClosed(String amount, String currency) {
    return 'Vous avez acheté $amount $currency';
  }

  @override
  String get chatTurnAddInvoice => 'à vous d\'ajouter la facture';

  @override
  String get chatTurnPayBond => 'à vous de payer le dépôt';

  @override
  String get chatTurnPayInvoice => 'à vous de payer la facture';

  @override
  String get chatTurnSendPayment => 'à vous de payer';

  @override
  String get chatTurnRelease => 'à vous de libérer';

  @override
  String get chatTurnRate => 'à vous d\'évaluer';

  @override
  String get chatYouLabel => 'Vous :';

  @override
  String get chatListFootnote =>
      'Chaque conversation appartient à une transaction et est chiffrée de bout en bout. Une fois la transaction terminée, la conversation reste consultable ici.';

  @override
  String get chatListEmptyTitle => 'Pas encore de conversations';

  @override
  String get chatListEmptyBody =>
      'Le chat s\'ouvre quand une transaction devient active.';

  @override
  String get chatClosedNotice =>
      'La transaction est terminée. La conversation reste consultable ici.';

  @override
  String disputeOpenedByYou(String time) {
    return 'Vous l\'avez ouvert $time';
  }

  @override
  String disputeOpenedByPeer(String time) {
    return 'La contrepartie l\'a ouvert $time';
  }

  @override
  String get invoiceReceiveTitle => 'Recevoir vos sats';

  @override
  String get invoiceLockTitle => 'Bloquer vos sats';

  @override
  String get bondTitle => 'Dépôt de garantie';

  @override
  String get bondRefundableLabel => 'Dépôt remboursable';

  @override
  String get bondComesBack => 'vous revient une fois la transaction terminée';

  @override
  String bondFiatComesBack(String fiat) {
    return '≈ $fiat · vous revient une fois la transaction terminée';
  }

  @override
  String bondPaySemantics(String sats) {
    return 'Dépôt remboursable de $sats sats';
  }

  @override
  String bondReleasesIn(String time) {
    return 'L\'ordre est libéré si vous ne payez pas dans $time';
  }

  @override
  String bondRowHeld(String bold) {
    return 'Les sats restent $bold, ils ne sont pas dépensés';
  }

  @override
  String get bondRowHeldBold => 'retenus dans votre portefeuille';

  @override
  String bondRowReleased(String bold) {
    return 'Si la transaction se termine bien, $bold';
  }

  @override
  String get bondRowReleasedBold => 'il est libéré tout seul';

  @override
  String bondRowLost(String bold) {
    return 'Vous ne le perdez que s\'il y a un litige et que $bold';
  }

  @override
  String bondRowLostTimeout(String bold) {
    return 'Vous le perdez si vous laissez expirer une étape, ou s\'il y a un litige et que $bold';
  }

  @override
  String get bondRowLostBold => 'vous le perdez';

  @override
  String get bondWhyTitle => 'Pourquoi Mostro demande un dépôt';

  @override
  String get bondWhyCustody =>
      'Mostro ne garde pas de fonds, il ne peut donc pas sanctionner qui abandonne une transaction ; le dépôt fait ce travail et protège tous les utilisateurs contre les escrocs.';

  @override
  String get bondWhyHold =>
      'Votre portefeuille retient les sats sans les envoyer ; à la fin de la transaction, ils sont libérés tout seuls.';

  @override
  String get bondWhyDispute =>
      'Si vous ouvrez un litige et que vous gagnez, vous le récupérez aussi. Il n\'est prélevé que si vous perdez un litige.';

  @override
  String get bondWhyDisputeTimeout =>
      'Si vous ouvrez un litige et que vous gagnez, vous le récupérez aussi. Il n\'est prélevé que si vous perdez un litige ou si vous laissez expirer une étape.';

  @override
  String get bondReadDocs => 'Lire la documentation';

  @override
  String get bondContextOrder => 'Ordre';

  @override
  String bondContextBuy(String fiat) {
    return 'Vous achetez $fiat';
  }

  @override
  String bondContextSell(String fiat) {
    return 'Vous vendez $fiat';
  }

  @override
  String get bondContextEquals => 'Le dépôt équivaut à';

  @override
  String bondContextPercent(String pct) {
    return '$pct % du montant';
  }

  @override
  String get bondDontPublish => 'Ne pas publier l\'ordre';

  @override
  String get bondAbandoned =>
      'Ordre abandonné. Rien n\'a été publié ni facturé.';

  @override
  String bondPublishesIn(String time) {
    return 'Pas encore publié : l\'ordre est abandonné si vous ne payez pas dans $time';
  }

  @override
  String get bondInvoiceMissingMaker =>
      'Cet appareil n\'a pas de copie de la facture du dépôt et le nœud ne la renvoie pas pour un ordre que vous avez créé. Abandonnez l\'ordre et recréez-le.';

  @override
  String get bondExpiredBodyMaker =>
      'Il n\'a pas été payé à temps : l\'ordre n\'a jamais été publié et aucun sat n\'a quitté votre portefeuille.';

  @override
  String get bondExpiredNoticeMaker =>
      'La facture du dépôt a expiré ; l\'ordre n\'a pas été publié';

  @override
  String get orderStatusWaitingBond =>
      'En attente de votre dépôt — pas encore publié';

  @override
  String get bondAlreadyLocked =>
      'Votre dépôt a déjà été payé : l\'ordre est publié. Annulez-le depuis l\'écran de l\'ordre.';

  @override
  String get bondCancelRefusedTitle => 'Le nœud n\'a pas annulé le dépôt';

  @override
  String get bondCancelRefusedBody =>
      'Ce nœud Mostro ne permet peut-être pas encore d\'annuler un dépôt impayé, ou votre dépôt vient d\'être payé. Si vous ne l\'avez pas payé, vous pouvez retirer l\'ordre de cet appareil. Si la facture est payée plus tard, l\'ordre sera tout de même publié.';

  @override
  String get bondRemoveFromDevice => 'Retirer de cet appareil';

  @override
  String get bondLeaveMakerTitle => 'Ne pas publier cet ordre ?';

  @override
  String get bondLeaveMakerBody =>
      'L\'ordre ne sera pas publié et sa facture de dépôt est annulée.';

  @override
  String get bondLeaveTakerTitle => 'Ne pas prendre cet ordre ?';

  @override
  String get bondLeaveTakerBody =>
      'L\'ordre reste dans le carnet pour les autres et la facture de dépôt est annulée.';

  @override
  String get bondKeepWaiting => 'Continuer d\'attendre';

  @override
  String createOrderBondNoticeEstimate(String sats) {
    return 'Ce nœud vous demande de bloquer un dépôt remboursable de ≈ $sats sats avant de publier l\'ordre ; il revient quand la transaction se termine honnêtement.';
  }

  @override
  String get createOrderBondNotice =>
      'Ce nœud vous demande de bloquer un dépôt remboursable avant de publier l\'ordre ; il revient quand la transaction se termine honnêtement.';

  @override
  String get bondClaimTitle => 'Réclamer votre part';

  @override
  String get bondClaimShareLabel => 'Votre part';

  @override
  String bondClaimShareSemantics(String sats) {
    return 'Part de $sats sats à réclamer';
  }

  @override
  String bondClaimContext(String context) {
    return 'De la transaction de $context';
  }

  @override
  String bondClaimDeadline(String date) {
    return 'Réclamez avant le $date';
  }

  @override
  String get bondClaimExplainer =>
      'Le dépôt de la contrepartie a été confisqué en votre faveur. Ajoutez une facture pour exactement ce montant et le nœud vous le paie.';

  @override
  String get bondClaimFieldLabel => 'Facture Lightning';

  @override
  String get bondClaimFieldHint => 'lnbc… pour exactement la part';

  @override
  String get bondClaimSubmit => 'Envoyer la facture';

  @override
  String get bondClaimSent => 'Facture envoyée au nœud';

  @override
  String get bondClaimSubmittedTitle => 'Facture envoyée';

  @override
  String get bondClaimSubmittedBody => 'En attente de la confirmation du nœud.';

  @override
  String get bondClaimAcknowledgedTitle => 'Paiement en cours';

  @override
  String get bondClaimAcknowledgedBody =>
      'Le nœud a accepté votre facture et la paie. S\'il ne peut pas la router, une nouvelle vous sera demandée.';

  @override
  String get bondClaimCompletedTitle => 'Payé';

  @override
  String bondClaimCompletedBody(String sats) {
    return '$sats sats sont arrivés dans votre portefeuille.';
  }

  @override
  String get bondClaimExpiredTitle => 'Le délai de réclamation est écoulé';

  @override
  String bondClaimExpiredBody(String date) {
    return 'Il s\'est terminé le $date. La part ne peut plus être réclamée.';
  }

  @override
  String get bondClaimMissing => 'Aucune réclamation trouvée pour cet ordre.';

  @override
  String get bondClaimErrorAmount =>
      'La facture doit être pour exactement la part indiquée.';

  @override
  String get bondClaimErrorExpired =>
      'Le délai de réclamation est écoulé ; la part ne peut plus être réclamée.';

  @override
  String get bondClaimErrorRejected =>
      'Le nœud n\'a pas accepté la facture. Essayez-en une autre.';

  @override
  String get bondClaimErrorNotClaimable =>
      'Cette réclamation n\'accepte pas de facture pour le moment.';

  @override
  String get bondClaimErrorNoKey =>
      'Cet appareil n\'a pas la clé de cette transaction et ne peut donc pas réclamer la part.';

  @override
  String get tradeVerbClaimPayout => 'Réclamer le paiement';

  @override
  String get chatTurnClaimPayout => 'à vous de réclamer le paiement';

  @override
  String get tradeBadgePayoutPending => 'Paiement en attente';

  @override
  String get tradeBadgePayoutInProgress => 'Paiement en cours';

  @override
  String get tradeBadgePayoutPaid => 'Paiement reçu';

  @override
  String bondBannerPendingTitle(String sats) {
    return '$sats sats sont prêts à vous revenir';
  }

  @override
  String bondBannerPendingBody(String sats) {
    return 'Le dépôt de la contrepartie a été confisqué en votre faveur. Ajoutez une facture Lightning de $sats sats pour le réclamer.';
  }

  @override
  String get bondBannerAddInvoice => 'Ajouter une facture de paiement';

  @override
  String get bondBannerView => 'Voir la réclamation';

  @override
  String get bondBannerInProgressTitle => 'Paiement en cours';

  @override
  String bondBannerInProgressBody(String sats) {
    return 'Le nœud paie votre part de $sats sats.';
  }

  @override
  String get bondBannerPaidTitle => 'Paiement reçu';

  @override
  String bondBannerPaidBody(String sats, String date) {
    return '$sats sats vous ont été payés le $date.';
  }

  @override
  String bondBannerExpired(String date) {
    return 'La réclamation sur le dépôt de la contrepartie s\'est terminée le $date.';
  }

  @override
  String get bondClaimNewTitle => 'Paiement de dépôt à réclamer';

  @override
  String bondClaimNewMessage(String sats) {
    return 'Vous pouvez réclamer $sats sats d\'un dépôt confisqué. Ajoutez une facture Lightning pour les recevoir.';
  }

  @override
  String get bondClaimPaidTitle => 'Paiement de dépôt reçu';

  @override
  String bondClaimPaidMessage(String sats) {
    return 'Paiement de dépôt de $sats sats reçu.';
  }

  @override
  String get bondDontTake => 'Ne pas prendre l\'ordre';

  @override
  String get bondLockedNowEscrow =>
      'Dépôt bloqué. Bloquez maintenant le montant de la transaction.';

  @override
  String get bondLostRace =>
      'Un autre utilisateur a pris cet ordre avant que votre dépôt ne soit payé';

  @override
  String get bondMakerCanceled => 'Le créateur a annulé cet ordre';

  @override
  String get bondExpiredNotice =>
      'La facture du dépôt a expiré ; l\'ordre est retourné dans le carnet';

  @override
  String get bondExpiredTitle => 'La facture du dépôt a expiré';

  @override
  String get bondExpiredBody =>
      'Elle n\'a pas été payée à temps : l\'ordre est retourné dans le carnet et aucun sat n\'a quitté votre portefeuille.';

  @override
  String get bondInvoiceMissing =>
      'Cet appareil n\'a pas de copie de la facture du dépôt. Redemandez-la au nœud pour continuer à prendre l\'ordre.';

  @override
  String get bondRequestAgain => 'Redemander la facture';

  @override
  String get bondRequestFailed =>
      'Le nœud n\'a pas renvoyé la facture du dépôt';

  @override
  String get invoiceYouReceiveLabel => 'Vous allez recevoir';

  @override
  String get invoiceToPayLabel => 'À payer';

  @override
  String invoiceReceiveSemantics(String sats) {
    return '$sats satoshis à recevoir';
  }

  @override
  String invoicePaySemantics(String sats) {
    return '$sats satoshis à payer';
  }

  @override
  String invoiceFeeIncluded(String sats) {
    return 'Dont $sats sats de frais Mostro';
  }

  @override
  String invoiceTimeToSend(String time) {
    return 'Vous avez $time pour l\'envoyer';
  }

  @override
  String invoiceExpiresIn(String time) {
    return 'La facture expire dans $time';
  }

  @override
  String get invoiceFieldHint => 'lnbc… ou utilisateur@domaine';

  @override
  String get invoiceFieldPromptLabel => 'Collez votre facture ici';

  @override
  String get invoiceFieldFilledLabel => 'Facture Lightning';

  @override
  String get invoiceFieldAddressLabel => 'Adresse Lightning';

  @override
  String get invoiceScanButton => 'Scanner';

  @override
  String get invoiceReplaceButton => 'Remplacer';

  @override
  String get invoiceFieldSemantics =>
      'Facture ou adresse Lightning, obligatoire';

  @override
  String invoiceFilledSemantics(String sats) {
    return 'Facture Lightning de $sats sats';
  }

  @override
  String get invoiceValidAddress =>
      'Adresse valide · la facture sera demandée à l\'envoi';

  @override
  String invoiceValidInvoice(String sats) {
    return 'Facture valide · $sats sats';
  }

  @override
  String invoiceErrorWrongAmount(String actual, String expected) {
    return 'La facture est de $actual sats, elle doit être de $expected';
  }

  @override
  String get invoiceErrorExpired => 'La facture a déjà expiré';

  @override
  String invoiceErrorExpiresTooSoon(String minutes) {
    return 'La facture expire dans moins de $minutes minutes, le nœud a besoin de plus de temps pour la payer';
  }

  @override
  String get invoiceErrorMalformed =>
      'Cette facture est incomplète ou mal copiée';

  @override
  String get invoiceErrorUnrecognized =>
      'Ni une facture (lnbc…) ni une adresse Lightning (utilisateur@domaine)';

  @override
  String get invoiceSellerLabel => 'Vendeur';

  @override
  String get invoiceBuyerLabel => 'Acheteur';

  @override
  String get invoiceYouPayLabel => 'Vous payez';

  @override
  String get invoiceYouGetLabel => 'Vous recevez';

  @override
  String get invoiceSendButton => 'Envoyer la facture';

  @override
  String get invoiceCancelTrade => 'Annuler la transaction';

  @override
  String get invoiceOpenWallet => 'Ouvrir dans mon portefeuille';

  @override
  String get invoiceHoldNote =>
      'Les sats sont retenus : ils ne quittent pas votre portefeuille tant que vous n\'avez pas confirmé le paiement de l\'acheteur.';

  @override
  String invoiceQrSemantics(String invoice) {
    return 'Code QR de la facture Lightning : $invoice';
  }

  @override
  String get invoiceBackToBook => 'Retour au carnet d\'ordres';

  @override
  String get invoiceStepElapsed =>
      'Le délai est écoulé. Mostro fermera cette étape sous peu si elle n\'est pas terminée.';

  @override
  String get stepElapsedBackToBook =>
      'Le délai est écoulé. Si l\'étape n\'est pas terminée, Mostro remettra l\'ordre dans le carnet sous peu.';

  @override
  String get stepElapsedCancelled =>
      'Le délai est écoulé. Si l\'étape n\'est pas terminée, Mostro annulera l\'ordre sous peu.';

  @override
  String invoiceErrorWrongNetwork(String invoice, String node) {
    return 'La facture est pour $invoice, le nœud utilise $node';
  }

  @override
  String invoiceCountdownHours(String hours, String minutes) {
    return '$hours h $minutes';
  }

  @override
  String get countdownExpiresInLabel => 'Expire dans';

  @override
  String get bondPayWithinLabel => 'Payer sous';

  @override
  String get tradeCardWaitingBuyerInvoiceTitle =>
      'En attente de la facture de l\'acheteur';

  @override
  String get tradeCardWaitingBuyerInvoiceMessage =>
      'La transaction reprend dès que l\'acheteur ajoute une facture Lightning.';

  @override
  String get tradeCardWaitingPaymentTitle =>
      'En attente du paiement du vendeur';

  @override
  String get tradeCardWaitingPaymentMessage =>
      'La transaction reprend dès que le vendeur bloque les sats.';

  @override
  String get tradeCardWaitingTakerBondTitle => 'Paiement du dépôt en attente';

  @override
  String get tradeCardWaitingTakerBondMessage =>
      'La transaction reprend dès que le dépôt est payé.';

  @override
  String get tradeCardActiveTitle => 'Transaction active';

  @override
  String get tradeCardActiveMessage =>
      'Les sats sont bloqués. L\'acheteur peut maintenant envoyer le paiement.';

  @override
  String get tradeCardFiatSentTitle => 'Paiement marqué comme envoyé';

  @override
  String get tradeCardFiatSentMessage =>
      'L\'acheteur a marqué le paiement comme envoyé.';

  @override
  String get tradeCardSettledHoldInvoiceTitle => 'Sats libérés';

  @override
  String get tradeCardSettledHoldInvoiceMessage =>
      'Le vendeur a libéré les sats. Le paiement de l\'acheteur est en route.';

  @override
  String get tradeCardSuccessTitle => 'Transaction terminée';

  @override
  String get tradeCardSuccessMessage =>
      'La transaction s\'est terminée avec succès.';

  @override
  String get tradeCardCanceledTitle => 'Transaction annulée';

  @override
  String get tradeCardCanceledMessage => 'La transaction a été annulée.';

  @override
  String get tradeCardExpiredTitle => 'Ordre expiré';

  @override
  String get tradeCardExpiredMessage =>
      'L\'ordre a expiré avant que la transaction puisse continuer.';

  @override
  String get tradeCardCooperativelyCanceledTitle =>
      'Transaction annulée d\'un commun accord';

  @override
  String get tradeCardCooperativelyCanceledMessage =>
      'Les deux parties ont accepté d\'annuler la transaction.';

  @override
  String get tradeCardDisputeTitle => 'Litige ouvert';

  @override
  String get tradeCardDisputeMessage =>
      'Un litige a été ouvert sur cette transaction.';

  @override
  String get tradeCardCanceledByAdminTitle => 'Annulé par le médiateur';

  @override
  String get tradeCardCanceledByAdminMessage =>
      'Le médiateur du litige a annulé la transaction.';

  @override
  String get tradeCardSettledByAdminTitle => 'Réglé par le médiateur';

  @override
  String get tradeCardSettledByAdminMessage =>
      'Le médiateur du litige a libéré les sats à l\'acheteur.';

  @override
  String get tradeCardCompletedByAdminTitle => 'Terminé par le médiateur';

  @override
  String get tradeCardCompletedByAdminMessage =>
      'Le médiateur du litige a terminé la transaction.';

  @override
  String get tradeCardUpdatedTitle => 'Transaction mise à jour';

  @override
  String get tradeCardUpdatedMessage =>
      'Le statut de cette transaction a changé.';

  @override
  String get tradeCardCanceledByMakerMessage =>
      'Le créateur a annulé l\'ordre.';

  @override
  String get tradeCardCanceledBondLostRaceMessage =>
      'Un autre utilisateur a pris cet ordre avant le paiement du dépôt.';

  @override
  String get tradeCardCanceledBondExpiredMessage =>
      'La facture du dépôt a expiré sans être payée.';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerTitle => 'Ajoutez votre facture';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerMessage =>
      'Ajoutez une facture Lightning pour recevoir les sats. La transaction reprend dès que c\'est fait.';

  @override
  String get tradeCardWaitingPaymentSellerTitle => 'Bloquez les sats';

  @override
  String get tradeCardWaitingPaymentSellerMessage =>
      'La transaction reprend dès qu\'ils sont en séquestre.';

  @override
  String get tradeCardActiveBuyerMessage =>
      'Les sats sont bloqués. Vous pouvez maintenant envoyer le paiement.';

  @override
  String get tradeCardActiveSellerMessage =>
      'Vos sats sont bloqués. L\'acheteur peut maintenant envoyer le paiement.';

  @override
  String get tradeCardFiatSentBuyerMessage =>
      'Vous avez marqué le paiement comme envoyé. Le vendeur le vérifie et libère les sats.';

  @override
  String get tradeCardFiatSentSellerMessage =>
      'L\'acheteur a marqué le paiement comme envoyé. Vérifiez qu\'il est arrivé avant de libérer les sats.';

  @override
  String get tradeCardSettledHoldInvoiceBuyerMessage =>
      'Le vendeur a libéré les sats. Votre paiement est en route.';

  @override
  String get tradeCardSettledHoldInvoiceSellerMessage =>
      'Vous avez libéré les sats. Le paiement de l\'acheteur est en route.';

  @override
  String get tradeCardSettledByAdminBuyerMessage =>
      'Le médiateur du litige vous a libéré les sats.';

  @override
  String get chatCardTitle => 'Nouveaux messages';

  @override
  String get chatCardSolverTitle => 'Messages du médiateur';

  @override
  String chatCardMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nouveaux messages de votre contrepartie',
      one: '1 nouveau message de votre contrepartie',
    );
    return '$_temp0';
  }

  @override
  String chatCardSolverMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nouveaux messages du médiateur du litige',
      one: '1 nouveau message du médiateur du litige',
    );
    return '$_temp0';
  }

  @override
  String get invalidTradeIndexError =>
      'Votre compte n\'est pas synchronisé avec ce nœud Mostro, qui a donc refusé l\'ordre. Réessayez dans un instant';

  @override
  String get invalidFiatCurrencyError =>
      'Ce nœud Mostro n\'accepte pas cette devise, il a donc refusé l\'ordre. Choisissez une autre devise';

  @override
  String get recoveringTradesMessage =>
      'Compte importé. Récupération de vos transactions depuis Mostro…';

  @override
  String recoveredTradesMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compte importé. $countString transactions récupérées',
      one: 'Compte importé. 1 transaction récupérée',
      zero: 'Compte importé. Vous n\'aviez aucune transaction en cours',
    );
    return '$_temp0';
  }

  @override
  String get recoverTradesFailedMessage =>
      'Compte importé, mais Mostro n\'a pas répondu : vos transactions en cours n\'ont pas été récupérées';

  @override
  String get paymentMethodsChosenLabel => 'Sélectionnés';

  @override
  String paymentMethodsSelectedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString moyens sélectionnés',
      one: '1 moyen sélectionné',
      zero: 'Sélectionnez au moins un moyen',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodsConfirm => 'Confirmer les moyens';

  @override
  String get paymentMethodAddCustom => 'Ajouter un moyen personnalisé';

  @override
  String get paymentMethodsDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get paymentMethodsDiscardConfirm => 'Abandonner';

  @override
  String get paymentMethodsKeepEditing => 'Continuer à modifier';

  @override
  String get fundsAtRiskTitle => 'Cet utilisateur a encore des sats en jeu';

  @override
  String get fundsAtRiskBody =>
      'Si vous continuez, les clés de cet utilisateur sont remplacées et rien de ce qui figure ici ne pourra être terminé ni récupéré depuis cet appareil. Ce n\'est pas recommandé : vous pouvez perdre ces sats.';

  @override
  String get fundsAtRiskSellerEscrow =>
      'Sats bloqués en séquestre pour une vente';

  @override
  String get fundsAtRiskBondLocked => 'Dépôt bloqué';

  @override
  String get fundsAtRiskPayoutClaim => 'Paiement de dépôt pas encore encaissé';

  @override
  String get fundsAtRiskTradeInProgress => 'Transaction en cours';

  @override
  String get fundsAtRiskBondInvoicePending => 'Facture du dépôt encore payable';

  @override
  String get fundsAtRiskCashuBalance => 'Ecash dans le portefeuille Cashu';

  @override
  String get fundsAtRiskCashuHint =>
      'Seuls les mots de cet utilisateur permettent de le récupérer';

  @override
  String get fundsAtRiskKeep => 'Garder cet utilisateur';

  @override
  String get fundsAtRiskContinue => 'Continuer quand même';

  @override
  String get restoreSheetTitle => 'Restauration de votre compte';

  @override
  String get restoreSheetWaiting => 'Cela peut prendre quelques secondes';

  @override
  String restoreSheetLoading(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done ordres récupérés sur $total',
      one: '$done ordre récupéré sur $total',
    );
    return '$_temp0';
  }

  @override
  String get restoreStageConnecting => 'Connexion au nœud Mostro';

  @override
  String get restoreStageConnected => 'Connecté au nœud Mostro';

  @override
  String get restoreStageRequesting => 'Demande de vos ordres';

  @override
  String restoreStageFound(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ordres trouvés',
      one: '$countString ordre trouvé',
    );
    return '$_temp0';
  }

  @override
  String get restoreStageLoading => 'Chargement des détails';

  @override
  String get restoreStageNoResponse => 'Pas de réponse';

  @override
  String restoreLoadingCountSemantics(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done ordres sur $total',
      one: '$done ordre sur $total',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailedTitle => 'Nous n\'avons pas pu restaurer vos ordres';

  @override
  String get restoreFailedSubtitle => 'Votre compte a bien été importé';

  @override
  String restoreFailedBody(String place) {
    return 'Vérifiez votre connexion et réessayez. Vous pouvez réessayer quand vous voulez depuis $place.';
  }

  @override
  String get restoreContinueWithout => 'Continuer sans restaurer';

  @override
  String get restoreDoneTitle => 'Compte restauré';

  @override
  String get restoreDoneSubtitle =>
      'Nous avons récupéré tout ce que le nœud avait';

  @override
  String get restoreDoneEmptySubtitle =>
      'Ce compte n\'avait aucun ordre sur le nœud';

  @override
  String get restoreSummaryOrders => 'Ordres';

  @override
  String get restoreSummaryInProgress => 'En cours';

  @override
  String restoreActionNotice(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous avez $countString ordres actifs qui attendent votre action',
      one: 'Vous avez $countString ordre actif qui attend votre action',
    );
    return '$_temp0';
  }

  @override
  String restorePartialNotice(int missing, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      missing,
      locale: localeName,
      other: '$missing ordres sur $total n\'ont pas pu être chargés',
      one: '$missing ordre sur $total n\'a pas pu être chargé',
    );
    return '$_temp0';
  }

  @override
  String get attachSheetTitle => 'Envoyer un fichier';

  @override
  String get attachSheetBody =>
      'Il est chiffré sur votre appareil. Seule votre contrepartie peut l\'ouvrir.';

  @override
  String get attachSheetBodySolver =>
      'Il est chiffré sur votre appareil. Seul le médiateur peut l\'ouvrir.';

  @override
  String get attachSourcePhoto => 'Photo';

  @override
  String get attachSourceCamera => 'Appareil photo';

  @override
  String get attachSourcePdf => 'Document PDF';

  @override
  String get attachConfirmTitle => 'Envoyer ce fichier ?';

  @override
  String attachConfirmBody(String fileName, String size) {
    return '$fileName ($size)';
  }

  @override
  String get attachmentTooLarge => 'Les fichiers peuvent peser jusqu\'à 25 Mo.';

  @override
  String get attachmentUnsupported =>
      'Seuls les fichiers JPEG, PNG et PDF peuvent être envoyés.';

  @override
  String get attachmentInvalidImage => 'Impossible de lire cette image.';

  @override
  String get attachmentReadFailed => 'Impossible de lire le fichier.';

  @override
  String get attachmentPeerUnknown =>
      'Vous pourrez envoyer des fichiers dès que quelqu\'un aura pris l\'ordre.';

  @override
  String get attachmentUploadFailed =>
      'L\'envoi a échoué. Vérifiez votre connexion et réessayez.';

  @override
  String get attachmentSendFailed => 'Impossible d\'envoyer le fichier.';

  @override
  String get attachmentDownloadFailed =>
      'Impossible de télécharger le fichier.';

  @override
  String get attachmentDecryptFailed => 'Impossible de déchiffrer ce fichier.';

  @override
  String get attachmentUploading => 'Envoi…';

  @override
  String get attachmentDiscard => 'Abandonner';

  @override
  String get attachmentSave => 'Enregistrer';

  @override
  String get attachmentSaved => 'Fichier enregistré';

  @override
  String get attachmentSaveFailed => 'Impossible d\'enregistrer le fichier.';

  @override
  String attachmentImageSemantics(String fileName) {
    return 'Image : $fileName';
  }

  @override
  String get attachmentOpenImage => 'Ouvrir l\'image';

  @override
  String get attachmentOpenWith => 'Ouvrir avec…';

  @override
  String get attachmentShare => 'Partager';

  @override
  String get attachmentMoreActions => 'Plus d\'options';

  @override
  String get attachmentNoAppToOpen =>
      'Aucune application de cet appareil ne peut ouvrir ce fichier.';

  @override
  String get attachmentOpenFailed => 'Impossible d\'ouvrir le fichier.';

  @override
  String get attachmentShareFailed => 'Impossible de partager le fichier.';

  @override
  String get attachmentSaveOnly =>
      'Ce type de fichier peut seulement être enregistré.';

  @override
  String get cashuWalletTitle => 'Portefeuille Cashu';

  @override
  String get cashuBalanceLabel => 'Solde';

  @override
  String cashuMintLabel(String mint) {
    return 'Mint : $mint';
  }

  @override
  String get cashuNotConnected => 'Non connecté à un mint';

  @override
  String get cashuNoMintSet =>
      'Aucun mint configuré. Choisissez-en un, ou recevez un token pour utiliser son mint.';

  @override
  String get cashuSetMintButton => 'Choisir un mint';

  @override
  String get cashuChangeMintButton => 'Changer de mint';

  @override
  String get cashuMintDialogTitle => 'Mint Cashu';

  @override
  String get cashuMintFieldLabel => 'URL du mint';

  @override
  String get cashuMintFieldHint => 'https://mint.example.com';

  @override
  String get cashuChangeMintTitle => 'Changer de mint ?';

  @override
  String cashuChangeMintWarning(String sats, String mint) {
    return 'Vos $sats sats restent sur $mint. Ils reviennent quand vous vous reconnectez à ce mint.';
  }

  @override
  String get cashuErrorNoMint =>
      'Choisissez d\'abord un mint dans le Portefeuille Cashu.';

  @override
  String get cashuErrorInvalidMintUrl =>
      'Ce n\'est pas une URL de mint utilisable. Elle doit commencer par https://.';

  @override
  String get cashuErrorWalletOnOtherMint =>
      'Votre portefeuille Cashu utilise un autre mint. Passez au mint de ce nœud dans Paramètres → Portefeuille Cashu, puis réessayez.';

  @override
  String get cashuReceiveButton => 'Recevoir';

  @override
  String get cashuSendButton => 'Envoyer';

  @override
  String get cashuReceiveHint => 'Collez ou scannez un token Cashu';

  @override
  String get cashuReceiveTitle => 'Recevoir un token';

  @override
  String get cashuTokenFieldLabel => 'Token Cashu';

  @override
  String get cashuPasteTokenHint => 'Collez un token Cashu';

  @override
  String get qrScanUnavailable => 'Non disponible sur cet appareil';

  @override
  String get cashuAmountLabel => 'Montant en sats';

  @override
  String cashuReceived(int sats) {
    return '$sats sats reçus';
  }

  @override
  String get cashuSyncButton => 'Synchroniser avec le mint';

  @override
  String get cashuSynced => 'Synchronisé avec le mint';

  @override
  String get cashuTokenTitle => 'Votre token';

  @override
  String get cashuTokenWarning =>
      'Quiconque encaisse ce token garde les fonds. Traitez-le comme des espèces : envoyez-le une seule fois, à une seule personne.';

  @override
  String get cashuCopyToken => 'Copier';

  @override
  String get cashuTokenCopied => 'Token copié';

  @override
  String get cashuWalletExplanation =>
      'Ce portefeuille contient de l\'ecash du mint que vous choisissez. Il sert à financer et à encaisser des transactions Cashu : ce n\'est pas un portefeuille polyvalent.';

  @override
  String get cashuErrorNotEnabled =>
      'Ce nœud Mostro ne règle pas les transactions avec Cashu.';

  @override
  String get cashuErrorNotConnected =>
      'Le portefeuille n\'est pas encore connecté à un mint.';

  @override
  String get cashuErrorMintUnreachable =>
      'Impossible de joindre le mint. Vérifiez votre connexion et réessayez.';

  @override
  String get cashuErrorMintUnusable =>
      'Il manque à ce mint des fonctions nécessaires au portefeuille. Choisissez un autre mint.';

  @override
  String get cashuErrorUnsupportedOnWeb =>
      'Le portefeuille Cashu n\'est pas encore disponible dans la version web.';

  @override
  String get cashuErrorAmountZero => 'Saisissez un montant supérieur à zéro.';

  @override
  String cashuErrorAmountTooLarge(int sats) {
    return 'Vous n\'avez que $sats sats.';
  }

  @override
  String get cashuErrorReceiveFailed =>
      'Ce token n\'a pas pu être encaissé. Il provient peut-être d\'un autre mint, ou il a déjà été dépensé.';

  @override
  String get cashuErrorSendFailed =>
      'Impossible de créer le token. Vos fonds sont peut-être insuffisants.';

  @override
  String get cashuErrorNoIdentity =>
      'Créez ou importez un compte avant d\'utiliser le portefeuille.';

  @override
  String get cashuErrorGeneric =>
      'Un problème est survenu avec le portefeuille. Veuillez réessayer.';

  @override
  String get cashuLastTokenPending =>
      'Vous avez exporté un token. C\'est de l\'argent jusqu\'à ce que quelqu\'un l\'encaisse — gardez-le jusqu\'à confirmation.';

  @override
  String get cashuShowLastToken => 'Le réafficher';

  @override
  String get cashuLastTokenDone => 'Je l\'ai envoyé';

  @override
  String get cashuTokenTooLargeForQr =>
      'Ce token est trop volumineux pour un code QR. Copiez-le à la place.';

  @override
  String get cashuErrorNoMnemonic =>
      'Ce compte a été importé depuis une clé privée, il n\'y a donc pas de mots secrets pour en dériver le portefeuille. Le portefeuille Cashu nécessite un compte créé à partir de mots secrets.';

  @override
  String get cashuErrorTokenUnverified =>
      'Ce token n\'a pas pu être vérifié : il ne contient aucune preuve de la signature du mint, il n\'a donc pas été accepté.';

  @override
  String get cashuErrorUnsupportedUnit =>
      'Ce portefeuille ne contient que des sats, et ce token est dans une autre unité (par exemple des millisats ou des dollars). Il n\'a pas été touché : vous pouvez l\'encaisser dans un portefeuille qui accepte son unité.';

  @override
  String cashuErrorUnsupportedUnitNamed(String unit) {
    return 'Ce portefeuille ne contient que des sats, et ce token est en $unit. Il n\'a pas été touché : vous pouvez l\'encaisser dans un portefeuille qui accepte cette unité.';
  }

  @override
  String get cashuUnitMsat => 'millisats';

  @override
  String get cashuUnitUsd => 'dollars (USD)';

  @override
  String get cashuUnitEur => 'euros (EUR)';

  @override
  String get cashuErrorSendUnresolved =>
      'L\'envoi a échoué et le portefeuille n\'a pas pu confirmer le retour des fonds. Synchronisez avec le mint avant de réessayer.';

  @override
  String get cashuSendEcashOption => 'Ecash';

  @override
  String get cashuSendLightningOption => 'Lightning';

  @override
  String get cashuInvoiceDialogTitle => 'Payer une facture Lightning';

  @override
  String get cashuInvoiceFieldLabel => 'Facture Lightning';

  @override
  String get cashuPasteInvoiceHint => 'Collez une facture Lightning';

  @override
  String get cashuInvoiceScanHint => 'Collez ou scannez une facture Lightning';

  @override
  String get cashuMeltConfirmTitle => 'Confirmer le paiement';

  @override
  String get cashuMeltAmount => 'Montant';

  @override
  String get cashuMeltFees => 'Frais, jusqu\'à';

  @override
  String get cashuMeltTotal => 'Total, jusqu\'à';

  @override
  String get cashuMeltFeesNote =>
      'Les frais que le mint n\'utilise pas reviennent dans votre portefeuille.';

  @override
  String get cashuMeltQuoteRefreshed =>
      'Le prix a changé. Vérifiez le nouveau total avant de payer.';

  @override
  String get cashuPayButton => 'Payer';

  @override
  String cashuMeltPaidTitle(String sats) {
    return '$sats sats payés';
  }

  @override
  String cashuMeltPaidFee(String fee) {
    return 'Frais : $fee sats';
  }

  @override
  String get cashuMeltPendingTitle => 'Paiement en cours';

  @override
  String get cashuMeltPendingBody =>
      'Le résultat n\'est pas encore confirmé. Ces sats restent bloqués ; touchez « Synchroniser avec le mint » plus tard pour le régler.';

  @override
  String get cashuMeltFailedTitle => 'Le paiement a échoué';

  @override
  String get cashuErrorInvalidInvoice =>
      'Ce n\'est pas une facture Lightning que ce portefeuille peut payer.';

  @override
  String get cashuErrorInvoiceNoAmount =>
      'Cette facture n\'a pas de montant. Demandez-en une qui indique combien payer.';

  @override
  String get cashuErrorInvoiceExpired =>
      'Cette facture a expiré. Demandez-en une nouvelle.';

  @override
  String get cashuErrorMeltUnsupported =>
      'Ce mint ne peut pas payer de factures Lightning.';

  @override
  String get cashuErrorMeltAmountOutOfRange =>
      'Ce mint ne paie pas de factures de ce montant.';

  @override
  String get cashuErrorMeltQuoteFailed =>
      'Le mint n\'a pas pu chiffrer ce paiement. Réessayez plus tard.';

  @override
  String get cashuErrorMeltQuoteExpired =>
      'Le devis du paiement a expiré. Rien n\'a été payé ; recommencez.';

  @override
  String get cashuErrorMeltFeeChanged =>
      'Les frais ont augmenté depuis votre confirmation. Rien n\'a été payé ; recommencez.';

  @override
  String get cashuErrorMeltInFlight =>
      'Un paiement Lightning de ce portefeuille est toujours en cours. Attendez qu\'il se termine, puis réessayez.';

  @override
  String get cashuErrorMeltInsufficientFunds =>
      'Vous n\'avez pas assez dans le portefeuille pour payer cette facture et ses frais.';

  @override
  String get cashuErrorMeltFailed =>
      'Le paiement n\'a pas abouti. Rien n\'a été payé ; les sats sont de retour dans votre solde.';

  @override
  String get lockEscrowTitle => 'Bloquer le séquestre';

  @override
  String get lockEscrowExplanation =>
      'Bloquez votre ecash dans un séquestre 2-sur-3 au mint de ce nœud. Ni vous ni l\'acheteur ne pouvez le déplacer seul — et si le nœud disparaît, vous pourrez le récupérer vous-même une fois le délai de blocage écoulé.';

  @override
  String get lockEscrowAmount => 'Séquestre';

  @override
  String get lockEscrowFee => 'Frais Mostro';

  @override
  String get lockEscrowTotal => 'Total';

  @override
  String get lockEscrowBalance => 'Votre solde';

  @override
  String get lockEscrowConfirm => 'Bloquer le séquestre';

  @override
  String get lockEscrowFundWallet => 'Approvisionner le portefeuille';

  @override
  String get lockEscrowSubmitted => 'Séquestre bloqué et envoyé';

  @override
  String get lockEscrowInsufficientFunds =>
      'Votre portefeuille ne couvre pas le séquestre et les frais.';

  @override
  String get lockEscrowNotTheSeller => 'Seul le vendeur finance le séquestre.';

  @override
  String get lockEscrowInvalidToken =>
      'Le séquestre n\'a pas pu être construit correctement. Rien n\'a été envoyé.';

  @override
  String get lockEscrowFailed =>
      'Le mint n\'a pas pu bloquer le séquestre. Vos fonds n\'ont pas bougé.';

  @override
  String lockEscrowMint(String mint) {
    return 'Mint : $mint';
  }

  @override
  String lockEscrowLocktime(int days) {
    return 'Récupérable par vous après $days jours';
  }

  @override
  String get lockEscrowRequestMissing =>
      'Cette transaction n\'a pas encore de demande de séquestre. Attendez que la prise de l\'acheteur arrive, puis réessayez.';

  @override
  String get lockEscrowWrongTradeKey =>
      'Cet appareil ne détient pas la clé avec laquelle cet ordre a été pris. Restaurez votre compte sur l\'appareil où vous avez commencé la transaction.';

  @override
  String get lockEscrowLocktimeNotReached =>
      'Le séquestre est encore bloqué. Vous pourrez le récupérer vous-même une fois le délai de blocage écoulé.';

  @override
  String get lockEscrowClockInvalid =>
      'L\'horloge de votre appareil est incorrecte, le séquestre ne peut donc pas être daté correctement. Corrigez la date et réessayez.';

  @override
  String get lockEscrowRetry => 'Réessayer l\'envoi';

  @override
  String get lockEscrowPendingSubmission =>
      'Votre séquestre est bloqué mais le nœud ne l\'a pas confirmé. Réessayer est sans risque : il ne sera pas bloqué une seconde fois.';

  @override
  String get lockEscrowMintNotSupported =>
      'Ce nœud laisse chaque ordre choisir son mint, et cette version de l\'app ne peut bloquer le séquestre que sur un nœud à mint unique.';

  @override
  String get lockEscrowNotRecorded =>
      'Le séquestre est arrivé au nœud, mais cet appareil n\'a pas pu en garder une copie. La transaction peut continuer, mais cet appareil ne pourra pas récupérer le séquestre.';

  @override
  String get lockEscrowRejectedToken =>
      'Le nœud n\'a pas accepté ce séquestre. Il a été mis de côté — il vous revient à la fin de son délai de blocage — et la prochaine tentative en bloque un nouveau.';

  @override
  String get lockEscrowRejectedMint =>
      'Le nœud utilise un autre mint. Ce séquestre a été mis de côté — il vous revient à la fin de son délai de blocage. Vérifiez le mint du nœud avant de réessayer.';

  @override
  String get lockEscrowMintUnavailableAtNode =>
      'Le nœud n\'a pas pu joindre le mint pour vérifier votre séquestre. Réessayez : le même séquestre est renvoyé, rien n\'est bloqué deux fois.';

  @override
  String get lockEscrowRejectedGeneric =>
      'Le nœud a refusé le séquestre. Il reste enregistré sur cet appareil ; réessayez dans un instant.';

  @override
  String get lockEscrowNoAnswer =>
      'Le nœud n\'a pas encore répondu. Votre séquestre est enregistré ; réessayer renvoie le même.';

  @override
  String get lockEscrowOrderMovedOn =>
      'Le nœud indique que cet ordre n\'attend plus le séquestre. Votre séquestre reste enregistré sur cet appareil ; le statut de la transaction se mettra à jour quand le nœud le signalera.';

  @override
  String get tradeHeadlineWaitingPaymentSellerCashu =>
      'Bloquez le séquestre pour démarrer la transaction';

  @override
  String get tradeWaitingPaymentSellerInstructionCashu =>
      'Bloquez votre ecash dans le séquestre au mint du nœud. Cela démarre la transaction, et il vous revient si le nœud disparaît.';

  @override
  String get tradeBodyWaitingPaymentBuyerCashu =>
      'Le vendeur bloque les sats dans le séquestre. Une fois le séquestre bloqué, c\'est à vous de payer.';

  @override
  String get shareChatKeyAction => 'Partager la clé du chat avec le médiateur';

  @override
  String get shareChatKeyTitle => 'Partager la clé du chat avec le médiateur ?';

  @override
  String get shareChatKeyBody =>
      'Si vous confirmez, le médiateur de ce litige pourra lire l\'intégralité du chat entre vous et votre contrepartie pour cet ordre, et uniquement ce chat : pas ceux de vos transactions passées ou futures. Cette action est irréversible. Le partage est facultatif, mais il aide le médiateur à résoudre le litige plus vite.';

  @override
  String get shareChatKeyConfirm => 'Partager';

  @override
  String get chatKeySharedIndicator => 'Clé du chat partagée avec le médiateur';

  @override
  String get shareChatKeyUnavailable =>
      'La clé du chat de cette transaction n\'est pas disponible sur cet appareil.';

  @override
  String get moreReactions => 'Plus de réactions';

  @override
  String get insertEmoji => 'Insérer un emoji';

  @override
  String messageReactionLabel(String emoji) {
    return 'Réaction : $emoji';
  }

  @override
  String get reactionSendFailed =>
      'Impossible d\'envoyer la réaction. Veuillez réessayer.';

  @override
  String get messageMenuHint => 'Ouvrir le menu du message';

  @override
  String get cashuAnyMint => 'N\'importe quel mint';

  @override
  String get settingsMintLabel => 'Mint';

  @override
  String get settingsMintCopied => 'URL du mint copiée';

  @override
  String get pwaInstallTitle => 'Installer Mostro';

  @override
  String get pwaInstallBody =>
      'Ouvrez-la depuis votre écran d\'accueil, en plein écran, comme n\'importe quelle autre app.';

  @override
  String get pwaInstallAction => 'Installer';

  @override
  String get pwaInstallNotNow => 'Plus tard';

  @override
  String get pwaInstallSettingTitle => 'Installer l\'app';

  @override
  String get pwaInstallStepsTitle => 'Ajoutez Mostro à votre écran d\'accueil';

  @override
  String get pwaInstallStepShare =>
      'Appuyez sur le bouton Partager dans la barre de votre navigateur.';

  @override
  String get pwaInstallStepAdd => 'Choisissez « Sur l\'écran d\'accueil ».';

  @override
  String get pwaInstallStepsDone => 'Compris';

  @override
  String get myReputationTitle => 'Votre réputation';

  @override
  String reputationRatingsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString notes',
      one: '1 note',
      zero: 'aucune note',
    );
    return '$_temp0';
  }

  @override
  String reputationSince(String date) {
    return 'depuis $date';
  }

  @override
  String get myReputationNoReviews =>
      'Aucune note pour l\'instant. Votre réputation commence avec votre première transaction notée.';

  @override
  String get myReputationPrivacyMode =>
      'Le mode confidentialité totale ne conserve aucune réputation. Choisissez le mode réputation ci-dessous pour en bâtir une.';

  @override
  String get myReputationLoading => 'Interrogation de votre nœud…';

  @override
  String get myReputationUnavailable => 'Votre nœud n\'a pas encore répondu.';

  @override
  String myReputationOnNode(String node) {
    return 'Sur $node';
  }

  @override
  String get orderLinkTitle => 'Lien vers un ordre';

  @override
  String get orderLinkLooking => 'Recherche de l\'ordre…';

  @override
  String orderLinkSwitching(String nodeName) {
    return 'Passage à $nodeName…';
  }

  @override
  String get orderLinkInvalidTitle => 'Impossible d\'ouvrir ce lien';

  @override
  String get orderLinkInvalidBody =>
      'Ce n\'est pas un lien vers un ordre Mostro, ou il en manque une partie.';

  @override
  String get orderLinkNotFoundBody =>
      'Aucun relais n\'a répondu avec cet ordre. Vérifiez votre connexion et réessayez.';

  @override
  String get orderLinkUnavailableTitle => 'Ordre plus disponible';

  @override
  String get orderLinkUnavailableBody =>
      'Quelqu\'un l\'a déjà pris, ou il a été annulé ou a expiré.';

  @override
  String get orderLinkFailedTitle => 'Impossible d\'ouvrir l\'ordre';

  @override
  String get orderLinkOtherNodeTitle => 'Ordre sur un autre nœud';

  @override
  String orderLinkOtherNodeBody(String nodeName) {
    return 'Cet ordre a été publié sur $nodeName. Pour le voir et le prendre, passez à ce nœud.';
  }

  @override
  String get orderLinkUnknownNodeWarning =>
      'Ce nœud n\'est pas dans votre liste. N\'y passez que si vous faites confiance à la personne qui vous a envoyé le lien : le nœud sur lequel vous échangez règle vos transactions et tranche leurs litiges.';

  @override
  String get nodeLinkTitle => 'Lien vers un nœud';

  @override
  String get nodeLinkChecking => 'Vérification du nœud…';

  @override
  String get nodeLinkInvalidBody =>
      'Il n\'indique aucun nœud Mostro, ou la clé du nœud n\'est pas valide.';

  @override
  String get nodeLinkFailedTitle => 'Impossible de changer de nœud';

  @override
  String get nodeLinkUntrustedTitle => 'Nœud inconnu';

  @override
  String get nodeLinkUntrustedBody =>
      'Ce lien mène à un nœud Mostro qui ne fait pas partie des nœuds de confiance : l\'application n\'y passera pas depuis ce lien.';

  @override
  String get nodeLinkImpersonationWarning =>
      'N\'importe qui peut faire tourner un nœud et lui donner le nom et l\'image d\'un nœud de confiance. Ne vous fiez pas à l\'apparence d\'un nœud : celui sur lequel vous échangez garde vos sats en séquestre et tranche vos litiges.';

  @override
  String get nodeLinkAddManually =>
      'Si vous voulez quand même utiliser un nœud non fiable, ajoutez-le vous-même dans Paramètres, sous Nœud Mostro, ou sélectionnez-le là si vous l\'avez déjà ajouté.';

  @override
  String get nodeLinkKeyLabel => 'Clé du nœud du lien';

  @override
  String get nodeLinkBackToBook => 'Retour au carnet d\'ordres';

  @override
  String get nodeLinkOpenSettings => 'Ouvrir les Paramètres';

  @override
  String get reputationNodeDoesNotExport =>
      'Ce Mostro n\'exporte pas la réputation.';

  @override
  String get reputationNodeDoesNotImport =>
      'Ce Mostro n\'importe pas la réputation.';

  @override
  String get reputationIdentityRequired =>
      'La réputation ne peut être transférée que depuis un compte qui la conserve. Désactivez le mode confidentialité totale et réessayez.';

  @override
  String get reputationNotEligible =>
      'Votre compte ne peut pas encore exporter sa réputation : il lui faut au moins 10 transactions terminées et 5 évaluations reçues.';

  @override
  String get reputationBoundToOtherIdentity =>
      'Votre réputation là-bas est déjà liée à une autre identité. Autorisez le transfert depuis l\'identité à laquelle elle est liée.';

  @override
  String get reputationInvalidRebind =>
      'L\'autorisation de transférer votre réputation n\'est pas valide ou a expiré. Créez-en une nouvelle.';

  @override
  String get reputationExpiredAttestation =>
      'Cette réputation a expiré. Redemandez-la à sa source.';

  @override
  String get reputationUntrustedIssuer =>
      'Ce Mostro n\'accepte pas la réputation de cette source.';

  @override
  String get reputationIdentityMismatch =>
      'Cette réputation a été émise pour une autre identité que celle que vous utilisez.';

  @override
  String get reputationAlreadyImported =>
      'Cette réputation a déjà été importée sur ce Mostro.';

  @override
  String get reputationInvalidAttestation =>
      'Ce n\'est pas une réputation valide. Redemandez-la à sa source.';

  @override
  String get reputationImportTitle => 'Importer la réputation';

  @override
  String get reputationImportIntro =>
      'Apportez sur ce Mostro la réputation gagnée sur lnp2pBot ou sur un autre Mostro. L\'import relie les deux comptes : la source et ce Mostro savent qu\'ils appartiennent à la même personne.';

  @override
  String get reputationOpenLnp2pbot => 'L\'obtenir de lnp2pBot';

  @override
  String get reputationPasteHint => 'Collez la réputation reçue';

  @override
  String get reputationCheck => 'Vérifier';

  @override
  String get reputationImported => 'Votre réputation a été importée.';

  @override
  String get reputationImportConfirm => 'Importer sur ce Mostro';

  @override
  String get reputationFiguresNote =>
      'La réputation importée s\'ajoute à celle que vous avez ici ; vos contreparties les voient fusionnées.';

  @override
  String get reputationExportFailed =>
      'Ce Mostro n\'a pas pu exporter votre réputation. Réessayez plus tard.';

  @override
  String get reputationExportUnexpectedIssuer =>
      'Ce Mostro a signé la réponse avec une clé différente de celle qu\'il a annoncée. Passez à un autre Mostro puis revenez pour actualiser ses informations, puis réessayez.';

  @override
  String get reputationOpenLnp2pbotFailed =>
      'Impossible d\'ouvrir Telegram. Ouvrez lnp2pBot vous-même dans Telegram et collez ici ce qu\'il vous envoie.';

  @override
  String get reputationIssuedByLnp2pbot => 'Émise par lnp2pBot';

  @override
  String reputationIssuedByMostro(String name) {
    return 'Émise par le Mostro $name';
  }

  @override
  String get reputationIssuedByUnknownKey =>
      'Émise par une clé que cette application ne connaît pas :';

  @override
  String get reputationIdentityHint =>
      'Avant de confirmer dans lnp2pBot, vérifiez que cette même clé publique s\'affiche :';

  @override
  String get reputationUnavailable =>
      'Impossible de vérifier si la réputation peut être importée. Réessayez.';

  @override
  String get reputationIdentityChanged =>
      'Votre identité a changé. Vérifiez la clé publique affichée ici avant de réessayer.';

  @override
  String get reputationSettingTitle => 'Réputation';

  @override
  String get reputationImportCardBody =>
      'Apportez sur ce Mostro la réputation gagnée sur lnp2pBot ou sur un autre Mostro.';

  @override
  String get reputationExportTitle => 'Exporter ma réputation';

  @override
  String get reputationExportCardBody =>
      'Obtenez une copie signée de la réputation gagnée sur ce Mostro pour l\'importer sur un autre.';

  @override
  String get reputationExportConfirmTitle => 'Exporter vers cette identité ?';

  @override
  String reputationExportConfirmBody(String npub) {
    return 'Votre réputation sur ce Mostro sera exportée pour cette identité :\n\n$npub\n\nUne fois exportée, elle y est liée : l\'exporter plus tard pour une autre identité exige une autorisation signée avec celle-ci.';
  }

  @override
  String get reputationExportConfirmButton => 'Exporter';

  @override
  String get reputationExported =>
      'Votre réputation est prête. Passez au Mostro où vous la voulez et importez-la ; elle est valable 7 jours.';

  @override
  String get reputationRebindTitle => 'Passer à une nouvelle identité';

  @override
  String get reputationRebindBody =>
      'Signez une autorisation pour la nouvelle identité avec l\'identité à laquelle votre réputation est liée maintenant : pour ce Mostro, ou pour lnp2pBot si vous l\'avez obtenue là-bas.';

  @override
  String get reputationNewIdentityHint => 'Nouvelle identité (npub ou hex)';

  @override
  String get reputationRebindSignNode => 'Signer pour ce Mostro';

  @override
  String get reputationRebindSignBot => 'Signer pour lnp2pBot';

  @override
  String get reputationRebindSign => 'Signer l\'autorisation';

  @override
  String get reputationRebindSignedForNode =>
      'Depuis la nouvelle identité, collez-la dans le champ d\'autorisation de la carte d\'export et exportez.';

  @override
  String get reputationRebindSignedForBot =>
      'lnp2pBot n\'accepte ceci qu\'après que la nouvelle identité lui a demandé votre réputation : si ce n\'est pas encore fait, ouvrez lnp2pBot depuis la nouvelle identité avec « L\'obtenir de lnp2pBot » sur l\'écran d\'import, et n\'ouvrez ensuite aucun autre lien vers le bot. Collez ensuite ceci dans cette conversation et confirmez. Valable une heure.';

  @override
  String get reputationInvalidIdentity =>
      'Ce n\'est pas un npub ni une clé hex valide.';

  @override
  String get reputationRebindInputHint =>
      'Autorisation de votre identité précédente (facultatif)';

  @override
  String get reputationRebindConfirmTitle => 'Autoriser cette identité ?';

  @override
  String reputationRebindConfirmBody(String npub) {
    return 'Qui détient cette identité pourra exporter votre réputation depuis ce Mostro, et votre identité actuelle ne le pourra plus :\n\n$npub\n\nNe signez que pour une identité qui vous appartient.';
  }

  @override
  String reputationRebindConfirmBodyBot(String npub) {
    return 'Qui détient cette identité pourra exporter votre réputation depuis lnp2pBot, et votre identité actuelle ne le pourra plus :\n\n$npub\n\nNe signez que pour une identité qui vous appartient.';
  }

  @override
  String get payoutPaidToLabel => 'Payé à';

  @override
  String get payoutSendingToLabel => 'Envoi à';

  @override
  String get payoutNotPaidLabel => 'Non payé à';

  @override
  String get payoutChosenByLabel => 'Choix';

  @override
  String get payoutAmountLabel => 'Montant';

  @override
  String get payoutHashLabel => 'Hash du paiement';

  @override
  String get payoutTriedBeforeLabel => 'Tentative précédente';

  @override
  String payoutTriedBeforeValue(String destination, String outcome) {
    return '$destination · $outcome';
  }

  @override
  String get payoutNwcWallet => 'Votre portefeuille NWC';

  @override
  String payoutNwcWalletNamed(String name) {
    return '$name (NWC)';
  }

  @override
  String payoutInvoice(String invoice) {
    return 'Facture $invoice';
  }

  @override
  String get payoutSourceDefaultAddress => 'Votre adresse par défaut';

  @override
  String get payoutSourceNwcWallet => 'Générée par votre portefeuille NWC';

  @override
  String get payoutSourceEntered => 'Saisie par vous';

  @override
  String get payoutSourceNotRecordedHere => 'Non enregistrée sur cet appareil';

  @override
  String get payoutOutcomePaidVerified => 'Payé (vérifié)';

  @override
  String get payoutPreimageLabel => 'Preuve de paiement';

  @override
  String get payoutPreimageCopied => 'Preuve de paiement copiée';

  @override
  String get payoutNotRecordedHereBody =>
      'Cet appareil n\'a aucune trace de l\'envoi de cette facture. Ce n\'est pas forcément un problème : si vous avez donné une adresse Lightning, son portefeuille a créé cette facture ; cela arrive aussi si vous avez envoyé la facture depuis un autre appareil, ou si son enregistrement ici a échoué. Comme elle n\'est pas enregistrée ici, le paiement repose sur la parole du nœud.\n\nSi vous ne la reconnaissez pas, vérifiez que personne d\'autre n\'a vos mots secrets.';

  @override
  String get payoutReportedPaidToLabel => 'Paiement annoncé à';

  @override
  String get payoutNodeSaysPaidLabel => 'Le nœud dit avoir payé';

  @override
  String get payoutOutcomeUnpaid => 'Non payé : le nœud en a payé un autre';

  @override
  String get payoutOutcomeProofRefused =>
      'Non confirmé : la preuve du nœud n\'est pas valide';

  @override
  String get payoutOutcomeSubmitted => 'En attente';

  @override
  String get payoutOutcomeRetrying => 'Échec, nouvel essai';

  @override
  String get payoutOutcomeFailed => 'Échec';

  @override
  String payoutOutcomeFailedAttempts(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Échec après $countString essais',
      one: 'Échec après 1 essai',
    );
    return '$_temp0';
  }

  @override
  String get payoutOutcomeRejected => 'Refusé par le nœud';

  @override
  String get payoutOutcomePaid => 'Payé, selon le nœud';

  @override
  String get payoutHashCopied => 'Hash du paiement copié';

  @override
  String get takeOrderPayoutLabel => 'Vos sats vont à';

  @override
  String get takeOrderPayoutInvoice => 'Une facture que vous ajoutez';

  @override
  String get takeOrderPayoutChangeHint => 'Changer où vont vos sats';

  @override
  String takeOrderPayoutNoteDefault(String address) {
    return 'Vos sats seront envoyés à $address, votre adresse Lightning par défaut.';
  }

  @override
  String takeOrderPayoutNoteAddress(String address) {
    return 'Vos sats seront envoyés à $address, pour cette transaction seulement.';
  }

  @override
  String get takeOrderPayoutNoteInvoice =>
      'Après avoir pris l\'ordre, vous ajouterez la facture qui recevra vos sats.';

  @override
  String get takeOrderPayoutSheetTitle => 'Où vont vos sats';

  @override
  String get takeOrderPayoutSheetDefault => 'Mon adresse Lightning par défaut';

  @override
  String get takeOrderPayoutSheetOther => 'Une autre adresse Lightning';

  @override
  String get takeOrderPayoutSheetInvoice =>
      'Une facture que j\'ajoute après la prise';

  @override
  String get takeOrderPayoutSheetApply => 'Utiliser pour cette transaction';

  @override
  String invoicePayoutFailed(String destination) {
    return 'Le paiement à $destination a échoué.';
  }

  @override
  String invoicePayoutFailedAttempts(String destination, int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le paiement à $destination a échoué après $countString essais.',
      one: 'Le paiement à $destination a échoué après 1 essai.',
    );
    return '$_temp0';
  }

  @override
  String get invoicePayoutFailedNwc =>
      'Votre portefeuille NWC crée une nouvelle facture pour ces sats.';

  @override
  String invoicePayoutFailedNwcNamed(String name) {
    return '$name crée une nouvelle facture pour ces sats.';
  }

  @override
  String get invoicePayoutFailedManual =>
      'Ajoutez une nouvelle facture pour recevoir vos sats.';

  @override
  String get tradeCardPayoutFailedTitle =>
      'Mostro n\'a pas pu vous envoyer vos sats';

  @override
  String get tradeCardPayoutFailedMessage =>
      'Mostro n\'a pas pu envoyer vos sats à l\'adresse ou à la facture que vous avez donnée. Ouvrez la transaction pour voir laquelle a échoué, et ajoutez une nouvelle facture si c\'est encore nécessaire.';

  @override
  String get tradeCardOrderPublishedTitle => 'Ordre publié';

  @override
  String get tradeCardOrderPublishedMessage =>
      'Votre ordre est maintenant dans le carnet d\'ordres, et d\'autres utilisateurs peuvent le prendre.';

  @override
  String get tradeCardTakerLeftTitle => 'Ordre de retour dans le carnet';

  @override
  String get tradeCardTakerLeftMessage =>
      'L\'autre partie n\'a pas poursuivi la transaction. Votre ordre est de retour dans le carnet d\'ordres, et d\'autres utilisateurs peuvent le prendre.';

  @override
  String get payoutInvoiceLabel => 'Facture';

  @override
  String get payoutInvoiceCopied => 'Facture copiée';

  @override
  String get payoutWillGoToLabel => 'Les sats iront à';

  @override
  String get payoutMaybePaidToLabel => 'Peut-être payé à';

  @override
  String get payoutOutcomeReplaced => 'Remplacé par un plus récent';

  @override
  String get payoutOutcomeMaybePaid =>
      'Payé à celui-ci ou à un autre listé ici';

  @override
  String otherNodeCardLine(String nodeName) {
    return 'Transaction sur le nœud : $nodeName';
  }

  @override
  String get otherNodeCardDialogTitle => 'Transaction sur un autre nœud';

  @override
  String otherNodeCardSwitchPrompt(String nodeName) {
    return 'Voulez-vous passer au nœud $nodeName ?';
  }

  @override
  String get stablecoinsGroupHeader => 'Stablecoins';

  @override
  String get bitcoinNetworksGroupHeader => 'Bitcoin sur d\'autres réseaux';

  @override
  String marketPriceNotQuotedByNode(String code) {
    return 'Ce nœud ne cote pas $code au prix du marché. Indiquez un montant fixe en sats.';
  }

  @override
  String get moveBannerTitle => 'Mostro a une nouvelle adresse';

  @override
  String get moveBannerBody =>
      'L\'app web est désormais sur app.mostro.network, une adresse à elle qui protège mieux vos mots. Déplacez-y votre compte.';

  @override
  String get moveBannerNotNow => 'Plus tard';

  @override
  String get moveBannerAction => 'Déplacer mon compte';

  @override
  String get moveScreenTitle => 'Passer à la nouvelle adresse';

  @override
  String get moveScreenIntro =>
      'L\'app web déménage sur app.mostro.network. Ce navigateur garde votre compte ici, et la nouvelle adresse démarre vide : vos 12 mots y emmènent votre compte.';

  @override
  String get moveStepTradesTitle => 'Transactions en cours';

  @override
  String get moveStepTradesNone => 'Aucune transaction en cours.';

  @override
  String moveStepTradesSome(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transactions ne sont pas terminées.',
      one: '1 transaction n\'est pas terminée.',
    );
    return '$_temp0 Terminez-les ici si possible. Sinon, elles reviennent sur la nouvelle adresse quand vous importez vos mots et choisissez le nœud où vous les avez faites.';
  }

  @override
  String get moveStepTradesUnknown =>
      'Impossible de vérifier vos transactions. Les transactions en cours reviennent sur la nouvelle adresse quand vous importez vos mots et choisissez le nœud où vous les avez faites.';

  @override
  String moveStepTradesSomePrivate(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transactions ne sont pas terminées.',
      one: '1 transaction n\'est pas terminée.',
    );
    return '$_temp0 Les transactions faites en mode confidentialité totale ne reviennent pas avec vos mots : terminez-les ici d\'abord, sinon elles sont perdues.';
  }

  @override
  String get moveStepTradesUnknownPrivate =>
      'Impossible de vérifier vos transactions. Les transactions faites en mode confidentialité totale ne reviennent pas avec vos mots : terminez ici d\'abord celles que vous avez, sinon elles sont perdues.';

  @override
  String get moveStepFundsTitle => 'Paiements et ecash';

  @override
  String get moveStepFundsNone => 'Rien ne reste derrière.';

  @override
  String get moveStepFundsSome =>
      'Vous avez un paiement de dépôt à réclamer ou de l\'ecash dans le portefeuille de ce navigateur. Ils ne suivent pas vos mots : récupérez-les ou dépensez-les ici d\'abord, sinon ils sont perdus.';

  @override
  String get moveStepFundsUnknown =>
      'Impossible de vérifier les paiements de dépôt ou l\'ecash de ce navigateur. Récupérez ceux que vous avez ici d\'abord, sinon ils sont perdus.';

  @override
  String get moveStepFundsAcknowledge => 'Je comprends qu\'ils seront perdus';

  @override
  String get moveStepBackupTitle => 'Vos 12 mots';

  @override
  String get moveStepBackupDone =>
      'Sauvegardés. Gardez-les à portée : vous les saisirez sur la nouvelle adresse.';

  @override
  String get moveStepBackupNeeded =>
      'Sauvegardez-les d\'abord : ce sont eux qui déplacent votre compte.';

  @override
  String get moveStepBackupAction => 'Sauvegarder maintenant';

  @override
  String get moveOpenNewAddress => 'Ouvrir app.mostro.network';

  @override
  String get moveOpenFailed =>
      'Impossible d\'ouvrir la nouvelle adresse. Allez vous-même sur app.mostro.network/#/migrate.';

  @override
  String get moveForgetLink => 'Oublier mon compte dans ce navigateur';

  @override
  String get moveForgetDialogTitle => 'Oublier votre compte ici ?';

  @override
  String get moveForgetDialogBody =>
      'Ne le faites qu\'une fois votre compte fonctionnel sur app.mostro.network : vous y avez importé vos mots et vos transactions sont revenues. Ce navigateur supprime alors vos mots, transactions et discussions à cette adresse, et démarre un compte vide à la place.';

  @override
  String get moveForgetConfirm => 'Oublier mon compte dans ce navigateur';

  @override
  String get moveForgetDone => 'Votre compte est oublié dans ce navigateur.';

  @override
  String get moveForgetFailed =>
      'Impossible d\'oublier votre compte ici. Rien n\'a changé.';

  @override
  String get moveForgetNotSaved =>
      'Votre compte a été retiré de cette session, mais ce navigateur n\'a pas pu enregistrer le changement. Réessayez.';

  @override
  String get walkthroughImportLink =>
      'J\'utilise déjà Mostro : importer mes mots';

  @override
  String get migrateTitle => 'Importer votre compte';

  @override
  String get migrateHeading => 'Vous utilisez déjà Mostro ?';

  @override
  String get migrateBody =>
      'Ramenez votre compte ici avec les 12 mots secrets que vous avez sauvegardés. Votre réputation les accompagne, et le nœud vous renvoie vos échanges.';

  @override
  String get migrateOldAddressNote =>
      'Vous venez de l\'ancienne adresse web, mostro.network/app ? Sauvegardez d\'abord vos mots là-bas, puis importez-les ici.';

  @override
  String get migrateImportButton => 'Importer mes mots';

  @override
  String get migrateStartFresh => 'Je découvre Mostro';

  @override
  String get migrateImporting => 'Importation de votre compte…';

  @override
  String get migrateFirstRunNotSaved =>
      'Votre compte est importé, mais l\'app n\'a pas pu enregistrer la fin de la configuration. Vous reverrez peut-être l\'introduction.';

  @override
  String deviceClockAheadTitle(String amount) {
    return 'L\'horloge de votre appareil avance de $amount';
  }

  @override
  String deviceClockBehindTitle(String amount) {
    return 'L\'horloge de votre appareil retarde de $amount';
  }

  @override
  String get deviceClockWrongBody =>
      'Les ordres, le chat et votre portefeuille risquent de ne pas fonctionner. Activez la date et l\'heure automatiques.';

  @override
  String get deviceClockUnverifiedTitle =>
      'Impossible de vérifier l\'horloge de votre appareil';

  @override
  String get deviceClockUnverifiedBody =>
      'Impossible d\'obtenir une heure fiable auprès des relais. Si votre horloge est déréglée, les ordres, le chat et votre portefeuille risquent de ne pas fonctionner. Vérifiez que la date et l\'heure automatiques sont activées.';

  @override
  String get deviceClockOpenSettings => 'Réglages de date';

  @override
  String deviceClockMinutes(int count) {
    return '$count min';
  }

  @override
  String get drawerSupportMenuItem => 'Assistance';

  @override
  String get supportScreenTitle => 'Assistance';

  @override
  String get supportGeneralSection => 'Assistance Mostro';

  @override
  String get supportNoNodeChannels =>
      'L\'application ne connaît aucun canal d\'assistance pour ce nœud. Posez votre question à l\'assistance Mostro ci-dessus.';

  @override
  String get supportWebsiteLabel => 'Site web';

  @override
  String get supportGeneralNote =>
      'Canaux d\'assistance générale de Mostro et de son nœud. Chaque communauté est indépendante et assure l\'assistance sur ses propres canaux.';

  @override
  String get supportCommunitySubtitle =>
      'Assistance de la communauté de votre nœud';

  @override
  String get identityUnreadableTitle => 'Impossible de lire vos mots secrets';

  @override
  String get identityUnreadableBody =>
      'Fermez complètement l\'application et rouvrez-la. D\'ici là, vous pouvez consulter les ordres, mais pas en créer ni en prendre.';

  @override
  String get identityUnreadableAccountBody =>
      'Fermez complètement l\'application et rouvrez-la. Si cela se reproduit, importez vos mots secrets ou générez un nouvel utilisateur.';

  @override
  String get identityNotSavedTitle =>
      'Impossible d\'enregistrer votre utilisateur';

  @override
  String get identityNotSavedBody =>
      'Cet appareil n\'a pas permis d\'enregistrer vos mots secrets. Fermez l\'application et rouvrez-la. D\'ici là, vous pouvez consulter les ordres, mais pas en créer ni en prendre.';

  @override
  String get identityProblemOpenAccount => 'Aller au compte';

  @override
  String get identityNotSavedMessage =>
      'Votre utilisateur n\'a pas pu être enregistré sur cet appareil. Fermez l\'application et rouvrez-la.';

  @override
  String get identityStorageRefusedMessage =>
      'Cet appareil ne peut pas enregistrer d\'utilisateur pour le moment : rien n\'a été modifié. Fermez l\'application et rouvrez-la.';

  @override
  String get importFailedMessage =>
      'L\'utilisateur n\'a pas pu être importé. Consultez les journaux dans les paramètres pour en connaître la cause.';

  @override
  String get replaceUnreadableIdentityTitle =>
      'Remplacer l\'utilisateur de cet appareil ?';

  @override
  String get replaceUnreadableIdentityBody =>
      'Votre utilisateur actuel n\'a pas pu être lu, mais il peut revenir si vous fermez et rouvrez l\'application. Si vous continuez sans avoir ses mots secrets, vous risquez de le perdre définitivement, ainsi que ses échanges en cours.';
}
