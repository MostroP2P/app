// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Mostro';

  @override
  String get loading => 'Caricamento…';

  @override
  String get actionFailedAnnouncement => 'Azione non riuscita';

  @override
  String get cancel => 'Annulla';

  @override
  String get confirm => 'Conferma';

  @override
  String get done => 'Fine';

  @override
  String get skip => 'Salta';

  @override
  String get chatTimestampYesterday => 'Ieri';

  @override
  String get disputesEmptyState => 'Le tue dispute appariranno qui';

  @override
  String get disputeAttachFile => 'Allega file';

  @override
  String get disputeWriteMessageHint => 'Scrivi un messaggio…';

  @override
  String get disputeSend => 'Invia';

  @override
  String get orderDispute => 'Disputa ordine';

  @override
  String get disputeSolverAssigned =>
      'Un mediatore ha preso in carico la tua disputa. Ti contatterà qui a breve.';

  @override
  String get disputeChatClosed =>
      'Questa disputa è stata risolta. La chat è chiusa.';

  @override
  String get messageCopied => 'Copiato';

  @override
  String get disputeLoadError => 'Impossibile caricare le dispute. Riprova.';

  @override
  String get disputeSolverNotAssigned =>
      'Nessun mediatore ha ancora preso in carico questa disputa. Potrai scrivere quando qualcuno lo farà.';

  @override
  String get disputeNotFound => 'Disputa non trovata.';

  @override
  String get disputeNotFoundForOrder =>
      'Nessuna disputa trovata per questo ordine.';

  @override
  String get disputeResolved => 'Risolta';

  @override
  String get disputeSuccessfullyCompleted => 'Completato con successo';

  @override
  String get disputeCoopCancelMessage =>
      'L\'ordine è stato annullato cooperativamente. Nessun fondo è stato trasferito.';

  @override
  String orderLabel(String orderId) {
    return 'Ordine $orderId';
  }

  @override
  String get disputeStatusClosed => 'Chiusa';

  @override
  String disputeWith(String role, String counterparty) {
    return 'Disputa con $role: $counterparty';
  }

  @override
  String get seller => 'Venditore';

  @override
  String get buyer => 'Acquirente';

  @override
  String get disputeStatusInitiated => 'Avviata';

  @override
  String get disputeStatusInProgress => 'In corso';

  @override
  String get disputeStatusResolved => 'Risolta';

  @override
  String get disputeInProgress =>
      'Questa disputa è attualmente in corso. Un mediatore sta esaminando il tuo caso.';

  @override
  String get disputeInstruction1 =>
      'Attendi che un mediatore prenda in carico la tua disputa. Una volta arrivato, condividi qualsiasi prova rilevante per aiutare a chiarire la situazione.';

  @override
  String get disputeInstruction2 =>
      'La decisione finale sarà presa sulla base delle prove presentate.';

  @override
  String get disputeInstruction3 =>
      'Se non rispondi, il sistema presumerà che tu non voglia collaborare e potresti perdere la disputa.';

  @override
  String disputeOpenedByYouAgainstSeller(String counterparty) {
    return 'Hai aperto questa disputa contro il venditore $counterparty, leggi attentamente di seguito:';
  }

  @override
  String disputeOpenedByYouAgainstBuyer(String counterparty) {
    return 'Hai aperto questa disputa contro l\'acquirente $counterparty, leggi attentamente di seguito:';
  }

  @override
  String get disputeWaitingForAdmin => 'In attesa di un mediatore';

  @override
  String get disputeLostFundsToBuyer =>
      'Il mediatore ha risolto la disputa a favore dell\'acquirente. I sats sono stati rilasciati all\'acquirente.';

  @override
  String get disputeLostFundsToSeller =>
      'Il mediatore ha annullato l\'ordine e restituito i sats al venditore. Non hai ricevuto i sats.';

  @override
  String get walkthroughWelcomeTitle => 'Bitcoin P2P, senza KYC';

  @override
  String get walkthroughWelcomeBody1 =>
      'Mostro è un exchange peer-to-peer che ti permette di scambiare Bitcoin con qualsiasi valuta e metodo di pagamento, senza KYC e senza dover fornire i tuoi dati a nessuno.';

  @override
  String get walkthroughWelcomeBody2 =>
      'È basato su Nostr, il che lo rende resistente alla censura. Nessuno può impedirti di fare trading.';

  @override
  String get walkthroughPrivacyTitle => 'Privacy per impostazione predefinita';

  @override
  String get walkthroughPrivacyBody1 =>
      'Mostro genera una nuova identità per ogni operazione, così nessuno può collegare le tue operazioni tra loro.';

  @override
  String get walkthroughPrivacyBody2 =>
      'Puoi anche decidere quanta privacy desideri:';

  @override
  String get walkthroughReputationModeName => 'Modalità reputazione';

  @override
  String get walkthroughReputationModeBody =>
      'Gli altri vedono le tue operazioni riuscite e il tuo livello di fiducia.';

  @override
  String get walkthroughFullPrivacyModeName => 'Modalità privacy totale';

  @override
  String get walkthroughFullPrivacyModeBody =>
      'Non costruisci alcuna reputazione, ma la tua attività è completamente anonima.';

  @override
  String get walkthroughPrivacyFooter =>
      'Cambia modalità quando vuoi dalla schermata Account. Lì dovresti anche salvare le tue parole segrete: sono l\'unico modo per recuperare il tuo account.';

  @override
  String get walkthroughHeldTitle => 'Sicurezza a ogni passo';

  @override
  String get walkthroughHeldBody1 =>
      'I sats del venditore restano bloccati fino alla fine dell\'operazione. Questo protegge entrambe le parti.';

  @override
  String get walkthroughHeldBody2 =>
      'L\'app è anche pensata per essere intuitiva e facile per ogni tipo di utente.';

  @override
  String get walkthroughChatTitle => 'Chat completamente cifrata';

  @override
  String get walkthroughChatBody1 =>
      'Ogni operazione ha la propria chat privata, cifrata end-to-end. Solo tu e la tua controparte potete leggerla, a meno che uno di voi non ne condivida la chiave.';

  @override
  String get walkthroughChatBody2 =>
      'In caso di disputa, condividere quella chiave con un mediatore gli permette di leggere la chat e di aiutarti a risolverla.';

  @override
  String get walkthroughTakeTitle => 'Prendi un ordine';

  @override
  String get walkthroughTakeBody1 =>
      'Sfoglia il libro ordini, scegli un ordine adatto a te e segui l\'operazione passo dopo passo.';

  @override
  String get walkthroughTakeBody2 =>
      'Potrai controllare il profilo della tua controparte, chattare in sicurezza e completare l\'operazione con facilità.';

  @override
  String get walkthroughMakeTitle => 'Non trovi quello che cerchi?';

  @override
  String get walkthroughMakeBody1 =>
      'Puoi anche creare il tuo ordine e aspettare che qualcuno lo prenda.';

  @override
  String get walkthroughMakeBody2 =>
      'Imposta l\'importo e il tuo metodo di pagamento preferito. Mostro pensa al resto.';

  @override
  String get walkthroughNext => 'Avanti';

  @override
  String walkthroughStepCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String walkthroughStepSemantics(int current, int total) {
    return 'Passo $current di $total';
  }

  @override
  String get tabBuyBtc => 'Compra BTC';

  @override
  String get tabSellBtc => 'Vendi BTC';

  @override
  String get filterButtonLabel => 'Filtra';

  @override
  String filtersActiveCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filtri attivi',
      one: '1 filtro attivo',
    );
    return '$_temp0';
  }

  @override
  String get noOrdersAvailable => 'Nessun ordine disponibile';

  @override
  String get justNow => 'proprio ora';

  @override
  String minutesAgo(int m) {
    return '${m}m fa';
  }

  @override
  String hoursAgo(int h) {
    return '${h}h fa';
  }

  @override
  String daysAgo(int d) {
    return '${d}g fa';
  }

  @override
  String get invoiceRejected =>
      'Il nodo ha rifiutato questa fattura. Controlla importo e scadenza e aggiungine una nuova.';

  @override
  String get invoiceCopied => 'Fattura copiata';

  @override
  String get submitButtonLabel => 'Invia';

  @override
  String get orderAlreadyTaken => 'L\'ordine è già stato preso';

  @override
  String get nodeProtocolUnsupported =>
      'Questo nodo Mostro usa una versione del protocollo che questa app non supporta. Scegli un altro nodo nelle Impostazioni o verifica se è disponibile un aggiornamento dell\'app';

  @override
  String get nodeCapabilitiesUnknown =>
      'Stiamo ancora verificando cosa supporta il nodo Mostro selezionato. Riprova tra un istante';

  @override
  String get tradeOnOtherNode =>
      'Questa operazione appartiene a un altro nodo Mostro. Passa a quel nodo per continuarla';

  @override
  String get mostroMaintenanceMode =>
      'Il nodo Mostro a cui sei connesso è in manutenzione. Riprova più tardi o connettiti a un altro nodo Mostro nelle Impostazioni';

  @override
  String get storageUnavailable =>
      'L\'app non può creare né prendere ordini finché il suo database locale non è disponibile. Riavvia l\'app e riprova';

  @override
  String get rangeOrderWithSats =>
      'Un ordine a intervallo non può avere un importo fisso in sats: viene prezzato al mercato quando viene preso.';

  @override
  String get orderIdCopied => 'ID ordine copiato';

  @override
  String get comingSoonMessage => 'Prossimamente';

  @override
  String get tradeStatusCompleted => 'Completato';

  @override
  String get tradeStatusCancelled => 'Annullato';

  @override
  String get tradeStatusDisputed => 'In disputa';

  @override
  String get accountScreenTitle => 'Account';

  @override
  String get secretWordsTitle => 'Parole segrete';

  @override
  String get privacyCardTitle => 'Privacy';

  @override
  String get reputationMode => 'Modalità Reputazione';

  @override
  String get reputationModeSubtitle =>
      'Le tue operazioni contano per la tua reputazione pubblica';

  @override
  String get fullPrivacyMode => 'Modalità Privacy Totale';

  @override
  String get fullPrivacyModeSubtitle =>
      'Ogni operazione usa una nuova identità, senza reputazione';

  @override
  String get generateNewUserButton => 'Genera nuovo utente';

  @override
  String get importMostroUserButton => 'Importa utente Mostro';

  @override
  String get generateNewUserDialogTitle => 'Generare nuovo utente?';

  @override
  String get generateNewUserDialogContent =>
      'Verrà creata una nuova identità. Le tue parole segrete attuali non funzioneranno più — assicurati di averle salvate prima di continuare.';

  @override
  String get continueButtonLabel => 'Continua';

  @override
  String get importMnemonicDialogTitle => 'Importa parole segrete';

  @override
  String get importMnemonicHintText => 'Inserisci le tue 12 parole segrete';

  @override
  String get importButtonLabel => 'Importa';

  @override
  String get refreshUserDialogTitle => 'Aggiornare utente?';

  @override
  String get refreshUserDialogContent =>
      'Verranno recuperate le tue operazioni e gli ordini dall\'istanza Mostro. Usalo se pensi che i tuoi dati non siano sincronizzati o manchino degli ordini.';

  @override
  String get hideButtonLabel => 'Nascondi';

  @override
  String get showWordsButton => 'Mostra parole';

  @override
  String get settingsScreenTitle => 'Impostazioni';

  @override
  String get languageSettingTitle => 'Lingua';

  @override
  String get appearanceSettingTitle => 'Aspetto';

  @override
  String get appearanceDialogTitle => 'Aspetto';

  @override
  String get fiatCurrencyUnset => 'Non impostata';

  @override
  String get lightningAddressSettingTitle => 'Indirizzo Lightning';

  @override
  String get nwcWalletSettingTitle => 'Portafoglio NWC';

  @override
  String get relaysSettingTitle => 'Relay';

  @override
  String get pushNotificationsSettingTitle => 'Notifiche push';

  @override
  String get logReportSettingTitle => 'Registro diagnostico';

  @override
  String get mostroNodeSettingTitle => 'Nodo Mostro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeSystemDefault => 'Predefinito di sistema';

  @override
  String get lightningAddressDialogTitle => 'Indirizzo Lightning';

  @override
  String get lightningAddressHintText => 'utente@dominio.com';

  @override
  String get invalidLightningAddressFormat =>
      'Deve essere nel formato utente@dominio';

  @override
  String get clearButtonLabel => 'Cancella';

  @override
  String get saveButtonLabel => 'Salva';

  @override
  String get scanQrCodeTitle => 'Scansiona codice QR';

  @override
  String get selectLanguageTitle => 'Seleziona lingua';

  @override
  String get selectCurrencyDialogTitle => 'Seleziona valuta';

  @override
  String get addRelayDialogTitle => 'Aggiungi relay';

  @override
  String get addButtonLabel => 'Aggiungi';

  @override
  String get relayHintText => 'wss://relay.example.com';

  @override
  String get relayErrorMustStartWithWss => 'Deve iniziare con wss://';

  @override
  String get relayErrorUrlTooShort => 'L\'URL è troppo corto';

  @override
  String get relayErrorDuplicate => 'Relay già presente nella lista';

  @override
  String get pasteQrCodeHeading => 'Incolla contenuto del codice QR';

  @override
  String get pasteButtonLabel => 'Incolla';

  @override
  String get clipboardEmptyError => 'Gli appunti sono vuoti';

  @override
  String get enterValueError => 'Inserisci un valore';

  @override
  String get trustedBadgeLabel => 'Affidabile';

  @override
  String get confirmButtonLabel => 'Conferma';

  @override
  String get selectMostroNode => 'Scegli un nodo';

  @override
  String get addCustomNode => 'Aggiungi il tuo nodo';

  @override
  String get nodePubkeyFieldLabel => 'Chiave pubblica';

  @override
  String get nodePubkeyFieldHint => 'Hex di 64 caratteri o npub…';

  @override
  String get nodeNameOptionalLabel => 'Nome (facoltativo)';

  @override
  String get invalidPubkeyFormat =>
      'Inserisci una chiave pubblica valida (hex di 64 caratteri o npub)';

  @override
  String get privateKeyNotAllowed =>
      'Questa è una chiave privata — non condividerla mai. Inserisci la chiave pubblica del nodo';

  @override
  String get nodeAlreadyExists => 'Questo nodo è già nella lista';

  @override
  String get nodeAddedSuccess => 'Nodo aggiunto';

  @override
  String nodeSwitchedSuccess(String nodeName) {
    return 'Ora stai usando $nodeName';
  }

  @override
  String get errorSwitchingNode => 'Cambio di nodo non riuscito';

  @override
  String get cannotRemoveActiveNode =>
      'Il nodo attivo non può essere rimosso — passa prima a un altro nodo';

  @override
  String get deleteCustomNodeTitle => 'Rimuovi nodo';

  @override
  String get deleteCustomNodeMessage =>
      'Rimuovere questo nodo personalizzato dalla tua lista?';

  @override
  String get deleteCustomNodeConfirm => 'Rimuovi';

  @override
  String get nodeRemovedSuccess => 'Nodo rimosso';

  @override
  String get nodeStorageUnavailable =>
      'Il database locale non è pronto. Riavvia l\'app e riprova';

  @override
  String nodeSelectorSubtitle(String code) {
    return 'Ordini e valute in $code, la tua valuta';
  }

  @override
  String get nodeSelectorSubtitleNoCurrency => 'Ordini aperti su ogni nodo';

  @override
  String nodeMissingCurrencyChip(String code) {
    return 'SENZA $code';
  }

  @override
  String get nodeOrdersNowLabel => 'ordini ora';

  @override
  String get nodeNoOrdersLabel => 'nessun ordine';

  @override
  String nodeOrdersInCurrency(int count, String code) {
    return '· $count in $code';
  }

  @override
  String get nodeFeeLabel => 'commissione';

  @override
  String get nodeFeeTooltip => 'Mostro divide la commissione tra le due parti.';

  @override
  String get nodePerTradeLabel => 'per operazione';

  @override
  String get nodeCustodyLightning => 'Custodia Lightning';

  @override
  String nodeCustodyCashu(String mint) {
    return 'Custodia Cashu · $mint';
  }

  @override
  String get nodeCustodyUnknown => 'Custodia —';

  @override
  String nodeBondPct(String pct) {
    return 'Deposito $pct%';
  }

  @override
  String get nodeBondNone => 'Senza deposito';

  @override
  String nodeStatusOnline(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ordini',
      one: '1 ordine',
    );
    return 'Online · $_temp0';
  }

  @override
  String get nodeStatusNoUsefulOrders => 'Nessun ordine nelle tue valute';

  @override
  String nodeStatusUnreachable(String ago) {
    return 'Non risponde · ultimo segnale $ago';
  }

  @override
  String get nodeStatusUnreachableNoSignal => 'Non risponde';

  @override
  String get nodeChoiceSubtitle =>
      'Seleziona il nodo Mostro su cui vuoi operare';

  @override
  String get nodeOperatorDisclaimer =>
      'Il team di sviluppo di Mostro non è responsabile di come gli operatori dei nodi utilizzano la piattaforma. Ogni operatore controlla il proprio nodo Mostro ed è l\'unico responsabile delle proprie azioni. Utilizzando Mostro, accetti la piena responsabilità per le tue operazioni e riconosci che il team di sviluppo non ha alcun controllo sui singoli operatori dei nodi.';

  @override
  String get nodeChoiceConfirm => 'Usa questo nodo';

  @override
  String get nodeChoiceSaveFailed =>
      'Impossibile salvare la tua scelta. Riprova.';

  @override
  String get nodeVerifyKeyWarning =>
      'Verifica la chiave con l\'operatore. Un nodo falso può vedere i tuoi ordini.';

  @override
  String get nodeInvalidPubkeyShort =>
      'Questa non è una chiave pubblica valida.';

  @override
  String get nodeNameFieldHint => 'Mostro locale';

  @override
  String get nodePubkeyCopied => 'Chiave copiata';

  @override
  String get nodeNotSelectableOffline => 'Questo nodo non risponde';

  @override
  String get nodeStatsLoading => 'Caricamento dati del nodo';

  @override
  String get nodeSwitchConfirmTitle => 'Cambiare nodo?';

  @override
  String nodeSwitchConfirmBody(String currentNode, String newNode) {
    return 'Hai un\'operazione in corso su $currentNode. Resta lì; il libro ordini mostrerà ora $newNode.';
  }

  @override
  String get nodeSwitchConfirmAction => 'Cambia nodo';

  @override
  String get nodeTradesCheckFailed =>
      'Impossibile verificare le tue operazioni. Riprova.';

  @override
  String get notificationsScreenTitle => 'Notifiche';

  @override
  String get markAllAsReadMenuItem => 'Segna tutto come letto';

  @override
  String get clearAllMenuItem => 'Cancella tutto';

  @override
  String get youMustBackUpYourAccount =>
      'Devi eseguire il backup del tuo account';

  @override
  String get tapToViewAndSaveSecretWords =>
      'Tocca per visualizzare e salvare le tue parole segrete.';

  @override
  String get noNotifications => 'Nessuna notifica';

  @override
  String get markAsRead => 'Segna come letto';

  @override
  String get deleteNotificationLabel => 'Elimina';

  @override
  String get rateScreenHeader => 'VALUTA';

  @override
  String get successfulOrder => 'Ordine riuscito';

  @override
  String get closeRatingButton => 'CHIUDI';

  @override
  String get aboutScreenTitle => 'Informazioni';

  @override
  String get linkCopiedToClipboard => 'Link copiato negli appunti';

  @override
  String get pubkeyLabel => 'Chiave pubblica';

  @override
  String get relaysLabel => 'Relay';

  @override
  String get footerTagline => 'Open-source. Non custodiale. Privato.';

  @override
  String get drawerTitle => 'Mostro';

  @override
  String get drawerTagline => 'Scambio P2P';

  @override
  String get drawerStageBadge => 'Beta';

  @override
  String drawerVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get drawerAccountMenuItem => 'Account';

  @override
  String get drawerSettingsMenuItem => 'Impostazioni';

  @override
  String get drawerAboutMenuItem => 'Informazioni';

  @override
  String get navOrderBook => 'Libro ordini';

  @override
  String get navMyTrades => 'Le mie operazioni';

  @override
  String get navChat => 'Chat';

  @override
  String get loadingOrders => 'Caricamento ordini…';

  @override
  String get errorLoadingOrders =>
      'Impossibile caricare gli ordini. Controlla la connessione.';

  @override
  String get retry => 'Riprova';

  @override
  String disableRelayLabel(String url) {
    return 'Disabilita relay $url';
  }

  @override
  String enableRelayLabel(String url) {
    return 'Abilita relay $url';
  }

  @override
  String get removeRelayTooltip => 'Rimuovi relay';

  @override
  String get relayAddFailed => 'Impossibile aggiungere il relay';

  @override
  String get relayRemoveFailed => 'Impossibile rimuovere il relay';

  @override
  String get backupRitualSecondFailureMessage =>
      'Di nuovo errato. Per favore controlla e salva le tue parole segrete, poi verifica dall\'inizio.';

  @override
  String get cancelTradeDialogTitle => 'Annullare l\'operazione?';

  @override
  String get cancelTradeDialogContent =>
      'Stai richiedendo un annullamento cooperativo. Anche la controparte deve accettare affinché l\'operazione venga annullata del tutto.';

  @override
  String get cancelTradeDialogContentNotStarted =>
      'L\'operazione non è ancora iniziata, quindi viene annullata subito. Non serve che la controparte accetti.';

  @override
  String get cancelTradeDialogContentMaybeStarted =>
      'Se l\'operazione non è ancora iniziata, viene annullata subito. Se è già iniziata, anche la controparte deve accettare.';

  @override
  String get noButtonLabel => 'No';

  @override
  String get yesButtonLabel => 'Sì';

  @override
  String get yesCancelButtonLabel => 'Sì, annulla';

  @override
  String get cancelRequestSent => 'Richiesta di annullamento inviata';

  @override
  String get cancelRequestFailed => 'Annullamento non riuscito. Riprova.';

  @override
  String get tradeCardCancelRequestedByMeTitle => 'Annullamento richiesto';

  @override
  String get tradeCardCancelRequestedByMeMessage =>
      'Hai chiesto di annullare questa operazione. Resta aperta finché anche la controparte non annulla. Se non risponde, puoi aprire una disputa.';

  @override
  String get tradeCardCancelRequestedByPeerTitle =>
      'La controparte vuole annullare';

  @override
  String get tradeCardCancelRequestedByPeerMessage =>
      'Ha chiesto di annullare questa operazione. Accetta per concluderla senza spostare fondi, oppure continua l\'operazione.';

  @override
  String get tradeCancelRequestedByMeNotice =>
      'Hai chiesto di annullare questa operazione. Resta aperta finché anche la controparte non annulla. Se non risponde, puoi aprire una disputa.';

  @override
  String get tradeCancelRequestedByPeerNotice =>
      'La controparte ha chiesto di annullare questa operazione. Accetta per concluderla senza spostare fondi, oppure continua l\'operazione.';

  @override
  String get acceptCancelButton => 'Accetta annullamento';

  @override
  String get cancelTradeDialogContentAccept =>
      'La controparte ha chiesto di annullare. Se annulli ora, l\'operazione termina per entrambi e nessun fondo viene spostato.';

  @override
  String get fiatSentFailed =>
      'Impossibile contrassegnare il pagamento come inviato. Riprova.';

  @override
  String get releaseFailed => 'Rilascio non riuscito. Riprova.';

  @override
  String get releasePendingLabel => 'Rilascio in corso… in attesa del nodo';

  @override
  String get releaseSentNotice =>
      'Rilascio inviato. Il nodo può impiegare fino a un minuto per confermarlo.';

  @override
  String get releaseUnconfirmedNotice =>
      'Il nodo non ha ancora confermato il rilascio. Se l\'ordine non si aggiorna, puoi rilasciare di nuovo.';

  @override
  String get cancelTradeButton => 'Annulla operazione';

  @override
  String get payHoldInvoiceButton => 'Paga la fattura';

  @override
  String get openDisputeButton => 'Apri disputa';

  @override
  String get releaseSatsButton => 'Rilascia sats';

  @override
  String get confirmReleaseSatsButton => 'Conferma e rilascia sats';

  @override
  String get shareOrderButton => 'Condividi ordine';

  @override
  String get orderPillYouAreSelling => 'STAI VENDENDO';

  @override
  String get orderPillYouAreBuying => 'STAI COMPRANDO';

  @override
  String get myOrderSellTitle => 'Il tuo ordine di vendita';

  @override
  String get myOrderBuyTitle => 'Il tuo ordine di acquisto';

  @override
  String get cancelOrderFailed => 'Impossibile annullare l\'ordine. Riprova.';

  @override
  String get closeButtonLabel => 'Chiudi';

  @override
  String get copyButtonLabel => 'Copia';

  @override
  String get orderStatusWaitingForTaker => 'In attesa di una controparte';

  @override
  String get orderStatusInProgress => 'In corso';

  @override
  String get orderStatusExpired => 'Scaduto';

  @override
  String get copyOrderIdTooltip => 'Copia ID ordine';

  @override
  String get orderNotFoundTitle => 'Ordine non trovato';

  @override
  String get orderNotFoundMessage => 'Questo ordine non è più disponibile.';

  @override
  String get orderCancelledSuccess => 'Ordine annullato con successo.';

  @override
  String get aboutDocumentationTitle => 'Documentazione';

  @override
  String get aboutMostroNodeTitle => 'Nodo Mostro';

  @override
  String get aboutVersionLabel => 'Versione';

  @override
  String get aboutCommitHashLabel => 'Hash del commit';

  @override
  String get aboutLicenseLabel => 'Licenza';

  @override
  String get aboutLicenseName => 'AGPLv3+';

  @override
  String get aboutGithubRepoName => 'MostroP2P/app';

  @override
  String get aboutCopiedToClipboard => 'Copiato negli appunti';

  @override
  String get aboutLicenseDialogTitle =>
      'Licenza Pubblica Generica Affero GNU v3';

  @override
  String get aboutNodeLoadingText => 'Caricamento informazioni del nodo…';

  @override
  String get aboutNodeUnavailable => 'Informazioni del nodo non disponibili';

  @override
  String get aboutNodeRetry => 'Riprova';

  @override
  String get aboutLightningNetworkSection => 'Rete Lightning';

  @override
  String get aboutFiatCurrenciesLabel => 'Valute fiat';

  @override
  String get aboutPriceSourceLabel => 'Fonte';

  @override
  String get aboutPriceSection => 'Prezzo';

  @override
  String get aboutPriceSourcesFootnote =>
      'Le fonti di prezzo sono i fornitori dei tassi che il nodo pubblica ora; uno che ha fallito o è stato scartato non compare.';

  @override
  String get aboutMostroVersionLabel => 'Versione Mostro';

  @override
  String get aboutMostroCommitLabel => 'Commit Mostro';

  @override
  String get aboutHoldInvoiceExpLabel => 'Scadenza fattura di trattenuta';

  @override
  String get aboutHoldInvoiceCltvLabel => 'CLTV fattura di trattenuta';

  @override
  String get aboutInvoiceExpWindowLabel => 'Finestra di scadenza fattura';

  @override
  String get aboutProofOfWorkLabel => 'Proof of Work';

  @override
  String get aboutMaxOrdersPerResponseLabel => 'Max ordini/risposta';

  @override
  String get aboutLndVersionLabel => 'Versione LND';

  @override
  String get aboutSupportedChainsLabel => 'Chain supportate';

  @override
  String get aboutSupportedNetworksLabel => 'Reti supportate';

  @override
  String get aboutSatoshisSuffix => 'Satoshi';

  @override
  String get aboutBlocksSuffix => 'blocchi';

  @override
  String get aboutFiatCurrenciesAll => 'Tutte';

  @override
  String get aboutAntiAbuseBondSection => 'Deposito anti-abuso';

  @override
  String get aboutBondEnabledValue => 'Attivo';

  @override
  String get aboutBondDisabledValue => 'Disattivato';

  @override
  String get aboutBondUnsupportedValue => 'Non supportato';

  @override
  String get aboutBondStatusLabel => 'Stato del deposito';

  @override
  String get aboutBondAppliesToLabel => 'Si applica a';

  @override
  String get aboutBondAppliesToTakers => 'Chi prende l\'ordine';

  @override
  String get aboutBondAppliesToMakers => 'Chi crea l\'ordine';

  @override
  String get aboutBondAppliesToBoth => 'Entrambe le parti';

  @override
  String get aboutBondAmountLabel => 'Importo del deposito';

  @override
  String get aboutBondBaseAmountLabel => 'Deposito minimo';

  @override
  String get aboutBondNodeShareLabel =>
      'Quota del nodo in caso di incameramento';

  @override
  String get aboutBondSlashOnTimeoutLabel =>
      'Incameramento per scadenza dell\'attesa';

  @override
  String get aboutBondClaimWindowLabel => 'Termine per richiedere il pagamento';

  @override
  String aboutBondClaimWindowValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giorni',
      one: '$countString giorno',
    );
    return '$_temp0';
  }

  @override
  String get openDisputeFailed => 'Impossibile aprire la disputa. Riprova.';

  @override
  String get openDisputeTitle => 'Apri disputa';

  @override
  String get openDisputeConfirmation =>
      'Sei sicuro di voler aprire una disputa? L\'operazione passa a un mediatore e la scelta non può essere annullata.';

  @override
  String get disputeAlreadyOpen =>
      'Esiste già una disputa aperta per questa operazione.';

  @override
  String get tradeNotDisputable =>
      'Una disputa può essere aperta solo quando i fondi di questa operazione sono bloccati.';

  @override
  String get tradeWaitingInvoiceBuyerInstruction =>
      'Invia la tua fattura Lightning per permettere al venditore di bloccare i fondi.';

  @override
  String get tradeWaitingInvoiceSellerInstruction =>
      'In attesa che l\'acquirente invii la propria fattura Lightning.';

  @override
  String get tradeWaitingPaymentSellerInstruction =>
      'Paga la fattura per bloccare i fondi e avviare l\'operazione.';

  @override
  String get tradeLoadError =>
      'Si è verificato un errore durante il caricamento dell\'operazione.';

  @override
  String get tradeWaitingForHoldInvoice => 'In attesa della fattura…';

  @override
  String get shareButtonLabel => 'Condividi';

  @override
  String get shareFailed => 'Impossibile condividere la fattura';

  @override
  String get waitingForPaymentConfirmation =>
      'In attesa di conferma del pagamento…';

  @override
  String get orderNoLongerActive => 'Questo ordine non è più attivo';

  @override
  String get tradeNoLongerYours => 'Non partecipi più a questa operazione';

  @override
  String get sessionTimeoutMessage =>
      'Nessuna risposta ricevuta, verifica la tua connessione e riprova più tardi';

  @override
  String get noRelayAcceptedMessage =>
      'Nessun relay ha accettato il tuo messaggio. Controlla i tuoi relay nelle Impostazioni e riprova';

  @override
  String get noIdentityFoundMessage =>
      'Nessun utente caricato. Apri l\'account per vedere cosa fare.';

  @override
  String get failedToLoadSecretWordsMessage =>
      'Non è stato possibile leggere le tue parole segrete su questo dispositivo. Chiudi l\'app e riaprila.';

  @override
  String get privacyModesInfoTitle => 'Modalità di privacy';

  @override
  String get privacyModesInfoContent =>
      'La modalità reputazione consente ad altri di vedere le tue operazioni riuscite.\n\nLa modalità privacy totale mantiene la tua attività completamente anonima — non viene costruita alcuna reputazione.';

  @override
  String get failedToGenerateIdentityMessage =>
      'Non è stato possibile generare l\'utente. Controlla i registri nelle impostazioni per scoprire la causa.';

  @override
  String get pendingWipeBannerTitle =>
      'I dati dell\'utente precedente sono ancora su questo dispositivo';

  @override
  String get pendingWipeBannerBody =>
      'L\'eliminazione dell\'identità precedente non ha potuto rimuovere le sue operazioni e le sue chat da questo dispositivo. L\'app riproverà alla prossima creazione o importazione di un nuovo utente.';

  @override
  String get pendingWipeBlockedMessage =>
      'Non è stato possibile rimuovere da questo dispositivo i dati dell\'utente precedente, quindi il nuovo utente non è stato configurato e il tuo utente attuale è stato mantenuto. Riprova.';

  @override
  String get wipeNotRecordedMessage =>
      'Non è stato possibile rimuovere in sicurezza l\'utente attuale, quindi non è stato modificato nulla. Riprova.';

  @override
  String get identitySwapStorageUnavailableMessage =>
      'La memoria del dispositivo non è disponibile in questo momento, quindi l\'utente attuale è stato mantenuto e non è stato modificato nulla. Riavvia l\'app e riprova.';

  @override
  String get identitySwapPreviousNotReloadedMessage =>
      'Il nuovo utente non è stato configurato e l\'utente attuale non è stato ripristinato del tutto. Riavvia l\'app per ricaricarlo.';

  @override
  String get invalidMnemonicMessage =>
      'Parole segrete non valide. Controlla le tue parole e riprova.';

  @override
  String get enterValidMnemonicError => 'Inserisci le tue 12 parole segrete.';

  @override
  String get orderBookRefreshedMessage => 'Libro ordini aggiornato';

  @override
  String get refreshFailedMessage => 'Aggiornamento non riuscito';

  @override
  String get refreshButtonLabel => 'Aggiorna';

  @override
  String get okButtonLabel => 'OK';

  @override
  String get moreInformationTooltip => 'Maggiori informazioni';

  @override
  String get backedUpBadgeLabel => 'Salvate';

  @override
  String get backupBannerTitle => 'Proteggi la tua reputazione';

  @override
  String get backupBannerSubtitle =>
      'Salva le tue 12 parole — bastano 60 secondi.';

  @override
  String get failedToSaveBackupStatusMessage =>
      'Impossibile salvare lo stato del backup. Riprova.';

  @override
  String get backupRitualStep1Title => 'Passo 1 di 3 · Annota le tue parole';

  @override
  String get backupRitualStep2Title => 'Passo 2 di 3 · Verifica';

  @override
  String get backupRitualStep3Title => 'Passo 3 di 3 · Fatto';

  @override
  String get backupRitualWarningTitle => 'Annotale su carta. ';

  @override
  String get backupRitualWarningBody =>
      'Non salvarle in foto, screenshot o nel cloud — chiunque abbia queste 12 parole può rubare la tua reputazione.';

  @override
  String get wordsHiddenOnLeaveNote =>
      'Verranno nascoste quando lasci questa schermata';

  @override
  String get wroteThemDownVerifyButton => 'Le ho annotate — verifica';

  @override
  String get tapCorrectWordsTitle => 'Tocca le parole corrette';

  @override
  String get verifyInstructionsBody =>
      'Ne chiediamo 3 a caso. Se le indovini, sappiamo che sono annotate al sicuro.';

  @override
  String optionsForWordLabel(int number) {
    return 'OPZIONI PER LA PAROLA #$number';
  }

  @override
  String get wrongPickMessage =>
      'Non proprio — controlla il tuo foglio e riprova.';

  @override
  String get allWordsCorrectMessage => 'Tutte e 3 le parole corrette';

  @override
  String get reviewWordsButton => 'Vedi parole';

  @override
  String get accountBackedUpTitle => 'Il tuo account è salvato';

  @override
  String get accountBackedUpBody =>
      'La tua reputazione è al sicuro. Se dovessi perdere il telefono, ripristina il tuo account con le tue 12 parole.';

  @override
  String wordNumberLabel(int number) {
    return 'Parola #$number';
  }

  @override
  String get backupTriggerBody =>
      'La tua reputazione risiede in una chiave che possiedi solo tu. Se perdi il telefono, perdi quella reputazione — ';

  @override
  String get backupTriggerBodyHighlight => 'salvala in 60 secondi.';

  @override
  String get backupStepWriteDown => 'Annota le tue 12 parole su carta';

  @override
  String get backupStepVerifyRandom => 'Ne chiediamo 3 a caso per confermare';

  @override
  String get backupStepSecured => 'Fatto — il tuo account è protetto';

  @override
  String get backupNowButton => 'Salva ora';

  @override
  String get backupLaterButton => 'Lo farò dopo';

  @override
  String get nwcConnectionFailedMessage =>
      'Connessione non riuscita. Controlla il tuo URI NWC e riprova.';

  @override
  String get clipboardInvalidNwcUriMessage =>
      'Gli appunti non contengono un URI NWC valido.';

  @override
  String get scanQrButtonLabel => 'Scansiona QR';

  @override
  String get connectButtonLabel => 'Connetti';

  @override
  String get walletDisconnectedMessage => 'Wallet disconnesso';

  @override
  String get relayLabel => 'Relay';

  @override
  String get disconnectButtonLabel => 'Disconnetti';

  @override
  String relaysMoreSuffix(int count) {
    return '(+$count altri)';
  }

  @override
  String get chooseNotificationEventsSubtitle =>
      'Scegli quali eventi mostrano una notifica nell\'app.';

  @override
  String get notifTradeUpdatesTitle => 'Aggiornamenti operazioni';

  @override
  String get notifTradeUpdatesSubtitle =>
      'Cambiamenti di stato nelle tue operazioni attive';

  @override
  String get notifNewMessagesTitle => 'Nuovi messaggi';

  @override
  String get notifNewMessagesSubtitle => 'Messaggi dalla tua controparte';

  @override
  String get notifPaymentAlertsTitle => 'Avvisi di pagamento';

  @override
  String get notifPaymentAlertsSubtitle =>
      'Conferme ed errori dei pagamenti Lightning';

  @override
  String get notifDisputeUpdatesTitle => 'Aggiornamenti dispute';

  @override
  String get notifDisputeUpdatesSubtitle =>
      'Azioni dei mediatori e risoluzioni delle dispute';

  @override
  String get notifAnnouncementsTitle => 'Annunci';

  @override
  String get notifAnnouncementsSubtitle =>
      'Versioni, interruzioni e cambi di relay, firmati dal progetto Mostro';

  @override
  String get announcementsGroupSubtitle =>
      'Gli annunci vengono letti dai relay e mai risposti: non viene inviato nulla su di te.';

  @override
  String get announcementLevelInfo => 'Annuncio';

  @override
  String get announcementLevelWarning => 'Avviso';

  @override
  String get announcementLevelCritical => 'Aggiornamento di sicurezza';

  @override
  String get announcementOpenLink => 'Apri il link';

  @override
  String get notificationsBellCritical =>
      'Notifiche, un aggiornamento di sicurezza non letto';

  @override
  String get notificationsBellUpdateAvailable =>
      'Notifiche, è disponibile una nuova versione dell\'app';

  @override
  String updateBannerTitle(String version) {
    return 'Nuova versione dell\'app disponibile: $version';
  }

  @override
  String get updateBannerSubtitle => 'Tocca per aggiornare.';

  @override
  String updateDialogTitle(String version) {
    return 'Aggiorna l\'app alla versione $version';
  }

  @override
  String updateDialogBody(String installed) {
    return 'Hai installata la versione $installed.';
  }

  @override
  String get updateOpenZapstore => 'Apri in Zapstore';

  @override
  String get updateDownloadApk => 'Scarica l\'APK';

  @override
  String get updateOpenReleasePage => 'Vedi la versione su GitHub';

  @override
  String get updateNotNow => 'Non ora';

  @override
  String get updateLinkFailed => 'Impossibile aprire il link.';

  @override
  String get searchCurrenciesHint => 'Cerca valute…';

  @override
  String get noCurrenciesFoundMessage => 'Nessuna valuta trovata';

  @override
  String get shareLogsTooltip => 'Condividi i log';

  @override
  String get noLogsToShareTooltip => 'Nessun log da condividere';

  @override
  String get noLogEntriesMessage => 'Nessuna voce di registro';

  @override
  String get failedToShareLogsMessage => 'Impossibile condividere i log';

  @override
  String get logReportShareHeading => 'Registro diagnostico di Mostro';

  @override
  String get tradeFilterAll => 'Tutti';

  @override
  String get tradeFilterPending => 'In attesa';

  @override
  String get tradeFilterWaitingInvoice => 'In attesa di fattura';

  @override
  String get tradeFilterWaitingPayment => 'In attesa di pagamento';

  @override
  String get tradeFilterActive => 'Attivo';

  @override
  String get tradeFilterFiatSent => 'Fiat inviato';

  @override
  String get tradeFilterSuccess => 'Riuscito';

  @override
  String get tradeFilterCanceled => 'Annullato';

  @override
  String get tradeFilterDispute => 'Disputa';

  @override
  String get menuTooltip => 'Menu';

  @override
  String get noTradesTitle => 'Nessuna operazione';

  @override
  String get noTradesSubtitle =>
      'Le tue operazioni attive e completate appariranno qui.';

  @override
  String get couldNotLoadTradesMessage => 'Impossibile caricare le operazioni';

  @override
  String get sellingBitcoin => 'Vendita di Bitcoin';

  @override
  String get buyingBitcoin => 'Acquisto di Bitcoin';

  @override
  String get tradeInstructionActiveBuyer =>
      'Una volta inviato il denaro, contrassegnalo qui sotto. Apri una disputa solo se il venditore smette di rispondere.';

  @override
  String get tradeInstructionFiatSentBuyer =>
      'Pagamento contrassegnato come inviato. In attesa che il venditore confermi la ricezione e rilasci i tuoi sats.';

  @override
  String get tradeInstructionActiveSeller =>
      'Contatta l\'acquirente con le istruzioni di pagamento tramite la chat sopra.';

  @override
  String get tradeInstructionFiatSentSeller =>
      'L\'acquirente ha confermato di aver inviato il pagamento. Una volta verificata la ricezione, rilascia i sats.';

  @override
  String get tradeInstructionDisputed =>
      'È stato assegnato un mediatore. Ti contatterà tramite l\'app.';

  @override
  String get tradeInstructionPending =>
      'Il tuo ordine è pubblicato e in attesa che una controparte lo prenda. Puoi annullarlo in qualsiasi momento.';

  @override
  String get tradeInstructionCancelled =>
      'Questa operazione è stata annullata. Non sono stati scambiati fondi.';

  @override
  String get tradeInstructionInProgress => 'Operazione in corso.';

  @override
  String get theAgreedAmount => 'l\'importo concordato';

  @override
  String get tradeHeadlinePending =>
      'In attesa che qualcuno prenda il tuo ordine';

  @override
  String get tradeHeadlineInProgress => 'L\'operazione è in preparazione';

  @override
  String get tradeHeadlineWaitingInvoiceBuyer =>
      'Condividi una fattura Lightning per ricevere i tuoi sats';

  @override
  String get tradeHeadlineWaitingInvoiceSeller =>
      'In attesa che l\'acquirente condivida una fattura';

  @override
  String get tradeHeadlineWaitingPaymentBuyer =>
      'In attesa che il venditore blocchi i sats';

  @override
  String get tradeHeadlineWaitingPaymentSeller =>
      'Paga la fattura per bloccare i sats';

  @override
  String tradeHeadlineActiveBuyer(String amount) {
    return 'Invia $amount al venditore';
  }

  @override
  String tradeHeadlineActiveSeller(String amount) {
    return 'In attesa che l\'acquirente invii $amount';
  }

  @override
  String get tradeHeadlineFiatSentBuyer =>
      'In attesa che il venditore rilasci i tuoi sats';

  @override
  String tradeHeadlineFiatSentSeller(String amount) {
    return 'Conferma di aver ricevuto $amount';
  }

  @override
  String get tradeHeadlineDisputed => 'Disputa in corso';

  @override
  String get tradeHeadlineCancelled => 'Ordine annullato';

  @override
  String get tradeHeadlineLoading => 'Caricamento operazione…';

  @override
  String get tradeTimerPendingConsequence =>
      'Se scade, l\'ordine viene rimosso dal libro ordini. Non influirà sulla tua reputazione.';

  @override
  String get tradeTimerExpiryBackToBook =>
      'Se scade, l\'ordine torna nel libro ordini.';

  @override
  String get tradeTimerExpiryCancelled =>
      'Se scade, l\'ordine viene annullato.';

  @override
  String get tradeTimerEscrowCancels =>
      'Tempo approssimativo. Se si esaurisce, Mostro annulla l\'operazione.';

  @override
  String get tradeTimerEscrowDisputes =>
      'Tempo approssimativo. Se si esaurisce, Mostro apre una disputa.';

  @override
  String get tradeTimerEscrowCancellingBuyer =>
      'Mostro sta per annullare l\'operazione e restituire i sats al venditore.';

  @override
  String get tradeTimerEscrowCancellingSeller =>
      'Mostro sta per annullare l\'operazione. I tuoi sats restano nel tuo wallet.';

  @override
  String get tradeTimerEscrowDisputing => 'Sta per essere aperta una disputa.';

  @override
  String get tradeStepOrderTaken => 'Ordine preso';

  @override
  String get tradeStepWaitingTaker => 'In attesa di una controparte';

  @override
  String get tradeStepInvoiceBuyer => 'Il venditore blocca i sats';

  @override
  String get tradeStepInvoiceSeller => 'Blocchi i sats';

  @override
  String get tradeStepFiatBuyer => 'Invii il pagamento';

  @override
  String get tradeStepFiatSeller => 'L\'acquirente invia il pagamento';

  @override
  String get tradeStepReleaseBuyer => 'Il venditore rilascia i tuoi sats';

  @override
  String get tradeStepReleaseSeller => 'Confermi e rilasci i sats';

  @override
  String get tradeStepPayoutBuyer => 'Mostro ti invia i tuoi sats';

  @override
  String get tradeStepRate => 'Valuta l\'operazione';

  @override
  String tradeCreatedAtLabel(String date) {
    return 'creata $date';
  }

  @override
  String stepIndicator(int current, int total) {
    return 'PASSO $current DI $total';
  }

  @override
  String get addLightningInvoiceButton => 'Aggiungi fattura Lightning';

  @override
  String get viewDisputeButton => 'Vedi disputa';

  @override
  String get yourTradeTimelineTitle => 'LA TUA OPERAZIONE';

  @override
  String get messageSendFailed => 'Impossibile inviare il messaggio. Riprova.';

  @override
  String get invalidTradeId => 'ID operazione non valido';

  @override
  String get selectForDetailsHint => 'Seleziona ℹ o 👤\nper i dettagli';

  @override
  String noMessagesYet(String handle) {
    return 'Ancora nessun messaggio.\nSaluta $handle!';
  }

  @override
  String get exchangeInfoTooltip => 'Info sull\'operazione';

  @override
  String get userInfoTooltip => 'Info utente';

  @override
  String chattingWith(String handle) {
    return 'Stai chattando con $handle';
  }

  @override
  String get unknownPeerHandle => 'Sconosciuto';

  @override
  String get messagesTab => 'Messaggi';

  @override
  String get disputesTab => 'Dispute';

  @override
  String get tradeInformationTitle => 'Informazioni operazione';

  @override
  String get orderIdLabel => 'ID ordine';

  @override
  String get fiatAmountLabel => 'Importo fiat';

  @override
  String get satsAmountLabel => 'Importo in sats';

  @override
  String get peerReputationUnavailable =>
      'La reputazione di questo utente non è disponibile';

  @override
  String get statusLabel => 'Stato';

  @override
  String get paymentMethodLabel => 'Metodo di pagamento';

  @override
  String get createdLabel => 'Creata';

  @override
  String get userInformationTitle => 'Informazioni utente';

  @override
  String get fileTypeVideo => 'Video';

  @override
  String get fileTypeImage => 'Immagine';

  @override
  String get fileTypeArchive => 'Archivio';

  @override
  String get fileTypeFile => 'File';

  @override
  String buyingSatsAmount(String sats) {
    return 'Acquisto di $sats sats';
  }

  @override
  String sellingSatsAmount(String sats) {
    return 'Vendita di $sats sats';
  }

  @override
  String get viewOrderLink => 'Vedi ordine';

  @override
  String timeLeftLabel(String time) {
    return '$time rimasti';
  }

  @override
  String get invoiceNoLongerExpected =>
      'Questo ordine non attende più una fattura. Aggiornamento dello stato…';

  @override
  String get invoicePayoutInFlight =>
      'Il nodo sta ancora pagando la tua fattura precedente. Se quel pagamento fallisce, te ne chiederà una nuova.';

  @override
  String get invoiceAwaitingNode =>
      'Inviata. Il nodo non ha ancora risposto: ti porteremo all\'operazione non appena lo farà.';

  @override
  String get invoiceAwaitingNodeLong =>
      'Il nodo non ha ancora risposto. Se l\'operazione non va avanti, inviala di nuovo.';

  @override
  String get invoiceSubmitInFlight =>
      'Una fattura per questo ordine è già in fase di invio. Attendi la risposta.';

  @override
  String get waitingForTradeAmount =>
      'In attesa dell\'importo dell\'operazione — riprova tra poco.';

  @override
  String get fetchingTradeAmount => 'Recupero dell\'importo dell\'operazione…';

  @override
  String get enterInvoiceManually => 'Inserisci la fattura manualmente';

  @override
  String get rangeAmountTakeAction => 'Prendi l\'ordine';

  @override
  String orderAmountOutOfRange(int min, int max) {
    return 'L\'importo deve essere compreso tra $min e $max sats per questo nodo Mostro';
  }

  @override
  String orderCurrencyNotAccepted(String currency) {
    return 'Questo nodo Mostro non accetta $currency. Scegli un\'altra valuta';
  }

  @override
  String orderAmountOutOfRangeFiat(int min, int max, String currency) {
    return 'L\'importo deve essere compreso tra $min e $max $currency per questo nodo Mostro';
  }

  @override
  String get priceTypeMarket => 'Mercato';

  @override
  String get priceTypeFixed => 'Fisso';

  @override
  String get priceTypeInfoTooltip => 'Info sul tipo di prezzo';

  @override
  String get premiumSectionLabel => 'Premio';

  @override
  String get fixedPriceRangeNotAvailable =>
      'Il prezzo fisso non è disponibile per gli ordini a intervallo. Disattiva l\'intervallo per usare un prezzo fisso.';

  @override
  String get priceTypesDialogTitle => 'Tipi di prezzo';

  @override
  String get priceTypesDialogContent =>
      'Prezzo di mercato: il tuo ordine segue il tasso di mercato, con il premio o lo sconto che imposti.\n\nPrezzo fisso: imposti l\'importo esatto in sats; non segue il mercato.';

  @override
  String get newOrderTitle => 'Nuovo ordine';

  @override
  String get amountSectionSell => 'Quanto ricevi';

  @override
  String get amountSectionBuy => 'Quanto paghi';

  @override
  String get amountModeSingle => 'Singolo';

  @override
  String get amountModeRange => 'Intervallo';

  @override
  String get amountMinLabel => 'Minimo';

  @override
  String get amountMaxLabel => 'Massimo';

  @override
  String paymentMethodsChosenCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString selezionati',
      one: '1 selezionato',
      zero: 'nessuno selezionato',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodAdd => 'Aggiungi';

  @override
  String get paymentMethodSearchHint => 'Cerca metodi';

  @override
  String get customPaymentMethodLabel => 'Metodo di pagamento personalizzato';

  @override
  String get priceSectionTitle => 'Prezzo';

  @override
  String premiumSellAbove(String premium) {
    return 'Vendi $premium% sopra il prezzo di mercato';
  }

  @override
  String premiumSellBelow(String premium) {
    return 'Vendi $premium% sotto il mercato';
  }

  @override
  String premiumBuyBelow(String premium) {
    return 'Paghi $premium% meno del mercato';
  }

  @override
  String premiumBuyAbove(String premium) {
    return 'Paghi $premium% in più';
  }

  @override
  String get premiumExactMarket => 'Prezzo di mercato esatto';

  @override
  String get fixedPriceNote =>
      'A prezzo fisso l\'ordine non segue il mercato: l\'importo in sats resta esattamente come lo scrivi.';

  @override
  String get fixedSatsLabelSell => 'Sats che vendi';

  @override
  String get fixedSatsLabelBuy => 'Sats che compri';

  @override
  String get previewHintNoAmount =>
      'Scrivi un importo e vedrai qui come risulta l\'ordine.';

  @override
  String previewSellMarket(String amount, String premium, String active) {
    return 'Vendi BTC per $amount a prezzo di mercato $premium$active';
  }

  @override
  String previewSellMarketExact(String amount, String active) {
    return 'Vendi BTC per $amount a prezzo di mercato$active';
  }

  @override
  String previewBuyMarket(String amount, String premium, String active) {
    return 'Compri BTC per $amount a prezzo di mercato $premium$active';
  }

  @override
  String previewBuyMarketExact(String amount, String active) {
    return 'Compri BTC per $amount a prezzo di mercato$active';
  }

  @override
  String previewSellFixed(String sats, String amount, String active) {
    return 'Vendi $sats per $amount a prezzo fisso$active';
  }

  @override
  String previewBuyFixed(String sats, String amount, String active) {
    return 'Compri $sats per $amount a prezzo fisso$active';
  }

  @override
  String previewActiveSuffix(String hours) {
    return ' · attivo $hours';
  }

  @override
  String get publishOrder => 'Pubblica ordine';

  @override
  String removePaymentMethod(String method) {
    return 'Rimuovi $method';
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
  String get paymentMethodsLabel => 'Metodi di pagamento';

  @override
  String get customPaymentMethodHint => 'Metodo di pagamento personalizzato…';

  @override
  String amountRangeError(String min, String max) {
    return 'L\'importo deve essere compreso tra $min e $max';
  }

  @override
  String get enterAmountTitle => 'Inserisci l\'importo';

  @override
  String minMaxRangeLabel(String min, String max, String currency) {
    return 'Min: $min – Max: $max $currency';
  }

  @override
  String get ratingFailed => 'Valutazione non riuscita. Riprova.';

  @override
  String get submitUppercaseButton => 'INVIA';

  @override
  String selectStarTooltip(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seleziona $countString stelle',
      one: 'Seleziona 1 stella',
    );
    return '$_temp0';
  }

  @override
  String get disputeDetailsTitle => 'Dettagli della disputa';

  @override
  String get disputeIdLabel => 'ID disputa';

  @override
  String disputeReasonLabel(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get solverLabel => 'Mediatore';

  @override
  String get serberoLabel => 'Serbero';

  @override
  String get disputeSerberoAssigned =>
      'Serbero, un assistente automatico, sta aiutando con la tua disputa. Ti farà alcune domande qui e passerà il caso a una persona se necessario.';

  @override
  String get disputeSolverTookOver =>
      'Un mediatore ha preso in carico la tua disputa.';

  @override
  String get disputeScreenTitle => 'Disputa';

  @override
  String get filtersDialogTitle => 'Filtri';

  @override
  String get resetButton => 'Reimposta';

  @override
  String get currencyLabel => 'Valuta';

  @override
  String get ratingLabel => 'Valutazione';

  @override
  String get applyButton => 'Applica';

  @override
  String get successLabel => 'Successo';

  @override
  String get copyButton => 'Copia';

  @override
  String get shareButton => 'Condividi';

  @override
  String sendSatsToAddress(String sats) {
    return 'Invia $sats sats a:';
  }

  @override
  String get changeButton => 'Modifica';

  @override
  String get unableToOpenNotification =>
      'Impossibile aprire i dettagli della notifica.';

  @override
  String get reasonBestPremium => 'Miglior premio';

  @override
  String get reasonMostReputable => 'Più affidabile';

  @override
  String get marketPriceCaption => 'Prezzo di mercato';

  @override
  String get sortNewest => 'Più recenti';

  @override
  String ordersCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ordini',
      one: '1 ordine',
    );
    return '$_temp0';
  }

  @override
  String get sortBestPremium => 'Miglior premio';

  @override
  String get sortBestReputation => 'Miglior reputazione';

  @override
  String get sortSheetTitle => 'Ordina per';

  @override
  String get orderCardPremiumCaption => 'premio';

  @override
  String get orderCardPriceCaption => 'prezzo';

  @override
  String orderFixedAmount(String sats) {
    return 'Importo fisso · per $sats';
  }

  @override
  String get reputationNew => 'Nuovo';

  @override
  String get bottomNavBook => 'Ordini';

  @override
  String get bottomNavTrades => 'Operazioni';

  @override
  String get fabDismissHint => 'Tocca fuori per chiudere';

  @override
  String get addOrderFabLabel => 'Crea ordine';

  @override
  String get ordersEmptyHint =>
      'I nuovi ordini appaiono qui appena vengono pubblicati.';

  @override
  String get ordersEmptyFilteredHint =>
      'Nessun ordine corrisponde ai tuoi filtri.';

  @override
  String get clearFiltersButton => 'Rimuovi filtri';

  @override
  String get hideEarlierEvents => 'Nascondi eventi precedenti';

  @override
  String viewEarlierEvents(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vedi $countString eventi precedenti',
      one: 'Vedi 1 evento precedente',
    );
    return '$_temp0';
  }

  @override
  String get goToTrade => 'Vai all\'operazione';

  @override
  String get disputeWord => 'Disputa';

  @override
  String get tradeWord => 'Operazione';

  @override
  String get notifSectionRecent => 'Recenti';

  @override
  String notificationDeletedSnack(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString notifiche eliminate',
      one: 'Notifica eliminata',
    );
    return '$_temp0';
  }

  @override
  String get notificationDeletedUndo => 'Annulla';

  @override
  String get payingStatus => 'Pagamento in corso…';

  @override
  String get payWithWalletButton => 'Paga con il wallet';

  @override
  String get nwcPayFailedInsufficientBalance =>
      'Il tuo wallet non ha potuto pagare: saldo insufficiente. Paga questa fattura da un altro wallet o annulla l\'operazione.';

  @override
  String get nwcPayFailedQuotaExceeded =>
      'Il tuo wallet non ha potuto pagare: il limite di spesa di questa connessione è esaurito. Paga questa fattura da un altro wallet o annulla l\'operazione.';

  @override
  String get nwcPayFailedRestricted =>
      'Il tuo wallet ha rifiutato questo pagamento: la connessione non è autorizzata a farlo. Paga questa fattura da un altro wallet o annulla l\'operazione.';

  @override
  String get nwcPayFailedPaymentFailed =>
      'Il tuo wallet ha provato a pagare, ma il pagamento non è riuscito. Paga questa fattura da un altro wallet o annulla l\'operazione.';

  @override
  String get nwcPayFailedTimeout =>
      'Il tuo wallet non ha risposto in tempo. Controlla il pagamento lì prima di pagare questa fattura da un altro wallet, oppure annulla l\'operazione.';

  @override
  String get nwcPayFailedOther =>
      'Il tuo wallet non ha confermato questo pagamento. Controllalo lì prima di pagare questa fattura da un altro wallet, oppure annulla l\'operazione.';

  @override
  String get generatingInvoiceNwc => 'Generazione fattura tramite NWC…';

  @override
  String get unableToGenerateInvoice =>
      'Impossibile generare la fattura automaticamente';

  @override
  String get avatarIconLabel => 'Icona avatar';

  @override
  String get disputeDescResolvedBuyerFavour =>
      'Disputa risolta a favore dell\'acquirente';

  @override
  String get disputeDescResolvedYourFavour => 'Disputa risolta a tuo favore';

  @override
  String get disputeDescResolvedSellerFavour =>
      'Disputa risolta a favore del venditore';

  @override
  String get disputeDescCooperativeCancel =>
      'Ordine annullato cooperativamente';

  @override
  String get disputeDescResolved => 'Disputa risolta';

  @override
  String get disputeDescYouOpened => 'Hai aperto questa disputa';

  @override
  String get disputeDescCounterpartOpened =>
      'La controparte ha aperto questa disputa';

  @override
  String get notificationsBellNoUnread =>
      'Notifiche, nessuna notifica non letta';

  @override
  String get notificationsBellBackupActive =>
      'Notifiche, promemoria di backup attivo';

  @override
  String notificationsBellUnread(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifiche, $countString non lette',
      one: 'Notifiche, 1 non letta',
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
      other: '$countString nuovi',
      one: '1 nuovo',
    );
    return '$_temp0';
  }

  @override
  String get bondSlashedViewPolicy => 'Vedi le regole';

  @override
  String get bondSlashedViewTrade => 'Vedi l\'operazione';

  @override
  String bondSlashedTradeNoticeDispute(String sats) {
    return 'Il nodo ha confiscato il tuo deposito di $sats sats in questa disputa.';
  }

  @override
  String bondSlashedTradeNoticeTimeout(String sats) {
    return 'Il nodo ha confiscato il tuo deposito di $sats sats perché un passaggio è scaduto.';
  }

  @override
  String get bondSlashedTitle => 'Deposito confiscato';

  @override
  String bondSlashedMessageTimeout(String amount, String orderId) {
    return 'Il tuo deposito anti-abuso di $amount sats per l\'ordine $orderId è stato confiscato dopo lo scadere del tempo di attesa. Lo stato del tuo ordine è invariato.';
  }

  @override
  String bondSlashedMessageDispute(String amount, String orderId) {
    return 'Il tuo deposito anti-abuso di $amount sats per l\'ordine $orderId è stato confiscato dopo la risoluzione di una disputa. Lo stato del tuo ordine è invariato.';
  }

  @override
  String get bondSlashedCauseTimeout => 'Tempo di attesa scaduto';

  @override
  String get bondSlashedCauseDispute => 'Risoluzione della disputa';

  @override
  String get bondSlashedDetailOrder => 'Ordine';

  @override
  String get bondSlashedDetailAmount => 'Importo del deposito';

  @override
  String get bondSlashedDetailCause => 'Motivo';

  @override
  String get bondSlashedDetailFiat => 'Fiat';

  @override
  String get bondSlashedDetailPaymentMethod => 'Metodo di pagamento';

  @override
  String aboutDaysValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giorni',
      one: '$countString giorno',
    );
    return '$_temp0';
  }

  @override
  String get aboutCashuEscrowSection => 'Custodia Cashu';

  @override
  String get aboutCashuMintUrlLabel => 'Mint';

  @override
  String get aboutCashuLocktimeLabel => 'Blocco della custodia';

  @override
  String get aboutCashuSettlementMarginLabel => 'Margine di liquidazione';

  @override
  String get escrowModeLightning => 'Lightning';

  @override
  String get escrowModeCashu => 'Cashu';

  @override
  String get escrowModeUnknown => 'Non dichiarato';

  @override
  String get settingsEscrowOverrideTitle => 'Backend di custodia (sviluppo)';

  @override
  String get settingsEscrowOverrideSubtitle =>
      'Prova Cashu con un nodo che non lo dichiara ancora. Solo nelle build di debug.';

  @override
  String get settingsForceCashuLabel => 'Forza la custodia Cashu';

  @override
  String get settingsCashuMintOverrideLabel => 'URL mint alternativo';

  @override
  String get settingsCashuMintOverrideApply => 'Applica';

  @override
  String get settingsCashuMintOverrideInvalid =>
      'Non è un URL di mint valido. Usa http o https con un host.';

  @override
  String settingsEscrowEffectiveMode(String mode) {
    return 'Backend effettivo: $mode';
  }

  @override
  String settingsEscrowEffectiveMint(String mint) {
    return 'Mint effettiva: $mint';
  }

  @override
  String get settingsEscrowCashuUnavailable =>
      'Cashu non può funzionare senza una mint: impostane una qui sotto.';

  @override
  String get tradeStatusPayoutPending => 'Pagamento in attesa';

  @override
  String get tradeHeadlinePayoutPending => 'In attesa dei tuoi sats';

  @override
  String get tradeInstructionPayoutPending =>
      'Il venditore ha rilasciato i tuoi sats e Mostro te li invia. Se il pagamento non va a buon fine, puoi aggiungere una nuova fattura Lightning.';

  @override
  String get tradeScreenTitle => 'La tua operazione';

  @override
  String get tradeChipWaiting => 'IN ATTESA';

  @override
  String get tradeChipActive => 'ATTIVA';

  @override
  String get tradeChipYourTurn => 'TOCCA A TE';

  @override
  String get tradeChipDispute => 'DISPUTA';

  @override
  String get tradeChatLockedNote =>
      'Ancora nessuna chat: finché l\'operazione non è attiva, nessuna delle due parti sa chi è l\'altra.';

  @override
  String get tradeChatEncrypted => 'Cifrata end-to-end';

  @override
  String get tradeChatClosed => 'Conversazione chiusa · vedi i messaggi';

  @override
  String get tradeChatWithBuyer => 'Chatta con l\'acquirente';

  @override
  String get tradeChatWithSeller => 'Chatta con il venditore';

  @override
  String get tradeChatWithCounterpart => 'Chatta con la controparte';

  @override
  String tradeChatNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nuovi messaggi',
      one: '1 nuovo messaggio',
    );
    return '$_temp0';
  }

  @override
  String get tradeChatOpen => 'Apri';

  @override
  String get tradeChatClosedAnnouncement =>
      'La conversazione è chiusa. Puoi ancora leggere i suoi messaggi';

  @override
  String get tradeBodyWaitingPaymentBuyer =>
      'Il venditore sta bloccando i sats. Quando saranno bloccati, toccherà a te pagare.';

  @override
  String tradeBodyActiveSeller(String method) {
    return 'Passa i tuoi dati $method nella chat qui sopra.';
  }

  @override
  String tradeBodyActiveBuyer(String method) {
    return 'Tramite $method, con i dati ricevuti in chat. Quando hai inviato, segnalalo qui sotto.';
  }

  @override
  String tradeBodyFiatSentSeller(String method) {
    return 'L\'acquirente ha segnato il pagamento come inviato. Controlla il tuo conto $method prima di rilasciare.';
  }

  @override
  String tradeBodyActiveBuyerStablecoin(String method) {
    return 'Invialo su $method, all\'indirizzo ricevuto in chat: su un\'altra rete può andare perso. Poi incolla l\'ID della transazione in chat (è la tua prova in una disputa) e segnalalo qui sotto.';
  }

  @override
  String tradeBodyActiveSellerStablecoin(String method) {
    return 'Passa il tuo indirizzo $method nella chat qui sopra.';
  }

  @override
  String tradeBodyFiatSentSellerStablecoin(String method) {
    return 'L\'acquirente ha segnato il pagamento come inviato. Prima di rilasciare, verifica che sia arrivato al tuo indirizzo $method, con l\'ID della transazione della chat.';
  }

  @override
  String tradeBodyActiveBuyerBtcPegged(String method) {
    return 'Invialo su $method, all\'indirizzo ricevuto in chat, con una commissione sufficiente a confermare presto: il venditore rilascia solo dopo la conferma. Poi incolla l\'ID della transazione in chat (è la tua prova in una disputa) e segnalalo qui sotto.';
  }

  @override
  String tradeBodyActiveBuyerLiquid(String method) {
    return 'Invialo su $method, all\'indirizzo ricevuto in chat. Poi incolla in chat il link della transazione non oscurato: Liquid nasconde l\'importo, e il link lo mostra al venditore e, in una disputa, al mediatore. Segnalalo qui sotto.';
  }

  @override
  String tradeBodyFiatSentSellerBtcPegged(String method) {
    return 'L\'acquirente ha segnato il pagamento come inviato. Rilascia solo dopo la conferma su $method: verificala con l\'ID della transazione della chat.';
  }

  @override
  String tradeBodyFiatSentSellerLiquid(String method) {
    return 'L\'acquirente ha segnato il pagamento come inviato. Rilascia solo dopo la conferma su $method: verifica l\'importo con il link non oscurato della chat.';
  }

  @override
  String get tradeReleaseIrreversible =>
      'Il rilascio dei sats non si può annullare.';

  @override
  String get tradeTimerYouHave => 'Ti restano';

  @override
  String get tradeTimerTheyHave => 'Gli restano';

  @override
  String get tradeTimerOrderHas => 'Tempo rimasto';

  @override
  String get tradeRoleBuyer => 'Acquirente';

  @override
  String get tradeRoleSeller => 'Venditore';

  @override
  String get tradeFiatSentAction => 'Ho inviato il pagamento';

  @override
  String get tradeCloseAction => 'Chiudi';

  @override
  String get tradeSendRatingAction => 'Invia valutazione';

  @override
  String get tradeCompletedTitle => 'Operazione completata';

  @override
  String tradeRatedCounterpart(String alias, String score) {
    return 'Hai valutato $alias con $score';
  }

  @override
  String get tradeIdLabel => 'ID';

  @override
  String tradeCreatedTodayLabel(String time) {
    return 'creata oggi alle $time';
  }

  @override
  String get releaseSheetTitle => 'Rilasciare i sats?';

  @override
  String get releaseSheetBody =>
      'Non si può annullare. Rilascia solo se il denaro è già sul tuo conto.';

  @override
  String get releaseSheetConfirm => 'Sì, rilascia';

  @override
  String get releaseSheetBack => 'Indietro';

  @override
  String get orderSideChipSell => 'Vendi BTC';

  @override
  String get orderSideChipBuy => 'Compri BTC';

  @override
  String orderDetailMarketPremium(String premium) {
    return 'Prezzo di mercato · $premium di premio';
  }

  @override
  String myOrderWaitingNote(String ago) {
    return 'Pubblicato $ago. Ti avvisiamo appena qualcuno lo prende: puoi chiudere questa schermata.';
  }

  @override
  String get orderStatusTakenWaitingInvoice =>
      'Preso · in attesa della fattura';

  @override
  String get orderStatusTakenWaitingPayment =>
      'Preso · in attesa del pagamento';

  @override
  String get orderDetailCreatedLabel => 'Creato';

  @override
  String get orderDetailIdLabel => 'ID';

  @override
  String paymentMethodsMore(String first, int count) {
    return '$first +$count';
  }

  @override
  String get paymentMethodsSheetTitle => 'Metodi di pagamento';

  @override
  String get cancelOrderSheetTitle => 'Annullare l\'ordine?';

  @override
  String get cancelOrderSheetBody =>
      'Viene rimosso dal libro ordini e non si può annullare.';

  @override
  String get goBackButtonLabel => 'Indietro';

  @override
  String get takeOrderYouPay => 'Paghi';

  @override
  String get takeOrderYouReceive => 'Ricevi';

  @override
  String get takeOrderYouSend => 'Invii';

  @override
  String takeOrderSatsFrom(String sats) {
    return 'da $sats';
  }

  @override
  String takeOrderMarketFooter(String premium) {
    return 'Prezzo di mercato · $premium di premio. La cifra finale si fissa quando lo prendi.';
  }

  @override
  String takeOrderFixedFooterSeller(String sats) {
    return 'Importo fisso · il venditore chiede $sats';
  }

  @override
  String takeOrderFixedFooterBuyer(String sats) {
    return 'Importo fisso · l\'acquirente offre $sats';
  }

  @override
  String get counterpartySeller => 'Venditore';

  @override
  String get counterpartyBuyer => 'Acquirente';

  @override
  String get takeOrderPayWithLabel => 'Paghi con';

  @override
  String get takeOrderPaidWithLabel => 'Ti pagano con';

  @override
  String get takeOrderPublishedLabel => 'Pubblicato';

  @override
  String get takeOrderNoteBuyer =>
      'Quando lo prendi, il venditore blocca i sats in Mostro. Paghi solo quando sono bloccati.';

  @override
  String get takeOrderNoteSeller =>
      'Quando lo prendi, blocchi i sats in Mostro. L\'acquirente paga dopo.';

  @override
  String get takeOrderButton => 'Prendi l\'ordine';

  @override
  String get takeOrderTaking => 'Presa in corso…';

  @override
  String get takeOrderUnavailable => 'Non più disponibile';

  @override
  String get takeOrderFailed => 'Impossibile prendere l\'ordine. Riprova.';

  @override
  String get takeOrderClosed => 'Chiusa';

  @override
  String get easterEggWhitepaper =>
      '31 ottobre 2008: nove pagine, il permesso di nessuno. Buon Halloween.';

  @override
  String get easterEggGenesis =>
      'The Times 03/Jan/2009 Chancellor on brink of second bailout for banks';

  @override
  String get easterEggPizzaDay =>
      '22 maggio 2010: 10.000 BTC per due pizze. Speriamo fossero buone.';

  @override
  String get easterEggAdvent =>
      'L\'albero è pronto e il libro degli ordini resta aperto. Natale è in arrivo!';

  @override
  String get easterEggChristmas =>
      'Buon Natale! Da pari a pari, da Mostro per te.';

  @override
  String get easterEggChristmastide =>
      'Buone feste! Tra Natale e Capodanno il libro degli ordini resta aperto.';

  @override
  String get easterEggNewYear =>
      'Felice anno nuovo! Un altro anno di scambi senza il permesso di nessuno.';

  @override
  String get settingsGroupApp => 'Applicazione';

  @override
  String get settingsGroupPayments => 'Pagamenti';

  @override
  String get settingsGroupNetwork => 'Rete';

  @override
  String get settingsGroupHelp => 'Aiuto';

  @override
  String get fiatCurrencySettingTitle => 'Valuta fiat';

  @override
  String notificationsEnabledOfTotal(int count, int total) {
    return '$count su $total';
  }

  @override
  String get notificationsAllOff => 'Disattivate';

  @override
  String get lightningAddressUnset => 'Non impostato';

  @override
  String get nwcWalletNotConnected => 'Non connesso';

  @override
  String relaysConnectedOfTotal(int connected, int total) {
    return '$connected su $total connessi';
  }

  @override
  String get relaysSummaryHealthy => 'Ricevi ordini e messaggi normalmente';

  @override
  String get relaysSummaryAtRisk => 'Potresti non vedere più i nuovi ordini';

  @override
  String get relayStatusConnected => 'Connesso';

  @override
  String get relayStatusOffline => 'Nessuna connessione';

  @override
  String get addRelayButtonLabel => 'Aggiungi relay';

  @override
  String get relaysFootnote =>
      'I relay trasportano i tuoi ordini e messaggi. Con meno di due connessi potresti non vedere più i nuovi ordini.';

  @override
  String get lastRelayBlockedMessage =>
      'Mantieni almeno un relay attivo: senza relay non puoi vedere né pubblicare ordini.';

  @override
  String get nwcExplainerTitle => 'Connetti il tuo wallet';

  @override
  String get nwcExplainerSubtitle => 'Con Nostr Wallet Connect';

  @override
  String get nwcExplainerBody =>
      'Mostro incasserà e pagherà le fatture delle tue operazioni da questo wallet, senza che tu debba copiare fatture a mano.';

  @override
  String get nwcUriFieldLabel => 'URI di connessione';

  @override
  String get nwcUriPlaceholder => 'nostr+walletconnect://…';

  @override
  String get nwcStorageFootnote =>
      'L\'URI è salvato solo su questo dispositivo e non viene mai pubblicato su Nostr.';

  @override
  String get walletConnectedMessage => 'Wallet connesso';

  @override
  String get nwcConnectedStatus => 'Connesso';

  @override
  String nwcBalanceSats(String sats) {
    return '$sats sats';
  }

  @override
  String get notificationsSystemDenied =>
      'Le notifiche sono disattivate nelle impostazioni di sistema.';

  @override
  String get openSystemSettingsAction => 'Apri impostazioni';

  @override
  String get notificationsPermissionNotAsked =>
      'Questo browser non è ancora autorizzato a mostrare notifiche.';

  @override
  String get allowNotificationsAction => 'Consenti le notifiche';

  @override
  String get notificationsPrivacyFootnote =>
      'Le notifiche non includono importi né controparti. Un push passa dai server di Google o di Apple e dice solo che c\'è qualcosa da vedere.';

  @override
  String get pushMasterToggleTitle => 'Notifiche push';

  @override
  String get pushMasterToggleSubtitle =>
      'Risveglia l\'app quando arriva un aggiornamento di un\'operazione o un messaggio. La notifica in sé non contiene nulla.';

  @override
  String get pushWebStopsWithTab =>
      'Si ferma tra 30 e 48 h dopo l\'ultima volta che questa scheda ha aperto Mostro';

  @override
  String get pushStatusOff => 'Disattivate: nulla è registrato sul server push';

  @override
  String pushStatusCleanupPending(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Disattivate — $countString registrazioni push ancora da rimuovere',
      one: 'Disattivate — 1 registrazione push ancora da rimuovere',
    );
    return '$_temp0';
  }

  @override
  String get pushStatusNoToken =>
      'In attesa del token push di questo dispositivo';

  @override
  String get pushStatusIdle =>
      'Attivate: nessuna operazione aperta da registrare';

  @override
  String pushStatusRegistered(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Registrato per $countString operazioni',
      one: 'Registrato per 1 operazione',
    );
    return '$_temp0';
  }

  @override
  String pushStatusLastRegistered(String ago) {
    return 'ultima registrazione $ago';
  }

  @override
  String get pushStatusUnreachable =>
      'Server push irraggiungibile: nuovo tentativo in corso';

  @override
  String get pushStatusNodeRefused =>
      'Questo nodo Mostro non è accettato dal server push';

  @override
  String get pushStatusRateLimited =>
      'Limite di richieste push raggiunto: nuovo tentativo a breve';

  @override
  String get pushUnsupportedPlatform =>
      'Le notifiche push non sono disponibili su questa piattaforma';

  @override
  String get pushToggleSaveFailed => 'Impossibile modificare le notifiche push';

  @override
  String get pushNewMessageBody => 'Hai un nuovo messaggio';

  @override
  String get notificationPrefSaveFailed => 'Impossibile salvare la preferenza';

  @override
  String get logsScreenTitle => 'Registri';

  @override
  String get logFilterAll => 'Tutti';

  @override
  String get logFilterRelays => 'Relay';

  @override
  String get logFilterOrders => 'Ordini';

  @override
  String get logFilterPayments => 'Pagamenti';

  @override
  String get verboseLoggingTitle => 'Registro dettagliato';

  @override
  String get verboseLoggingSubtitle => 'Più dettaglio, più consumo';

  @override
  String get newLogsChipLabel => 'Nuovi registri';

  @override
  String get noLogsForFilter => 'Nessuna voce per questo filtro';

  @override
  String get aboutAppSection => 'Applicazione';

  @override
  String get aboutSourceCodeLabel => 'Codice sorgente';

  @override
  String get aboutUserGuideLabel => 'Guida utente';

  @override
  String get aboutTechnicalDocsLabel => 'Documentazione tecnica';

  @override
  String get aboutLanguageSpanish => 'Spagnolo';

  @override
  String get aboutLanguageEnglish => 'Inglese';

  @override
  String get aboutConnectedNodeTitle => 'Nodo connesso';

  @override
  String get aboutMinOrderCell => 'Ordine minimo';

  @override
  String get aboutMaxOrderCell => 'Ordine massimo';

  @override
  String get aboutFeeCell => 'Commissione';

  @override
  String aboutFeeValue(String value) {
    return '$value%';
  }

  @override
  String get aboutNodeDepositNone => 'No';

  @override
  String aboutNodeDepositFloor(String amount) {
    return 'min. $amount sats';
  }

  @override
  String get aboutDepositCell => 'Deposito';

  @override
  String get aboutCurrenciesCell => 'Valute';

  @override
  String get aboutOrderExpiryCell => 'Scadenza';

  @override
  String get aboutNodeTechnicalDataRow => 'Dati tecnici del nodo';

  @override
  String aboutFieldCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString campi',
      one: '$countString campo',
    );
    return '$_temp0';
  }

  @override
  String get aboutTechnicalDataTitle => 'Dati tecnici';

  @override
  String get aboutPublicKeyLabel => 'Chiave pubblica';

  @override
  String get aboutOrderExpiryLabel => 'Scadenza ordine';

  @override
  String get aboutWaitingTimeoutLabel => 'Timeout di attesa';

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
  String get aboutNodePublicKeyLabel => 'Chiave pubblica del nodo';

  @override
  String get aboutNodeUriLabel => 'URI del nodo';

  @override
  String get aboutCommitLabel => 'Commit';

  @override
  String get aboutChainNetworkLabel => 'Catena e rete';

  @override
  String get aboutTechnicalFootnote =>
      'Questi dati identificano il nodo con cui fai trading. Utili per l\'assistenza o per verificarlo prima di inviare fondi.';

  @override
  String get aboutCopyAllData => 'Copia tutti i dati';

  @override
  String get tradesGroupNeedsAction => 'Richiedono un\'azione';

  @override
  String get tradesGroupInProgress => 'In corso';

  @override
  String get tradesGroupClosed => 'Chiuse';

  @override
  String get tradesDirectionSell => 'Vendi';

  @override
  String get tradesDirectionBondClaim => 'Richiesta sul deposito';

  @override
  String get tradesDirectionBuy => 'Compri';

  @override
  String tradesCounterpartyTo(String handle) {
    return 'a $handle';
  }

  @override
  String tradesCounterpartyFrom(String handle) {
    return 'da $handle';
  }

  @override
  String get tradeListChipYourTurn => 'Tocca a te';

  @override
  String get tradeListChipPublished => 'Pubblicata';

  @override
  String get tradeListChipInProgress => 'In corso';

  @override
  String get tradeListChipWaitingInvoice => 'In attesa di fattura';

  @override
  String get tradeListChipWaitingPayment => 'In attesa di pagamento';

  @override
  String get tradeListChipWaitingSats => 'In attesa dei sats';

  @override
  String get tradeListChipDispute => 'In disputa';

  @override
  String get tradeListChipCompleted => 'Completata';

  @override
  String get tradeListChipCancelled => 'Annullata';

  @override
  String get tradeListChipExpired => 'Scaduta';

  @override
  String get tradeVerbAddInvoice => 'Aggiungi fattura';

  @override
  String get tradeVerbPayBond => 'Paga il deposito';

  @override
  String get tradeHeadlineWaitingBond =>
      'Blocca il tuo deposito per continuare';

  @override
  String get tradeInstructionWaitingBond =>
      'Paga il deposito per assicurarti questo ordine. Fino ad allora resta aperto, e lo ottiene chi paga per primo il proprio deposito. Il deposito viene bloccato, non speso: viene sbloccato quando l\'operazione termina o viene annullata, e puoi perderlo solo se salti la scadenza di un passaggio o perdi una disputa.';

  @override
  String get tradeInstructionWaitingMakerBond =>
      'Paga il deposito per pubblicare il tuo ordine. Fino ad allora nessuno lo vede. Il deposito viene bloccato, non speso: viene sbloccato quando l\'ordine termina o viene annullato, e puoi perderlo solo se salti la scadenza di un passaggio o perdi una disputa.';

  @override
  String get takeOrderBondNotice =>
      'Questo nodo chiede a chi prende l\'ordine di bloccare prima un deposito rimborsabile; torna quando l\'operazione finisce onestamente.';

  @override
  String takeOrderBondNoticeEstimate(String sats) {
    return 'Questo nodo chiede a chi prende l\'ordine di bloccare prima un deposito rimborsabile di ≈ $sats sats; torna quando l\'operazione finisce onestamente.';
  }

  @override
  String get tradeVerbPayInvoice => 'Paga fattura';

  @override
  String get tradeVerbSendPayment => 'Invia pagamento';

  @override
  String get tradeVerbReleaseSats => 'Rilascia sats';

  @override
  String get tradeVerbRate => 'Valuta';

  @override
  String get tradeListFilterAll => 'Tutte';

  @override
  String get tradeListFilterActive => 'Attive';

  @override
  String get tradeListFilterCompleted => 'Completate';

  @override
  String get tradeListFilterCancelled => 'Annullate';

  @override
  String get tradeListFilterTitle => 'Mostra operazioni';

  @override
  String get relativeTimeNow => 'ora';

  @override
  String relativeTimeMinutes(int count) {
    return '$count min fa';
  }

  @override
  String relativeTimeHours(int count) {
    return '$count h fa';
  }

  @override
  String get relativeTimeYesterday => 'ieri';

  @override
  String satsFigureEstimate(String sats) {
    return '≈ $sats sats';
  }

  @override
  String satsFigureExact(String sats) {
    return '$sats sats';
  }

  @override
  String get chatGroupActive => 'Operazioni attive';

  @override
  String chatContextSellActive(String amount, String currency) {
    return 'Vendi $amount $currency';
  }

  @override
  String chatContextBuyActive(String amount, String currency) {
    return 'Compri $amount $currency';
  }

  @override
  String chatContextSellClosed(String amount, String currency) {
    return 'Hai venduto $amount $currency';
  }

  @override
  String chatContextBuyClosed(String amount, String currency) {
    return 'Hai comprato $amount $currency';
  }

  @override
  String get chatTurnAddInvoice => 'tocca a te aggiungere la fattura';

  @override
  String get chatTurnPayBond => 'tocca a te pagare il deposito';

  @override
  String get chatTurnPayInvoice => 'tocca a te pagare la fattura';

  @override
  String get chatTurnSendPayment => 'tocca a te pagare';

  @override
  String get chatTurnRelease => 'tocca a te rilasciare';

  @override
  String get chatTurnRate => 'tocca a te valutare';

  @override
  String get chatYouLabel => 'Tu:';

  @override
  String get chatListFootnote =>
      'Ogni conversazione appartiene a un\'operazione ed è cifrata end-to-end. Terminata l\'operazione, resta qui da consultare.';

  @override
  String get chatListEmptyTitle => 'Nessuna conversazione per ora';

  @override
  String get chatListEmptyBody =>
      'La chat si apre quando un\'operazione diventa attiva.';

  @override
  String get chatClosedNotice =>
      'L\'operazione è terminata. La conversazione resta qui da consultare.';

  @override
  String disputeOpenedByYou(String time) {
    return 'L\'hai aperta $time';
  }

  @override
  String disputeOpenedByPeer(String time) {
    return 'L\'ha aperta la controparte $time';
  }

  @override
  String get invoiceReceiveTitle => 'Ricevi i tuoi sats';

  @override
  String get invoiceLockTitle => 'Blocca i tuoi sats';

  @override
  String get bondTitle => 'Deposito anti-abuso';

  @override
  String get bondRefundableLabel => 'Deposito rimborsabile';

  @override
  String get bondComesBack => 'torna a te al completamento';

  @override
  String bondFiatComesBack(String fiat) {
    return '≈ $fiat · torna a te al completamento';
  }

  @override
  String bondPaySemantics(String sats) {
    return 'Deposito rimborsabile di $sats sats';
  }

  @override
  String bondReleasesIn(String time) {
    return 'L\'ordine viene liberato se non paghi entro $time';
  }

  @override
  String bondRowHeld(String bold) {
    return 'I sats restano $bold, non vengono spesi';
  }

  @override
  String get bondRowHeldBold => 'trattenuti nel tuo wallet';

  @override
  String bondRowReleased(String bold) {
    return 'Se l\'operazione finisce bene, $bold';
  }

  @override
  String get bondRowReleasedBold => 'viene liberato da solo';

  @override
  String bondRowLost(String bold) {
    return 'Lo perdi solo se c\'è una disputa e $bold';
  }

  @override
  String bondRowLostTimeout(String bold) {
    return 'Lo perdi se lasci scadere un passaggio, o se c\'è una disputa e $bold';
  }

  @override
  String get bondRowLostBold => 'la perdi';

  @override
  String get bondWhyTitle => 'Perché Mostro chiede un deposito';

  @override
  String get bondWhyCustody =>
      'Mostro non custodisce fondi, quindi non può penalizzare chi abbandona un\'operazione; il deposito fa quel lavoro e protegge tutti gli utenti dai truffatori.';

  @override
  String get bondWhyHold =>
      'Il tuo wallet trattiene i sats senza inviarli; al completamento dell\'operazione, vengono liberati da soli.';

  @override
  String get bondWhyDispute =>
      'Se apri una disputa e vinci, lo recuperi comunque. Viene addebitato solo quando perdi una disputa.';

  @override
  String get bondWhyDisputeTimeout =>
      'Se apri una disputa e vinci, lo recuperi comunque. Viene addebitato solo quando perdi una disputa o lasci scadere un passaggio.';

  @override
  String get bondReadDocs => 'Leggi la documentazione';

  @override
  String get bondContextOrder => 'Ordine';

  @override
  String bondContextBuy(String fiat) {
    return 'Compri $fiat';
  }

  @override
  String bondContextSell(String fiat) {
    return 'Vendi $fiat';
  }

  @override
  String get bondContextEquals => 'Il deposito equivale a';

  @override
  String bondContextPercent(String pct) {
    return '$pct % dell\'importo';
  }

  @override
  String get bondDontPublish => 'Non pubblicare l\'ordine';

  @override
  String get bondAbandoned =>
      'Ordine scartato. Non è stato pubblicato nulla e non è stato addebitato nulla.';

  @override
  String bondPublishesIn(String time) {
    return 'Non ancora pubblicato: l\'ordine viene scartato se non paghi entro $time';
  }

  @override
  String get bondInvoiceMissingMaker =>
      'Questo dispositivo non ha una copia della fattura del deposito e il nodo non la rinvia per un ordine che hai creato. Scarta l\'ordine e crealo di nuovo.';

  @override
  String get bondExpiredBodyMaker =>
      'Non è stato pagato in tempo: l\'ordine non è mai stato pubblicato e nessun sat ha lasciato il tuo wallet.';

  @override
  String get bondExpiredNoticeMaker =>
      'La fattura del deposito è scaduta; l\'ordine non è stato pubblicato';

  @override
  String get orderStatusWaitingBond =>
      'In attesa del tuo deposito — non ancora pubblicato';

  @override
  String get bondAlreadyLocked =>
      'Il tuo deposito è già stato pagato, quindi l\'ordine è pubblicato. Annullalo dalla schermata dell\'ordine.';

  @override
  String get bondCancelRefusedTitle => 'Il nodo non ha annullato il deposito';

  @override
  String get bondCancelRefusedBody =>
      'Questo nodo Mostro potrebbe non permettere ancora di annullare un deposito non pagato, oppure il tuo deposito è appena stato pagato. Se non l\'hai pagato, puoi rimuovere l\'ordine da questo dispositivo. Se la fattura viene pagata più tardi, l\'ordine verrà comunque pubblicato.';

  @override
  String get bondRemoveFromDevice => 'Rimuovi da questo dispositivo';

  @override
  String get bondLeaveMakerTitle => 'Non pubblicare questo ordine?';

  @override
  String get bondLeaveMakerBody =>
      'L\'ordine non viene pubblicato e la sua fattura di deposito viene annullata.';

  @override
  String get bondLeaveTakerTitle => 'Non prendere questo ordine?';

  @override
  String get bondLeaveTakerBody =>
      'L\'ordine resta nel libro ordini per gli altri e la fattura di deposito viene annullata.';

  @override
  String get bondKeepWaiting => 'Continua ad aspettare';

  @override
  String createOrderBondNoticeEstimate(String sats) {
    return 'Questo nodo ti chiede di bloccare un deposito rimborsabile di ≈ $sats sats prima di pubblicare l\'ordine; torna quando l\'operazione finisce onestamente.';
  }

  @override
  String get createOrderBondNotice =>
      'Questo nodo ti chiede di bloccare un deposito rimborsabile prima di pubblicare l\'ordine; torna quando l\'operazione finisce onestamente.';

  @override
  String get bondClaimTitle => 'Reclama la tua parte';

  @override
  String get bondClaimShareLabel => 'La tua parte';

  @override
  String bondClaimShareSemantics(String sats) {
    return 'Parte di $sats sats da reclamare';
  }

  @override
  String bondClaimContext(String context) {
    return 'Dall\'operazione di $context';
  }

  @override
  String bondClaimDeadline(String date) {
    return 'Reclama entro il $date';
  }

  @override
  String get bondClaimExplainer =>
      'Il deposito della controparte è stato confiscato a tuo favore. Aggiungi una fattura per esattamente questo importo e il nodo te lo paga.';

  @override
  String get bondClaimFieldLabel => 'Fattura Lightning';

  @override
  String get bondClaimFieldHint => 'lnbc… per esattamente la parte';

  @override
  String get bondClaimSubmit => 'Invia fattura';

  @override
  String get bondClaimSent => 'Fattura inviata al nodo';

  @override
  String get bondClaimSubmittedTitle => 'Fattura inviata';

  @override
  String get bondClaimSubmittedBody => 'In attesa che il nodo la confermi.';

  @override
  String get bondClaimAcknowledgedTitle => 'Pagamento in corso';

  @override
  String get bondClaimAcknowledgedBody =>
      'Il nodo ha accettato la tua fattura e la sta pagando. Se non riesce a instradarla, te ne chiederà una nuova.';

  @override
  String get bondClaimCompletedTitle => 'Pagato';

  @override
  String bondClaimCompletedBody(String sats) {
    return '$sats sats sono arrivati nel tuo wallet.';
  }

  @override
  String get bondClaimExpiredTitle => 'La finestra per reclamare è finita';

  @override
  String bondClaimExpiredBody(String date) {
    return 'Si è chiusa il $date. La parte non può più essere reclamata.';
  }

  @override
  String get bondClaimMissing => 'Nessuna richiesta trovata per questo ordine.';

  @override
  String get bondClaimErrorAmount =>
      'La fattura deve essere per esattamente la parte indicata.';

  @override
  String get bondClaimErrorExpired =>
      'La finestra per reclamare è finita; la parte non può più essere reclamata.';

  @override
  String get bondClaimErrorRejected =>
      'Il nodo non ha accettato la fattura. Provane un\'altra.';

  @override
  String get bondClaimErrorNotClaimable =>
      'Questa richiesta non accetta una fattura in questo momento.';

  @override
  String get bondClaimErrorNoKey =>
      'Questo dispositivo non ha la chiave di quell\'operazione, quindi non può reclamare la parte.';

  @override
  String get tradeVerbClaimPayout => 'Reclama il pagamento';

  @override
  String get chatTurnClaimPayout => 'tocca a te reclamare il pagamento';

  @override
  String get tradeBadgePayoutPending => 'Pagamento in sospeso';

  @override
  String get tradeBadgePayoutInProgress => 'Pagamento in corso';

  @override
  String get tradeBadgePayoutPaid => 'Pagamento ricevuto';

  @override
  String bondBannerPendingTitle(String sats) {
    return '$sats sats sono pronti a tornare a te';
  }

  @override
  String bondBannerPendingBody(String sats) {
    return 'Il deposito della controparte è stato confiscato a tuo favore. Aggiungi una fattura Lightning per $sats sats per reclamarlo.';
  }

  @override
  String get bondBannerAddInvoice => 'Aggiungi fattura di pagamento';

  @override
  String get bondBannerView => 'Vedi richiesta';

  @override
  String get bondBannerInProgressTitle => 'Pagamento in corso';

  @override
  String bondBannerInProgressBody(String sats) {
    return 'Il nodo sta pagando la tua parte di $sats sats.';
  }

  @override
  String get bondBannerPaidTitle => 'Pagamento ricevuto';

  @override
  String bondBannerPaidBody(String sats, String date) {
    return '$sats sats ti sono stati pagati il $date.';
  }

  @override
  String bondBannerExpired(String date) {
    return 'La richiesta sul deposito della controparte si è chiusa il $date.';
  }

  @override
  String get bondClaimNewTitle => 'Pagamento del deposito da reclamare';

  @override
  String bondClaimNewMessage(String sats) {
    return 'Puoi reclamare $sats sats da un deposito confiscato. Aggiungi una fattura Lightning per riceverli.';
  }

  @override
  String get bondClaimPaidTitle => 'Pagamento del deposito ricevuto';

  @override
  String bondClaimPaidMessage(String sats) {
    return 'Pagamento del deposito di $sats sats ricevuto.';
  }

  @override
  String get bondDontTake => 'Non prendere l\'ordine';

  @override
  String get bondLockedNowEscrow =>
      'Deposito bloccato. Ora blocca l\'importo dell\'operazione.';

  @override
  String get bondLostRace =>
      'Un altro utente ha preso questo ordine prima che il tuo deposito fosse pagato';

  @override
  String get bondMakerCanceled => 'Il creatore ha annullato questo ordine';

  @override
  String get bondExpiredNotice =>
      'La fattura del deposito è scaduta; l\'ordine è tornato nel libro ordini';

  @override
  String get bondExpiredTitle => 'La fattura del deposito è scaduta';

  @override
  String get bondExpiredBody =>
      'Non è stata pagata in tempo: l\'ordine è tornato nel libro ordini e nessun sat ha lasciato il tuo wallet.';

  @override
  String get bondInvoiceMissing =>
      'Questo dispositivo non ha una copia della fattura del deposito. Richiedila al nodo per continuare a prendere l\'ordine.';

  @override
  String get bondRequestAgain => 'Richiedi di nuovo la fattura';

  @override
  String get bondRequestFailed =>
      'Il nodo non ha reinviato la fattura del deposito';

  @override
  String get invoiceYouReceiveLabel => 'Riceverai';

  @override
  String get invoiceToPayLabel => 'Da pagare';

  @override
  String invoiceReceiveSemantics(String sats) {
    return '$sats satoshi da ricevere';
  }

  @override
  String invoicePaySemantics(String sats) {
    return '$sats satoshi da pagare';
  }

  @override
  String invoiceFeeIncluded(String sats) {
    return 'Include $sats sats di commissione Mostro';
  }

  @override
  String invoiceTimeToSend(String time) {
    return 'Hai $time per inviarla';
  }

  @override
  String invoiceExpiresIn(String time) {
    return 'La fattura scade tra $time';
  }

  @override
  String get invoiceFieldHint => 'lnbc… o utente@dominio';

  @override
  String get invoiceFieldPromptLabel => 'Incolla qui la tua fattura';

  @override
  String get invoiceFieldFilledLabel => 'Fattura Lightning';

  @override
  String get invoiceFieldAddressLabel => 'Indirizzo Lightning';

  @override
  String get invoiceScanButton => 'Scansiona';

  @override
  String get invoiceReplaceButton => 'Sostituisci';

  @override
  String get invoiceFieldSemantics =>
      'Fattura o indirizzo Lightning, obbligatorio';

  @override
  String invoiceFilledSemantics(String sats) {
    return 'Fattura Lightning da $sats sats';
  }

  @override
  String get invoiceValidAddress =>
      'Indirizzo valido · la fattura verrà richiesta all\'invio';

  @override
  String invoiceValidInvoice(String sats) {
    return 'Fattura valida · $sats sats';
  }

  @override
  String invoiceErrorWrongAmount(String actual, String expected) {
    return 'La fattura è di $actual sats, devono essere $expected';
  }

  @override
  String get invoiceErrorExpired => 'La fattura è già scaduta';

  @override
  String invoiceErrorExpiresTooSoon(String minutes) {
    return 'La fattura scade tra meno di $minutes minuti, il nodo ha bisogno di più tempo per pagarla';
  }

  @override
  String get invoiceErrorMalformed =>
      'Questa fattura è incompleta o copiata male';

  @override
  String get invoiceErrorUnrecognized =>
      'Non è una fattura (lnbc…) né un indirizzo Lightning (utente@dominio)';

  @override
  String get invoiceSellerLabel => 'Venditore';

  @override
  String get invoiceBuyerLabel => 'Acquirente';

  @override
  String get invoiceYouPayLabel => 'Paghi';

  @override
  String get invoiceYouGetLabel => 'Ricevi';

  @override
  String get invoiceSendButton => 'Invia fattura';

  @override
  String get invoiceCancelTrade => 'Annulla operazione';

  @override
  String get invoiceOpenWallet => 'Apri nel mio wallet';

  @override
  String get invoiceHoldNote =>
      'I sats restano trattenuti: non lasciano il tuo wallet finché non confermi il pagamento dell\'acquirente.';

  @override
  String invoiceQrSemantics(String invoice) {
    return 'Codice QR della fattura Lightning: $invoice';
  }

  @override
  String get invoiceBackToBook => 'Torna al libro ordini';

  @override
  String get invoiceStepElapsed =>
      'Il tempo è scaduto. Mostro chiuderà a breve questo passaggio se non viene completato.';

  @override
  String get stepElapsedBackToBook =>
      'Il tempo è scaduto. Se non viene completato, Mostro riporterà a breve l\'ordine nel libro ordini.';

  @override
  String get stepElapsedCancelled =>
      'Il tempo è scaduto. Se non viene completato, Mostro annullerà a breve l\'ordine.';

  @override
  String invoiceErrorWrongNetwork(String invoice, String node) {
    return 'La fattura è per $invoice, il nodo usa $node';
  }

  @override
  String invoiceCountdownHours(String hours, String minutes) {
    return '$hours h $minutes';
  }

  @override
  String get countdownExpiresInLabel => 'Scade tra';

  @override
  String get bondPayWithinLabel => 'Paga entro';

  @override
  String get tradeCardWaitingBuyerInvoiceTitle =>
      'In attesa della fattura dell\'acquirente';

  @override
  String get tradeCardWaitingBuyerInvoiceMessage =>
      'L\'operazione prosegue quando l\'acquirente aggiunge una fattura Lightning.';

  @override
  String get tradeCardWaitingPaymentTitle =>
      'In attesa del pagamento del venditore';

  @override
  String get tradeCardWaitingPaymentMessage =>
      'L\'operazione prosegue quando il venditore blocca i sats.';

  @override
  String get tradeCardWaitingTakerBondTitle =>
      'Pagamento del deposito in sospeso';

  @override
  String get tradeCardWaitingTakerBondMessage =>
      'L\'operazione prosegue quando il deposito è pagato.';

  @override
  String get tradeCardActiveTitle => 'Operazione attiva';

  @override
  String get tradeCardActiveMessage =>
      'I sats sono bloccati. L\'acquirente può ora inviare il pagamento.';

  @override
  String get tradeCardFiatSentTitle => 'Pagamento segnato come inviato';

  @override
  String get tradeCardFiatSentMessage =>
      'L\'acquirente ha segnato il pagamento come inviato.';

  @override
  String get tradeCardSettledHoldInvoiceTitle => 'Sats rilasciati';

  @override
  String get tradeCardSettledHoldInvoiceMessage =>
      'Il venditore ha rilasciato i sats. Il pagamento all\'acquirente è in arrivo.';

  @override
  String get tradeCardSuccessTitle => 'Operazione completata';

  @override
  String get tradeCardSuccessMessage =>
      'L\'operazione si è conclusa con successo.';

  @override
  String get tradeCardCanceledTitle => 'Operazione annullata';

  @override
  String get tradeCardCanceledMessage => 'L\'operazione è stata annullata.';

  @override
  String get tradeCardExpiredTitle => 'Ordine scaduto';

  @override
  String get tradeCardExpiredMessage =>
      'L\'ordine è scaduto prima che l\'operazione potesse proseguire.';

  @override
  String get tradeCardCooperativelyCanceledTitle =>
      'Operazione annullata di comune accordo';

  @override
  String get tradeCardCooperativelyCanceledMessage =>
      'Entrambe le parti hanno accettato di annullare l\'operazione.';

  @override
  String get tradeCardDisputeTitle => 'Disputa aperta';

  @override
  String get tradeCardDisputeMessage =>
      'È stata aperta una disputa su questa operazione.';

  @override
  String get tradeCardCanceledByAdminTitle => 'Annullato dal mediatore';

  @override
  String get tradeCardCanceledByAdminMessage =>
      'Il mediatore della disputa ha annullato l\'operazione.';

  @override
  String get tradeCardSettledByAdminTitle => 'Risolto dal mediatore';

  @override
  String get tradeCardSettledByAdminMessage =>
      'Il mediatore della disputa ha rilasciato i sats all\'acquirente.';

  @override
  String get tradeCardCompletedByAdminTitle => 'Completato dal mediatore';

  @override
  String get tradeCardCompletedByAdminMessage =>
      'Il mediatore della disputa ha completato l\'operazione.';

  @override
  String get tradeCardUpdatedTitle => 'Operazione aggiornata';

  @override
  String get tradeCardUpdatedMessage =>
      'Lo stato di questa operazione è cambiato.';

  @override
  String get tradeCardCanceledByMakerMessage =>
      'Il creatore ha annullato l\'ordine.';

  @override
  String get tradeCardCanceledBondLostRaceMessage =>
      'Un altro utente ha preso questo ordine prima che il deposito fosse pagato.';

  @override
  String get tradeCardCanceledBondExpiredMessage =>
      'La fattura del deposito è scaduta senza essere pagata.';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerTitle =>
      'Aggiungi la tua fattura';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerMessage =>
      'Aggiungi una fattura Lightning per ricevere i sats. L\'operazione prosegue appena lo fai.';

  @override
  String get tradeCardWaitingPaymentSellerTitle => 'Blocca i sats';

  @override
  String get tradeCardWaitingPaymentSellerMessage =>
      'L\'operazione prosegue appena sono in custodia.';

  @override
  String get tradeCardActiveBuyerMessage =>
      'I sats sono bloccati. Ora puoi inviare il pagamento.';

  @override
  String get tradeCardActiveSellerMessage =>
      'I tuoi sats sono bloccati. L\'acquirente può ora inviare il pagamento.';

  @override
  String get tradeCardFiatSentBuyerMessage =>
      'Hai segnato il pagamento come inviato. Il venditore lo verifica e rilascia i sats.';

  @override
  String get tradeCardFiatSentSellerMessage =>
      'L\'acquirente ha segnato il pagamento come inviato. Verifica che sia arrivato prima di rilasciare i sats.';

  @override
  String get tradeCardSettledHoldInvoiceBuyerMessage =>
      'Il venditore ha rilasciato i sats. Il tuo pagamento è in arrivo.';

  @override
  String get tradeCardSettledHoldInvoiceSellerMessage =>
      'Hai rilasciato i sats. Il pagamento all\'acquirente è in arrivo.';

  @override
  String get tradeCardSettledByAdminBuyerMessage =>
      'Il mediatore della disputa ti ha rilasciato i sats.';

  @override
  String get chatCardTitle => 'Nuovi messaggi';

  @override
  String get chatCardSolverTitle => 'Messaggi dal mediatore';

  @override
  String chatCardMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nuovi messaggi dalla tua controparte',
      one: '1 nuovo messaggio dalla tua controparte',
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
      other: '$countString nuovi messaggi dal mediatore della disputa',
      one: '1 nuovo messaggio dal mediatore della disputa',
    );
    return '$_temp0';
  }

  @override
  String get invalidTradeIndexError =>
      'Il tuo account non è sincronizzato con questo nodo Mostro, che ha quindi rifiutato l\'ordine. Riprova tra un momento';

  @override
  String get invalidFiatCurrencyError =>
      'Questo nodo Mostro non accetta questa valuta, quindi ha rifiutato l\'ordine. Scegli un\'altra valuta';

  @override
  String get recoveringTradesMessage =>
      'Account importato. Recupero delle tue operazioni da Mostro…';

  @override
  String recoveredTradesMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Account importato. $countString operazioni recuperate',
      one: 'Account importato. 1 operazione recuperata',
      zero: 'Account importato. Non avevi operazioni in corso',
    );
    return '$_temp0';
  }

  @override
  String get recoverTradesFailedMessage =>
      'Account importato, ma Mostro non ha risposto: le tue operazioni in corso non sono state recuperate';

  @override
  String get paymentMethodsChosenLabel => 'Selezionati';

  @override
  String paymentMethodsSelectedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString metodi selezionati',
      one: '1 metodo selezionato',
      zero: 'Seleziona almeno un metodo',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodsConfirm => 'Conferma metodi';

  @override
  String get paymentMethodAddCustom => 'Aggiungi metodo personalizzato';

  @override
  String get paymentMethodsDiscardTitle => 'Vuoi annullare le modifiche?';

  @override
  String get paymentMethodsDiscardConfirm => 'Annulla modifiche';

  @override
  String get paymentMethodsKeepEditing => 'Continua a modificare';

  @override
  String get fundsAtRiskTitle => 'Questo utente ha ancora sats in gioco';

  @override
  String get fundsAtRiskBody =>
      'Se continui, le chiavi di questo utente vengono sostituite e nulla di quanto elencato qui potrà essere concluso né recuperato da questo dispositivo. Non è consigliato: puoi perdere questi sats.';

  @override
  String get fundsAtRiskSellerEscrow =>
      'Sats bloccati in custodia per una vendita';

  @override
  String get fundsAtRiskBondLocked => 'Deposito bloccato';

  @override
  String get fundsAtRiskPayoutClaim =>
      'Pagamento del deposito non ancora riscosso';

  @override
  String get fundsAtRiskTradeInProgress => 'Operazione in corso';

  @override
  String get fundsAtRiskBondInvoicePending =>
      'Fattura del deposito ancora pagabile';

  @override
  String get fundsAtRiskCashuBalance => 'Ecash nel portafoglio Cashu';

  @override
  String get fundsAtRiskCashuHint =>
      'Solo le parole di questo utente lo recuperano';

  @override
  String get fundsAtRiskKeep => 'Mantieni questo utente';

  @override
  String get fundsAtRiskContinue => 'Continua comunque';

  @override
  String get restoreSheetTitle => 'Ripristino del tuo account';

  @override
  String get restoreSheetWaiting => 'Può richiedere qualche secondo';

  @override
  String restoreSheetLoading(int done, int total) {
    return '$done di $total ordini recuperati';
  }

  @override
  String get restoreStageConnecting => 'Connessione al nodo Mostro';

  @override
  String get restoreStageConnected => 'Connesso al nodo Mostro';

  @override
  String get restoreStageRequesting => 'Richiesta dei tuoi ordini';

  @override
  String restoreStageFound(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ordini trovati',
      one: '1 ordine trovato',
    );
    return '$_temp0';
  }

  @override
  String get restoreStageLoading => 'Caricamento dei dettagli';

  @override
  String get restoreStageNoResponse => 'Nessuna risposta';

  @override
  String restoreLoadingCountSemantics(int done, int total) {
    return '$done di $total ordini';
  }

  @override
  String get restoreFailedTitle =>
      'Non siamo riusciti a ripristinare i tuoi ordini';

  @override
  String get restoreFailedSubtitle =>
      'Il tuo account è stato comunque importato';

  @override
  String restoreFailedBody(String place) {
    return 'Controlla la connessione e riprova. Puoi riprovare quando vuoi da $place.';
  }

  @override
  String get restoreContinueWithout => 'Continua senza ripristinare';

  @override
  String get restoreDoneTitle => 'Account ripristinato';

  @override
  String get restoreDoneSubtitle =>
      'Abbiamo recuperato tutto ciò che il nodo aveva';

  @override
  String get restoreDoneEmptySubtitle =>
      'Questo account non aveva ordini sul nodo';

  @override
  String get restoreSummaryOrders => 'Ordini';

  @override
  String get restoreSummaryInProgress => 'In corso';

  @override
  String restoreActionNotice(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hai $countString ordini attivi in attesa di una tua azione',
      one: 'Hai 1 ordine attivo in attesa di una tua azione',
    );
    return '$_temp0';
  }

  @override
  String restorePartialNotice(int missing, int total) {
    return '$missing di $total ordini non sono stati caricati';
  }

  @override
  String get attachSheetTitle => 'Invia un file';

  @override
  String get attachSheetBody =>
      'Viene cifrato sul tuo dispositivo. Solo la tua controparte può aprirlo.';

  @override
  String get attachSheetBodySolver =>
      'Viene cifrato sul tuo dispositivo. Solo il mediatore può aprirlo.';

  @override
  String get attachSourcePhoto => 'Foto';

  @override
  String get attachSourceCamera => 'Fotocamera';

  @override
  String get attachSourcePdf => 'Documento PDF';

  @override
  String get attachConfirmTitle => 'Inviare questo file?';

  @override
  String attachConfirmBody(String fileName, String size) {
    return '$fileName ($size)';
  }

  @override
  String get attachmentTooLarge => 'I file possono pesare al massimo 25 MB.';

  @override
  String get attachmentUnsupported =>
      'Si possono inviare solo file JPEG, PNG e PDF.';

  @override
  String get attachmentInvalidImage => 'Impossibile leggere questa immagine.';

  @override
  String get attachmentReadFailed => 'Impossibile leggere il file.';

  @override
  String get attachmentPeerUnknown =>
      'Potrai inviare file quando qualcuno avrà preso l\'ordine.';

  @override
  String get attachmentUploadFailed =>
      'Il caricamento non è riuscito. Controlla la connessione e riprova.';

  @override
  String get attachmentSendFailed => 'Impossibile inviare il file.';

  @override
  String get attachmentDownloadFailed => 'Impossibile scaricare il file.';

  @override
  String get attachmentDecryptFailed => 'Impossibile decifrare questo file.';

  @override
  String get attachmentUploading => 'Invio…';

  @override
  String get attachmentDiscard => 'Scarta';

  @override
  String get attachmentSave => 'Salva';

  @override
  String get attachmentSaved => 'File salvato';

  @override
  String get attachmentSaveFailed => 'Impossibile salvare il file.';

  @override
  String attachmentImageSemantics(String fileName) {
    return 'Immagine: $fileName';
  }

  @override
  String get attachmentOpenImage => 'Apri immagine';

  @override
  String get attachmentOpenWith => 'Apri con…';

  @override
  String get attachmentShare => 'Condividi';

  @override
  String get attachmentMoreActions => 'Altre opzioni';

  @override
  String get attachmentNoAppToOpen =>
      'Nessuna app di questo dispositivo può aprire questo file.';

  @override
  String get attachmentOpenFailed => 'Impossibile aprire il file.';

  @override
  String get attachmentShareFailed => 'Impossibile condividere il file.';

  @override
  String get attachmentSaveOnly =>
      'Questo tipo di file può solo essere salvato.';

  @override
  String get cashuWalletTitle => 'Portafoglio Cashu';

  @override
  String get cashuBalanceLabel => 'Saldo';

  @override
  String cashuMintLabel(String mint) {
    return 'Mint: $mint';
  }

  @override
  String get cashuNotConnected => 'Non connesso a una mint';

  @override
  String get cashuNoMintSet =>
      'Nessuna mint impostata. Impostane una, oppure ricevi un token per usare la sua mint.';

  @override
  String get cashuSetMintButton => 'Imposta mint';

  @override
  String get cashuChangeMintButton => 'Cambia mint';

  @override
  String get cashuMintDialogTitle => 'Mint Cashu';

  @override
  String get cashuMintFieldLabel => 'URL della mint';

  @override
  String get cashuMintFieldHint => 'https://mint.example.com';

  @override
  String get cashuChangeMintTitle => 'Cambiare mint?';

  @override
  String cashuChangeMintWarning(String sats, String mint) {
    return 'I tuoi $sats sats restano su $mint. Tornano quando ti ricolleghi a quella mint.';
  }

  @override
  String get cashuErrorNoMint =>
      'Prima imposta una mint nel Portafoglio Cashu.';

  @override
  String get cashuErrorInvalidMintUrl =>
      'Questo non è un URL di mint utilizzabile. Deve iniziare con https://.';

  @override
  String get cashuErrorWalletOnOtherMint =>
      'Il tuo portafoglio Cashu usa un\'altra mint. Passa alla mint di questo nodo in Impostazioni → Portafoglio Cashu, poi riprova.';

  @override
  String get cashuReceiveButton => 'Ricevi';

  @override
  String get cashuSendButton => 'Invia';

  @override
  String get cashuReceiveHint => 'Incolla o scansiona un token Cashu';

  @override
  String get cashuReceiveTitle => 'Ricevi un token';

  @override
  String get cashuTokenFieldLabel => 'Token Cashu';

  @override
  String get cashuPasteTokenHint => 'Incolla un token Cashu';

  @override
  String get qrScanUnavailable => 'Non disponibile su questo dispositivo';

  @override
  String get cashuAmountLabel => 'Importo in sats';

  @override
  String cashuReceived(int sats) {
    return 'Ricevuti $sats sats';
  }

  @override
  String get cashuSyncButton => 'Sincronizza con la mint';

  @override
  String get cashuSynced => 'Sincronizzato con la mint';

  @override
  String get cashuTokenTitle => 'Il tuo token';

  @override
  String get cashuTokenWarning =>
      'Chi riscuote questo token tiene i fondi. Trattalo come contante: invialo una sola volta, a una sola persona.';

  @override
  String get cashuCopyToken => 'Copia';

  @override
  String get cashuTokenCopied => 'Token copiato';

  @override
  String get cashuWalletExplanation =>
      'Questo portafoglio contiene ecash della mint che scegli. Serve a finanziare e incassare operazioni Cashu: non è un portafoglio generico.';

  @override
  String get cashuErrorNotEnabled =>
      'Questo nodo Mostro non liquida le operazioni con Cashu.';

  @override
  String get cashuErrorNotConnected =>
      'Il portafoglio non è ancora connesso a una mint.';

  @override
  String get cashuErrorMintUnreachable =>
      'Impossibile raggiungere la mint. Controlla la connessione e riprova.';

  @override
  String get cashuErrorMintUnusable =>
      'A questa mint mancano funzioni necessarie al portafoglio. Scegli un\'altra mint.';

  @override
  String get cashuErrorUnsupportedOnWeb =>
      'Il portafoglio Cashu non è ancora disponibile nella versione web.';

  @override
  String get cashuErrorAmountZero => 'Inserisci un importo maggiore di zero.';

  @override
  String cashuErrorAmountTooLarge(int sats) {
    return 'Hai solo $sats sats.';
  }

  @override
  String get cashuErrorReceiveFailed =>
      'Non è stato possibile riscuotere il token. Potrebbe essere di un\'altra mint o già speso.';

  @override
  String get cashuErrorSendFailed =>
      'Non è stato possibile creare il token. Potresti non avere fondi sufficienti.';

  @override
  String get cashuErrorNoIdentity =>
      'Crea o importa un account prima di usare il portafoglio.';

  @override
  String get cashuErrorGeneric =>
      'Qualcosa è andato storto con il portafoglio. Riprova.';

  @override
  String get cashuLastTokenPending =>
      'Hai esportato un token. È denaro finché qualcuno non lo riscuote: conservalo finché non sei sicuro che sia arrivato.';

  @override
  String get cashuShowLastToken => 'Mostralo di nuovo';

  @override
  String get cashuLastTokenDone => 'L\'ho inviato';

  @override
  String get cashuTokenTooLargeForQr =>
      'Questo token è troppo grande per un codice QR. Copialo invece.';

  @override
  String get cashuErrorNoMnemonic =>
      'Questo account è stato importato da una chiave privata, quindi non ci sono parole segrete da cui derivare il portafoglio. Il portafoglio Cashu richiede un account creato da parole segrete.';

  @override
  String get cashuErrorTokenUnverified =>
      'Non è stato possibile verificare questo token: non contiene la prova della firma della mint, quindi non è stato accettato.';

  @override
  String get cashuErrorUnsupportedUnit =>
      'Questo portafoglio contiene solo sats e questo token è in un\'altra unità (ad esempio millisats o dollari). Non è stato toccato: puoi riscuoterlo in un portafoglio che supporta la sua unità.';

  @override
  String cashuErrorUnsupportedUnitNamed(String unit) {
    return 'Questo portafoglio contiene solo sats e questo token è in $unit. Non è stato toccato: puoi riscuoterlo in un portafoglio che supporta questa unità.';
  }

  @override
  String get cashuUnitMsat => 'millisats';

  @override
  String get cashuUnitUsd => 'dollari (USD)';

  @override
  String get cashuUnitEur => 'euro (EUR)';

  @override
  String get cashuErrorSendUnresolved =>
      'L\'invio non è riuscito e il portafoglio non ha potuto confermare che i fondi siano tornati. Sincronizza con la mint prima di riprovare.';

  @override
  String get cashuSendEcashOption => 'Ecash';

  @override
  String get cashuSendLightningOption => 'Lightning';

  @override
  String get cashuInvoiceDialogTitle => 'Paga una fattura Lightning';

  @override
  String get cashuInvoiceFieldLabel => 'Fattura Lightning';

  @override
  String get cashuPasteInvoiceHint => 'Incolla una fattura Lightning';

  @override
  String get cashuInvoiceScanHint =>
      'Incolla o scansiona una fattura Lightning';

  @override
  String get cashuMeltConfirmTitle => 'Conferma pagamento';

  @override
  String get cashuMeltAmount => 'Importo';

  @override
  String get cashuMeltFees => 'Commissioni, fino a';

  @override
  String get cashuMeltTotal => 'Totale, fino a';

  @override
  String get cashuMeltFeesNote =>
      'Le commissioni che la mint non usa tornano nel tuo portafoglio.';

  @override
  String get cashuMeltQuoteRefreshed =>
      'Il prezzo è cambiato. Controlla il nuovo totale prima di pagare.';

  @override
  String get cashuPayButton => 'Paga';

  @override
  String cashuMeltPaidTitle(String sats) {
    return 'Pagati $sats sats';
  }

  @override
  String cashuMeltPaidFee(String fee) {
    return 'Commissione: $fee sats';
  }

  @override
  String get cashuMeltPendingTitle => 'Pagamento in corso';

  @override
  String get cashuMeltPendingBody =>
      'L\'esito non è ancora confermato. Questi sats restano bloccati; tocca «Sincronizza con la mint» più tardi per risolverlo.';

  @override
  String get cashuMeltFailedTitle => 'Pagamento non riuscito';

  @override
  String get cashuErrorInvalidInvoice =>
      'Questa non è una fattura Lightning che questo portafoglio può pagare.';

  @override
  String get cashuErrorInvoiceNoAmount =>
      'Questa fattura non ha un importo. Chiedine una che indichi quanto pagare.';

  @override
  String get cashuErrorInvoiceExpired =>
      'Questa fattura è scaduta. Chiedine una nuova.';

  @override
  String get cashuErrorMeltUnsupported =>
      'Questa mint non può pagare fatture Lightning.';

  @override
  String get cashuErrorMeltAmountOutOfRange =>
      'Questa mint non paga fatture di questo importo.';

  @override
  String get cashuErrorMeltQuoteFailed =>
      'La mint non ha potuto quotare questo pagamento. Riprova più tardi.';

  @override
  String get cashuErrorMeltQuoteExpired =>
      'La quotazione del pagamento è scaduta. Non è stato pagato nulla; ricomincia.';

  @override
  String get cashuErrorMeltFeeChanged =>
      'Le commissioni sono aumentate da quando hai confermato. Non è stato pagato nulla; ricomincia.';

  @override
  String get cashuErrorMeltInFlight =>
      'Un pagamento Lightning da questo portafoglio è ancora in corso. Attendi che finisca, poi riprova.';

  @override
  String get cashuErrorMeltInsufficientFunds =>
      'Non hai abbastanza nel portafoglio per pagare questa fattura e le sue commissioni.';

  @override
  String get cashuErrorMeltFailed =>
      'Il pagamento non è andato a buon fine. Non è stato pagato nulla; i sats sono tornati nel tuo saldo.';

  @override
  String get lockEscrowTitle => 'Blocca la custodia';

  @override
  String get lockEscrowExplanation =>
      'Blocca il tuo ecash in una custodia 2-su-3 presso la mint di questo nodo. Né tu né l\'acquirente potete muoverlo da soli — e se il nodo sparisce potrai recuperarlo tu stesso una volta scaduto il blocco.';

  @override
  String get lockEscrowAmount => 'Importo in custodia';

  @override
  String get lockEscrowFee => 'Commissione Mostro';

  @override
  String get lockEscrowTotal => 'Totale';

  @override
  String get lockEscrowBalance => 'Il tuo saldo';

  @override
  String get lockEscrowConfirm => 'Blocca la custodia';

  @override
  String get lockEscrowFundWallet => 'Ricarica il portafoglio';

  @override
  String get lockEscrowSubmitted => 'Custodia bloccata e inviata';

  @override
  String get lockEscrowInsufficientFunds =>
      'Il tuo portafoglio non copre l\'importo in custodia e la commissione.';

  @override
  String get lockEscrowNotTheSeller =>
      'Solo il venditore finanzia la custodia.';

  @override
  String get lockEscrowInvalidToken =>
      'Non è stato possibile costruire correttamente la custodia. Non è stato inviato nulla.';

  @override
  String get lockEscrowFailed =>
      'La mint non ha potuto bloccare la custodia. I tuoi fondi non si sono mossi.';

  @override
  String lockEscrowMint(String mint) {
    return 'Mint: $mint';
  }

  @override
  String lockEscrowLocktime(int days) {
    return 'Recuperabile da te dopo $days giorni';
  }

  @override
  String get lockEscrowRequestMissing =>
      'Questa operazione non ha ancora una richiesta di custodia. Attendi che arrivi la presa dell\'acquirente e riprova.';

  @override
  String get lockEscrowWrongTradeKey =>
      'Questo dispositivo non ha la chiave con cui è stato preso questo ordine. Ripristina il tuo account sul dispositivo da cui hai iniziato l\'operazione.';

  @override
  String get lockEscrowLocktimeNotReached =>
      'La custodia è ancora bloccata. Potrai recuperarla tu stesso una volta scaduto il blocco.';

  @override
  String get lockEscrowClockInvalid =>
      'L\'orologio del tuo dispositivo è errato, quindi la custodia non può essere datata correttamente. Correggi la data e riprova.';

  @override
  String get lockEscrowRetry => 'Riprova l\'invio';

  @override
  String get lockEscrowPendingSubmission =>
      'La tua custodia è bloccata ma il nodo non l\'ha confermata. Riprovare è sicuro: non verrà bloccata una seconda volta.';

  @override
  String get lockEscrowMintNotSupported =>
      'Questo nodo lascia che ogni ordine scelga la propria mint, e questa versione dell\'app può bloccare la custodia solo su un nodo con una sola mint.';

  @override
  String get lockEscrowNotRecorded =>
      'La custodia è arrivata al nodo, ma questo dispositivo non ha potuto salvarne una copia. L\'operazione può continuare, ma da questo dispositivo non potrai recuperare la custodia.';

  @override
  String get lockEscrowRejectedToken =>
      'Il nodo non ha accettato questa custodia. È stata messa da parte — torna a te quando scade il suo blocco — e il prossimo tentativo ne blocca una nuova.';

  @override
  String get lockEscrowRejectedMint =>
      'Il nodo usa un\'altra mint. Questa custodia è stata messa da parte — torna a te quando scade il suo blocco. Controlla la mint del nodo prima di riprovare.';

  @override
  String get lockEscrowMintUnavailableAtNode =>
      'Il nodo non ha potuto contattare la mint per verificare la tua custodia. Riprova: viene rinviata la stessa custodia, niente viene bloccato due volte.';

  @override
  String get lockEscrowRejectedGeneric =>
      'Il nodo ha rifiutato la custodia. Resta salvata su questo dispositivo; riprova tra un momento.';

  @override
  String get lockEscrowNoAnswer =>
      'Il nodo non ha ancora risposto. La tua custodia è salvata; riprovare rinvia la stessa.';

  @override
  String get lockEscrowOrderMovedOn =>
      'Il nodo dice che questo ordine non attende più la custodia. La tua custodia resta salvata su questo dispositivo; lo stato dell\'operazione si aggiornerà quando il nodo lo comunicherà.';

  @override
  String get tradeHeadlineWaitingPaymentSellerCashu =>
      'Blocca la custodia per avviare l\'operazione';

  @override
  String get tradeWaitingPaymentSellerInstructionCashu =>
      'Blocca il tuo ecash nella custodia presso la mint del nodo. Questo avvia l\'operazione, e torna a te se il nodo scompare.';

  @override
  String get tradeBodyWaitingPaymentBuyerCashu =>
      'Il venditore sta bloccando i sats in custodia. Una volta bloccati, tocca a te pagare.';

  @override
  String get shareChatKeyAction =>
      'Condividi la chiave della chat con il mediatore';

  @override
  String get shareChatKeyTitle =>
      'Condividere la chiave della chat con il mediatore?';

  @override
  String get shareChatKeyBody =>
      'Se confermi, il mediatore di questa disputa potrà leggere l\'intera chat tra te e la tua controparte in questo ordine, e solo quella chat: non le chat delle tue operazioni precedenti o successive. Non si può tornare indietro. La condivisione è facoltativa, ma aiuta il mediatore a risolvere la disputa più rapidamente.';

  @override
  String get shareChatKeyConfirm => 'Condividi';

  @override
  String get chatKeySharedIndicator =>
      'Chiave della chat condivisa con il mediatore';

  @override
  String get shareChatKeyUnavailable =>
      'La chiave della chat di questa operazione non è disponibile su questo dispositivo.';

  @override
  String get moreReactions => 'Altre reazioni';

  @override
  String get insertEmoji => 'Inserisci emoji';

  @override
  String messageReactionLabel(String emoji) {
    return 'Reazione: $emoji';
  }

  @override
  String get reactionSendFailed => 'Impossibile inviare la reazione. Riprova.';

  @override
  String get messageMenuHint => 'Apri il menu del messaggio';

  @override
  String get cashuAnyMint => 'Qualsiasi mint';

  @override
  String get settingsMintLabel => 'Mint';

  @override
  String get settingsMintCopied => 'URL della mint copiato';

  @override
  String get pwaInstallTitle => 'Installa Mostro';

  @override
  String get pwaInstallBody =>
      'Aprila dalla schermata Home, a schermo intero, come qualsiasi altra app.';

  @override
  String get pwaInstallAction => 'Installa';

  @override
  String get pwaInstallNotNow => 'Non ora';

  @override
  String get pwaInstallSettingTitle => 'Installa app';

  @override
  String get pwaInstallStepsTitle => 'Aggiungi Mostro alla schermata Home';

  @override
  String get pwaInstallStepShare =>
      'Tocca il pulsante Condividi nella barra del browser.';

  @override
  String get pwaInstallStepAdd => 'Scegli «Aggiungi a schermata Home».';

  @override
  String get pwaInstallStepsDone => 'Ho capito';

  @override
  String get myReputationTitle => 'La tua reputazione';

  @override
  String reputationRatingsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString valutazioni',
      one: '1 valutazione',
      zero: 'nessuna valutazione',
    );
    return '$_temp0';
  }

  @override
  String reputationSince(String date) {
    return 'dal $date';
  }

  @override
  String get myReputationNoReviews =>
      'Nessuna valutazione per ora. La tua reputazione inizia con la tua prima operazione valutata.';

  @override
  String get myReputationPrivacyMode =>
      'La modalità privacy totale non conserva alcuna reputazione. Scegli la modalità reputazione qui sotto per costruirne una.';

  @override
  String get myReputationLoading => 'Chiedo al tuo nodo…';

  @override
  String get myReputationUnavailable => 'Il tuo nodo non ha ancora risposto.';

  @override
  String myReputationOnNode(String node) {
    return 'Su $node';
  }

  @override
  String get orderLinkTitle => 'Link a un ordine';

  @override
  String get orderLinkLooking => 'Ricerca dell\'ordine…';

  @override
  String orderLinkSwitching(String nodeName) {
    return 'Passaggio a $nodeName…';
  }

  @override
  String get orderLinkInvalidTitle => 'Impossibile aprire questo link';

  @override
  String get orderLinkInvalidBody =>
      'Non è un link a un ordine di Mostro, oppure ne manca una parte.';

  @override
  String get orderLinkNotFoundBody =>
      'Nessun relay ha risposto con questo ordine. Controlla la connessione e riprova.';

  @override
  String get orderLinkUnavailableTitle => 'Ordine non più disponibile';

  @override
  String get orderLinkUnavailableBody =>
      'Qualcuno l\'ha già preso, oppure è stato annullato o è scaduto.';

  @override
  String get orderLinkFailedTitle => 'Impossibile aprire l\'ordine';

  @override
  String get orderLinkOtherNodeTitle => 'Ordine su un altro nodo';

  @override
  String orderLinkOtherNodeBody(String nodeName) {
    return 'Questo ordine è stato pubblicato su $nodeName. Per vederlo e prenderlo, passa a quel nodo.';
  }

  @override
  String get orderLinkUnknownNodeWarning =>
      'Questo nodo non è nella tua lista. Passaci solo se ti fidi di chi ti ha inviato il link: il nodo su cui operi regola le tue operazioni e decide le loro dispute.';

  @override
  String get nodeLinkTitle => 'Link a un nodo';

  @override
  String get nodeLinkChecking => 'Verifica del nodo…';

  @override
  String get nodeLinkInvalidBody =>
      'Non indica un nodo Mostro, oppure la chiave del nodo non è valida.';

  @override
  String get nodeLinkFailedTitle => 'Impossibile cambiare nodo';

  @override
  String get nodeLinkUntrustedTitle => 'Nodo sconosciuto';

  @override
  String get nodeLinkUntrustedBody =>
      'Questo link porta a un nodo Mostro che non è tra i nodi fidati, quindi l\'app non ci passerà da questo link.';

  @override
  String get nodeLinkImpersonationWarning =>
      'Chiunque può gestire un nodo e dargli il nome e l\'immagine di uno fidato. Non fidarti di un nodo per il suo aspetto: il nodo su cui operi custodisce i tuoi sats in garanzia e decide le tue dispute.';

  @override
  String get nodeLinkAddManually =>
      'Se vuoi comunque usare un nodo non fidato, aggiungilo tu in Impostazioni, alla voce Nodo Mostro, oppure selezionalo lì se l\'hai già aggiunto.';

  @override
  String get nodeLinkKeyLabel => 'Chiave del nodo del link';

  @override
  String get nodeLinkBackToBook => 'Torna al libro ordini';

  @override
  String get nodeLinkOpenSettings => 'Apri Impostazioni';

  @override
  String get reputationNodeDoesNotExport =>
      'Questo Mostro non esporta la reputazione.';

  @override
  String get reputationNodeDoesNotImport =>
      'Questo Mostro non importa la reputazione.';

  @override
  String get reputationIdentityRequired =>
      'La reputazione si può spostare solo da un account che la conserva. Disattiva la modalità di privacy totale e riprova.';

  @override
  String get reputationNotEligible =>
      'Il tuo account non può ancora esportare la reputazione: servono almeno 10 operazioni completate e 5 valutazioni ricevute.';

  @override
  String get reputationBoundToOtherIdentity =>
      'La tua reputazione lì è già legata a un\'altra identità. Autorizza lo spostamento dall\'identità a cui è legata.';

  @override
  String get reputationInvalidRebind =>
      'L\'autorizzazione a spostare la tua reputazione non è valida o è scaduta. Creane una nuova.';

  @override
  String get reputationExpiredAttestation =>
      'Questa reputazione è scaduta. Richiedila di nuovo alla sua origine.';

  @override
  String get reputationUntrustedIssuer =>
      'Questo Mostro non accetta reputazione da quell\'origine.';

  @override
  String get reputationIdentityMismatch =>
      'Questa reputazione è stata emessa per un\'identità diversa da quella che stai usando.';

  @override
  String get reputationAlreadyImported =>
      'Questa reputazione è già stata importata su questo Mostro.';

  @override
  String get reputationInvalidAttestation =>
      'Questa non è una reputazione valida. Richiedila di nuovo alla sua origine.';

  @override
  String get reputationImportTitle => 'Importa reputazione';

  @override
  String get reputationImportIntro =>
      'Porta su questo Mostro la reputazione guadagnata su lnp2pBot o su un altro Mostro. L\'importazione collega i due account: l\'origine e questo Mostro sanno che appartengono alla stessa persona.';

  @override
  String get reputationOpenLnp2pbot => 'Ottienila da lnp2pBot';

  @override
  String get reputationPasteHint => 'Incolla la reputazione ricevuta';

  @override
  String get reputationCheck => 'Verifica';

  @override
  String get reputationImported => 'La tua reputazione è stata importata.';

  @override
  String get reputationImportConfirm => 'Importa su questo Mostro';

  @override
  String get reputationFiguresNote =>
      'La reputazione importata si somma a quella che hai qui; le tue controparti le vedono unite.';

  @override
  String get reputationExportFailed =>
      'Questo Mostro non ha potuto esportare la tua reputazione. Riprova più tardi.';

  @override
  String get reputationExportUnexpectedIssuer =>
      'Questo Mostro ha firmato la risposta con una chiave diversa da quella annunciata. Passa a un altro Mostro e torna indietro per aggiornare le sue informazioni, poi riprova.';

  @override
  String get reputationOpenLnp2pbotFailed =>
      'Impossibile aprire Telegram. Apri lnp2pBot in Telegram e incolla qui ciò che ti invia.';

  @override
  String get reputationIssuedByLnp2pbot => 'Emessa da lnp2pBot';

  @override
  String reputationIssuedByMostro(String name) {
    return 'Emessa dal Mostro $name';
  }

  @override
  String get reputationIssuedByUnknownKey =>
      'Emessa da una chiave che questa app non conosce:';

  @override
  String get reputationIdentityHint =>
      'Prima di confermare in lnp2pBot, verifica che mostri questa stessa chiave pubblica:';

  @override
  String get reputationUnavailable =>
      'Impossibile verificare se la reputazione può essere importata. Riprova.';

  @override
  String get reputationIdentityChanged =>
      'La tua identità è cambiata. Controlla la chiave pubblica mostrata qui prima di riprovare.';

  @override
  String get reputationSettingTitle => 'Reputazione';

  @override
  String get reputationImportCardBody =>
      'Porta su questo Mostro la reputazione guadagnata su lnp2pBot o su un altro Mostro.';

  @override
  String get reputationExportTitle => 'Esporta la mia reputazione';

  @override
  String get reputationExportCardBody =>
      'Ottieni una copia firmata della reputazione guadagnata su questo Mostro per importarla su un altro.';

  @override
  String get reputationExportConfirmTitle => 'Esportare verso questa identità?';

  @override
  String reputationExportConfirmBody(String npub) {
    return 'La tua reputazione su questo Mostro verrà esportata per questa identità:\n\n$npub\n\nUna volta esportata resta legata a essa: esportarla poi per un\'altra identità richiede un\'autorizzazione firmata con questa.';
  }

  @override
  String get reputationExportConfirmButton => 'Esporta';

  @override
  String get reputationExported =>
      'La tua reputazione è pronta. Passa al Mostro dove la vuoi e importala; è valida per 7 giorni.';

  @override
  String get reputationRebindTitle => 'Passare a una nuova identità';

  @override
  String get reputationRebindBody =>
      'Firma un\'autorizzazione per la nuova identità con l\'identità a cui è legata ora la tua reputazione: per questo Mostro, o per lnp2pBot se l\'hai ottenuta lì.';

  @override
  String get reputationNewIdentityHint => 'Nuova identità (npub o hex)';

  @override
  String get reputationRebindSignNode => 'Firma per questo Mostro';

  @override
  String get reputationRebindSignBot => 'Firma per lnp2pBot';

  @override
  String get reputationRebindSign => 'Firma autorizzazione';

  @override
  String get reputationRebindSignedForNode =>
      'Dalla nuova identità, incollala nel campo di autorizzazione della scheda di esportazione ed esporta.';

  @override
  String get reputationRebindSignedForBot =>
      'lnp2pBot accetta questo solo dopo che la nuova identità gli ha chiesto la tua reputazione: se non l\'hai ancora fatto, apri lnp2pBot dalla nuova identità con «Ottienila da lnp2pBot» nella schermata di importazione, e non aprire poi nessun altro link al bot. Quindi incolla questo in quella chat e conferma. Vale un\'ora.';

  @override
  String get reputationInvalidIdentity =>
      'Questo non è un npub né una chiave hex valida.';

  @override
  String get reputationRebindInputHint =>
      'Autorizzazione dalla tua identità precedente (facoltativa)';

  @override
  String get reputationRebindConfirmTitle => 'Autorizzare questa identità?';

  @override
  String reputationRebindConfirmBody(String npub) {
    return 'Chi possiede questa identità potrà esportare la tua reputazione da questo Mostro, e la tua identità attuale non potrà più farlo:\n\n$npub\n\nFirma solo per un\'identità che è tua.';
  }

  @override
  String reputationRebindConfirmBodyBot(String npub) {
    return 'Chi possiede questa identità potrà esportare la tua reputazione da lnp2pBot, e la tua identità attuale non potrà più farlo:\n\n$npub\n\nFirma solo per un\'identità che è tua.';
  }

  @override
  String get payoutPaidToLabel => 'Pagato a';

  @override
  String get payoutSendingToLabel => 'Invio a';

  @override
  String get payoutNotPaidLabel => 'Non pagato a';

  @override
  String get payoutChosenByLabel => 'Come è stata scelta';

  @override
  String get payoutAmountLabel => 'Importo';

  @override
  String get payoutHashLabel => 'Hash del pagamento';

  @override
  String get payoutTriedBeforeLabel => 'Tentativo precedente';

  @override
  String payoutTriedBeforeValue(String destination, String outcome) {
    return '$destination · $outcome';
  }

  @override
  String get payoutNwcWallet => 'Il tuo portafoglio NWC';

  @override
  String payoutNwcWalletNamed(String name) {
    return '$name (NWC)';
  }

  @override
  String payoutInvoice(String invoice) {
    return 'Fattura $invoice';
  }

  @override
  String get payoutSourceDefaultAddress => 'Il tuo indirizzo predefinito';

  @override
  String get payoutSourceNwcWallet => 'Generata dal tuo portafoglio NWC';

  @override
  String get payoutSourceEntered => 'Inserita da te';

  @override
  String get payoutSourceNotRecordedHere =>
      'Non registrata su questo dispositivo';

  @override
  String get payoutOutcomePaidVerified => 'Pagato (verificato)';

  @override
  String get payoutPreimageLabel => 'Prova di pagamento';

  @override
  String get payoutPreimageCopied => 'Prova di pagamento copiata';

  @override
  String get payoutNotRecordedHereBody =>
      'Questo dispositivo non ha traccia dell\'invio di questa fattura. Non è necessariamente un problema: se hai indicato un indirizzo Lightning, il suo portafoglio ha creato questa fattura; succede anche se hai inviato la fattura da un altro dispositivo, o se qualcosa non ha funzionato nel salvarla qui. Poiché non è registrata qui, che il nodo l\'abbia pagata è parola del nodo.\n\nSe non la riconosci, verifica che nessun altro abbia le tue parole segrete.';

  @override
  String get payoutReportedPaidToLabel => 'Pagamento segnalato a';

  @override
  String get payoutNodeSaysPaidLabel => 'Il nodo dice di aver pagato';

  @override
  String get payoutOutcomeUnpaid => 'Non pagato: il nodo ne ha pagato un altro';

  @override
  String get payoutOutcomeProofRefused =>
      'Non confermato: la prova del nodo non è valida';

  @override
  String get payoutOutcomeSubmitted => 'In attesa';

  @override
  String get payoutOutcomeRetrying => 'Fallito, nuovo tentativo';

  @override
  String get payoutOutcomeFailed => 'Fallito';

  @override
  String payoutOutcomeFailedAttempts(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fallito dopo $countString tentativi',
      one: 'Fallito dopo 1 tentativo',
    );
    return '$_temp0';
  }

  @override
  String get payoutOutcomeRejected => 'Rifiutato dal nodo';

  @override
  String get payoutOutcomePaid => 'Pagato, secondo il nodo';

  @override
  String get payoutHashCopied => 'Hash del pagamento copiato';

  @override
  String get takeOrderPayoutLabel => 'I tuoi sats vanno a';

  @override
  String get takeOrderPayoutInvoice => 'Una fattura che aggiungi';

  @override
  String get takeOrderPayoutChangeHint => 'Cambia dove vanno i tuoi sats';

  @override
  String takeOrderPayoutNoteDefault(String address) {
    return 'I tuoi sats saranno inviati a $address, il tuo indirizzo Lightning predefinito.';
  }

  @override
  String takeOrderPayoutNoteAddress(String address) {
    return 'I tuoi sats saranno inviati a $address, solo per questa operazione.';
  }

  @override
  String get takeOrderPayoutNoteInvoice =>
      'Dopo aver preso l\'ordine, aggiungerai la fattura a cui vengono pagati i tuoi sats.';

  @override
  String get takeOrderPayoutSheetTitle => 'Dove vanno i tuoi sats';

  @override
  String get takeOrderPayoutSheetDefault =>
      'Il mio indirizzo Lightning predefinito';

  @override
  String get takeOrderPayoutSheetOther => 'Un altro indirizzo Lightning';

  @override
  String get takeOrderPayoutSheetInvoice =>
      'Una fattura che aggiungo dopo averlo preso';

  @override
  String get takeOrderPayoutSheetApply => 'Usa per questa operazione';

  @override
  String invoicePayoutFailed(String destination) {
    return 'Il pagamento a $destination non è riuscito.';
  }

  @override
  String invoicePayoutFailedAttempts(String destination, int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Il pagamento a $destination non è riuscito dopo $countString tentativi.',
      one: 'Il pagamento a $destination non è riuscito dopo 1 tentativo.',
    );
    return '$_temp0';
  }

  @override
  String get invoicePayoutFailedNwc =>
      'Il tuo portafoglio NWC sta creando una nuova fattura per questi sats.';

  @override
  String invoicePayoutFailedNwcNamed(String name) {
    return '$name sta creando una nuova fattura per questi sats.';
  }

  @override
  String get invoicePayoutFailedManual =>
      'Aggiungi una nuova fattura per ricevere i tuoi sats.';

  @override
  String get tradeCardPayoutFailedTitle =>
      'Mostro non è riuscito a inviarti i tuoi sats';

  @override
  String get tradeCardPayoutFailedMessage =>
      'Mostro non è riuscito a inviare i tuoi sats all\'indirizzo o alla fattura che hai dato. Apri l\'operazione per vedere quale non è riuscito e aggiungi una nuova fattura se serve ancora.';

  @override
  String get tradeCardOrderPublishedTitle => 'Ordine pubblicato';

  @override
  String get tradeCardOrderPublishedMessage =>
      'Il tuo ordine è ora nel libro ordini e altri utenti possono prenderlo.';

  @override
  String get tradeCardTakerLeftTitle => 'Ordine di nuovo nel libro';

  @override
  String get tradeCardTakerLeftMessage =>
      'L\'altra parte non ha proseguito l\'operazione. Il tuo ordine è di nuovo nel libro ordini e altri utenti possono prenderlo.';

  @override
  String get payoutInvoiceLabel => 'Fattura';

  @override
  String get payoutInvoiceCopied => 'Fattura copiata';

  @override
  String get payoutWillGoToLabel => 'I sats andranno a';

  @override
  String get payoutMaybePaidToLabel => 'Forse pagato a';

  @override
  String get payoutOutcomeReplaced => 'Sostituito da uno successivo';

  @override
  String get payoutOutcomeMaybePaid =>
      'Pagato a questo o a un altro elencato qui';

  @override
  String otherNodeCardLine(String nodeName) {
    return 'Operazione sul nodo: $nodeName';
  }

  @override
  String get otherNodeCardDialogTitle => 'Operazione su un altro nodo';

  @override
  String otherNodeCardSwitchPrompt(String nodeName) {
    return 'Vuoi passare al nodo $nodeName?';
  }

  @override
  String get stablecoinsGroupHeader => 'Stablecoin';

  @override
  String get bitcoinNetworksGroupHeader => 'Bitcoin su altre reti';

  @override
  String marketPriceNotQuotedByNode(String code) {
    return 'Questo nodo non quota $code a prezzo di mercato. Imposta un importo fisso in sat.';
  }

  @override
  String get moveBannerTitle => 'Mostro ha un nuovo indirizzo';

  @override
  String get moveBannerBody =>
      'L\'app web ora è su app.mostro.network, un indirizzo tutto suo che protegge meglio le tue parole. Sposta lì il tuo account.';

  @override
  String get moveBannerNotNow => 'Non ora';

  @override
  String get moveBannerAction => 'Sposta il mio account';

  @override
  String get moveScreenTitle => 'Passa al nuovo indirizzo';

  @override
  String get moveScreenIntro =>
      'L\'app web si trasferisce su app.mostro.network. Questo browser tiene il tuo account qui, e il nuovo indirizzo parte vuoto: le tue 12 parole portano lì il tuo account.';

  @override
  String get moveStepTradesTitle => 'Operazioni in corso';

  @override
  String get moveStepTradesNone => 'Nessuna operazione in corso.';

  @override
  String moveStepTradesSome(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString operazioni non sono concluse.',
      one: '1 operazione non è conclusa.',
    );
    return '$_temp0 Concludile qui se puoi. Altrimenti tornano sul nuovo indirizzo quando importi le parole e scegli il nodo su cui le hai fatte.';
  }

  @override
  String get moveStepTradesUnknown =>
      'Impossibile controllare le tue operazioni. Le operazioni in corso tornano sul nuovo indirizzo quando importi le parole e scegli il nodo su cui le hai fatte.';

  @override
  String moveStepTradesSomePrivate(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString operazioni non sono concluse.',
      one: '1 operazione non è conclusa.',
    );
    return '$_temp0 Le operazioni fatte in modalità privacy totale non tornano con le tue parole: concludile prima qui, o andranno perse.';
  }

  @override
  String get moveStepTradesUnknownPrivate =>
      'Impossibile controllare le tue operazioni. Le operazioni fatte in modalità privacy totale non tornano con le tue parole: concludi prima qui quelle che hai, o andranno perse.';

  @override
  String get moveStepFundsTitle => 'Pagamenti ed ecash';

  @override
  String get moveStepFundsNone => 'Non resta indietro nulla.';

  @override
  String get moveStepFundsSome =>
      'Hai un pagamento del deposito da riscuotere o ecash nel wallet di questo browser. Non si spostano con le tue parole: riscuotili o spendili qui prima, o andranno persi.';

  @override
  String get moveStepFundsUnknown =>
      'Impossibile controllare pagamenti del deposito o ecash in questo browser. Riscuoti qui prima quelli che hai, o andranno persi.';

  @override
  String get moveStepFundsAcknowledge => 'Capisco che andranno persi';

  @override
  String get moveStepBackupTitle => 'Le tue 12 parole';

  @override
  String get moveStepBackupDone =>
      'Backup fatto. Tienile a portata di mano: le scriverai sul nuovo indirizzo.';

  @override
  String get moveStepBackupNeeded =>
      'Fai prima il backup: sono loro a spostare il tuo account.';

  @override
  String get moveStepBackupAction => 'Fai il backup ora';

  @override
  String get moveOpenNewAddress => 'Apri app.mostro.network';

  @override
  String get moveOpenFailed =>
      'Impossibile aprire il nuovo indirizzo. Vai tu su app.mostro.network/#/migrate.';

  @override
  String get moveForgetLink => 'Dimentica il mio account in questo browser';

  @override
  String get moveForgetDialogTitle => 'Dimenticare il tuo account qui?';

  @override
  String get moveForgetDialogBody =>
      'Fallo solo quando il tuo account funziona su app.mostro.network: lì hai importato le parole e le tue operazioni sono tornate. Questo browser elimina allora parole, operazioni e chat a questo indirizzo, e avvia al loro posto un account vuoto.';

  @override
  String get moveForgetConfirm => 'Dimentica il mio account in questo browser';

  @override
  String get moveForgetDone =>
      'Il tuo account è stato dimenticato in questo browser.';

  @override
  String get moveForgetFailed =>
      'Impossibile dimenticare il tuo account qui. Non è cambiato nulla.';

  @override
  String get moveForgetNotSaved =>
      'Il tuo account è stato tolto da questa sessione, ma questo browser non ha potuto salvare la modifica. Riprova.';

  @override
  String get walkthroughImportLink => 'Uso già Mostro: importa le mie parole';

  @override
  String get migrateTitle => 'Importa il tuo account';

  @override
  String get migrateHeading => 'Usi già Mostro?';

  @override
  String get migrateBody =>
      'Porta qui il tuo account con le 12 parole segrete di cui hai fatto il backup. La tua reputazione viene con loro, e il nodo ti restituisce le tue operazioni.';

  @override
  String get migrateOldAddressNote =>
      'Arrivi dal vecchio indirizzo web, mostro.network/app? Fai prima il backup delle parole lì, poi importale qui.';

  @override
  String get migrateImportButton => 'Importa le mie parole';

  @override
  String get migrateStartFresh => 'Sono nuovo su Mostro';

  @override
  String get migrateImporting => 'Importazione dell\'account…';

  @override
  String get migrateFirstRunNotSaved =>
      'Il tuo account è importato, ma l\'app non ha potuto salvare la fine della configurazione. Potresti rivedere l\'introduzione.';

  @override
  String deviceClockAheadTitle(String amount) {
    return 'L\'orologio del tuo dispositivo è avanti di $amount';
  }

  @override
  String deviceClockBehindTitle(String amount) {
    return 'L\'orologio del tuo dispositivo è indietro di $amount';
  }

  @override
  String get deviceClockWrongBody =>
      'Gli ordini, la chat e il tuo wallet potrebbero non funzionare. Attiva data e ora automatiche.';

  @override
  String get deviceClockUnverifiedTitle =>
      'Impossibile controllare l\'orologio del tuo dispositivo';

  @override
  String get deviceClockUnverifiedBody =>
      'Impossibile ottenere un\'ora affidabile dai relay. Se il tuo orologio è sbagliato, gli ordini, la chat e il tuo wallet potrebbero non funzionare. Assicurati che data e ora automatiche siano attive.';

  @override
  String get deviceClockOpenSettings => 'Impostazioni data';

  @override
  String deviceClockMinutes(int count) {
    return '$count min';
  }

  @override
  String get drawerSupportMenuItem => 'Supporto';

  @override
  String get supportScreenTitle => 'Supporto';

  @override
  String get supportGeneralSection => 'Supporto Mostro';

  @override
  String get supportNoNodeChannels =>
      'L\'app non conosce canali di supporto per questo nodo. Chiedi al supporto Mostro qui sopra.';

  @override
  String get supportWebsiteLabel => 'Sito web';

  @override
  String get supportGeneralNote =>
      'Canali di supporto generale di Mostro e del suo nodo. Ogni comunità è indipendente e offre supporto sui propri canali.';

  @override
  String get supportCommunitySubtitle => 'Supporto della comunità del tuo nodo';

  @override
  String get identityUnreadableTitle =>
      'Impossibile leggere le tue parole segrete';

  @override
  String get identityUnreadableBody =>
      'Chiudi del tutto l\'app e riaprila. Fino ad allora puoi vedere gli ordini, ma non crearne né accettarne.';

  @override
  String get identityUnreadableAccountBody =>
      'Chiudi del tutto l\'app e riaprila. Se continua a succedere, importa le tue parole segrete o genera un nuovo utente.';

  @override
  String get identityNotSavedTitle => 'Impossibile salvare il tuo utente';

  @override
  String get identityNotSavedBody =>
      'Questo dispositivo non ha permesso di salvare le tue parole segrete. Chiudi l\'app e riaprila. Fino ad allora puoi vedere gli ordini, ma non crearne né accettarne.';

  @override
  String get identityProblemOpenAccount => 'Vai all\'account';

  @override
  String get identityNotSavedMessage =>
      'Non è stato possibile salvare il tuo utente su questo dispositivo. Chiudi l\'app e riaprila.';

  @override
  String get identityStorageRefusedMessage =>
      'Questo dispositivo non può salvare un utente in questo momento, quindi non è stato modificato nulla. Chiudi l\'app e riaprila.';

  @override
  String get importFailedMessage =>
      'Non è stato possibile importare l\'utente. Controlla i registri nelle impostazioni per scoprire la causa.';

  @override
  String get replaceUnreadableIdentityTitle =>
      'Sostituire l\'utente su questo dispositivo?';

  @override
  String get replaceUnreadableIdentityBody =>
      'Non è stato possibile leggere il tuo utente attuale, ma potrebbe tornare chiudendo e riaprendo l\'app. Se continui senza avere le sue parole segrete, potresti perderlo per sempre, insieme ai suoi scambi aperti.';
}
