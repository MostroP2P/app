// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appName => 'Mostro';

  @override
  String get loading => 'Carregant…';

  @override
  String get actionFailedAnnouncement => 'L\'acció ha fallat';

  @override
  String get cancel => 'Cancel·lar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get done => 'Fet';

  @override
  String get skip => 'Ometre';

  @override
  String get chatTimestampYesterday => 'Ahir';

  @override
  String get disputesEmptyState => 'Aquí apareixeran les teves disputes';

  @override
  String get disputeAttachFile => 'Adjuntar fitxer';

  @override
  String get disputeWriteMessageHint => 'Escriu un missatge…';

  @override
  String get disputeSend => 'Enviar';

  @override
  String get orderDispute => 'Disputa de l\'ordre';

  @override
  String get disputeSolverAssigned =>
      'Un àrbitre ha agafat la teva disputa. Aviat contactarà amb tu aquí.';

  @override
  String get disputeChatClosed =>
      'Aquesta disputa s\'ha resolt. El xat està tancat.';

  @override
  String get messageCopied => 'Copiat';

  @override
  String get disputeLoadError =>
      'No s\'han pogut carregar les disputes. Torna-ho a provar.';

  @override
  String get disputeSolverNotAssigned =>
      'Cap àrbitre ha agafat aquesta disputa encara. Podràs escriure quan algú l\'agafi.';

  @override
  String get disputeNotFound => 'No s\'ha trobat la disputa.';

  @override
  String get disputeNotFoundForOrder =>
      'No s\'ha trobat cap disputa per a aquesta ordre.';

  @override
  String get disputeResolved => 'Resolta';

  @override
  String get disputeSuccessfullyCompleted => 'Completada amb èxit';

  @override
  String get disputeCoopCancelMessage =>
      'L\'ordre s\'ha cancel·lat de mutu acord. No s\'ha transferit cap fons.';

  @override
  String orderLabel(String orderId) {
    return 'Ordre $orderId';
  }

  @override
  String get disputeStatusClosed => 'Tancada';

  @override
  String disputeWith(String role, String counterparty) {
    return 'Disputa amb el $role: $counterparty';
  }

  @override
  String get seller => 'Venedor';

  @override
  String get buyer => 'Comprador';

  @override
  String get disputeStatusInitiated => 'Iniciada';

  @override
  String get disputeStatusInProgress => 'En curs';

  @override
  String get disputeStatusResolved => 'Resolta';

  @override
  String get disputeInProgress =>
      'Aquesta disputa està en curs. Un àrbitre està revisant el teu cas.';

  @override
  String get disputeInstruction1 =>
      'Espera que un àrbitre agafi la teva disputa. Quan arribi, comparteix les proves que ajudin a aclarir la situació.';

  @override
  String get disputeInstruction2 =>
      'La decisió final es prendrà a partir de les proves presentades.';

  @override
  String get disputeInstruction3 =>
      'Si no respons, el sistema entendrà que no vols col·laborar i podries perdre la disputa.';

  @override
  String disputeOpenedByYouAgainstSeller(String counterparty) {
    return 'Has obert aquesta disputa contra el venedor $counterparty. Llegeix atentament el següent:';
  }

  @override
  String disputeOpenedByYouAgainstBuyer(String counterparty) {
    return 'Has obert aquesta disputa contra el comprador $counterparty. Llegeix atentament el següent:';
  }

  @override
  String get disputeWaitingForAdmin =>
      'Esperant que un àrbitre agafi la disputa';

  @override
  String get disputeLostFundsToBuyer =>
      'L\'àrbitre ha resolt la disputa a favor del comprador. Els sats s\'han alliberat al comprador.';

  @override
  String get disputeLostFundsToSeller =>
      'L\'àrbitre ha cancel·lat l\'ordre i ha tornat els sats al venedor. No has rebut els sats.';

  @override
  String get walkthroughWelcomeTitle => 'Bitcoin P2P, sense KYC';

  @override
  String get walkthroughWelcomeBody1 =>
      'Mostro és una plataforma d\'intercanvi entre persones (P2P) que et permet comprar i vendre Bitcoin amb qualsevol moneda i mètode de pagament, sense KYC i sense haver de donar les teves dades a ningú.';

  @override
  String get walkthroughWelcomeBody2 =>
      'Funciona sobre Nostr, cosa que el fa resistent a la censura. Ningú no et pot impedir operar.';

  @override
  String get walkthroughPrivacyTitle => 'Privacitat per defecte';

  @override
  String get walkthroughPrivacyBody1 =>
      'Mostro genera una identitat nova per a cada operació, de manera que no es poden relacionar entre elles.';

  @override
  String get walkthroughPrivacyBody2 =>
      'També pots decidir quanta privacitat vols:';

  @override
  String get walkthroughReputationModeName => 'Mode de reputació';

  @override
  String get walkthroughReputationModeBody =>
      'Permet que els altres vegin les teves operacions completades i el teu nivell de confiança.';

  @override
  String get walkthroughFullPrivacyModeName => 'Mode de privacitat total';

  @override
  String get walkthroughFullPrivacyModeBody =>
      'No acumules reputació, però la teva activitat és completament anònima.';

  @override
  String get walkthroughPrivacyFooter =>
      'Pots canviar de mode quan vulguis des de la pantalla Compte. També és allà on has de desar les teves paraules secretes: són l\'única manera de recuperar el compte.';

  @override
  String get walkthroughHeldTitle => 'Seguretat a cada pas';

  @override
  String get walkthroughHeldBody1 =>
      'Els sats del venedor queden bloquejats fins que acaba l\'operació. Això protegeix totes dues parts.';

  @override
  String get walkthroughHeldBody2 =>
      'A més, l\'app està pensada perquè qualsevol persona la pugui fer servir de manera fàcil i intuïtiva.';

  @override
  String get walkthroughChatTitle => 'Xat totalment xifrat';

  @override
  String get walkthroughChatBody1 =>
      'Cada operació té el seu propi xat privat, xifrat d\'extrem a extrem. Només tu i la teva contrapart el podeu llegir, tret que algú de vosaltres en comparteixi la clau.';

  @override
  String get walkthroughChatBody2 =>
      'En una disputa, si comparteixes aquesta clau amb l\'àrbitre, podrà llegir el xat i ajudar a resoldre-la.';

  @override
  String get walkthroughTakeTitle => 'Agafa una ordre';

  @override
  String get walkthroughTakeBody1 =>
      'Explora el llibre d\'ordres, tria\'n una que et convingui i segueix l\'operació pas a pas.';

  @override
  String get walkthroughTakeBody2 =>
      'Podràs consultar el perfil de la teva contrapart, xatejar de manera segura i completar l\'operació sense complicacions.';

  @override
  String get walkthroughMakeTitle => 'No trobes el que necessites?';

  @override
  String get walkthroughMakeBody1 =>
      'També pots crear la teva pròpia ordre i esperar que algú l\'agafi.';

  @override
  String get walkthroughMakeBody2 =>
      'Indica l\'import i el mètode de pagament que prefereixis. Mostro s\'encarrega de la resta.';

  @override
  String get walkthroughNext => 'Següent';

  @override
  String walkthroughStepCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String walkthroughStepSemantics(int current, int total) {
    return 'Pas $current de $total';
  }

  @override
  String get tabBuyBtc => 'Comprar BTC';

  @override
  String get tabSellBtc => 'Vendre BTC';

  @override
  String get filterButtonLabel => 'Filtrar';

  @override
  String filtersActiveCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filtres actius',
      one: '1 filtre actiu',
    );
    return '$_temp0';
  }

  @override
  String get noOrdersAvailable => 'No hi ha ordres disponibles';

  @override
  String get justNow => 'Ara mateix';

  @override
  String minutesAgo(int m) {
    return 'fa $m min';
  }

  @override
  String hoursAgo(int h) {
    return 'fa $h h';
  }

  @override
  String daysAgo(int d) {
    return 'fa $d d';
  }

  @override
  String get invoiceRejected =>
      'El node ha rebutjat aquesta factura. Comprova\'n l\'import i la caducitat, i afegeix-ne una de nova.';

  @override
  String get invoiceCopied => 'Factura copiada';

  @override
  String get submitButtonLabel => 'Enviar';

  @override
  String get orderAlreadyTaken => 'Algú ja ha agafat aquesta ordre';

  @override
  String get nodeProtocolUnsupported =>
      'Aquest node Mostro fa servir una versió del protocol que aquesta app no admet. Tria un altre node a Configuració, o mira si hi ha una actualització de l\'app';

  @override
  String get nodeCapabilitiesUnknown =>
      'Encara s\'està comprovant què admet el node Mostro seleccionat. Torna-ho a provar d\'aquí a un moment';

  @override
  String get tradeOnOtherNode =>
      'Aquesta operació és d\'un altre node Mostro. Canvia a aquell node per gestionar-la';

  @override
  String get mostroMaintenanceMode =>
      'El node Mostro al qual estàs connectat està en manteniment. Torna-ho a provar més tard, o connecta\'t a un altre node Mostro a Configuració';

  @override
  String get storageUnavailable =>
      'L\'app no pot crear ni agafar ordres mentre la base de dades local no estigui disponible. Reinicia l\'app i torna-ho a provar';

  @override
  String get rangeOrderWithSats =>
      'Una ordre amb rang no pot tenir un import fix en sats: es posa a preu de mercat quan algú l\'agafa.';

  @override
  String get orderIdCopied => 'ID de l\'ordre copiat';

  @override
  String get comingSoonMessage => 'Aviat disponible';

  @override
  String get tradeStatusCompleted => 'Completada';

  @override
  String get tradeStatusCancelled => 'Cancel·lada';

  @override
  String get tradeStatusDisputed => 'En disputa';

  @override
  String get accountScreenTitle => 'Compte';

  @override
  String get secretWordsTitle => 'Paraules secretes';

  @override
  String get privacyCardTitle => 'Privacitat';

  @override
  String get reputationMode => 'Mode de reputació';

  @override
  String get reputationModeSubtitle =>
      'Les teves operacions compten per a la teva reputació pública';

  @override
  String get fullPrivacyMode => 'Mode de privacitat total';

  @override
  String get fullPrivacyModeSubtitle =>
      'Cada operació fa servir una identitat nova, sense reputació';

  @override
  String get generateNewUserButton => 'Generar un usuari nou';

  @override
  String get importMostroUserButton => 'Importar usuari de Mostro';

  @override
  String get generateNewUserDialogTitle => 'Vols generar un usuari nou?';

  @override
  String get generateNewUserDialogContent =>
      'Es crearà una identitat completament nova. Les teves paraules secretes actuals deixaran de funcionar: assegura\'t que les tens desades abans de continuar.';

  @override
  String get continueButtonLabel => 'Continuar';

  @override
  String get importMnemonicDialogTitle => 'Importar paraules secretes';

  @override
  String get importMnemonicHintText => 'Escriu les teves 12 paraules secretes';

  @override
  String get importButtonLabel => 'Importar';

  @override
  String get refreshUserDialogTitle => 'Vols actualitzar l\'usuari?';

  @override
  String get refreshUserDialogContent =>
      'Es tornaran a demanar les teves operacions i ordres al node Mostro. Fes-ho si creus que les dades no estan sincronitzades o que hi falten ordres.';

  @override
  String get hideButtonLabel => 'Amagar';

  @override
  String get showWordsButton => 'Mostrar paraules';

  @override
  String get settingsScreenTitle => 'Configuració';

  @override
  String get languageSettingTitle => 'Idioma';

  @override
  String get appearanceSettingTitle => 'Aparença';

  @override
  String get appearanceDialogTitle => 'Aparença';

  @override
  String get fiatCurrencyUnset => 'No definida';

  @override
  String get lightningAddressSettingTitle => 'Adreça Lightning';

  @override
  String get nwcWalletSettingTitle => 'Moneder NWC';

  @override
  String get relaysSettingTitle => 'Relays';

  @override
  String get pushNotificationsSettingTitle => 'Notificacions push';

  @override
  String get logReportSettingTitle => 'Registre de diagnòstic';

  @override
  String get mostroNodeSettingTitle => 'Node Mostro';

  @override
  String get themeDark => 'Fosc';

  @override
  String get themeLight => 'Clar';

  @override
  String get themeSystemDefault => 'El del sistema';

  @override
  String get lightningAddressDialogTitle => 'Adreça Lightning';

  @override
  String get lightningAddressHintText => 'usuari@domini.com';

  @override
  String get invalidLightningAddressFormat =>
      'Ha de tenir el format usuari@domini';

  @override
  String get clearButtonLabel => 'Esborrar';

  @override
  String get saveButtonLabel => 'Desar';

  @override
  String get scanQrCodeTitle => 'Escanejar codi QR';

  @override
  String get selectLanguageTitle => 'Tria l\'idioma';

  @override
  String get selectCurrencyDialogTitle => 'Tria la moneda';

  @override
  String get addRelayDialogTitle => 'Afegir relay';

  @override
  String get addButtonLabel => 'Afegir';

  @override
  String get relayHintText => 'wss://relay.example.com';

  @override
  String get relayErrorMustStartWithWss => 'Ha de començar per wss://';

  @override
  String get relayErrorUrlTooShort => 'La URL és massa curta';

  @override
  String get relayErrorDuplicate => 'El relay ja és a la llista';

  @override
  String get pasteQrCodeHeading => 'Enganxar contingut del codi QR';

  @override
  String get pasteButtonLabel => 'Enganxar';

  @override
  String get clipboardEmptyError => 'El porta-retalls és buit';

  @override
  String get enterValueError => 'Introdueix un valor';

  @override
  String get trustedBadgeLabel => 'De confiança';

  @override
  String get confirmButtonLabel => 'Confirmar';

  @override
  String get selectMostroNode => 'Tria un node';

  @override
  String get addCustomNode => 'Afegir el teu propi node';

  @override
  String get nodePubkeyFieldLabel => 'Clau pública';

  @override
  String get nodePubkeyFieldHint => 'Hex de 64 caràcters o npub…';

  @override
  String get nodeNameOptionalLabel => 'Nom (opcional)';

  @override
  String get invalidPubkeyFormat =>
      'Introdueix una clau pública vàlida (hex de 64 caràcters o npub)';

  @override
  String get privateKeyNotAllowed =>
      'Això és una clau privada: no la comparteixis mai. Escriu-hi la clau pública del node';

  @override
  String get nodeAlreadyExists => 'Aquest node ja és a la llista';

  @override
  String get nodeAddedSuccess => 'Node afegit';

  @override
  String nodeSwitchedSuccess(String nodeName) {
    return 'Ara fas servir $nodeName';
  }

  @override
  String get errorSwitchingNode => 'No s\'ha pogut canviar de node';

  @override
  String get cannotRemoveActiveNode =>
      'No pots eliminar el node actiu: primer canvia a un altre node';

  @override
  String get deleteCustomNodeTitle => 'Eliminar el node';

  @override
  String get deleteCustomNodeMessage =>
      'Vols eliminar aquest node de la teva llista?';

  @override
  String get deleteCustomNodeConfirm => 'Eliminar';

  @override
  String get nodeRemovedSuccess => 'Node eliminat';

  @override
  String get nodeStorageUnavailable =>
      'La base de dades local no està a punt. Reinicia l\'app i torna-ho a provar';

  @override
  String nodeSelectorSubtitle(String code) {
    return 'Ordres i monedes per a $code, la teva moneda';
  }

  @override
  String get nodeSelectorSubtitleNoCurrency => 'Ordres obertes a cada node';

  @override
  String nodeMissingCurrencyChip(String code) {
    return 'NO $code';
  }

  @override
  String get nodeOrdersNowLabel => 'ordres ara';

  @override
  String get nodeNoOrdersLabel => 'cap ordre';

  @override
  String nodeOrdersInCurrency(int count, String code) {
    return '· $count en $code';
  }

  @override
  String get nodeFeeLabel => 'comissió';

  @override
  String get nodeFeeTooltip =>
      'Mostro reparteix la comissió entre les dues parts.';

  @override
  String get nodePerTradeLabel => 'per operació';

  @override
  String get nodeCustodyLightning => 'Custòdia Lightning';

  @override
  String nodeCustodyCashu(String mint) {
    return 'Custòdia Cashu · $mint';
  }

  @override
  String get nodeCustodyUnknown => 'Custòdia —';

  @override
  String nodeBondPct(String pct) {
    return 'Fiança $pct %';
  }

  @override
  String get nodeBondNone => 'Sense fiança';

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
    return 'En línia · $_temp0';
  }

  @override
  String get nodeStatusNoUsefulOrders => 'Cap ordre en les teves monedes';

  @override
  String nodeStatusUnreachable(String ago) {
    return 'No respon · última connexió $ago';
  }

  @override
  String get nodeStatusUnreachableNoSignal => 'No respon';

  @override
  String get nodeChoiceSubtitle => 'Tria el node Mostro on vols operar';

  @override
  String get nodeOperatorDisclaimer =>
      'L\'equip de desenvolupament de Mostro no és responsable de l\'ús que els operadors de nodes facin de la plataforma. Cada operador controla el seu propi node Mostro i és l\'únic responsable dels seus actes. Si fas servir Mostro, acceptes la plena responsabilitat de les teves operacions i reconeixes que l\'equip de desenvolupament no té cap control sobre els operadors de cada node.';

  @override
  String get nodeChoiceConfirm => 'Triar aquest node';

  @override
  String get nodeChoiceSaveFailed =>
      'No s\'ha pogut desar la teva tria. Torna-ho a provar.';

  @override
  String get nodeVerifyKeyWarning =>
      'Verifica la clau amb l\'operador. Un node fals pot veure les teves ordres.';

  @override
  String get nodeInvalidPubkeyShort => 'Aquesta no és una clau pública vàlida.';

  @override
  String get nodeNameFieldHint => 'Mostro local';

  @override
  String get nodePubkeyCopied => 'Clau copiada';

  @override
  String get nodeNotSelectableOffline => 'Aquest node no respon';

  @override
  String get nodeStatsLoading => 'Carregant dades del node';

  @override
  String get nodeSwitchConfirmTitle => 'Canviar de node?';

  @override
  String nodeSwitchConfirmBody(String currentNode, String newNode) {
    return 'Tens una operació en curs a $currentNode. Hi continuarà; el llibre d\'ordres ara mostrarà $newNode.';
  }

  @override
  String get nodeSwitchConfirmAction => 'Canviar de node';

  @override
  String get nodeTradesCheckFailed =>
      'No s\'han pogut comprovar les teves operacions. Torna-ho a provar.';

  @override
  String get notificationsScreenTitle => 'Notificacions';

  @override
  String get markAllAsReadMenuItem => 'Marcar-ho tot com a llegit';

  @override
  String get clearAllMenuItem => 'Esborrar-ho tot';

  @override
  String get youMustBackUpYourAccount => 'Has de desar el teu compte';

  @override
  String get tapToViewAndSaveSecretWords =>
      'Toca per veure i desar les teves paraules secretes.';

  @override
  String get noNotifications => 'No hi ha notificacions';

  @override
  String get markAsRead => 'Marcar com a llegida';

  @override
  String get deleteNotificationLabel => 'Eliminar';

  @override
  String get rateScreenHeader => 'VALORAR';

  @override
  String get successfulOrder => 'Ordre completada';

  @override
  String get closeRatingButton => 'TANCAR';

  @override
  String get aboutScreenTitle => 'Quant a';

  @override
  String get linkCopiedToClipboard => 'Enllaç copiat al porta-retalls';

  @override
  String get pubkeyLabel => 'Clau pública';

  @override
  String get relaysLabel => 'Relays';

  @override
  String get footerTagline => 'Codi obert. Sense custòdia. Privat.';

  @override
  String get drawerTitle => 'Mostro';

  @override
  String get drawerTagline => 'Intercanvi P2P';

  @override
  String get drawerStageBadge => 'Beta';

  @override
  String drawerVersion(String version) {
    return 'Versió $version';
  }

  @override
  String get drawerAccountMenuItem => 'Compte';

  @override
  String get drawerSettingsMenuItem => 'Configuració';

  @override
  String get drawerAboutMenuItem => 'Quant a';

  @override
  String get navOrderBook => 'Llibre d\'ordres';

  @override
  String get navMyTrades => 'Operacions';

  @override
  String get navChat => 'Xat';

  @override
  String get loadingOrders => 'Carregant les ordres…';

  @override
  String get errorLoadingOrders =>
      'No s\'han pogut carregar les ordres. Comprova la connexió.';

  @override
  String get retry => 'Reintentar';

  @override
  String disableRelayLabel(String url) {
    return 'Desactivar el relay $url';
  }

  @override
  String enableRelayLabel(String url) {
    return 'Activar el relay $url';
  }

  @override
  String get removeRelayTooltip => 'Eliminar el relay';

  @override
  String get relayAddFailed => 'No s\'ha pogut afegir el relay';

  @override
  String get relayRemoveFailed => 'No s\'ha pogut eliminar el relay';

  @override
  String get backupRitualSecondFailureMessage =>
      'Tampoc no és correcta. Revisa i desa les teves paraules secretes, i torna a fer la verificació des del principi.';

  @override
  String get cancelTradeDialogTitle => 'Cancel·lar l\'operació?';

  @override
  String get cancelTradeDialogContent =>
      'Demanaràs una cancel·lació de mutu acord. La teva contrapart també hi ha d\'estar d\'acord perquè l\'operació quedi cancel·lada del tot.';

  @override
  String get cancelTradeDialogContentNotStarted =>
      'L\'operació encara no ha començat, així que es cancel·la de seguida. No cal que la teva contrapart hi estigui d\'acord.';

  @override
  String get cancelTradeDialogContentMaybeStarted =>
      'Si l\'operació encara no ha començat, es cancel·la de seguida. Si ja ha començat, la teva contrapart també hi ha d\'estar d\'acord.';

  @override
  String get noButtonLabel => 'No';

  @override
  String get yesButtonLabel => 'Sí';

  @override
  String get yesCancelButtonLabel => 'Sí, cancel·lar';

  @override
  String get cancelRequestSent => 'Sol·licitud de cancel·lació enviada';

  @override
  String get cancelRequestFailed =>
      'No s\'ha pogut cancel·lar. Torna-ho a provar.';

  @override
  String get tradeCardCancelRequestedByMeTitle => 'Cancel·lació sol·licitada';

  @override
  String get tradeCardCancelRequestedByMeMessage =>
      'Has demanat cancel·lar aquesta operació. Continua oberta fins que la teva contrapart també la cancel·li. Si no respon, pots obrir una disputa.';

  @override
  String get tradeCardCancelRequestedByPeerTitle =>
      'La teva contrapart vol cancel·lar';

  @override
  String get tradeCardCancelRequestedByPeerMessage =>
      'Ha demanat cancel·lar aquesta operació. Accepta-ho per acabar-la sense moure fons, o continua amb l\'operació.';

  @override
  String get tradeCancelRequestedByMeNotice =>
      'Has demanat cancel·lar aquesta operació. Continua oberta fins que la teva contrapart també la cancel·li. Si no respon, pots obrir una disputa.';

  @override
  String get tradeCancelRequestedByPeerNotice =>
      'La teva contrapart ha demanat cancel·lar aquesta operació. Accepta-ho per acabar-la sense moure fons, o continua amb l\'operació.';

  @override
  String get acceptCancelButton => 'Acceptar cancel·lació';

  @override
  String get cancelTradeDialogContentAccept =>
      'La contrapart ha demanat cancel·lar. Si cancel·les ara, l\'operació s\'acaba per a tots dos i no es mou cap fons.';

  @override
  String get fiatSentFailed =>
      'No s\'ha pogut marcar el pagament com a enviat. Torna-ho a provar.';

  @override
  String get releaseFailed => 'No s\'han pogut alliberar. Torna-ho a provar.';

  @override
  String get releasePendingLabel => 'Alliberant… esperant el node';

  @override
  String get releaseSentNotice =>
      'Alliberament enviat. El node pot trigar fins a un minut a confirmar-lo.';

  @override
  String get releaseUnconfirmedNotice =>
      'El node encara no ha confirmat l\'alliberament. Si l\'ordre no s\'actualitza, pots tornar a alliberar.';

  @override
  String get cancelTradeButton => 'Cancel·lar l\'operació';

  @override
  String get payHoldInvoiceButton => 'Pagar la factura';

  @override
  String get openDisputeButton => 'Obrir una disputa';

  @override
  String get releaseSatsButton => 'Alliberar sats';

  @override
  String get confirmReleaseSatsButton => 'Confirmar i alliberar els sats';

  @override
  String get shareOrderButton => 'Compartir l\'ordre';

  @override
  String get orderPillYouAreSelling => 'ESTÀS VENENT';

  @override
  String get orderPillYouAreBuying => 'ESTÀS COMPRANT';

  @override
  String get myOrderSellTitle => 'La teva ordre de venda';

  @override
  String get myOrderBuyTitle => 'La teva ordre de compra';

  @override
  String get cancelOrderFailed =>
      'No s\'ha pogut cancel·lar l\'ordre. Torna-ho a provar.';

  @override
  String get closeButtonLabel => 'Tancar';

  @override
  String get copyButtonLabel => 'Copiar';

  @override
  String get orderStatusWaitingForTaker => 'Esperant un prenedor';

  @override
  String get orderStatusInProgress => 'En curs';

  @override
  String get orderStatusExpired => 'Caducada';

  @override
  String get copyOrderIdTooltip => 'Copiar ID de l\'ordre';

  @override
  String get orderNotFoundTitle => 'No s\'ha trobat l\'ordre';

  @override
  String get orderNotFoundMessage => 'Aquesta ordre ja no està disponible.';

  @override
  String get orderCancelledSuccess => 'S\'ha cancel·lat l\'ordre.';

  @override
  String get aboutDocumentationTitle => 'Documentació';

  @override
  String get aboutMostroNodeTitle => 'Node Mostro';

  @override
  String get aboutVersionLabel => 'Versió';

  @override
  String get aboutCommitHashLabel => 'Hash del commit';

  @override
  String get aboutLicenseLabel => 'Llicència';

  @override
  String get aboutLicenseName => 'AGPLv3+';

  @override
  String get aboutGithubRepoName => 'MostroP2P/app';

  @override
  String get aboutCopiedToClipboard => 'Copiat al porta-retalls';

  @override
  String get aboutLicenseDialogTitle => 'GNU Affero General Public License v3';

  @override
  String get aboutNodeLoadingText => 'Carregant la informació del node…';

  @override
  String get aboutNodeUnavailable => 'Informació del node no disponible';

  @override
  String get aboutNodeRetry => 'Reintentar';

  @override
  String get aboutLightningNetworkSection => 'Lightning Network';

  @override
  String get aboutFiatCurrenciesLabel => 'Monedes fiat';

  @override
  String get aboutPriceSourceLabel => 'Font';

  @override
  String get aboutPriceSection => 'Preu';

  @override
  String get aboutPriceSourcesFootnote =>
      'Les fonts de preus són els proveïdors de les cotitzacions que el node publica ara; si n\'hi ha cap que ha fallat o s\'ha deixat de banda, no surt a la llista.';

  @override
  String get aboutMostroVersionLabel => 'Versió de Mostro';

  @override
  String get aboutMostroCommitLabel => 'Commit de Mostro';

  @override
  String get aboutHoldInvoiceExpLabel => 'Caducitat de la factura de retenció';

  @override
  String get aboutHoldInvoiceCltvLabel => 'CLTV de la factura de retenció';

  @override
  String get aboutInvoiceExpWindowLabel => 'Termini de caducitat de la factura';

  @override
  String get aboutProofOfWorkLabel => 'Prova de treball';

  @override
  String get aboutMaxOrdersPerResponseLabel => 'Màx. ordres/resposta';

  @override
  String get aboutLndVersionLabel => 'Versió d\'LND';

  @override
  String get aboutSupportedChainsLabel => 'Cadenes admeses';

  @override
  String get aboutSupportedNetworksLabel => 'Xarxes admeses';

  @override
  String get aboutSatoshisSuffix => 'satoshis';

  @override
  String get aboutBlocksSuffix => 'blocs';

  @override
  String get aboutFiatCurrenciesAll => 'Totes';

  @override
  String get aboutAntiAbuseBondSection => 'Fiança antiabús';

  @override
  String get aboutBondEnabledValue => 'Activada';

  @override
  String get aboutBondDisabledValue => 'Desactivada';

  @override
  String get aboutBondUnsupportedValue => 'No admesa';

  @override
  String get aboutBondStatusLabel => 'Estat de la fiança';

  @override
  String get aboutBondAppliesToLabel => 'S\'aplica a';

  @override
  String get aboutBondAppliesToTakers => 'Prenedors';

  @override
  String get aboutBondAppliesToMakers => 'Creadors';

  @override
  String get aboutBondAppliesToBoth => 'Creadors i prenedors';

  @override
  String get aboutBondAmountLabel => 'Import de la fiança';

  @override
  String get aboutBondBaseAmountLabel => 'Fiança mínima';

  @override
  String get aboutBondNodeShareLabel => 'Part del node d\'una fiança perduda';

  @override
  String get aboutBondSlashOnTimeoutLabel => 'Es perd si un pas caduca';

  @override
  String get aboutBondClaimWindowLabel => 'Període per reclamar el pagament';

  @override
  String aboutBondClaimWindowValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dies',
      one: '$countString dia',
    );
    return '$_temp0';
  }

  @override
  String get openDisputeFailed =>
      'No s\'ha pogut obrir la disputa. Torna-ho a provar.';

  @override
  String get openDisputeTitle => 'Obrir una disputa';

  @override
  String get openDisputeConfirmation =>
      'Segur que vols obrir una disputa? L\'operació passarà a un àrbitre i no es pot desfer.';

  @override
  String get disputeAlreadyOpen =>
      'Ja hi ha una disputa oberta per a aquesta operació.';

  @override
  String get tradeNotDisputable =>
      'Només es pot obrir una disputa quan els fons d\'aquesta operació ja estan bloquejats.';

  @override
  String get tradeWaitingInvoiceBuyerInstruction =>
      'Envia la teva factura Lightning perquè el venedor pugui bloquejar els fons.';

  @override
  String get tradeWaitingInvoiceSellerInstruction =>
      'Esperant que el comprador enviï la seva factura Lightning.';

  @override
  String get tradeWaitingPaymentSellerInstruction =>
      'Paga la factura per bloquejar els sats i començar l\'operació.';

  @override
  String get tradeLoadError =>
      'S\'ha produït un error en carregar l\'operació.';

  @override
  String get tradeWaitingForHoldInvoice => 'Esperant la factura…';

  @override
  String get shareButtonLabel => 'Compartir';

  @override
  String get shareFailed => 'No s\'ha pogut compartir la factura';

  @override
  String get waitingForPaymentConfirmation =>
      'Esperant la confirmació del pagament…';

  @override
  String get orderNoLongerActive => 'Aquesta ordre ja no està activa';

  @override
  String get tradeNoLongerYours => 'Ja no formes part d\'aquesta operació';

  @override
  String get sessionTimeoutMessage =>
      'No s\'ha rebut cap resposta. Comprova la connexió i torna-ho a provar més tard.';

  @override
  String get noRelayAcceptedMessage =>
      'Cap relay ha acceptat el teu missatge. Comprova els relays a Configuració i torna-ho a provar';

  @override
  String get noIdentityFoundMessage =>
      'No hi ha cap usuari carregat. Obre Compte per veure què cal fer.';

  @override
  String get failedToLoadSecretWordsMessage =>
      'No s\'han pogut llegir les teves paraules secretes en aquest dispositiu. Tanca l\'app i torna-la a obrir.';

  @override
  String get privacyModesInfoTitle => 'Modes de privacitat';

  @override
  String get privacyModesInfoContent =>
      'El mode de reputació permet que els altres vegin les teves operacions completades.\n\nEl mode de privacitat total manté la teva activitat completament anònima: no es crea cap reputació.';

  @override
  String get failedToGenerateIdentityMessage =>
      'No s\'ha pogut generar l\'usuari. Consulta els registres a Configuració per veure\'n la causa.';

  @override
  String get pendingWipeBannerTitle =>
      'Les dades de l\'usuari anterior encara són en aquest dispositiu';

  @override
  String get pendingWipeBannerBody =>
      'En eliminar la identitat anterior, no se n\'han pogut esborrar les operacions i els xats d\'aquest dispositiu. L\'app ho tornarà a provar la propera vegada que generis o importis un usuari.';

  @override
  String get pendingWipeBlockedMessage =>
      'No s\'han pogut esborrar les dades de l\'usuari anterior d\'aquest dispositiu, així que no s\'ha configurat l\'usuari nou i s\'ha mantingut l\'actual. Torna-ho a provar.';

  @override
  String get wipeNotRecordedMessage =>
      'L\'usuari actual no s\'ha pogut eliminar de manera segura, així que no s\'ha canviat res. Torna-ho a provar.';

  @override
  String get identitySwapStorageUnavailableMessage =>
      'L\'emmagatzematge d\'aquest dispositiu no està disponible ara mateix, així que s\'ha mantingut l\'usuari actual i no s\'ha canviat res. Reinicia l\'app i torna-ho a provar.';

  @override
  String get identitySwapPreviousNotReloadedMessage =>
      'No s\'ha pogut configurar l\'usuari nou, i l\'usuari actual no s\'ha pogut restaurar del tot. Reinicia l\'app per tornar-lo a carregar.';

  @override
  String get invalidMnemonicMessage =>
      'Paraules secretes no vàlides. Revisa-les i torna-ho a provar.';

  @override
  String get enterValidMnemonicError =>
      'Escriu les teves 12 paraules secretes.';

  @override
  String get orderBookRefreshedMessage => 'Llibre d\'ordres actualitzat';

  @override
  String get refreshFailedMessage => 'No s\'ha pogut actualitzar';

  @override
  String get refreshButtonLabel => 'Actualitzar';

  @override
  String get okButtonLabel => 'D\'acord';

  @override
  String get moreInformationTooltip => 'Més informació';

  @override
  String get backedUpBadgeLabel => 'Desades';

  @override
  String get backupBannerTitle => 'Protegeix la teva reputació';

  @override
  String get backupBannerSubtitle =>
      'Desa les teves 12 paraules: només són 60 segons.';

  @override
  String get failedToSaveBackupStatusMessage =>
      'No s\'ha pogut desar l\'estat de la còpia. Torna-ho a provar.';

  @override
  String get backupRitualStep1Title => 'Pas 1 de 3 · Apunta les teves paraules';

  @override
  String get backupRitualStep2Title => 'Pas 2 de 3 · Verificar';

  @override
  String get backupRitualStep3Title => 'Pas 3 de 3 · Fet';

  @override
  String get backupRitualWarningTitle => 'Escriu-les en un paper. ';

  @override
  String get backupRitualWarningBody =>
      'No les guardis en fotos, captures de pantalla ni al núvol: qualsevol que tingui aquestes 12 paraules et pot robar la reputació.';

  @override
  String get wordsHiddenOnLeaveNote =>
      'S\'amagaran quan surtis d\'aquesta pantalla';

  @override
  String get wroteThemDownVerifyButton => 'Ja les he apuntat: verificar';

  @override
  String get tapCorrectWordsTitle => 'Toca les paraules correctes';

  @override
  String get verifyInstructionsBody =>
      'Te\'n demanem 3 a l\'atzar. Si les encertes, sabrem que les tens ben apuntades.';

  @override
  String optionsForWordLabel(int number) {
    return 'OPCIONS PER A LA PARAULA NÚM. $number';
  }

  @override
  String get wrongPickMessage =>
      'No és aquesta: revisa el paper i torna-ho a provar.';

  @override
  String get allWordsCorrectMessage => 'Les 3 paraules són correctes';

  @override
  String get reviewWordsButton => 'Veure les paraules';

  @override
  String get accountBackedUpTitle => 'Ja tens el compte protegit';

  @override
  String get accountBackedUpBody =>
      'La teva reputació està segura. Si mai perds el mòbil, restaura el compte amb les teves 12 paraules.';

  @override
  String wordNumberLabel(int number) {
    return 'Paraula núm. $number';
  }

  @override
  String get backupTriggerBody =>
      'La teva reputació viu en una clau que només tens tu. Si perds el mòbil, perds aquesta reputació: ';

  @override
  String get backupTriggerBodyHighlight => 'desa-la en 60 segons.';

  @override
  String get backupStepWriteDown => 'Apunta les teves 12 paraules en un paper';

  @override
  String get backupStepVerifyRandom =>
      'Te\'n demanem 3 a l\'atzar per confirmar-ho';

  @override
  String get backupStepSecured => 'Fet: el teu compte està protegit';

  @override
  String get backupNowButton => 'Desar-les ara';

  @override
  String get backupLaterButton => 'Ho faré més tard';

  @override
  String get nwcConnectionFailedMessage =>
      'La connexió ha fallat. Comprova l\'URI de NWC i torna-ho a provar.';

  @override
  String get clipboardInvalidNwcUriMessage =>
      'El porta-retalls no conté cap URI de NWC vàlid.';

  @override
  String get scanQrButtonLabel => 'Escanejar QR';

  @override
  String get connectButtonLabel => 'Connectar';

  @override
  String get walletDisconnectedMessage => 'Moneder desconnectat';

  @override
  String get relayLabel => 'Relay';

  @override
  String get disconnectButtonLabel => 'Desconnectar';

  @override
  String relaysMoreSuffix(int count) {
    return '(+$count més)';
  }

  @override
  String get chooseNotificationEventsSubtitle =>
      'Tria quins esdeveniments mostren una notificació a l\'app.';

  @override
  String get notifTradeUpdatesTitle => 'Novetats de les operacions';

  @override
  String get notifTradeUpdatesSubtitle =>
      'Canvis d\'estat de les teves operacions actives';

  @override
  String get notifNewMessagesTitle => 'Missatges nous';

  @override
  String get notifNewMessagesSubtitle => 'Missatges de la teva contrapart';

  @override
  String get notifPaymentAlertsTitle => 'Avisos de pagament';

  @override
  String get notifPaymentAlertsSubtitle =>
      'Confirmacions i errors dels pagaments Lightning';

  @override
  String get notifDisputeUpdatesTitle => 'Novetats de les disputes';

  @override
  String get notifDisputeUpdatesSubtitle =>
      'Accions de l\'àrbitre i resolucions de disputes';

  @override
  String get notifAnnouncementsTitle => 'Anuncis';

  @override
  String get notifAnnouncementsSubtitle =>
      'Noves versions, incidències i canvis de relays, signats pel projecte Mostro';

  @override
  String get announcementsGroupSubtitle =>
      'Els anuncis es llegeixen dels relays i no es responen mai: no s\'envia res sobre tu.';

  @override
  String get announcementLevelInfo => 'Anunci';

  @override
  String get announcementLevelWarning => 'Avís';

  @override
  String get announcementLevelCritical => 'Actualització de seguretat';

  @override
  String get announcementOpenLink => 'Obrir l\'enllaç';

  @override
  String get notificationsBellCritical =>
      'Notificacions, hi ha una actualització de seguretat sense llegir';

  @override
  String get notificationsBellUpdateAvailable =>
      'Notificacions, hi ha una versió nova de l\'app';

  @override
  String updateBannerTitle(String version) {
    return 'Hi ha una versió nova de l\'app: $version';
  }

  @override
  String get updateBannerSubtitle => 'Toca per actualitzar.';

  @override
  String updateDialogTitle(String version) {
    return 'Actualitza l\'app a la versió $version';
  }

  @override
  String updateDialogBody(String installed) {
    return 'Tens instal·lada la versió $installed.';
  }

  @override
  String get updateOpenZapstore => 'Obrir a Zapstore';

  @override
  String get updateDownloadApk => 'Baixar l\'APK';

  @override
  String get updateOpenReleasePage => 'Veure la versió a GitHub';

  @override
  String get updateNotNow => 'Ara no';

  @override
  String get updateLinkFailed => 'No s\'ha pogut obrir l\'enllaç.';

  @override
  String get searchCurrenciesHint => 'Cerca monedes…';

  @override
  String get noCurrenciesFoundMessage => 'No s\'ha trobat cap moneda';

  @override
  String get shareLogsTooltip => 'Compartir registres';

  @override
  String get noLogsToShareTooltip => 'No hi ha registres per compartir';

  @override
  String get noLogEntriesMessage => 'No hi ha entrades al registre';

  @override
  String get failedToShareLogsMessage =>
      'No s\'han pogut compartir els registres';

  @override
  String get logReportShareHeading => 'Registre de diagnòstic de Mostro';

  @override
  String get tradeFilterAll => 'Totes';

  @override
  String get tradeFilterPending => 'Pendent';

  @override
  String get tradeFilterWaitingInvoice => 'Esperant factura';

  @override
  String get tradeFilterWaitingPayment => 'Esperant pagament';

  @override
  String get tradeFilterActive => 'Activa';

  @override
  String get tradeFilterFiatSent => 'Fiat enviat';

  @override
  String get tradeFilterSuccess => 'Amb èxit';

  @override
  String get tradeFilterCanceled => 'Cancel·lada';

  @override
  String get tradeFilterDispute => 'Disputa';

  @override
  String get menuTooltip => 'Menú';

  @override
  String get noTradesTitle => 'Cap operació';

  @override
  String get noTradesSubtitle =>
      'Aquí hi apareixeran les teves operacions actives i completades.';

  @override
  String get couldNotLoadTradesMessage =>
      'No s\'han pogut carregar les operacions';

  @override
  String get sellingBitcoin => 'Venda de bitcoin';

  @override
  String get buyingBitcoin => 'Compra de bitcoin';

  @override
  String get tradeInstructionActiveBuyer =>
      'Quan hagis enviat els diners, marca-ho aquí sota. Obre una disputa només si el venedor deixa de respondre.';

  @override
  String get tradeInstructionFiatSentBuyer =>
      'Pagament marcat com a enviat. Esperant que el venedor en confirmi la recepció i alliberi els teus sats.';

  @override
  String get tradeInstructionActiveSeller =>
      'Dona al comprador les instruccions de pagament pel xat de dalt.';

  @override
  String get tradeInstructionFiatSentSeller =>
      'El comprador ha confirmat que ha enviat el pagament. Quan comprovis que l\'has rebut, allibera els sats.';

  @override
  String get tradeInstructionDisputed =>
      'S\'ha assignat un àrbitre a la disputa. Es posarà en contacte amb tu a través de l\'app.';

  @override
  String get tradeInstructionPending =>
      'La teva ordre està publicada i espera que algú l\'agafi. La pots cancel·lar en qualsevol moment.';

  @override
  String get tradeInstructionCancelled =>
      'Aquesta operació s\'ha cancel·lat. No hi ha hagut cap intercanvi de fons.';

  @override
  String get tradeInstructionInProgress => 'Operació en curs.';

  @override
  String get theAgreedAmount => 'l\'import acordat';

  @override
  String get tradeHeadlinePending => 'Esperant que algú agafi la teva ordre';

  @override
  String get tradeHeadlineInProgress => 'S\'està preparant l\'operació';

  @override
  String get tradeHeadlineWaitingInvoiceBuyer =>
      'Comparteix una factura Lightning per rebre els teus sats';

  @override
  String get tradeHeadlineWaitingInvoiceSeller =>
      'Esperant que el comprador comparteixi una factura';

  @override
  String get tradeHeadlineWaitingPaymentBuyer =>
      'Esperant que el venedor bloquegi els sats';

  @override
  String get tradeHeadlineWaitingPaymentSeller =>
      'Paga la factura per bloquejar els sats';

  @override
  String tradeHeadlineActiveBuyer(String amount) {
    return 'Envia $amount al venedor';
  }

  @override
  String tradeHeadlineActiveSeller(String amount) {
    return 'Esperant que el comprador enviï $amount';
  }

  @override
  String get tradeHeadlineFiatSentBuyer =>
      'Esperant que el venedor alliberi els teus sats';

  @override
  String tradeHeadlineFiatSentSeller(String amount) {
    return 'Confirma que has rebut $amount';
  }

  @override
  String get tradeHeadlineDisputed => 'Disputa en curs';

  @override
  String get tradeHeadlineCancelled => 'Ordre cancel·lada';

  @override
  String get tradeHeadlineLoading => 'Carregant l\'operació…';

  @override
  String get tradeTimerPendingConsequence =>
      'Si caduca, l\'ordre es retira del llibre. No afectarà la teva reputació.';

  @override
  String get tradeTimerExpiryBackToBook =>
      'Si caduca, l\'ordre torna al llibre.';

  @override
  String get tradeTimerExpiryCancelled => 'Si caduca, l\'ordre es cancel·la.';

  @override
  String get tradeTimerEscrowCancels =>
      'Temps aproximat. Si s\'esgota, Mostro cancel·la l\'operació.';

  @override
  String get tradeTimerEscrowDisputes =>
      'Temps aproximat. Si s\'esgota, Mostro obre una disputa.';

  @override
  String get tradeTimerEscrowCancellingBuyer =>
      'Mostro està a punt de cancel·lar l\'operació i tornar els sats al venedor.';

  @override
  String get tradeTimerEscrowCancellingSeller =>
      'Mostro està a punt de cancel·lar l\'operació. Els teus sats es queden al teu moneder.';

  @override
  String get tradeTimerEscrowDisputing =>
      'Està a punt d\'obrir-se una disputa.';

  @override
  String get tradeStepOrderTaken => 'Ordre agafada';

  @override
  String get tradeStepWaitingTaker => 'Esperant un prenedor';

  @override
  String get tradeStepInvoiceBuyer => 'El venedor bloqueja els sats';

  @override
  String get tradeStepInvoiceSeller => 'Bloqueges els sats';

  @override
  String get tradeStepFiatBuyer => 'Envies el pagament';

  @override
  String get tradeStepFiatSeller => 'El comprador envia el pagament';

  @override
  String get tradeStepReleaseBuyer => 'El venedor allibera els teus sats';

  @override
  String get tradeStepReleaseSeller => 'Confirmes i alliberes els sats';

  @override
  String get tradeStepPayoutBuyer => 'Mostro t\'envia els teus sats';

  @override
  String get tradeStepRate => 'Valorar l\'operació';

  @override
  String tradeCreatedAtLabel(String date) {
    return 'creada $date';
  }

  @override
  String stepIndicator(int current, int total) {
    return 'PAS $current DE $total';
  }

  @override
  String get addLightningInvoiceButton => 'Afegir la factura Lightning';

  @override
  String get viewDisputeButton => 'Veure la disputa';

  @override
  String get yourTradeTimelineTitle => 'LA TEVA OPERACIÓ';

  @override
  String get messageSendFailed =>
      'No s\'ha pogut enviar el missatge. Torna-ho a provar.';

  @override
  String get invalidTradeId => 'ID d\'operació no vàlid';

  @override
  String get selectForDetailsHint => 'Tria ℹ o 👤\nper veure\'n els detalls';

  @override
  String noMessagesYet(String handle) {
    return 'Encara no hi ha missatges.\nSaluda $handle!';
  }

  @override
  String get exchangeInfoTooltip => 'Informació de l\'operació';

  @override
  String get userInfoTooltip => 'Informació de l\'usuari';

  @override
  String chattingWith(String handle) {
    return 'Estàs xatejant amb $handle';
  }

  @override
  String get unknownPeerHandle => 'Desconegut';

  @override
  String get messagesTab => 'Missatges';

  @override
  String get disputesTab => 'Disputes';

  @override
  String get tradeInformationTitle => 'Informació de l\'operació';

  @override
  String get orderIdLabel => 'ID de l\'ordre';

  @override
  String get fiatAmountLabel => 'Import en fiat';

  @override
  String get satsAmountLabel => 'Import en sats';

  @override
  String get peerReputationUnavailable =>
      'La reputació d\'aquest usuari no està disponible';

  @override
  String get statusLabel => 'Estat';

  @override
  String get paymentMethodLabel => 'Mètode de pagament';

  @override
  String get createdLabel => 'Creada';

  @override
  String get userInformationTitle => 'Informació de l\'usuari';

  @override
  String get fileTypeVideo => 'Vídeo';

  @override
  String get fileTypeImage => 'Imatge';

  @override
  String get fileTypeArchive => 'Arxiu comprimit';

  @override
  String get fileTypeFile => 'Fitxer';

  @override
  String buyingSatsAmount(String sats) {
    return 'Compres $sats sats';
  }

  @override
  String sellingSatsAmount(String sats) {
    return 'Vens $sats sats';
  }

  @override
  String get viewOrderLink => 'Veure l\'ordre';

  @override
  String timeLeftLabel(String time) {
    return 'Queden $time';
  }

  @override
  String get invoiceNoLongerExpected =>
      'Aquesta ordre ja no espera cap factura. S\'està actualitzant el seu estat…';

  @override
  String get invoicePayoutInFlight =>
      'El node encara està pagant la teva factura anterior. Si aquell pagament falla, te\'n demanarà una de nova.';

  @override
  String get invoiceAwaitingNode =>
      'Enviada. El node encara no ha respost: quan respongui, aniràs directament a l\'operació.';

  @override
  String get invoiceAwaitingNodeLong =>
      'El node encara no respon. Si l\'operació no avança, torna-la a enviar.';

  @override
  String get invoiceSubmitInFlight =>
      'Ja s\'està enviant una factura per a aquesta ordre. Espera la resposta.';

  @override
  String get waitingForTradeAmount =>
      'Esperant l\'import de l\'operació. Torna-ho a provar d\'aquí a una estona.';

  @override
  String get fetchingTradeAmount => 'Obtenint l\'import de l\'operació…';

  @override
  String get enterInvoiceManually => 'Introduir la factura a mà';

  @override
  String get rangeAmountTakeAction => 'Agafar l\'ordre';

  @override
  String orderAmountOutOfRange(int min, int max) {
    return 'L\'import ha d\'estar entre $min i $max sats en aquest node Mostro';
  }

  @override
  String orderCurrencyNotAccepted(String currency) {
    return 'Aquest node Mostro no accepta $currency. Tria una altra moneda';
  }

  @override
  String orderAmountOutOfRangeFiat(int min, int max, String currency) {
    return 'L\'import ha d\'estar entre $min i $max $currency en aquest node Mostro';
  }

  @override
  String get priceTypeMarket => 'Mercat';

  @override
  String get priceTypeFixed => 'Fix';

  @override
  String get priceTypeInfoTooltip => 'Informació sobre el tipus de preu';

  @override
  String get premiumSectionLabel => 'Prima';

  @override
  String get fixedPriceRangeNotAvailable =>
      'El preu fix no està disponible per a ordres amb rang. Desactiva el rang per fer servir un preu fix.';

  @override
  String get priceTypesDialogTitle => 'Tipus de preu';

  @override
  String get priceTypesDialogContent =>
      'Preu de mercat: la teva ordre segueix la cotització del mercat, amb la prima o el descompte que hi posis.\n\nPreu fix: tu fixes l\'import exacte en sats; no segueix el mercat.';

  @override
  String get newOrderTitle => 'Ordre nova';

  @override
  String get amountSectionSell => 'Quant reps';

  @override
  String get amountSectionBuy => 'Quant pagues';

  @override
  String get amountModeSingle => 'Únic';

  @override
  String get amountModeRange => 'Rang';

  @override
  String get amountMinLabel => 'Mínim';

  @override
  String get amountMaxLabel => 'Màxim';

  @override
  String paymentMethodsChosenCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString seleccionats',
      one: '1 seleccionat',
      zero: 'cap seleccionat',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodAdd => 'Afegir';

  @override
  String get paymentMethodSearchHint => 'Cercar mètodes';

  @override
  String get customPaymentMethodLabel => 'Mètode de pagament personalitzat';

  @override
  String get priceSectionTitle => 'Preu';

  @override
  String premiumSellAbove(String premium) {
    return 'Vens un $premium % per sobre del preu de mercat';
  }

  @override
  String premiumSellBelow(String premium) {
    return 'Vens un $premium % per sota del mercat';
  }

  @override
  String premiumBuyBelow(String premium) {
    return 'Pagues un $premium % menys que el mercat';
  }

  @override
  String premiumBuyAbove(String premium) {
    return 'Pagues un $premium % més';
  }

  @override
  String get premiumExactMarket => 'Preu de mercat exacte';

  @override
  String get fixedPriceNote =>
      'Amb preu fix, l\'ordre no segueix el mercat: l\'import en sats es queda exactament com l\'escrius.';

  @override
  String get fixedSatsLabelSell => 'Sats que vens';

  @override
  String get fixedSatsLabelBuy => 'Sats que compres';

  @override
  String get previewHintNoAmount =>
      'Escriu un import i aquí veuràs com queda l\'ordre.';

  @override
  String previewSellMarket(String amount, String premium, String active) {
    return 'Vens BTC per $amount a preu de mercat $premium$active';
  }

  @override
  String previewSellMarketExact(String amount, String active) {
    return 'Vens BTC per $amount a preu de mercat$active';
  }

  @override
  String previewBuyMarket(String amount, String premium, String active) {
    return 'Compres BTC per $amount a preu de mercat $premium$active';
  }

  @override
  String previewBuyMarketExact(String amount, String active) {
    return 'Compres BTC per $amount a preu de mercat$active';
  }

  @override
  String previewSellFixed(String sats, String amount, String active) {
    return 'Vens $sats per $amount a preu fix$active';
  }

  @override
  String previewBuyFixed(String sats, String amount, String active) {
    return 'Compres $sats per $amount a preu fix$active';
  }

  @override
  String previewActiveSuffix(String hours) {
    return ' · activa $hours';
  }

  @override
  String get publishOrder => 'Publicar l\'ordre';

  @override
  String removePaymentMethod(String method) {
    return 'Treure $method';
  }

  @override
  String get satsUnitLabel => 'sats';

  @override
  String satsAmount(String amount) {
    return '$amount sats';
  }

  @override
  String durationHours(int hours) {
    return '$hours h';
  }

  @override
  String get paymentMethodsLabel => 'Mètodes de pagament';

  @override
  String get customPaymentMethodHint => 'Mètode de pagament personalitzat…';

  @override
  String amountRangeError(String min, String max) {
    return 'L\'import ha de ser entre $min i $max';
  }

  @override
  String get enterAmountTitle => 'Introdueix l\'import';

  @override
  String minMaxRangeLabel(String min, String max, String currency) {
    return 'Mín.: $min – Màx.: $max $currency';
  }

  @override
  String get ratingFailed =>
      'No s\'ha pogut enviar la valoració. Torna-ho a provar.';

  @override
  String get submitUppercaseButton => 'ENVIAR';

  @override
  String selectStarTooltip(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Triar $countString estrelles',
      one: 'Triar 1 estrella',
    );
    return '$_temp0';
  }

  @override
  String get disputeDetailsTitle => 'Detalls de la disputa';

  @override
  String get disputeIdLabel => 'ID de la disputa';

  @override
  String disputeReasonLabel(String reason) {
    return 'Motiu: $reason';
  }

  @override
  String get solverLabel => 'Àrbitre';

  @override
  String get serberoLabel => 'Serbero';

  @override
  String get disputeSerberoAssigned =>
      'Serbero, un assistent automàtic, t\'està ajudant amb la disputa. Et farà unes quantes preguntes aquí i, si cal, passarà el cas a una persona.';

  @override
  String get disputeSolverTookOver =>
      'Un àrbitre s\'ha fet càrrec de la teva disputa.';

  @override
  String get disputeScreenTitle => 'Disputa';

  @override
  String get filtersDialogTitle => 'Filtres';

  @override
  String get resetButton => 'Restablir';

  @override
  String get currencyLabel => 'Moneda';

  @override
  String get ratingLabel => 'Valoració';

  @override
  String get applyButton => 'Aplicar';

  @override
  String get successLabel => 'Fet';

  @override
  String get copyButton => 'Copiar';

  @override
  String get shareButton => 'Compartir';

  @override
  String sendSatsToAddress(String sats) {
    return 'Enviar $sats sats a:';
  }

  @override
  String get changeButton => 'Canviar';

  @override
  String get unableToOpenNotification =>
      'No s\'han pogut obrir els detalls de la notificació.';

  @override
  String get reasonBestPremium => 'Millor prima';

  @override
  String get reasonMostReputable => 'Millor reputació';

  @override
  String get marketPriceCaption => 'Preu de mercat';

  @override
  String get sortNewest => 'Més recents';

  @override
  String ordersCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ordres',
      one: '1 ordre',
    );
    return '$_temp0';
  }

  @override
  String get sortBestPremium => 'Millor prima';

  @override
  String get sortBestReputation => 'Millor reputació';

  @override
  String get sortSheetTitle => 'Ordenar per';

  @override
  String get orderCardPremiumCaption => 'prima';

  @override
  String get orderCardPriceCaption => 'preu';

  @override
  String orderFixedAmount(String sats) {
    return 'Import fix · per $sats';
  }

  @override
  String get reputationNew => 'Nou';

  @override
  String get bottomNavBook => 'Llibre';

  @override
  String get bottomNavTrades => 'Operacions';

  @override
  String get fabDismissHint => 'Toca fora per tancar';

  @override
  String get addOrderFabLabel => 'Crear una ordre';

  @override
  String get ordersEmptyHint =>
      'Les ordres noves apareixen aquí tan bon punt es publiquen.';

  @override
  String get ordersEmptyFilteredHint =>
      'Cap ordre no coincideix amb els teus filtres.';

  @override
  String get clearFiltersButton => 'Treure els filtres';

  @override
  String get hideEarlierEvents => 'Amagar esdeveniments anteriors';

  @override
  String viewEarlierEvents(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veure $countString esdeveniments anteriors',
      one: 'Veure 1 esdeveniment anterior',
    );
    return '$_temp0';
  }

  @override
  String get goToTrade => 'Anar a l\'operació';

  @override
  String get disputeWord => 'Disputa';

  @override
  String get tradeWord => 'Operació';

  @override
  String get notifSectionRecent => 'Recents';

  @override
  String notificationDeletedSnack(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString notificacions eliminades',
      one: 'Notificació eliminada',
    );
    return '$_temp0';
  }

  @override
  String get notificationDeletedUndo => 'Desfer';

  @override
  String get payingStatus => 'Pagant…';

  @override
  String get payWithWalletButton => 'Pagar amb el moneder';

  @override
  String get nwcPayFailedInsufficientBalance =>
      'El teu moneder no ha pogut pagar: no té prou saldo. Paga aquesta factura des d\'un altre moneder o cancel·la l\'operació.';

  @override
  String get nwcPayFailedQuotaExceeded =>
      'El teu moneder no ha pogut pagar: ha esgotat el límit de despesa d\'aquesta connexió. Paga aquesta factura des d\'un altre moneder o cancel·la l\'operació.';

  @override
  String get nwcPayFailedRestricted =>
      'El teu moneder ha rebutjat aquest pagament: la connexió no té permís per fer-lo. Paga aquesta factura des d\'un altre moneder o cancel·la l\'operació.';

  @override
  String get nwcPayFailedPaymentFailed =>
      'El teu moneder ha intentat pagar, però el pagament ha fallat. Paga aquesta factura des d\'un altre moneder o cancel·la l\'operació.';

  @override
  String get nwcPayFailedTimeout =>
      'El teu moneder no ha respost a temps. Comprova-hi el pagament abans de pagar aquesta factura des d\'un altre moneder, o cancel·la l\'operació.';

  @override
  String get nwcPayFailedOther =>
      'El teu moneder no ha confirmat aquest pagament. Comprova-ho al moneder abans de pagar aquesta factura des d\'un altre, o cancel·la l\'operació.';

  @override
  String get generatingInvoiceNwc => 'Generant la factura amb NWC…';

  @override
  String get unableToGenerateInvoice =>
      'No s\'ha pogut generar la factura automàticament';

  @override
  String get avatarIconLabel => 'Icona de l\'avatar';

  @override
  String get disputeDescResolvedBuyerFavour =>
      'Disputa resolta a favor del comprador';

  @override
  String get disputeDescResolvedYourFavour => 'Disputa resolta a favor teu';

  @override
  String get disputeDescResolvedSellerFavour =>
      'Disputa resolta a favor del venedor';

  @override
  String get disputeDescCooperativeCancel => 'Ordre cancel·lada de mutu acord';

  @override
  String get disputeDescResolved => 'Disputa resolta';

  @override
  String get disputeDescYouOpened => 'Has obert aquesta disputa';

  @override
  String get disputeDescCounterpartOpened =>
      'La teva contrapart ha obert aquesta disputa';

  @override
  String get notificationsBellNoUnread => 'Notificacions, cap sense llegir';

  @override
  String get notificationsBellBackupActive =>
      'Notificacions, recordatori de còpia de seguretat actiu';

  @override
  String notificationsBellUnread(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificacions, $countString sense llegir',
      one: 'Notificacions, 1 sense llegir',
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
      other: '$countString de nous',
      one: '1 de nou',
    );
    return '$_temp0';
  }

  @override
  String get bondSlashedViewPolicy => 'Veure la política';

  @override
  String get bondSlashedViewTrade => 'Veure l\'operació';

  @override
  String bondSlashedTradeNoticeDispute(String sats) {
    return 'Has perdut la teva fiança de $sats sats en aquesta disputa.';
  }

  @override
  String bondSlashedTradeNoticeTimeout(String sats) {
    return 'Has perdut la teva fiança de $sats sats perquè un pas ha caducat.';
  }

  @override
  String get bondSlashedTitle => 'Fiança perduda';

  @override
  String bondSlashedMessageTimeout(String amount, String orderId) {
    return 'Has perdut la teva fiança de $amount sats de l\'ordre $orderId perquè un pas ha caducat. L\'estat de la teva ordre no canvia.';
  }

  @override
  String bondSlashedMessageDispute(String amount, String orderId) {
    return 'Has perdut la teva fiança de $amount sats de l\'ordre $orderId en resoldre\'s la disputa. L\'estat de la teva ordre no canvia.';
  }

  @override
  String get bondSlashedCauseTimeout => 'Un pas ha caducat';

  @override
  String get bondSlashedCauseDispute => 'Resolució de la disputa';

  @override
  String get bondSlashedDetailOrder => 'Ordre';

  @override
  String get bondSlashedDetailAmount => 'Import de la fiança';

  @override
  String get bondSlashedDetailCause => 'Causa';

  @override
  String get bondSlashedDetailFiat => 'Fiat';

  @override
  String get bondSlashedDetailPaymentMethod => 'Mètode de pagament';

  @override
  String aboutDaysValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dies',
      one: '$countString dia',
    );
    return '$_temp0';
  }

  @override
  String get aboutCashuEscrowSection => 'Custòdia Cashu';

  @override
  String get aboutCashuMintUrlLabel => 'Mint';

  @override
  String get aboutCashuLocktimeLabel => 'Temps de bloqueig de la custòdia';

  @override
  String get aboutCashuSettlementMarginLabel => 'Marge de liquidació';

  @override
  String get escrowModeLightning => 'Lightning';

  @override
  String get escrowModeCashu => 'Cashu';

  @override
  String get escrowModeUnknown => 'No anunciat';

  @override
  String get settingsEscrowOverrideTitle =>
      'Sistema de custòdia (desenvolupament)';

  @override
  String get settingsEscrowOverrideSubtitle =>
      'Prova Cashu amb un node que encara no l\'anuncia. Només en versions de depuració.';

  @override
  String get settingsForceCashuLabel => 'Forçar la custòdia Cashu';

  @override
  String get settingsCashuMintOverrideLabel => 'URL del mint alternativa';

  @override
  String get settingsCashuMintOverrideApply => 'Aplicar';

  @override
  String get settingsCashuMintOverrideInvalid =>
      'Aquesta no és una URL de mint vàlida. Fes servir http o https amb un servidor.';

  @override
  String settingsEscrowEffectiveMode(String mode) {
    return 'Sistema efectiu: $mode';
  }

  @override
  String settingsEscrowEffectiveMint(String mint) {
    return 'Mint efectiu: $mint';
  }

  @override
  String get settingsEscrowCashuUnavailable =>
      'Cashu no pot funcionar sense un mint: configura\'n un a sota.';

  @override
  String get tradeStatusPayoutPending => 'Pagament pendent';

  @override
  String get tradeHeadlinePayoutPending => 'Esperant els teus sats';

  @override
  String get tradeInstructionPayoutPending =>
      'El venedor ha alliberat els teus sats i Mostro te\'ls envia. Si el pagament falla, pots afegir una factura Lightning nova.';

  @override
  String get tradeScreenTitle => 'La teva operació';

  @override
  String get tradeChipWaiting => 'ESPERANT';

  @override
  String get tradeChipActive => 'ACTIVA';

  @override
  String get tradeChipYourTurn => 'ET TOCA';

  @override
  String get tradeChipDispute => 'DISPUTA';

  @override
  String get tradeChatLockedNote =>
      'Encara no hi ha xat: fins que l\'operació no estigui activa, cap de les dues parts sap qui és l\'altra.';

  @override
  String get tradeChatEncrypted => 'Xifrat d\'extrem a extrem';

  @override
  String get tradeChatClosed => 'Conversa tancada · veure missatges';

  @override
  String get tradeChatWithBuyer => 'Xat amb el comprador';

  @override
  String get tradeChatWithSeller => 'Xat amb el venedor';

  @override
  String get tradeChatWithCounterpart => 'Xat amb la teva contrapart';

  @override
  String tradeChatNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString missatges nous',
      one: '1 missatge nou',
    );
    return '$_temp0';
  }

  @override
  String get tradeChatOpen => 'Obrir';

  @override
  String get tradeChatClosedAnnouncement =>
      'La conversa s\'ha tancat. Encara en pots llegir els missatges';

  @override
  String get tradeBodyWaitingPaymentBuyer =>
      'El venedor està bloquejant els sats. Quan estiguin bloquejats, et tocarà pagar.';

  @override
  String tradeBodyActiveSeller(String method) {
    return 'Comparteix les teves dades de $method al xat de dalt.';
  }

  @override
  String tradeBodyActiveBuyer(String method) {
    return 'Per $method, amb les dades que t\'ha passat al xat. Quan l\'hagis enviat, marca-ho aquí sota.';
  }

  @override
  String tradeBodyFiatSentSeller(String method) {
    return 'El comprador ha marcat el pagament com a enviat. Comprova el teu compte de $method abans d\'alliberar.';
  }

  @override
  String tradeBodyActiveBuyerStablecoin(String method) {
    return 'Envia\'l per $method, a l\'adreça que t\'ha passat al xat: en una altra xarxa es podria perdre. Després enganxa l\'identificador de la transacció al xat (és la teva prova en una disputa) i marca-ho aquí sota.';
  }

  @override
  String tradeBodyActiveSellerStablecoin(String method) {
    return 'Comparteix la teva adreça de $method al xat de dalt.';
  }

  @override
  String tradeBodyFiatSentSellerStablecoin(String method) {
    return 'El comprador ha marcat el pagament com a enviat. Abans d\'alliberar, comprova que ha arribat a la teva adreça de $method, amb l\'identificador de la transacció del xat.';
  }

  @override
  String tradeBodyActiveBuyerBtcPegged(String method) {
    return 'Envia\'l per $method, a l\'adreça que t\'ha passat al xat, amb una comissió prou alta perquè es confirmi aviat: el venedor només allibera quan s\'ha confirmat. Després enganxa l\'identificador de la transacció al xat (és la teva prova en una disputa) i marca-ho aquí sota.';
  }

  @override
  String tradeBodyActiveBuyerLiquid(String method) {
    return 'Envia\'l per $method, a l\'adreça que t\'ha passat al xat. Després enganxa al xat l\'enllaç de la transacció sense ocultar («unblinded»): Liquid amaga l\'import, i l\'enllaç el mostra al venedor i, en una disputa, a l\'àrbitre. Marca-ho aquí sota.';
  }

  @override
  String tradeBodyFiatSentSellerBtcPegged(String method) {
    return 'El comprador ha marcat el pagament com a enviat. Allibera només quan s\'hagi confirmat a $method: comprova-ho amb l\'identificador de la transacció del xat.';
  }

  @override
  String tradeBodyFiatSentSellerLiquid(String method) {
    return 'El comprador ha marcat el pagament com a enviat. Allibera només quan s\'hagi confirmat a $method: comprova l\'import amb l\'enllaç sense ocultar del xat.';
  }

  @override
  String get tradeReleaseIrreversible =>
      'L\'alliberament dels sats no es pot desfer.';

  @override
  String get tradeTimerYouHave => 'Tens';

  @override
  String get tradeTimerTheyHave => 'Té';

  @override
  String get tradeTimerOrderHas => 'Temps restant';

  @override
  String get tradeRoleBuyer => 'Comprador';

  @override
  String get tradeRoleSeller => 'Venedor';

  @override
  String get tradeFiatSentAction => 'He enviat el pagament';

  @override
  String get tradeCloseAction => 'Tancar';

  @override
  String get tradeSendRatingAction => 'Enviar valoració';

  @override
  String get tradeCompletedTitle => 'Operació completada';

  @override
  String tradeRatedCounterpart(String alias, String score) {
    return 'Has valorat $alias amb un $score';
  }

  @override
  String get tradeIdLabel => 'ID';

  @override
  String tradeCreatedTodayLabel(String time) {
    return 'creada avui, $time';
  }

  @override
  String get releaseSheetTitle => 'Alliberar els sats?';

  @override
  String get releaseSheetBody =>
      'No es pot desfer. Allibera només quan els diners siguin al teu compte.';

  @override
  String get releaseSheetConfirm => 'Sí, alliberar';

  @override
  String get releaseSheetBack => 'Enrere';

  @override
  String get orderSideChipSell => 'Venent BTC';

  @override
  String get orderSideChipBuy => 'Comprant BTC';

  @override
  String orderDetailMarketPremium(String premium) {
    return 'Preu de mercat · prima $premium';
  }

  @override
  String myOrderWaitingNote(String ago) {
    return 'Publicada $ago. T\'avisarem tan bon punt algú l\'agafi: pots tancar aquesta pantalla.';
  }

  @override
  String get orderStatusTakenWaitingInvoice => 'Agafada · esperant factura';

  @override
  String get orderStatusTakenWaitingPayment => 'Agafada · esperant pagament';

  @override
  String get orderDetailCreatedLabel => 'Creada';

  @override
  String get orderDetailIdLabel => 'ID';

  @override
  String paymentMethodsMore(String first, int count) {
    return '$first +$count';
  }

  @override
  String get paymentMethodsSheetTitle => 'Mètodes de pagament';

  @override
  String get cancelOrderSheetTitle => 'Cancel·lar l\'ordre?';

  @override
  String get cancelOrderSheetBody =>
      'Es retirarà del llibre d\'ordres i no es podrà desfer.';

  @override
  String get goBackButtonLabel => 'Tornar';

  @override
  String get takeOrderYouPay => 'Pagues';

  @override
  String get takeOrderYouReceive => 'Reps';

  @override
  String get takeOrderYouSend => 'Envies';

  @override
  String takeOrderSatsFrom(String sats) {
    return 'des de $sats';
  }

  @override
  String takeOrderMarketFooter(String premium) {
    return 'Preu de mercat · prima de $premium. La xifra final es fixa quan l\'agafes.';
  }

  @override
  String takeOrderFixedFooterSeller(String sats) {
    return 'Import fix · el venedor demana $sats';
  }

  @override
  String takeOrderFixedFooterBuyer(String sats) {
    return 'Import fix · el comprador ofereix $sats';
  }

  @override
  String get counterpartySeller => 'Venedor';

  @override
  String get counterpartyBuyer => 'Comprador';

  @override
  String get takeOrderPayWithLabel => 'Pagues amb';

  @override
  String get takeOrderPaidWithLabel => 'Et paguen amb';

  @override
  String get takeOrderPublishedLabel => 'Publicada';

  @override
  String get takeOrderNoteBuyer =>
      'Quan l\'agafis, el venedor bloquejarà els sats a Mostro. Només pagues quan ja estiguin bloquejats.';

  @override
  String get takeOrderNoteSeller =>
      'Quan l\'agafis, bloquejaràs els sats a Mostro. El comprador paga després.';

  @override
  String get takeOrderButton => 'Agafar l\'ordre';

  @override
  String get takeOrderTaking => 'Agafant…';

  @override
  String get takeOrderUnavailable => 'Ja no està disponible';

  @override
  String get takeOrderFailed =>
      'No s\'ha pogut agafar l\'ordre. Torna-ho a provar.';

  @override
  String get takeOrderClosed => 'Tancada';

  @override
  String get easterEggWhitepaper =>
      '31 d\'octubre de 2008: nou pàgines, sense demanar permís a ningú. Bon Halloween.';

  @override
  String get easterEggGenesis =>
      'The Times 03/Jan/2009 Chancellor on brink of second bailout for banks';

  @override
  String get easterEggPizzaDay =>
      '22 de maig de 2010: 10.000 BTC per dues pizzes. Esperem que fossin bones.';

  @override
  String get easterEggAdvent =>
      'L\'arbre ja és muntat i el llibre d\'ordres continua obert. Ja arriba Nadal!';

  @override
  String get easterEggChristmas =>
      'Bon Nadal! D\'igual a igual, de Mostro per a tu.';

  @override
  String get easterEggChristmastide =>
      'Bones festes! Entre Nadal i Cap d\'Any, el llibre d\'ordres continua obert.';

  @override
  String get easterEggNewYear =>
      'Bon any nou! Un any més d\'operar sense demanar permís a ningú.';

  @override
  String get settingsGroupApp => 'Aplicació';

  @override
  String get settingsGroupPayments => 'Pagaments';

  @override
  String get settingsGroupNetwork => 'Xarxa';

  @override
  String get settingsGroupHelp => 'Ajuda';

  @override
  String get fiatCurrencySettingTitle => 'Moneda fiat';

  @override
  String notificationsEnabledOfTotal(int count, int total) {
    return '$count de $total';
  }

  @override
  String get notificationsAllOff => 'Desactivades';

  @override
  String get lightningAddressUnset => 'No definida';

  @override
  String get nwcWalletNotConnected => 'No connectat';

  @override
  String relaysConnectedOfTotal(int connected, int total) {
    return '$connected de $total connectats';
  }

  @override
  String get relaysSummaryHealthy =>
      'Reps les ordres i els missatges amb normalitat';

  @override
  String get relaysSummaryAtRisk => 'Pot ser que deixis de veure ordres noves';

  @override
  String get relayStatusConnected => 'Connectat';

  @override
  String get relayStatusOffline => 'Sense connexió';

  @override
  String get addRelayButtonLabel => 'Afegir relay';

  @override
  String get relaysFootnote =>
      'Els relays transporten les teves ordres i missatges. Amb menys de dos de connectats, pot ser que deixis de veure ordres noves.';

  @override
  String get lastRelayBlockedMessage =>
      'Mantén almenys un relay actiu: sense relays no pots veure ni publicar ordres.';

  @override
  String get nwcExplainerTitle => 'Connecta el teu moneder';

  @override
  String get nwcExplainerSubtitle => 'Amb Nostr Wallet Connect';

  @override
  String get nwcExplainerBody =>
      'Mostro cobrarà i pagarà les factures de les teves operacions des d\'aquest moneder, i així no hauràs de copiar mai cap factura a mà.';

  @override
  String get nwcUriFieldLabel => 'URI de connexió';

  @override
  String get nwcUriPlaceholder => 'nostr+walletconnect://…';

  @override
  String get nwcStorageFootnote =>
      'L\'URI només es guarda en aquest dispositiu i no es publica mai a Nostr.';

  @override
  String get walletConnectedMessage => 'Moneder connectat';

  @override
  String get nwcConnectedStatus => 'Connectat';

  @override
  String nwcBalanceSats(String sats) {
    return '$sats sats';
  }

  @override
  String get notificationsSystemDenied =>
      'Les notificacions estan desactivades a la configuració del sistema.';

  @override
  String get openSystemSettingsAction => 'Obrir configuració';

  @override
  String get notificationsPermissionNotAsked =>
      'Aquest navegador encara no té permís per mostrar notificacions.';

  @override
  String get allowNotificationsAction => 'Permetre les notificacions';

  @override
  String get notificationsPrivacyFootnote =>
      'Les notificacions no porten imports ni contraparts. Una notificació push passa pels servidors de Google o d\'Apple i només diu que hi ha alguna cosa per veure.';

  @override
  String get pushMasterToggleTitle => 'Notificacions push';

  @override
  String get pushMasterToggleSubtitle =>
      'Desperta l\'app quan arriba una novetat d\'una operació o un missatge del xat. La notificació en si no porta res.';

  @override
  String get pushWebStopsWithTab =>
      'S\'atura entre 30 i 48 h després que aquesta pestanya hagi fet servir Mostro per última vegada';

  @override
  String get pushStatusOff =>
      'Desactivades: no hi ha res registrat al servidor de notificacions';

  @override
  String pushStatusCleanupPending(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Desactivades: queda pendent esborrar $countString registres del servidor',
      one: 'Desactivades: queda pendent esborrar 1 registre del servidor',
    );
    return '$_temp0';
  }

  @override
  String get pushStatusNoToken =>
      'Esperant el token de notificacions d\'aquest dispositiu';

  @override
  String get pushStatusIdle =>
      'Activades: no hi ha operacions obertes per registrar';

  @override
  String pushStatusRegistered(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Registrat per a $countString operacions',
      one: 'Registrat per a 1 operació',
    );
    return '$_temp0';
  }

  @override
  String pushStatusLastRegistered(String ago) {
    return 'últim registre $ago';
  }

  @override
  String get pushStatusUnreachable =>
      'No es pot connectar amb el servidor de notificacions; es tornarà a provar';

  @override
  String get pushStatusNodeRefused =>
      'El servidor de notificacions no accepta aquest node Mostro';

  @override
  String get pushStatusRateLimited =>
      'S\'ha arribat al límit de peticions; es tornarà a provar aviat';

  @override
  String get pushUnsupportedPlatform =>
      'Les notificacions push no estan disponibles en aquesta plataforma';

  @override
  String get pushToggleSaveFailed =>
      'No s\'han pogut canviar les notificacions push';

  @override
  String get pushNewMessageBody => 'Tens un missatge nou';

  @override
  String get notificationPrefSaveFailed =>
      'No s\'ha pogut desar aquesta preferència';

  @override
  String get logsScreenTitle => 'Registres';

  @override
  String get logFilterAll => 'Tots';

  @override
  String get logFilterRelays => 'Relays';

  @override
  String get logFilterOrders => 'Ordres';

  @override
  String get logFilterPayments => 'Pagaments';

  @override
  String get verboseLoggingTitle => 'Registre detallat';

  @override
  String get verboseLoggingSubtitle => 'Més detall, més bateria';

  @override
  String get newLogsChipLabel => 'Registres nous';

  @override
  String get noLogsForFilter => 'No hi ha entrades per a aquest filtre';

  @override
  String get aboutAppSection => 'Aplicació';

  @override
  String get aboutSourceCodeLabel => 'Codi font';

  @override
  String get aboutUserGuideLabel => 'Guia d\'ús';

  @override
  String get aboutTechnicalDocsLabel => 'Documentació tècnica';

  @override
  String get aboutLanguageSpanish => 'Castellà';

  @override
  String get aboutLanguageEnglish => 'Anglès';

  @override
  String get aboutConnectedNodeTitle => 'Node connectat';

  @override
  String get aboutMinOrderCell => 'Ordre mín.';

  @override
  String get aboutMaxOrderCell => 'Ordre màx.';

  @override
  String get aboutFeeCell => 'Comissió';

  @override
  String aboutFeeValue(String value) {
    return '$value %';
  }

  @override
  String get aboutNodeDepositNone => 'No';

  @override
  String aboutNodeDepositFloor(String amount) {
    return 'mín. $amount sats';
  }

  @override
  String get aboutDepositCell => 'Fiança';

  @override
  String get aboutCurrenciesCell => 'Monedes';

  @override
  String get aboutOrderExpiryCell => 'Caducitat';

  @override
  String get aboutNodeTechnicalDataRow => 'Dades tècniques del node';

  @override
  String aboutFieldCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString camps',
      one: '$countString camp',
    );
    return '$_temp0';
  }

  @override
  String get aboutTechnicalDataTitle => 'Dades tècniques';

  @override
  String get aboutPublicKeyLabel => 'Clau pública';

  @override
  String get aboutOrderExpiryLabel => 'Caducitat de les ordres';

  @override
  String get aboutWaitingTimeoutLabel => 'Temps màxim d\'espera';

  @override
  String aboutHoursShort(int count) {
    return '$count h';
  }

  @override
  String aboutSecondsShort(int count) {
    return '$count s';
  }

  @override
  String get aboutAliasLabel => 'Àlies';

  @override
  String get aboutNodePublicKeyLabel => 'Clau pública del node';

  @override
  String get aboutNodeUriLabel => 'URI del node';

  @override
  String get aboutCommitLabel => 'Commit';

  @override
  String get aboutChainNetworkLabel => 'Cadena i xarxa';

  @override
  String get aboutTechnicalFootnote =>
      'Aquestes dades identifiquen el node amb què operes. Són útils per demanar ajuda, o per verificar-lo abans d\'enviar-hi fons.';

  @override
  String get aboutCopyAllData => 'Copiar totes les dades';

  @override
  String get tradesGroupNeedsAction => 'Necessiten la teva acció';

  @override
  String get tradesGroupInProgress => 'En curs';

  @override
  String get tradesGroupClosed => 'Tancades';

  @override
  String get tradesDirectionSell => 'Vens';

  @override
  String get tradesDirectionBondClaim => 'Reclamació de fiança';

  @override
  String get tradesDirectionBuy => 'Compres';

  @override
  String tradesCounterpartyTo(String handle) {
    return 'a $handle';
  }

  @override
  String tradesCounterpartyFrom(String handle) {
    return 'a $handle';
  }

  @override
  String get tradeListChipYourTurn => 'Et toca';

  @override
  String get tradeListChipPublished => 'Publicada';

  @override
  String get tradeListChipInProgress => 'En curs';

  @override
  String get tradeListChipWaitingInvoice => 'Esperant factura';

  @override
  String get tradeListChipWaitingPayment => 'Esperant pagament';

  @override
  String get tradeListChipWaitingSats => 'Esperant sats';

  @override
  String get tradeListChipDispute => 'En disputa';

  @override
  String get tradeListChipCompleted => 'Completada';

  @override
  String get tradeListChipCancelled => 'Cancel·lada';

  @override
  String get tradeListChipExpired => 'Caducada';

  @override
  String get tradeVerbAddInvoice => 'Afegir factura';

  @override
  String get tradeVerbPayBond => 'Pagar fiança';

  @override
  String get tradeHeadlineWaitingBond => 'Bloqueja la fiança per continuar';

  @override
  String get tradeInstructionWaitingBond =>
      'Paga la fiança per assegurar-te aquesta ordre. Mentrestant continua oberta, i se l\'endú qui pagui primer la fiança. La fiança queda bloquejada, no es gasta: s\'allibera quan l\'operació acaba o es cancel·la, i només la pots perdre si deixes passar el termini d\'un pas o perds una disputa.';

  @override
  String get tradeInstructionWaitingMakerBond =>
      'Paga la fiança per publicar la teva ordre. Fins aleshores ningú no la pot veure. La fiança queda bloquejada, no es gasta: s\'allibera quan l\'ordre acaba o es cancel·la, i només la pots perdre si deixes passar el termini d\'un pas o perds una disputa.';

  @override
  String get takeOrderBondNotice =>
      'Aquest node demana als prenedors que primer bloquegin una fiança reemborsable; es retorna quan l\'operació acaba de bona fe.';

  @override
  String takeOrderBondNoticeEstimate(String sats) {
    return 'Aquest node demana als prenedors que primer bloquegin una fiança reemborsable de ≈ $sats sats; es retorna quan l\'operació acaba de bona fe.';
  }

  @override
  String get tradeVerbPayInvoice => 'Pagar factura';

  @override
  String get tradeVerbSendPayment => 'Enviar pagament';

  @override
  String get tradeVerbReleaseSats => 'Alliberar sats';

  @override
  String get tradeVerbRate => 'Valorar';

  @override
  String get tradeListFilterAll => 'Totes';

  @override
  String get tradeListFilterActive => 'Actives';

  @override
  String get tradeListFilterCompleted => 'Completades';

  @override
  String get tradeListFilterCancelled => 'Cancel·lades';

  @override
  String get tradeListFilterTitle => 'Mostrar operacions';

  @override
  String get relativeTimeNow => 'ara';

  @override
  String relativeTimeMinutes(int count) {
    return 'fa $count min';
  }

  @override
  String relativeTimeHours(int count) {
    return 'fa $count h';
  }

  @override
  String get relativeTimeYesterday => 'ahir';

  @override
  String satsFigureEstimate(String sats) {
    return '≈ $sats sats';
  }

  @override
  String satsFigureExact(String sats) {
    return '$sats sats';
  }

  @override
  String get chatGroupActive => 'Operacions actives';

  @override
  String chatContextSellActive(String amount, String currency) {
    return 'Vens $amount $currency';
  }

  @override
  String chatContextBuyActive(String amount, String currency) {
    return 'Compres $amount $currency';
  }

  @override
  String chatContextSellClosed(String amount, String currency) {
    return 'Has venut $amount $currency';
  }

  @override
  String chatContextBuyClosed(String amount, String currency) {
    return 'Has comprat $amount $currency';
  }

  @override
  String get chatTurnAddInvoice => 'et toca afegir la factura';

  @override
  String get chatTurnPayBond => 'et toca pagar la fiança';

  @override
  String get chatTurnPayInvoice => 'et toca pagar la factura';

  @override
  String get chatTurnSendPayment => 'et toca pagar';

  @override
  String get chatTurnRelease => 'et toca alliberar';

  @override
  String get chatTurnRate => 'et toca valorar';

  @override
  String get chatYouLabel => 'Tu:';

  @override
  String get chatListFootnote =>
      'Cada conversa pertany a una operació i està xifrada d\'extrem a extrem. Quan l\'operació acaba, es queda aquí per llegir-la.';

  @override
  String get chatListEmptyTitle => 'Encara no hi ha converses';

  @override
  String get chatListEmptyBody =>
      'El xat s\'obre quan una operació passa a estar activa.';

  @override
  String get chatClosedNotice =>
      'Aquesta operació ha acabat. La conversa es queda aquí per llegir-la.';

  @override
  String disputeOpenedByYou(String time) {
    return 'L\'has obert $time';
  }

  @override
  String disputeOpenedByPeer(String time) {
    return 'La contrapart l\'ha oberta $time';
  }

  @override
  String get invoiceReceiveTitle => 'Rep els teus sats';

  @override
  String get invoiceLockTitle => 'Bloqueja els teus sats';

  @override
  String get bondTitle => 'Fiança antiabús';

  @override
  String get bondRefundableLabel => 'Fiança reemborsable';

  @override
  String get bondComesBack => 'et torna quan l\'operació s\'acaba';

  @override
  String bondFiatComesBack(String fiat) {
    return '≈ $fiat · et torna quan l\'operació s\'acaba';
  }

  @override
  String bondPaySemantics(String sats) {
    return 'Fiança reemborsable de $sats sats';
  }

  @override
  String bondReleasesIn(String time) {
    return 'Si no pagues en $time, l\'ordre queda lliure';
  }

  @override
  String bondRowHeld(String bold) {
    return 'Els sats queden $bold; no es gasten';
  }

  @override
  String get bondRowHeldBold => 'retinguts al teu moneder';

  @override
  String bondRowReleased(String bold) {
    return 'Si l\'operació acaba bé, $bold';
  }

  @override
  String get bondRowReleasedBold => 's\'allibera sola';

  @override
  String bondRowLost(String bold) {
    return 'Només la perds si hi ha una disputa i $bold';
  }

  @override
  String bondRowLostTimeout(String bold) {
    return 'La perds si deixes que un pas esgoti el temps, o si hi ha una disputa i $bold';
  }

  @override
  String get bondRowLostBold => 'la perds';

  @override
  String get bondWhyTitle => 'Per què Mostro demana una fiança';

  @override
  String get bondWhyCustody =>
      'Mostro no guarda fons, així que no pot penalitzar qui abandona una operació; la fiança fa aquesta feina i protegeix tots els usuaris dels estafadors.';

  @override
  String get bondWhyHold =>
      'El teu moneder reté els sats sense enviar-los; quan l\'operació s\'acaba, s\'alliberen sols.';

  @override
  String get bondWhyDispute =>
      'Si obres una disputa i la guanyes, també la recuperes. Només es cobra quan perds una disputa.';

  @override
  String get bondWhyDisputeTimeout =>
      'Si obres una disputa i la guanyes, també la recuperes. Només es cobra quan perds una disputa o deixes que un pas d\'espera esgoti el temps.';

  @override
  String get bondReadDocs => 'Llegir la documentació';

  @override
  String get bondContextOrder => 'Ordre';

  @override
  String bondContextBuy(String fiat) {
    return 'Compres $fiat';
  }

  @override
  String bondContextSell(String fiat) {
    return 'Vens $fiat';
  }

  @override
  String get bondContextEquals => 'La fiança és';

  @override
  String bondContextPercent(String pct) {
    return 'el $pct% de l\'import';
  }

  @override
  String get bondDontPublish => 'No publicar l\'ordre';

  @override
  String get bondAbandoned =>
      'Ordre descartada. No s\'ha publicat res ni s\'ha cobrat res.';

  @override
  String bondPublishesIn(String time) {
    return 'Encara no s\'ha publicat: si no pagues en $time, l\'ordre es descarta';
  }

  @override
  String get bondInvoiceMissingMaker =>
      'Aquest dispositiu no té cap còpia de la factura de la fiança, i el node no la torna a enviar per a una ordre que has creat tu. Descarta l\'ordre i torna-la a crear.';

  @override
  String get bondExpiredBodyMaker =>
      'No s\'ha pagat a temps: l\'ordre no s\'ha arribat a publicar i no ha sortit cap sat del teu moneder.';

  @override
  String get bondExpiredNoticeMaker =>
      'La factura de la fiança ha caducat; l\'ordre no s\'ha publicat';

  @override
  String get orderStatusWaitingBond =>
      'Esperant la teva fiança: encara no s\'ha publicat';

  @override
  String get bondAlreadyLocked =>
      'La teva fiança ja s\'havia pagat, així que l\'ordre està publicada. Cancel·la-la des de la pantalla de l\'ordre.';

  @override
  String get bondCancelRefusedTitle => 'El node no ha cancel·lat la fiança';

  @override
  String get bondCancelRefusedBody =>
      'Potser aquest node Mostro encara no permet cancel·lar una fiança sense pagar, o la teva fiança s\'acaba de pagar. Si no l\'has pagada, pots treure l\'ordre d\'aquest dispositiu. Si la factura es paga més tard, l\'ordre es publicarà igualment.';

  @override
  String get bondRemoveFromDevice => 'Treure d\'aquest dispositiu';

  @override
  String get bondLeaveMakerTitle => 'No vols publicar aquesta ordre?';

  @override
  String get bondLeaveMakerBody =>
      'L\'ordre no es publicarà i se\'n cancel·larà la factura de la fiança.';

  @override
  String get bondLeaveTakerTitle => 'No vols agafar aquesta ordre?';

  @override
  String get bondLeaveTakerBody =>
      'L\'ordre continua al llibre per a altres usuaris i es cancel·la la factura de la fiança.';

  @override
  String get bondKeepWaiting => 'Continuar esperant';

  @override
  String createOrderBondNoticeEstimate(String sats) {
    return 'Aquest node et demana bloquejar una fiança reemborsable de ≈ $sats sats abans de publicar l\'ordre; et torna quan l\'operació acaba de bona fe.';
  }

  @override
  String get createOrderBondNotice =>
      'Aquest node et demana bloquejar una fiança reemborsable abans de publicar l\'ordre; et torna quan l\'operació acaba de bona fe.';

  @override
  String get bondClaimTitle => 'Reclama la teva part';

  @override
  String get bondClaimShareLabel => 'La teva part';

  @override
  String bondClaimShareSemantics(String sats) {
    return 'Part de $sats sats per reclamar';
  }

  @override
  String bondClaimContext(String context) {
    return 'De l\'operació de $context';
  }

  @override
  String bondClaimDeadline(String date) {
    return 'Reclama-la abans del $date';
  }

  @override
  String get bondClaimExplainer =>
      'La fiança de la teva contrapart s\'ha perdut a favor teu. Afegeix una factura d\'aquest import exacte i el node te la pagarà.';

  @override
  String get bondClaimFieldLabel => 'Factura Lightning';

  @override
  String get bondClaimFieldHint => 'lnbc… de l\'import exacte de la part';

  @override
  String get bondClaimSubmit => 'Enviar factura';

  @override
  String get bondClaimSent => 'Factura enviada al node';

  @override
  String get bondClaimSubmittedTitle => 'Factura enviada';

  @override
  String get bondClaimSubmittedBody => 'Esperant que el node la confirmi.';

  @override
  String get bondClaimAcknowledgedTitle => 'Pagament en curs';

  @override
  String get bondClaimAcknowledgedBody =>
      'El node ha acceptat la teva factura i la està pagant. Si no troba cap ruta, te\'n demanarà una de nova.';

  @override
  String get bondClaimCompletedTitle => 'Pagat';

  @override
  String bondClaimCompletedBody(String sats) {
    return 'Han arribat $sats sats al teu moneder.';
  }

  @override
  String get bondClaimExpiredTitle => 'Període de reclamació esgotat';

  @override
  String bondClaimExpiredBody(String date) {
    return 'Es va tancar el $date. Ja no es pot reclamar la part.';
  }

  @override
  String get bondClaimMissing => 'Aquesta ordre no té reclamació.';

  @override
  String get bondClaimErrorAmount =>
      'La factura ha de ser exactament de l\'import indicat.';

  @override
  String get bondClaimErrorExpired =>
      'El període per reclamar s\'ha acabat; ja no es pot reclamar.';

  @override
  String get bondClaimErrorRejected =>
      'El node no ha acceptat la factura. Prova\'n una altra.';

  @override
  String get bondClaimErrorNotClaimable =>
      'Ara mateix aquesta reclamació no admet cap factura.';

  @override
  String get bondClaimErrorNoKey =>
      'Aquest dispositiu no té la clau d\'aquella operació, així que no pot reclamar la part.';

  @override
  String get tradeVerbClaimPayout => 'Reclamar pagament';

  @override
  String get chatTurnClaimPayout => 'et toca reclamar el pagament';

  @override
  String get tradeBadgePayoutPending => 'Pagament pendent';

  @override
  String get tradeBadgePayoutInProgress => 'Pagament en curs';

  @override
  String get tradeBadgePayoutPaid => 'Pagament fet';

  @override
  String bondBannerPendingTitle(String sats) {
    return 'Tens $sats sats a punt per tornar-te';
  }

  @override
  String bondBannerPendingBody(String sats) {
    return 'La fiança de la teva contrapart s\'ha perdut a favor teu. Afegeix qualsevol factura Lightning de $sats sats per reclamar-la.';
  }

  @override
  String get bondBannerAddInvoice => 'Afegir factura';

  @override
  String get bondBannerView => 'Veure reclamació';

  @override
  String get bondBannerInProgressTitle => 'Pagament en curs';

  @override
  String bondBannerInProgressBody(String sats) {
    return 'El node està pagant la teva part de $sats sats.';
  }

  @override
  String get bondBannerPaidTitle => 'Pagament rebut';

  @override
  String bondBannerPaidBody(String sats, String date) {
    return 'T\'han pagat $sats sats el $date.';
  }

  @override
  String bondBannerExpired(String date) {
    return 'La reclamació de la fiança de la teva contrapart es va tancar el $date.';
  }

  @override
  String get bondClaimNewTitle => 'Fiança per reclamar';

  @override
  String bondClaimNewMessage(String sats) {
    return 'Pots reclamar $sats sats de la fiança que ha perdut la teva contrapart. Afegeix una factura Lightning per rebre\'ls.';
  }

  @override
  String get bondClaimPaidTitle => 'Pagament de la fiança rebut';

  @override
  String bondClaimPaidMessage(String sats) {
    return 'Has rebut el pagament de la fiança: $sats sats.';
  }

  @override
  String get bondDontTake => 'No agafar l\'ordre';

  @override
  String get bondLockedNowEscrow =>
      'Fiança bloquejada. Ara bloqueja l\'import de l\'operació.';

  @override
  String get bondLostRace =>
      'Un altre usuari ha agafat aquesta ordre abans que es pagués la teva fiança';

  @override
  String get bondMakerCanceled => 'El creador ha cancel·lat aquesta ordre';

  @override
  String get bondExpiredNotice =>
      'La factura de la fiança ha caducat; l\'ordre ha tornat al llibre';

  @override
  String get bondExpiredTitle => 'La factura de la fiança ha caducat';

  @override
  String get bondExpiredBody =>
      'No s\'ha pagat a temps: l\'ordre ha tornat al llibre i no ha sortit cap sat del teu moneder.';

  @override
  String get bondInvoiceMissing =>
      'Aquest dispositiu no té cap còpia de la factura de la fiança. Torna-la a demanar al node per continuar agafant l\'ordre.';

  @override
  String get bondRequestAgain => 'Tornar a demanar la factura';

  @override
  String get bondRequestFailed =>
      'El node no ha tornat a enviar la factura de la fiança';

  @override
  String get invoiceYouReceiveLabel => 'Rebràs';

  @override
  String get invoiceToPayLabel => 'A pagar';

  @override
  String invoiceReceiveSemantics(String sats) {
    return '$sats satoshis a rebre';
  }

  @override
  String invoicePaySemantics(String sats) {
    return '$sats satoshis a pagar';
  }

  @override
  String invoiceFeeIncluded(String sats) {
    return 'Inclou $sats sats de comissió de Mostro';
  }

  @override
  String invoiceTimeToSend(String time) {
    return 'Tens $time per enviar-la';
  }

  @override
  String invoiceExpiresIn(String time) {
    return 'La factura caduca d\'aquí a $time';
  }

  @override
  String get invoiceFieldHint => 'lnbc… o usuari@domini';

  @override
  String get invoiceFieldPromptLabel => 'Enganxa aquí la teva factura';

  @override
  String get invoiceFieldFilledLabel => 'Factura Lightning';

  @override
  String get invoiceFieldAddressLabel => 'Adreça Lightning';

  @override
  String get invoiceScanButton => 'Escanejar';

  @override
  String get invoiceReplaceButton => 'Substituir';

  @override
  String get invoiceFieldSemantics => 'Factura o adreça Lightning, obligatòria';

  @override
  String invoiceFilledSemantics(String sats) {
    return 'Factura Lightning de $sats sats';
  }

  @override
  String get invoiceValidAddress =>
      'Adreça vàlida · la factura es demanarà en enviar';

  @override
  String invoiceValidInvoice(String sats) {
    return 'Factura vàlida · $sats sats';
  }

  @override
  String invoiceErrorWrongAmount(String actual, String expected) {
    return 'La factura és de $actual sats; ha de ser de $expected sats.';
  }

  @override
  String get invoiceErrorExpired => 'La factura ja ha caducat';

  @override
  String invoiceErrorExpiresTooSoon(String minutes) {
    return 'La factura caduca en menys de $minutes minuts; el node necessita més temps per pagar-la.';
  }

  @override
  String get invoiceErrorMalformed =>
      'Aquesta factura està incompleta o mal escrita';

  @override
  String get invoiceErrorUnrecognized =>
      'No és una factura (lnbc…) ni una adreça Lightning (usuari@domini)';

  @override
  String get invoiceSellerLabel => 'Venedor';

  @override
  String get invoiceBuyerLabel => 'Comprador';

  @override
  String get invoiceYouPayLabel => 'Pagues';

  @override
  String get invoiceYouGetLabel => 'Reps';

  @override
  String get invoiceSendButton => 'Enviar factura';

  @override
  String get invoiceCancelTrade => 'Cancel·lar l\'operació';

  @override
  String get invoiceOpenWallet => 'Obrir al meu moneder';

  @override
  String get invoiceHoldNote =>
      'Els sats queden retinguts: no surten del teu moneder fins que confirmis el pagament del comprador.';

  @override
  String invoiceQrSemantics(String invoice) {
    return 'Codi QR de la factura Lightning: $invoice';
  }

  @override
  String get invoiceBackToBook => 'Tornar al llibre d\'ordres';

  @override
  String get invoiceStepElapsed =>
      'S\'ha acabat el temps. Mostro tancarà aquest pas aviat si no es completa.';

  @override
  String get stepElapsedBackToBook =>
      'S\'ha acabat el temps. Si no es completa, Mostro tornarà l\'ordre al llibre d\'aquí a poc.';

  @override
  String get stepElapsedCancelled =>
      'S\'ha acabat el temps. Si no es completa, Mostro cancel·larà l\'ordre d\'aquí a poc.';

  @override
  String invoiceErrorWrongNetwork(String invoice, String node) {
    return 'La factura és de $invoice; el node fa servir $node.';
  }

  @override
  String invoiceCountdownHours(String hours, String minutes) {
    return '$hours h $minutes';
  }

  @override
  String get countdownExpiresInLabel => 'Caduca d\'aquí a';

  @override
  String get bondPayWithinLabel => 'Paga en';

  @override
  String get tradeCardWaitingBuyerInvoiceTitle =>
      'Esperant la factura del comprador';

  @override
  String get tradeCardWaitingBuyerInvoiceMessage =>
      'L\'operació continuarà quan el comprador afegeixi una factura Lightning.';

  @override
  String get tradeCardWaitingPaymentTitle => 'Esperant el pagament del venedor';

  @override
  String get tradeCardWaitingPaymentMessage =>
      'L\'operació continuarà quan el venedor bloquegi els sats.';

  @override
  String get tradeCardWaitingTakerBondTitle => 'Pagament de la fiança pendent';

  @override
  String get tradeCardWaitingTakerBondMessage =>
      'L\'operació continuarà quan es pagui la fiança.';

  @override
  String get tradeCardActiveTitle => 'Operació activa';

  @override
  String get tradeCardActiveMessage =>
      'Els sats estan bloquejats. Ara el comprador ja pot enviar el pagament.';

  @override
  String get tradeCardFiatSentTitle => 'Pagament marcat com a enviat';

  @override
  String get tradeCardFiatSentMessage =>
      'El comprador ha marcat el pagament com a enviat.';

  @override
  String get tradeCardSettledHoldInvoiceTitle => 'Sats alliberats';

  @override
  String get tradeCardSettledHoldInvoiceMessage =>
      'El venedor ha alliberat els sats. El pagament al comprador és en camí.';

  @override
  String get tradeCardSuccessTitle => 'Operació completada';

  @override
  String get tradeCardSuccessMessage => 'L\'operació ha acabat correctament.';

  @override
  String get tradeCardCanceledTitle => 'Operació cancel·lada';

  @override
  String get tradeCardCanceledMessage => 'L\'operació s\'ha cancel·lat.';

  @override
  String get tradeCardExpiredTitle => 'Ordre caducada';

  @override
  String get tradeCardExpiredMessage =>
      'L\'ordre ha caducat abans que l\'operació pogués continuar.';

  @override
  String get tradeCardCooperativelyCanceledTitle =>
      'Operació cancel·lada de mutu acord';

  @override
  String get tradeCardCooperativelyCanceledMessage =>
      'Les dues parts han acordat cancel·lar l\'operació.';

  @override
  String get tradeCardDisputeTitle => 'Disputa oberta';

  @override
  String get tradeCardDisputeMessage =>
      'S\'ha obert una disputa en aquesta operació.';

  @override
  String get tradeCardCanceledByAdminTitle => 'Cancel·lada per l\'àrbitre';

  @override
  String get tradeCardCanceledByAdminMessage =>
      'L\'àrbitre de la disputa ha cancel·lat l\'operació.';

  @override
  String get tradeCardSettledByAdminTitle => 'Resolta per l\'àrbitre';

  @override
  String get tradeCardSettledByAdminMessage =>
      'L\'àrbitre de la disputa ha alliberat els sats al comprador.';

  @override
  String get tradeCardCompletedByAdminTitle => 'Completada per l\'àrbitre';

  @override
  String get tradeCardCompletedByAdminMessage =>
      'L\'àrbitre de la disputa ha completat l\'operació.';

  @override
  String get tradeCardUpdatedTitle => 'Operació actualitzada';

  @override
  String get tradeCardUpdatedMessage =>
      'L\'estat d\'aquesta operació ha canviat.';

  @override
  String get tradeCardCanceledByMakerMessage =>
      'El creador ha cancel·lat l\'ordre.';

  @override
  String get tradeCardCanceledBondLostRaceMessage =>
      'Un altre usuari ha agafat aquesta ordre abans que es pagués la fiança.';

  @override
  String get tradeCardCanceledBondExpiredMessage =>
      'La factura de la fiança ha caducat sense pagar.';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerTitle =>
      'Afegeix la teva factura';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerMessage =>
      'Afegeix una factura Lightning per rebre els sats. L\'operació continuarà quan ho facis.';

  @override
  String get tradeCardWaitingPaymentSellerTitle => 'Bloqueja els sats';

  @override
  String get tradeCardWaitingPaymentSellerMessage =>
      'L\'operació continuarà quan estiguin custodiats.';

  @override
  String get tradeCardActiveBuyerMessage =>
      'Els sats estan bloquejats. Ja pots enviar el pagament.';

  @override
  String get tradeCardActiveSellerMessage =>
      'Els teus sats estan bloquejats. Ara el comprador ja pot enviar el pagament.';

  @override
  String get tradeCardFiatSentBuyerMessage =>
      'Has marcat el pagament com a enviat. El venedor el comprova i allibera els sats.';

  @override
  String get tradeCardFiatSentSellerMessage =>
      'El comprador ha marcat el pagament com a enviat. Comprova que t\'ha arribat abans d\'alliberar els sats.';

  @override
  String get tradeCardSettledHoldInvoiceBuyerMessage =>
      'El venedor ha alliberat els sats. El teu pagament és en camí.';

  @override
  String get tradeCardSettledHoldInvoiceSellerMessage =>
      'Has alliberat els sats. El pagament al comprador és en camí.';

  @override
  String get tradeCardSettledByAdminBuyerMessage =>
      'L\'àrbitre de la disputa t\'ha alliberat els sats.';

  @override
  String get chatCardTitle => 'Missatges nous';

  @override
  String get chatCardSolverTitle => 'Missatges de l\'àrbitre';

  @override
  String chatCardMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString missatges nous de la teva contrapart',
      one: '1 missatge nou de la teva contrapart',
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
      other: '$countString missatges nous de l\'àrbitre de la disputa',
      one: '1 missatge nou de l\'àrbitre de la disputa',
    );
    return '$_temp0';
  }

  @override
  String get invalidTradeIndexError =>
      'El teu compte no està sincronitzat amb aquest node Mostro, i per això ha rebutjat l\'ordre. Torna-ho a provar d\'aquí a un moment';

  @override
  String get invalidFiatCurrencyError =>
      'Aquest node Mostro no accepta aquesta moneda, i per això ha rebutjat l\'ordre. Tria una altra moneda';

  @override
  String get recoveringTradesMessage =>
      'Compte importat. Recuperant les teves operacions de Mostro…';

  @override
  String recoveredTradesMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compte importat. S\'han recuperat $countString operacions',
      one: 'Compte importat. S\'ha recuperat 1 operació',
      zero: 'Compte importat. No tenies cap operació en curs',
    );
    return '$_temp0';
  }

  @override
  String get recoverTradesFailedMessage =>
      'Compte importat, però Mostro no ha respost i no s\'han recuperat les teves operacions en curs';

  @override
  String get paymentMethodsChosenLabel => 'Seleccionats';

  @override
  String paymentMethodsSelectedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mètodes seleccionats',
      one: '1 mètode seleccionat',
      zero: 'Selecciona almenys un mètode',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodsConfirm => 'Confirmar mètodes';

  @override
  String get paymentMethodAddCustom => 'Afegir un mètode de pagament propi';

  @override
  String get paymentMethodsDiscardTitle => 'Descartar els canvis?';

  @override
  String get paymentMethodsDiscardConfirm => 'Descartar';

  @override
  String get paymentMethodsKeepEditing => 'Continuar editant';

  @override
  String get fundsAtRiskTitle => 'Aquest usuari encara té sats en joc';

  @override
  String get fundsAtRiskBody =>
      'Si continues, es substituiran les claus d\'aquest usuari i res del que hi ha aquí no es podrà acabar ni recuperar des d\'aquest dispositiu. No és recomanable: pots perdre aquests sats.';

  @override
  String get fundsAtRiskSellerEscrow =>
      'Sats bloquejats en custòdia per una venda';

  @override
  String get fundsAtRiskBondLocked => 'Fiança bloquejada';

  @override
  String get fundsAtRiskPayoutClaim =>
      'Pagament d\'una fiança encara no cobrat';

  @override
  String get fundsAtRiskTradeInProgress => 'Operació en curs';

  @override
  String get fundsAtRiskBondInvoicePending => 'Fiança encara pendent de pagar';

  @override
  String get fundsAtRiskCashuBalance => 'Ecash al moneder Cashu';

  @override
  String get fundsAtRiskCashuHint =>
      'Només les paraules d\'aquest usuari el poden recuperar';

  @override
  String get fundsAtRiskKeep => 'Mantenir usuari';

  @override
  String get fundsAtRiskContinue => 'Continuar igualment';

  @override
  String get restoreSheetTitle => 'Restaurant el teu compte';

  @override
  String get restoreSheetWaiting => 'Pot trigar uns segons';

  @override
  String restoreSheetLoading(int done, int total) {
    return '$done de $total ordres recuperades';
  }

  @override
  String get restoreStageConnecting => 'Connectant amb el node Mostro';

  @override
  String get restoreStageConnected => 'Connectat amb el node Mostro';

  @override
  String get restoreStageRequesting => 'Demanant les teves ordres';

  @override
  String restoreStageFound(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ordres trobades',
      one: '1 ordre trobada',
    );
    return '$_temp0';
  }

  @override
  String get restoreStageLoading => 'Carregant els detalls';

  @override
  String get restoreStageNoResponse => 'Sense resposta';

  @override
  String restoreLoadingCountSemantics(int done, int total) {
    return '$done de $total ordres';
  }

  @override
  String get restoreFailedTitle => 'No hem pogut restaurar les teves ordres';

  @override
  String get restoreFailedSubtitle => 'El teu compte s\'ha importat';

  @override
  String restoreFailedBody(String place) {
    return 'Comprova la connexió i torna-ho a provar. Pots tornar-ho a provar quan vulguis des de $place.';
  }

  @override
  String get restoreContinueWithout => 'Continuar sense restaurar';

  @override
  String get restoreDoneTitle => 'Compte restaurat';

  @override
  String get restoreDoneSubtitle => 'Hem recuperat tot el que tenia el node';

  @override
  String get restoreDoneEmptySubtitle =>
      'Aquest compte no tenia cap ordre al node';

  @override
  String get restoreSummaryOrders => 'Ordres';

  @override
  String get restoreSummaryInProgress => 'En curs';

  @override
  String restoreActionNotice(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tens $countString ordres actives que t\'esperen',
      one: 'Tens 1 ordre activa que t\'espera',
    );
    return '$_temp0';
  }

  @override
  String restorePartialNotice(int missing, int total) {
    return 'No s\'han pogut carregar $missing de $total ordres';
  }

  @override
  String get attachSheetTitle => 'Enviar un fitxer';

  @override
  String get attachSheetBody =>
      'Es xifra al teu dispositiu. Només la teva contrapart el pot obrir.';

  @override
  String get attachSheetBodySolver =>
      'Es xifra al teu dispositiu. Només l\'àrbitre el pot obrir.';

  @override
  String get attachSourcePhoto => 'Foto';

  @override
  String get attachSourceCamera => 'Càmera';

  @override
  String get attachSourcePdf => 'Document PDF';

  @override
  String get attachConfirmTitle => 'Vols enviar aquest fitxer?';

  @override
  String attachConfirmBody(String fileName, String size) {
    return '$fileName ($size)';
  }

  @override
  String get attachmentTooLarge => 'Els fitxers poden ocupar fins a 25 MB.';

  @override
  String get attachmentUnsupported =>
      'Només es poden enviar fitxers JPEG, PNG i PDF.';

  @override
  String get attachmentInvalidImage => 'No s\'ha pogut llegir aquesta imatge.';

  @override
  String get attachmentReadFailed => 'No s\'ha pogut llegir el fitxer.';

  @override
  String get attachmentPeerUnknown =>
      'Podràs enviar fitxers quan algú agafi l\'ordre.';

  @override
  String get attachmentUploadFailed =>
      'No s\'ha pogut pujar el fitxer. Comprova la connexió i torna-ho a provar.';

  @override
  String get attachmentSendFailed => 'No s\'ha pogut enviar el fitxer.';

  @override
  String get attachmentDownloadFailed => 'No s\'ha pogut baixar el fitxer.';

  @override
  String get attachmentDecryptFailed =>
      'No s\'ha pogut desxifrar aquest fitxer.';

  @override
  String get attachmentUploading => 'Enviant…';

  @override
  String get attachmentDiscard => 'Descartar';

  @override
  String get attachmentSave => 'Desar';

  @override
  String get attachmentSaved => 'Fitxer desat';

  @override
  String get attachmentSaveFailed => 'No s\'ha pogut desar el fitxer.';

  @override
  String attachmentImageSemantics(String fileName) {
    return 'Imatge: $fileName';
  }

  @override
  String get attachmentOpenImage => 'Obrir la imatge';

  @override
  String get attachmentOpenWith => 'Obrir amb…';

  @override
  String get attachmentShare => 'Compartir';

  @override
  String get attachmentMoreActions => 'Més opcions';

  @override
  String get attachmentNoAppToOpen =>
      'Cap app d\'aquest dispositiu pot obrir aquest fitxer.';

  @override
  String get attachmentOpenFailed => 'No s\'ha pogut obrir el fitxer.';

  @override
  String get attachmentShareFailed => 'No s\'ha pogut compartir el fitxer.';

  @override
  String get attachmentSaveOnly => 'Aquest tipus de fitxer només es pot desar.';

  @override
  String get cashuWalletTitle => 'Moneder Cashu';

  @override
  String get cashuBalanceLabel => 'Saldo';

  @override
  String cashuMintLabel(String mint) {
    return 'Mint: $mint';
  }

  @override
  String get cashuNotConnected => 'No connectat a cap mint';

  @override
  String get cashuNoMintSet =>
      'No hi ha cap mint configurat. Configura\'n un, o rep un token per fer servir el seu mint.';

  @override
  String get cashuSetMintButton => 'Configurar mint';

  @override
  String get cashuChangeMintButton => 'Canviar de mint';

  @override
  String get cashuMintDialogTitle => 'Mint de Cashu';

  @override
  String get cashuMintFieldLabel => 'URL del mint';

  @override
  String get cashuMintFieldHint => 'https://mint.example.com';

  @override
  String get cashuChangeMintTitle => 'Canviar de mint?';

  @override
  String cashuChangeMintWarning(String sats, String mint) {
    return 'Els teus $sats sats es queden a $mint. Tornaran quan et tornis a connectar a aquell mint.';
  }

  @override
  String get cashuErrorNoMint => 'Primer configura un mint al moneder Cashu.';

  @override
  String get cashuErrorInvalidMintUrl =>
      'Aquesta no és una URL de mint vàlida. Ha de començar per https://.';

  @override
  String get cashuErrorWalletOnOtherMint =>
      'El teu moneder Cashu fa servir un altre mint. Canvia\'l al mint d\'aquest node a Configuració → Moneder Cashu i torna-ho a provar.';

  @override
  String get cashuReceiveButton => 'Rebre';

  @override
  String get cashuSendButton => 'Enviar';

  @override
  String get cashuReceiveHint => 'Enganxa o escaneja un token Cashu';

  @override
  String get cashuReceiveTitle => 'Rebre un token';

  @override
  String get cashuTokenFieldLabel => 'Token Cashu';

  @override
  String get cashuPasteTokenHint => 'Enganxa un token Cashu';

  @override
  String get qrScanUnavailable => 'No disponible en aquest dispositiu';

  @override
  String get cashuAmountLabel => 'Import en sats';

  @override
  String cashuReceived(int sats) {
    return 'Has rebut $sats sats';
  }

  @override
  String get cashuSyncButton => 'Sincronitzar amb el mint';

  @override
  String get cashuSynced => 'Sincronitzat amb el mint';

  @override
  String get cashuTokenTitle => 'El teu token';

  @override
  String get cashuTokenWarning =>
      'Qui cobri aquest token es queda els fons. Tracta\'l com si fos efectiu: envia\'l una sola vegada i a una sola persona.';

  @override
  String get cashuCopyToken => 'Copiar';

  @override
  String get cashuTokenCopied => 'Token copiat';

  @override
  String get cashuWalletExplanation =>
      'Aquest moneder guarda ecash del mint que triïs. Serveix per posar fons i cobrar operacions amb Cashu; no és un moneder d\'ús general.';

  @override
  String get cashuErrorNotEnabled =>
      'Aquest node Mostro no liquida operacions amb Cashu.';

  @override
  String get cashuErrorNotConnected =>
      'El moneder encara no està connectat a cap mint.';

  @override
  String get cashuErrorMintUnreachable =>
      'No s\'ha pogut connectar amb el mint. Comprova la connexió i torna-ho a provar.';

  @override
  String get cashuErrorMintUnusable =>
      'A aquest mint li falten funcions que el moneder necessita. Tria\'n un altre.';

  @override
  String get cashuErrorUnsupportedOnWeb =>
      'El moneder Cashu encara no està disponible a la versió web.';

  @override
  String get cashuErrorAmountZero => 'Introdueix un import superior a zero.';

  @override
  String cashuErrorAmountTooLarge(int sats) {
    return 'Només tens $sats sats.';
  }

  @override
  String get cashuErrorReceiveFailed =>
      'No s\'ha pogut cobrar aquest token. Potser és d\'un altre mint, o ja s\'ha gastat.';

  @override
  String get cashuErrorSendFailed =>
      'No s\'ha pogut crear el token. Potser no tens prou fons.';

  @override
  String get cashuErrorNoIdentity =>
      'Crea o importa un compte abans de fer servir el moneder.';

  @override
  String get cashuErrorGeneric =>
      'Alguna cosa ha fallat al moneder. Torna-ho a provar.';

  @override
  String get cashuLastTokenPending =>
      'Has exportat un token. Són diners fins que algú el cobri: guarda\'l fins que estiguis segur que ha arribat.';

  @override
  String get cashuShowLastToken => 'Tornar a mostrar-lo';

  @override
  String get cashuLastTokenDone => 'Ja l\'he enviat';

  @override
  String get cashuTokenTooLargeForQr =>
      'Aquest token és massa gran per a un codi QR. Copia\'l.';

  @override
  String get cashuErrorNoMnemonic =>
      'Aquest compte es va importar des d\'una clau privada, i per tant no té paraules secretes de què derivar el moneder. El moneder Cashu necessita un compte creat a partir de paraules secretes.';

  @override
  String get cashuErrorTokenUnverified =>
      'No s\'ha pogut verificar aquest token: no porta cap prova de la signatura del mint, i per això no s\'ha acceptat.';

  @override
  String get cashuErrorUnsupportedUnit =>
      'Aquest moneder només guarda sats, i aquest token és en una altra unitat (com ara millisats o dòlars). No s\'ha tocat: el pots cobrar en un moneder que admeti la seva unitat.';

  @override
  String cashuErrorUnsupportedUnitNamed(String unit) {
    return 'Aquest moneder només guarda sats, i aquest token és en $unit. No s\'ha tocat: el pots cobrar en un moneder que admeti aquesta unitat.';
  }

  @override
  String get cashuUnitMsat => 'millisats';

  @override
  String get cashuUnitUsd => 'dòlars (USD)';

  @override
  String get cashuUnitEur => 'euros (EUR)';

  @override
  String get cashuErrorSendUnresolved =>
      'L\'enviament ha fallat i el moneder no ha pogut confirmar que els fons hagin tornat. Sincronitza amb el mint abans de tornar-ho a provar.';

  @override
  String get cashuSendEcashOption => 'Ecash';

  @override
  String get cashuSendLightningOption => 'Lightning';

  @override
  String get cashuInvoiceDialogTitle => 'Pagar una factura Lightning';

  @override
  String get cashuInvoiceFieldLabel => 'Factura Lightning';

  @override
  String get cashuPasteInvoiceHint => 'Enganxa una factura Lightning';

  @override
  String get cashuInvoiceScanHint => 'Enganxa o escaneja una factura Lightning';

  @override
  String get cashuMeltConfirmTitle => 'Confirmar el pagament';

  @override
  String get cashuMeltAmount => 'Import';

  @override
  String get cashuMeltFees => 'Comissions, fins a';

  @override
  String get cashuMeltTotal => 'Total, fins a';

  @override
  String get cashuMeltFeesNote =>
      'Les comissions que el mint no faci servir tornen al teu moneder.';

  @override
  String get cashuMeltQuoteRefreshed =>
      'El preu ha canviat. Comprova el nou total abans de pagar.';

  @override
  String get cashuPayButton => 'Pagar';

  @override
  String cashuMeltPaidTitle(String sats) {
    return 'Has pagat $sats sats';
  }

  @override
  String cashuMeltPaidFee(String fee) {
    return 'Comissió: $fee sats';
  }

  @override
  String get cashuMeltPendingTitle => 'Pagament en curs';

  @override
  String get cashuMeltPendingBody =>
      'El resultat encara no està confirmat. Aquests sats queden retinguts; toca “Sincronitzar amb el mint” més tard per resoldre-ho.';

  @override
  String get cashuMeltFailedTitle => 'El pagament ha fallat';

  @override
  String get cashuErrorInvalidInvoice =>
      'Aquesta no és una factura Lightning que aquest moneder pugui pagar.';

  @override
  String get cashuErrorInvoiceNoAmount =>
      'Aquesta factura no té import. Demana\'n una que indiqui quant cal pagar.';

  @override
  String get cashuErrorInvoiceExpired =>
      'Aquesta factura ha caducat. Demana\'n una de nova.';

  @override
  String get cashuErrorMeltUnsupported =>
      'Aquest mint no pot pagar factures Lightning.';

  @override
  String get cashuErrorMeltAmountOutOfRange =>
      'Aquest mint no paga factures d\'aquest import.';

  @override
  String get cashuErrorMeltQuoteFailed =>
      'El mint no ha pogut calcular el preu d\'aquest pagament. Torna-ho a provar més tard.';

  @override
  String get cashuErrorMeltQuoteExpired =>
      'El preu calculat per al pagament ha caducat. No s\'ha pagat res; torna a començar.';

  @override
  String get cashuErrorMeltFeeChanged =>
      'Les comissions han pujat des que has confirmat. No s\'ha pagat res; torna a començar.';

  @override
  String get cashuErrorMeltInFlight =>
      'Encara hi ha un pagament Lightning d\'aquest moneder en curs. Espera que acabi i torna-ho a provar.';

  @override
  String get cashuErrorMeltInsufficientFunds =>
      'No tens prou saldo al moneder per pagar aquesta factura i les comissions.';

  @override
  String get cashuErrorMeltFailed =>
      'El pagament no s\'ha fet. No s\'ha pagat res; els sats tornen a ser al teu saldo.';

  @override
  String get lockEscrowTitle => 'Bloqueja la custòdia';

  @override
  String get lockEscrowExplanation =>
      'Bloqueja el teu ecash en una custòdia 2 de 3 al mint d\'aquest node. Ni tu ni el comprador el podeu moure tot sol, i si el node desapareix, el pots recuperar tu mateix quan passi el temps de bloqueig.';

  @override
  String get lockEscrowAmount => 'Custòdia';

  @override
  String get lockEscrowFee => 'Comissió de Mostro';

  @override
  String get lockEscrowTotal => 'Total';

  @override
  String get lockEscrowBalance => 'El teu saldo';

  @override
  String get lockEscrowConfirm => 'Bloquejar custòdia';

  @override
  String get lockEscrowFundWallet => 'Afegir fons al moneder';

  @override
  String get lockEscrowSubmitted => 'Custòdia bloquejada i enviada';

  @override
  String get lockEscrowInsufficientFunds =>
      'El teu moneder no té prou saldo per a la custòdia i la comissió.';

  @override
  String get lockEscrowNotTheSeller =>
      'Només el venedor posa els fons de la custòdia.';

  @override
  String get lockEscrowInvalidToken =>
      'La custòdia no s\'ha pogut construir correctament. No s\'ha enviat res.';

  @override
  String get lockEscrowFailed =>
      'El mint no ha pogut bloquejar la custòdia. Els teus fons no s\'han mogut.';

  @override
  String lockEscrowMint(String mint) {
    return 'Mint: $mint';
  }

  @override
  String lockEscrowLocktime(int days) {
    return 'La pots recuperar tu mateix al cap de $days dies';
  }

  @override
  String get lockEscrowRequestMissing =>
      'Aquesta operació encara no té cap sol·licitud de custòdia. Espera que arribi la presa de l\'ordre per part del comprador i torna-ho a provar.';

  @override
  String get lockEscrowWrongTradeKey =>
      'Aquest dispositiu no té la clau amb què es va agafar aquesta ordre. Restaura el teu compte al dispositiu on vas començar l\'operació.';

  @override
  String get lockEscrowLocktimeNotReached =>
      'La custòdia encara està bloquejada. La pots recuperar tu mateix quan passi el temps de bloqueig.';

  @override
  String get lockEscrowClockInvalid =>
      'El rellotge del teu dispositiu no és correcte, així que no es pot calcular bé el temps de la custòdia. Corregeix la data i torna-ho a provar.';

  @override
  String get lockEscrowRetry => 'Tornar a enviar';

  @override
  String get lockEscrowPendingSubmission =>
      'La teva custòdia està bloquejada però el node no l\'ha confirmada. Pots tornar-ho a provar sense por: no es bloquejarà dues vegades.';

  @override
  String get lockEscrowMintNotSupported =>
      'Aquest node permet que cada ordre triï el seu mint, i aquesta versió de l\'app només pot bloquejar una custòdia en un node amb un sol mint.';

  @override
  String get lockEscrowNotRecorded =>
      'La custòdia ha arribat al node, però aquest dispositiu no n\'ha pogut desar una còpia. L\'operació pot continuar, però des d\'aquest dispositiu no podràs recuperar la custòdia.';

  @override
  String get lockEscrowRejectedToken =>
      'El node no ha acceptat aquesta custòdia. S\'ha apartat (et tornarà quan se n\'acabi el bloqueig), i el proper intent en bloquejarà una de nova.';

  @override
  String get lockEscrowRejectedMint =>
      'El node fa servir un altre mint. Aquesta custòdia s\'ha apartat (et tornarà quan se n\'acabi el bloqueig). Comprova el mint del node abans de tornar-ho a provar.';

  @override
  String get lockEscrowMintUnavailableAtNode =>
      'El node no ha pogut connectar amb el mint per comprovar la teva custòdia. Torna-ho a provar: es reenviarà la mateixa custòdia i no es bloquejarà res dues vegades.';

  @override
  String get lockEscrowRejectedGeneric =>
      'El node ha rebutjat la custòdia. Queda desada en aquest dispositiu; torna-ho a provar d\'aquí a una estona.';

  @override
  String get lockEscrowNoAnswer =>
      'El node encara no ha respost. La teva custòdia està desada; si ho tornes a provar, es reenviarà la mateixa.';

  @override
  String get lockEscrowOrderMovedOn =>
      'El node diu que aquesta ordre ja no espera la custòdia. La teva custòdia queda desada en aquest dispositiu; l\'estat de l\'operació s\'actualitzarà quan el node l\'informi.';

  @override
  String get tradeHeadlineWaitingPaymentSellerCashu =>
      'Bloqueja els sats en custòdia per començar l\'operació';

  @override
  String get tradeWaitingPaymentSellerInstructionCashu =>
      'Bloqueja el teu ecash en custòdia al mint del node. Així comença l\'operació, i et torna si el node desapareix.';

  @override
  String get tradeBodyWaitingPaymentBuyerCashu =>
      'Està bloquejant els sats en custòdia. Quan estiguin bloquejats, et tocarà pagar.';

  @override
  String get shareChatKeyAction => 'Compartir la clau del xat amb l\'àrbitre';

  @override
  String get shareChatKeyTitle =>
      'Vols compartir la clau del xat amb l\'àrbitre?';

  @override
  String get shareChatKeyBody =>
      'Si ho confirmes, l\'àrbitre d\'aquesta disputa podrà llegir tot el xat entre tu i la teva contrapart en aquesta operació, i només aquest xat: no els de les teves operacions anteriors o posteriors. No es pot desfer. Compartir-la és opcional, però ajuda l\'àrbitre a resoldre la disputa més de pressa.';

  @override
  String get shareChatKeyConfirm => 'Compartir';

  @override
  String get chatKeySharedIndicator => 'Clau del xat compartida amb l\'àrbitre';

  @override
  String get shareChatKeyUnavailable =>
      'La clau del xat d\'aquesta operació no és en aquest dispositiu.';

  @override
  String get moreReactions => 'Més reaccions';

  @override
  String get insertEmoji => 'Inserir un emoji';

  @override
  String messageReactionLabel(String emoji) {
    return 'Reacció: $emoji';
  }

  @override
  String get reactionSendFailed =>
      'No s\'ha pogut enviar la reacció. Torna-ho a provar.';

  @override
  String get messageMenuHint => 'Obrir el menú del missatge';

  @override
  String get cashuAnyMint => 'Qualsevol mint';

  @override
  String get settingsMintLabel => 'Mint';

  @override
  String get settingsMintCopied => 'URL del mint copiada';

  @override
  String get pwaInstallTitle => 'Instal·la Mostro';

  @override
  String get pwaInstallBody =>
      'Obre-la des de la pantalla d\'inici, a pantalla completa, com qualsevol altra app.';

  @override
  String get pwaInstallAction => 'Instal·lar';

  @override
  String get pwaInstallNotNow => 'Ara no';

  @override
  String get pwaInstallSettingTitle => 'Instal·lar l\'app';

  @override
  String get pwaInstallStepsTitle => 'Afegeix Mostro a la pantalla d\'inici';

  @override
  String get pwaInstallStepShare =>
      'Toca el botó Comparteix de la barra del navegador.';

  @override
  String get pwaInstallStepAdd => 'Tria “Afegeix a la pantalla d\'inici”.';

  @override
  String get pwaInstallStepsDone => 'Entesos';

  @override
  String get myReputationTitle => 'La teva reputació';

  @override
  String reputationRatingsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString valoracions',
      one: '1 valoració',
      zero: 'cap valoració',
    );
    return '$_temp0';
  }

  @override
  String reputationSince(String date) {
    return 'des de $date';
  }

  @override
  String get myReputationNoReviews =>
      'Encara no tens valoracions. La teva reputació comença amb la primera operació valorada.';

  @override
  String get myReputationPrivacyMode =>
      'El mode de privacitat total no guarda reputació. Tria el mode de reputació a sota per crear-ne una.';

  @override
  String get myReputationLoading => 'Preguntant al teu node…';

  @override
  String get myReputationUnavailable => 'El teu node encara no ha respost.';

  @override
  String myReputationOnNode(String node) {
    return 'A $node';
  }

  @override
  String get orderLinkTitle => 'Enllaç d\'ordre';

  @override
  String get orderLinkLooking => 'Buscant l\'ordre…';

  @override
  String orderLinkSwitching(String nodeName) {
    return 'Canviant a $nodeName…';
  }

  @override
  String get orderLinkInvalidTitle => 'Aquest enllaç no es pot obrir';

  @override
  String get orderLinkInvalidBody =>
      'No és un enllaç a una ordre de Mostro, o n\'hi falta una part.';

  @override
  String get orderLinkNotFoundBody =>
      'Cap relay no ha respost amb aquesta ordre. Comprova la connexió i torna-ho a provar.';

  @override
  String get orderLinkUnavailableTitle => 'L\'ordre ja no està disponible';

  @override
  String get orderLinkUnavailableBody =>
      'Algú ja l\'ha agafada, o s\'ha cancel·lat o ha caducat.';

  @override
  String get orderLinkFailedTitle => 'No s\'ha pogut obrir l\'ordre';

  @override
  String get orderLinkOtherNodeTitle => 'Ordre en un altre node';

  @override
  String orderLinkOtherNodeBody(String nodeName) {
    return 'Aquesta ordre es va publicar a $nodeName. Per veure-la i agafar-la, canvia a aquell node.';
  }

  @override
  String get orderLinkUnknownNodeWarning =>
      'Aquest node no és a la teva llista. Canvia-hi només si confies en qui t\'ha enviat l\'enllaç: el node on fas les operacions les liquida i en resol les disputes.';

  @override
  String get nodeLinkTitle => 'Enllaç de node';

  @override
  String get nodeLinkChecking => 'Comprovant el node…';

  @override
  String get nodeLinkInvalidBody =>
      'No indica cap node Mostro, o la clau del node no és vàlida.';

  @override
  String get nodeLinkFailedTitle => 'No s\'ha pogut canviar de node';

  @override
  String get nodeLinkUntrustedTitle => 'Node desconegut';

  @override
  String get nodeLinkUntrustedBody =>
      'Aquest enllaç porta a un node Mostro que no és cap dels nodes de confiança, i per això l\'app no hi canviarà des d\'aquest enllaç.';

  @override
  String get nodeLinkImpersonationWarning =>
      'Qualsevol pot muntar un node i posar-li el nom i la imatge d\'un de confiança. No et fiïs d\'un node per com es veu: el node on operes guarda els teus sats en custòdia i resol les teves disputes.';

  @override
  String get nodeLinkAddManually =>
      'Si tot i així vols fer servir un node que no és de confiança, afegeix-lo tu mateix a Configuració, a l\'apartat Node Mostro, o selecciona\'l allà si ja l\'havies afegit.';

  @override
  String get nodeLinkKeyLabel => 'Clau del node de l\'enllaç';

  @override
  String get nodeLinkBackToBook => 'Tornar al llibre d\'ordres';

  @override
  String get nodeLinkOpenSettings => 'Obrir configuració';

  @override
  String get reputationNodeDoesNotExport =>
      'Aquest Mostro no exporta la reputació.';

  @override
  String get reputationNodeDoesNotImport =>
      'Aquest Mostro no importa la reputació.';

  @override
  String get reputationIdentityRequired =>
      'La reputació només es pot moure des d\'un compte que la conservi. Desactiva el mode de privacitat total i torna-ho a provar.';

  @override
  String get reputationNotEligible =>
      'El teu compte encara no pot exportar la reputació: necessita com a mínim 10 operacions completades i 5 valoracions rebudes.';

  @override
  String get reputationBoundToOtherIdentity =>
      'La teva reputació allà ja està vinculada a una altra identitat. Autoritza el canvi des de la identitat a què està vinculada.';

  @override
  String get reputationInvalidRebind =>
      'L\'autorització per moure la teva reputació no és vàlida o ha caducat. Crea\'n una de nova.';

  @override
  String get reputationExpiredAttestation =>
      'Aquesta reputació ha caducat. Torna-la a demanar a l\'origen.';

  @override
  String get reputationUntrustedIssuer =>
      'Aquest Mostro no accepta reputació d\'aquest origen.';

  @override
  String get reputationIdentityMismatch =>
      'Aquesta reputació es va emetre per a una identitat diferent de la que fas servir.';

  @override
  String get reputationAlreadyImported =>
      'Aquesta reputació ja s\'ha importat en aquest Mostro.';

  @override
  String get reputationInvalidAttestation =>
      'Això no és una reputació vàlida. Torna-la a demanar a l\'origen.';

  @override
  String get reputationImportTitle => 'Importar reputació';

  @override
  String get reputationImportIntro =>
      'Porta a aquest Mostro la reputació que has guanyat a lnp2pBot o en un altre Mostro. Importar-la vincula els dos comptes: l\'origen i aquest Mostro sabran que són de la mateixa persona.';

  @override
  String get reputationOpenLnp2pbot => 'Obtenir-la de lnp2pBot';

  @override
  String get reputationPasteHint => 'Enganxa la reputació que has rebut';

  @override
  String get reputationCheck => 'Comprovar';

  @override
  String get reputationImported => 'La teva reputació s\'ha importat.';

  @override
  String get reputationImportConfirm => 'Importar en aquest Mostro';

  @override
  String get reputationFiguresNote =>
      'La reputació importada se suma a la que tens aquí; les teves contraparts les veuen juntes.';

  @override
  String get reputationExportFailed =>
      'Aquest Mostro no ha pogut exportar la teva reputació. Torna-ho a provar més tard.';

  @override
  String get reputationExportUnexpectedIssuer =>
      'Aquest Mostro ha signat la resposta amb una clau diferent de la que va anunciar. Canvia a un altre Mostro i torna a aquest per actualitzar-ne la informació, i torna-ho a provar.';

  @override
  String get reputationOpenLnp2pbotFailed =>
      'No s\'ha pogut obrir Telegram. Obre tu mateix lnp2pBot a Telegram i enganxa aquí el que t\'enviï.';

  @override
  String get reputationIssuedByLnp2pbot => 'Emesa per lnp2pBot';

  @override
  String reputationIssuedByMostro(String name) {
    return 'Emesa pel Mostro $name';
  }

  @override
  String get reputationIssuedByUnknownKey =>
      'Emesa per una clau que aquesta app no coneix:';

  @override
  String get reputationIdentityHint =>
      'Abans de confirmar a lnp2pBot, comprova que mostra aquesta mateixa clau pública:';

  @override
  String get reputationUnavailable =>
      'No s\'ha pogut comprovar si es pot importar la reputació. Torna-ho a provar.';

  @override
  String get reputationIdentityChanged =>
      'La teva identitat ha canviat. Comprova la clau pública que es mostra aquí abans de tornar-ho a provar.';

  @override
  String get reputationSettingTitle => 'Reputació';

  @override
  String get reputationImportCardBody =>
      'Porta a aquest Mostro la reputació que has guanyat a lnp2pBot o en un altre Mostro.';

  @override
  String get reputationExportTitle => 'Exportar la meva reputació';

  @override
  String get reputationExportCardBody =>
      'Obtén una còpia signada de la reputació que has guanyat en aquest Mostro, per importar-la en un altre.';

  @override
  String get reputationExportConfirmTitle =>
      'Exportar per a aquesta identitat?';

  @override
  String reputationExportConfirmBody(String npub) {
    return 'La teva reputació en aquest Mostro s\'exportarà per a aquesta identitat:\n\n$npub\n\nUn cop exportada, hi queda vinculada: per exportar-la més endavant per a una altra identitat caldrà una autorització signada amb aquesta.';
  }

  @override
  String get reputationExportConfirmButton => 'Exportar';

  @override
  String get reputationExported =>
      'La teva reputació està a punt. Canvia al Mostro on la vulguis i importa-la; és vàlida durant 7 dies.';

  @override
  String get reputationRebindTitle => 'Moure a una identitat nova';

  @override
  String get reputationRebindBody =>
      'Signa una autorització per a la identitat nova amb la identitat a què està vinculada ara la teva reputació: per a aquest Mostro, o per a lnp2pBot si l\'has obtinguda d\'allà.';

  @override
  String get reputationNewIdentityHint => 'Identitat nova (npub o hex)';

  @override
  String get reputationRebindSignNode => 'Signar per a aquest Mostro';

  @override
  String get reputationRebindSignBot => 'Signar per a lnp2pBot';

  @override
  String get reputationRebindSign => 'Signar l\'autorització';

  @override
  String get reputationRebindSignedForNode =>
      'Des de la identitat nova, enganxa-la al camp d\'autorització de la targeta d\'exportació i exporta.';

  @override
  String get reputationRebindSignedForBot =>
      'lnp2pBot només l\'accepta després que la identitat nova li hagi demanat la teva reputació: si encara no ho has fet, obre lnp2pBot des de la identitat nova amb “Obtenir-la de lnp2pBot” a la pantalla d\'importació, i després no obris cap altre enllaç cap al bot. Llavors enganxa això en aquell xat i confirma. És vàlida durant una hora.';

  @override
  String get reputationInvalidIdentity =>
      'Això no és un npub ni una clau hex vàlids.';

  @override
  String get reputationRebindInputHint =>
      'Autorització de la teva identitat anterior (opcional)';

  @override
  String get reputationRebindConfirmTitle => 'Autoritzar aquesta identitat?';

  @override
  String reputationRebindConfirmBody(String npub) {
    return 'Qui tingui aquesta identitat podrà exportar la teva reputació d\'aquest Mostro, i la teva identitat actual ja no podrà:\n\n$npub\n\nSigna només per a una identitat que sigui teva.';
  }

  @override
  String reputationRebindConfirmBodyBot(String npub) {
    return 'Qui tingui aquesta identitat podrà exportar la teva reputació de lnp2pBot, i la teva identitat actual ja no podrà:\n\n$npub\n\nSigna només per a una identitat que sigui teva.';
  }

  @override
  String get payoutPaidToLabel => 'Pagat a';

  @override
  String get payoutSendingToLabel => 'Enviant a';

  @override
  String get payoutNotPaidLabel => 'No pagat a';

  @override
  String get payoutChosenByLabel => 'Com es va triar';

  @override
  String get payoutAmountLabel => 'Import';

  @override
  String get payoutHashLabel => 'Hash del pagament';

  @override
  String get payoutTriedBeforeLabel => 'Intentat abans';

  @override
  String payoutTriedBeforeValue(String destination, String outcome) {
    return '$destination · $outcome';
  }

  @override
  String get payoutNwcWallet => 'El teu moneder NWC';

  @override
  String payoutNwcWalletNamed(String name) {
    return '$name (NWC)';
  }

  @override
  String payoutInvoice(String invoice) {
    return 'Factura $invoice';
  }

  @override
  String get payoutSourceDefaultAddress => 'La teva adreça per defecte';

  @override
  String get payoutSourceNwcWallet => 'L\'ha generada el teu moneder NWC';

  @override
  String get payoutSourceEntered => 'L\'has introduïda tu';

  @override
  String get payoutSourceNotRecordedHere =>
      'No registrada en aquest dispositiu';

  @override
  String get payoutOutcomePaidVerified => 'Pagat (verificat)';

  @override
  String get payoutPreimageLabel => 'Prova de pagament';

  @override
  String get payoutPreimageCopied => 'Prova de pagament copiada';

  @override
  String get payoutNotRecordedHereBody =>
      'Aquest dispositiu no té constància d\'haver enviat aquesta factura. No té per què ser un problema: si vas donar una adreça Lightning, la factura la va fer el moneder d\'aquella adreça; també passa si la vas enviar des d\'un altre dispositiu, o si alguna cosa va fallar en desar-la aquí. Com que no està registrada aquí, només tenim la paraula del node que l\'ha pagada.\n\nSi no la reconeixes, comprova que ningú més no tingui les teves paraules secretes.';

  @override
  String get payoutReportedPaidToLabel => 'Pagament comunicat a';

  @override
  String get payoutNodeSaysPaidLabel => 'El node diu que ha pagat';

  @override
  String get payoutOutcomeUnpaid => 'No pagat: el node n\'ha pagat una altra';

  @override
  String get payoutOutcomeProofRefused =>
      'Sense confirmar: la prova del node no és vàlida';

  @override
  String get payoutOutcomeSubmitted => 'Esperant';

  @override
  String get payoutOutcomeRetrying => 'Ha fallat, s\'està reintentant';

  @override
  String get payoutOutcomeFailed => 'Ha fallat';

  @override
  String payoutOutcomeFailedAttempts(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ha fallat després de $countString intents',
      one: 'Ha fallat després d\'1 intent',
    );
    return '$_temp0';
  }

  @override
  String get payoutOutcomeRejected => 'Rebutjat pel node';

  @override
  String get payoutOutcomePaid => 'Pagat, segons el node';

  @override
  String get payoutHashCopied => 'Hash del pagament copiat';

  @override
  String get takeOrderPayoutLabel => 'Els teus sats van a';

  @override
  String get takeOrderPayoutInvoice => 'Una factura que afegeixis';

  @override
  String get takeOrderPayoutChangeHint => 'Canviar on van els teus sats';

  @override
  String takeOrderPayoutNoteDefault(String address) {
    return 'Els teus sats s\'enviaran a $address, la teva adreça Lightning predeterminada.';
  }

  @override
  String takeOrderPayoutNoteAddress(String address) {
    return 'Els teus sats s\'enviaran a $address, només per a aquesta operació.';
  }

  @override
  String get takeOrderPayoutNoteInvoice =>
      'Després d\'agafar l\'ordre, afegiràs la factura on es pagaran els teus sats.';

  @override
  String get takeOrderPayoutSheetTitle => 'On van els teus sats';

  @override
  String get takeOrderPayoutSheetDefault =>
      'La meva adreça Lightning predeterminada';

  @override
  String get takeOrderPayoutSheetOther => 'Una altra adreça Lightning';

  @override
  String get takeOrderPayoutSheetInvoice => 'Afegiré una factura després';

  @override
  String get takeOrderPayoutSheetApply => 'Usar en aquesta operació';

  @override
  String invoicePayoutFailed(String destination) {
    return 'El pagament a $destination ha fallat.';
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
          'El pagament a $destination ha fallat després de $countString intents.',
      one: 'El pagament a $destination ha fallat després d\'1 intent.',
    );
    return '$_temp0';
  }

  @override
  String get invoicePayoutFailedNwc =>
      'El teu moneder NWC està generant una factura nova per a aquests sats.';

  @override
  String invoicePayoutFailedNwcNamed(String name) {
    return '$name està generant una factura nova per a aquests sats.';
  }

  @override
  String get invoicePayoutFailedManual =>
      'Afegeix una factura nova per rebre els teus sats.';

  @override
  String get tradeCardPayoutFailedTitle =>
      'Mostro no t\'ha pogut enviar els sats';

  @override
  String get tradeCardPayoutFailedMessage =>
      'Mostro no ha pogut enviar els teus sats a l\'adreça o la factura que vas indicar. Obre l\'operació per veure quina ha fallat, i afegeix una factura nova si encara cal.';

  @override
  String get tradeCardOrderPublishedTitle => 'Ordre publicada';

  @override
  String get tradeCardOrderPublishedMessage =>
      'La teva ordre ja és al llibre d\'ordres i altres usuaris la poden agafar.';

  @override
  String get tradeCardTakerLeftTitle => 'L\'ordre torna a ser al llibre';

  @override
  String get tradeCardTakerLeftMessage =>
      'L\'altra part no ha continuat l\'operació. La teva ordre torna a ser al llibre d\'ordres i altres usuaris la poden agafar.';

  @override
  String get payoutInvoiceLabel => 'Factura';

  @override
  String get payoutInvoiceCopied => 'Factura copiada';

  @override
  String get payoutWillGoToLabel => 'Els sats aniran a';

  @override
  String get payoutMaybePaidToLabel => 'Potser pagat a';

  @override
  String get payoutOutcomeReplaced => 'Substituït per un de posterior';

  @override
  String get payoutOutcomeMaybePaid =>
      'Pagat a aquest o a un altre d\'aquesta llista';

  @override
  String otherNodeCardLine(String nodeName) {
    return 'Operació al node: $nodeName';
  }

  @override
  String get otherNodeCardDialogTitle => 'Operació en un altre node';

  @override
  String otherNodeCardSwitchPrompt(String nodeName) {
    return 'Vols canviar al node $nodeName?';
  }

  @override
  String get stablecoinsGroupHeader => 'Stablecoins';

  @override
  String get bitcoinNetworksGroupHeader => 'Bitcoin en altres xarxes';

  @override
  String marketPriceNotQuotedByNode(String code) {
    return 'Aquest node no dona preu de mercat per a $code. Posa un import fix en sats.';
  }

  @override
  String get moveBannerTitle => 'Mostro té una adreça nova';

  @override
  String get moveBannerBody =>
      'L\'app web ara és a app.mostro.network, una adreça pròpia que protegeix millor les teves paraules. Porta-hi el teu compte.';

  @override
  String get moveBannerNotNow => 'Ara no';

  @override
  String get moveBannerAction => 'Traslladar el compte';

  @override
  String get moveScreenTitle => 'Traslladar-se a l\'adreça nova';

  @override
  String get moveScreenIntro =>
      'L\'app web es trasllada a app.mostro.network. Aquest navegador guarda el teu compte aquí, i l\'adreça nova comença buida: les teves 12 paraules hi porten el compte.';

  @override
  String get moveStepTradesTitle => 'Operacions en curs';

  @override
  String get moveStepTradesNone => 'No hi ha cap operació en curs.';

  @override
  String moveStepTradesSome(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString operacions no s\'han acabat.',
      one: '1 operació no s\'ha acabat.',
    );
    return '$_temp0 Acaba-les aquí si pots. Si no, tornaran a l\'adreça nova quan hi importis les teves paraules i triïs el node on es van fer.';
  }

  @override
  String get moveStepTradesUnknown =>
      'No s\'han pogut comprovar les teves operacions. Les operacions en curs tornaran a l\'adreça nova quan hi importis les teves paraules i triïs el node on es van fer.';

  @override
  String moveStepTradesSomePrivate(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString operacions no s\'han acabat.',
      one: '1 operació no s\'ha acabat.',
    );
    return '$_temp0 Les operacions fetes en mode de privacitat total no tornen amb les teves paraules: acaba-les aquí primer, o es perdran.';
  }

  @override
  String get moveStepTradesUnknownPrivate =>
      'No s\'han pogut comprovar les teves operacions. Les operacions fetes en mode de privacitat total no tornen amb les teves paraules: si en tens, acaba-les aquí primer, o es perdran.';

  @override
  String get moveStepFundsTitle => 'Pagaments i ecash';

  @override
  String get moveStepFundsNone => 'No queda res enrere.';

  @override
  String get moveStepFundsSome =>
      'Tens un pagament de fiança per reclamar o ecash al moneder d\'aquest navegador. No es traslladen amb les teves paraules: cobra\'ls o gasta\'ls aquí primer, o es perdran.';

  @override
  String get moveStepFundsUnknown =>
      'No s\'ha pogut comprovar si tens pagaments de fiança o ecash en aquest navegador. Si en tens, cobra\'ls aquí primer, o es perdran.';

  @override
  String get moveStepFundsAcknowledge => 'Entenc que es perdran';

  @override
  String get moveStepBackupTitle => 'Les teves 12 paraules';

  @override
  String get moveStepBackupDone =>
      'Desades. Tingues-les a mà: les hauràs d\'escriure a l\'adreça nova.';

  @override
  String get moveStepBackupNeeded =>
      'Primer desa-les: són el que trasllada el teu compte.';

  @override
  String get moveStepBackupAction => 'Desar-les ara';

  @override
  String get moveOpenNewAddress => 'Obrir app.mostro.network';

  @override
  String get moveOpenFailed =>
      'No s\'ha pogut obrir l\'adreça nova. Ves tu mateix a app.mostro.network/#/migrate.';

  @override
  String get moveForgetLink => 'Oblidar el meu compte en aquest navegador';

  @override
  String get moveForgetDialogTitle => 'Vols oblidar el teu compte aquí?';

  @override
  String get moveForgetDialogBody =>
      'Fes-ho només quan el teu compte ja funcioni a app.mostro.network: hi has importat les teves paraules i les teves operacions hi han tornat. Llavors aquest navegador esborrarà les teves paraules, operacions i xats d\'aquesta adreça, i hi començarà un compte buit.';

  @override
  String get moveForgetConfirm => 'Oblidar el meu compte en aquest navegador';

  @override
  String get moveForgetDone =>
      'El teu compte s\'ha oblidat en aquest navegador.';

  @override
  String get moveForgetFailed =>
      'No s\'ha pogut oblidar el teu compte aquí. No s\'ha canviat res.';

  @override
  String get moveForgetNotSaved =>
      'El teu compte s\'ha tret d\'aquesta sessió, però aquest navegador no ha pogut desar el canvi. Torna-ho a provar.';

  @override
  String get walkthroughImportLink =>
      'Ja faig servir Mostro: importar les meves paraules';

  @override
  String get migrateTitle => 'Importar el teu compte';

  @override
  String get migrateHeading => 'Ja fas servir Mostro?';

  @override
  String get migrateBody =>
      'Porta el teu compte aquí amb les 12 paraules secretes que vas desar. La teva reputació ve amb elles, i el node et torna les teves operacions.';

  @override
  String get migrateOldAddressNote =>
      'Véns de l\'adreça web antiga, mostro.network/app? Desa-hi primer les teves paraules i després importa-les aquí.';

  @override
  String get migrateImportButton => 'Importar les paraules';

  @override
  String get migrateStartFresh => 'Soc nou a Mostro';

  @override
  String get migrateImporting => 'Important el teu compte…';

  @override
  String get migrateFirstRunNotSaved =>
      'El teu compte s\'ha importat, però l\'app no ha pogut desar que ja has fet la configuració inicial. Potser tornaràs a veure la introducció la propera vegada.';

  @override
  String deviceClockAheadTitle(String amount) {
    return 'El rellotge del teu dispositiu va $amount avançat';
  }

  @override
  String deviceClockBehindTitle(String amount) {
    return 'El rellotge del teu dispositiu va $amount endarrerit';
  }

  @override
  String get deviceClockWrongBody =>
      'És possible que les ordres, el xat i el moneder no funcionin. Activa la data i l\'hora automàtiques.';

  @override
  String get deviceClockUnverifiedTitle =>
      'No s\'ha pogut comprovar el rellotge del dispositiu';

  @override
  String get deviceClockUnverifiedBody =>
      'No s\'ha pogut obtenir una hora fiable dels relays. Si el rellotge no és correcte, és possible que les ordres, el xat i el moneder no funcionin. Comprova que tens activades la data i l\'hora automàtiques.';

  @override
  String get deviceClockOpenSettings => 'Data i hora';

  @override
  String deviceClockMinutes(int count) {
    return '$count min';
  }

  @override
  String get drawerSupportMenuItem => 'Suport';

  @override
  String get supportScreenTitle => 'Suport';

  @override
  String get supportGeneralSection => 'Suport de Mostro';

  @override
  String get supportNoNodeChannels =>
      'L\'app no coneix cap canal de suport d\'aquest node. Pregunta-ho al suport de Mostro, aquí dalt.';

  @override
  String get supportWebsiteLabel => 'Lloc web';

  @override
  String get supportGeneralNote =>
      'Canals de suport general de Mostro, que també atenen el seu propi node. Cada comunitat és independent i dona suport pels seus propis canals.';

  @override
  String get supportCommunitySubtitle => 'Suport de la comunitat del teu node';

  @override
  String get identityUnreadableTitle =>
      'No hem pogut llegir les teves paraules secretes';

  @override
  String get identityUnreadableBody =>
      'Tanca l\'app del tot i torna-la a obrir. Fins aleshores pots veure les ordres, però no crear-ne ni prendre\'n cap.';

  @override
  String get identityUnreadableAccountBody =>
      'Tanca l\'app del tot i torna-la a obrir. Si continua passant, importa les teves paraules secretes o genera un usuari nou.';

  @override
  String get identityNotSavedTitle => 'No hem pogut desar el teu usuari';

  @override
  String get identityNotSavedBody =>
      'Aquest dispositiu no ha permès desar les teves paraules secretes. Tanca l\'app i torna-la a obrir. Fins aleshores pots veure les ordres, però no crear-ne ni prendre\'n cap.';

  @override
  String get identityProblemOpenAccount => 'Ves a Compte';

  @override
  String get identityNotSavedMessage =>
      'No s\'ha pogut desar el teu usuari en aquest dispositiu. Tanca l\'app i torna-la a obrir.';

  @override
  String get identityStorageRefusedMessage =>
      'Aquest dispositiu no pot desar cap usuari ara mateix, així que no s\'ha canviat res. Tanca l\'app i torna-la a obrir.';

  @override
  String get importFailedMessage =>
      'No s\'ha pogut importar l\'usuari. Consulta els registres a Configuració per veure\'n la causa.';

  @override
  String get replaceUnreadableIdentityTitle =>
      'Vols substituir l\'usuari d\'aquest dispositiu?';

  @override
  String get replaceUnreadableIdentityBody =>
      'No s\'ha pogut llegir el teu usuari actual, però pot ser que torni en tancar i obrir l\'app. Si continues sense tenir-ne les paraules secretes, el pots perdre per sempre, juntament amb els seus intercanvis oberts.';
}
