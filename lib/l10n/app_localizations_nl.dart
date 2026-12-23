// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Mostro';

  @override
  String get loading => 'Laden…';

  @override
  String get actionFailedAnnouncement => 'Actie mislukt';

  @override
  String get cancel => 'Annuleren';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get done => 'Klaar';

  @override
  String get skip => 'Overslaan';

  @override
  String get chatTimestampYesterday => 'Gisteren';

  @override
  String get disputesEmptyState => 'Je disputen verschijnen hier';

  @override
  String get disputeAttachFile => 'Bestand toevoegen';

  @override
  String get disputeWriteMessageHint => 'Schrijf een bericht…';

  @override
  String get disputeSend => 'Versturen';

  @override
  String get orderDispute => 'Dispuut over de order';

  @override
  String get disputeSolverAssigned =>
      'Een solver heeft je dispuut opgepakt en neemt hier binnenkort contact met je op.';

  @override
  String get disputeChatClosed =>
      'Dit dispuut is opgelost. De chat is gesloten.';

  @override
  String get messageCopied => 'Gekopieerd';

  @override
  String get disputeLoadError =>
      'De disputen konden niet worden geladen. Probeer het opnieuw.';

  @override
  String get disputeSolverNotAssigned =>
      'Er heeft nog geen solver dit dispuut opgepakt. Je kunt schrijven zodra iemand dat doet.';

  @override
  String get disputeNotFound => 'Dispuut niet gevonden.';

  @override
  String get disputeNotFoundForOrder =>
      'Geen dispuut gevonden voor deze order.';

  @override
  String get disputeResolved => 'Opgelost';

  @override
  String get disputeSuccessfullyCompleted => 'Met succes afgerond';

  @override
  String get disputeCoopCancelMessage =>
      'De order is in overleg geannuleerd. Er is geen geld overgemaakt.';

  @override
  String orderLabel(String orderId) {
    return 'Order $orderId';
  }

  @override
  String get disputeStatusClosed => 'Gesloten';

  @override
  String disputeWith(String role, String counterparty) {
    return 'Dispuut met $role: $counterparty';
  }

  @override
  String get seller => 'Verkoper';

  @override
  String get buyer => 'Koper';

  @override
  String get disputeStatusInitiated => 'Geopend';

  @override
  String get disputeStatusInProgress => 'In behandeling';

  @override
  String get disputeStatusResolved => 'Opgelost';

  @override
  String get disputeInProgress =>
      'Dit dispuut is in behandeling. Een solver bekijkt je zaak.';

  @override
  String get disputeInstruction1 =>
      'Wacht tot een solver je dispuut oppakt. Deel daarna al het bewijs dat helpt om de situatie duidelijk te maken.';

  @override
  String get disputeInstruction2 =>
      'De uiteindelijke beslissing wordt genomen op grond van het aangedragen bewijs.';

  @override
  String get disputeInstruction3 =>
      'Reageer je niet, dan gaat het systeem ervan uit dat je niet wilt meewerken en kun je het dispuut verliezen.';

  @override
  String disputeOpenedByYouAgainstSeller(String counterparty) {
    return 'Jij hebt dit dispuut geopend tegen verkoper $counterparty; lees hieronder aandachtig verder:';
  }

  @override
  String disputeOpenedByYouAgainstBuyer(String counterparty) {
    return 'Jij hebt dit dispuut geopend tegen koper $counterparty; lees hieronder aandachtig verder:';
  }

  @override
  String get disputeWaitingForAdmin => 'Wachten tot een solver is toegewezen';

  @override
  String get disputeLostFundsToBuyer =>
      'De solver heeft het dispuut in het voordeel van de koper beslist. De sats zijn aan de koper vrijgegeven.';

  @override
  String get disputeLostFundsToSeller =>
      'De solver heeft de order geannuleerd en de sats aan de verkoper teruggegeven. Jij hebt de sats niet ontvangen.';

  @override
  String get walkthroughWelcomeTitle => 'P2P-bitcoin, zonder KYC';

  @override
  String get walkthroughWelcomeBody1 =>
      'Mostro is een peer-to-peer exchange waar je bitcoin verhandelt tegen elke valuta en betaalmethode, zonder KYC en zonder je gegevens aan iemand te geven.';

  @override
  String get walkthroughWelcomeBody2 =>
      'Hij draait op Nostr en is daarmee bestand tegen censuur. Niemand kan je tegenhouden om te handelen.';

  @override
  String get walkthroughPrivacyTitle => 'Privacy vanaf het begin';

  @override
  String get walkthroughPrivacyBody1 =>
      'Mostro maakt voor elke trade een nieuwe identiteit aan, zodat je trades niet aan elkaar te koppelen zijn.';

  @override
  String get walkthroughPrivacyBody2 =>
      'Je bepaalt ook zelf hoe privé je blijft:';

  @override
  String get walkthroughReputationModeName => 'Reputatiemodus';

  @override
  String get walkthroughReputationModeBody =>
      'Anderen zien je geslaagde trades en hoe betrouwbaar je bent.';

  @override
  String get walkthroughFullPrivacyModeName => 'Volledig privé';

  @override
  String get walkthroughFullPrivacyModeBody =>
      'Je bouwt geen reputatie op, maar wat je doet blijft volledig anoniem.';

  @override
  String get walkthroughPrivacyFooter =>
      'Je kunt altijd wisselen in het scherm Account. Sla daar ook je geheime woorden op: dat is de enige manier om je account terug te krijgen.';

  @override
  String get walkthroughHeldTitle => 'Zekerheid bij elke stap';

  @override
  String get walkthroughHeldBody1 =>
      'De sats van de verkoper staan vast tot het einde van de trade. Dat beschermt beide kanten.';

  @override
  String get walkthroughHeldBody2 =>
      'De app is bovendien gemaakt om voor iedereen vanzelfsprekend te werken.';

  @override
  String get walkthroughChatTitle => 'Volledig versleutelde chat';

  @override
  String get walkthroughChatBody1 =>
      'Elke trade heeft een eigen privéchat, end-to-end versleuteld. Alleen jij en je tegenpartij kunnen hem lezen, tenzij een van jullie de sleutel deelt.';

  @override
  String get walkthroughChatBody2 =>
      'Bij een dispuut kan een solver de chat lezen als je de sleutel met de solver deelt, en zo helpen de zaak op te lossen.';

  @override
  String get walkthroughTakeTitle => 'Een order accepteren';

  @override
  String get walkthroughTakeBody1 =>
      'Blader door het orderboek, kies een order die je bevalt en loop de trade stap voor stap door.';

  @override
  String get walkthroughTakeBody2 =>
      'Je kunt het profiel van je tegenpartij bekijken, veilig chatten en de trade zonder gedoe afronden.';

  @override
  String get walkthroughMakeTitle => 'Niet gevonden wat je zoekt?';

  @override
  String get walkthroughMakeBody1 =>
      'Je kunt ook je eigen order plaatsen en wachten tot iemand hem accepteert.';

  @override
  String get walkthroughMakeBody2 =>
      'Kies het bedrag en je favoriete betaalmethode. Mostro regelt de rest.';

  @override
  String get walkthroughNext => 'Volgende';

  @override
  String walkthroughStepCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String walkthroughStepSemantics(int current, int total) {
    return 'Stap $current van $total';
  }

  @override
  String get tabBuyBtc => 'BTC kopen';

  @override
  String get tabSellBtc => 'BTC verkopen';

  @override
  String get filterButtonLabel => 'Filter';

  @override
  String filtersActiveCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString filters actief',
      one: '1 filter actief',
    );
    return '$_temp0';
  }

  @override
  String get noOrdersAvailable => 'Geen orders beschikbaar';

  @override
  String get justNow => 'Zojuist';

  @override
  String minutesAgo(int m) {
    return '$m min geleden';
  }

  @override
  String hoursAgo(int h) {
    return '$h uur geleden';
  }

  @override
  String daysAgo(int d) {
    String _temp0 = intl.Intl.pluralLogic(
      d,
      locale: localeName,
      other: '$d dagen geleden',
      one: '1 dag geleden',
    );
    return '$_temp0';
  }

  @override
  String get invoiceRejected =>
      'De node heeft deze invoice geweigerd. Controleer het bedrag en de vervaldatum en voeg een nieuwe toe.';

  @override
  String get invoiceCopied => 'Invoice gekopieerd';

  @override
  String get submitButtonLabel => 'Versturen';

  @override
  String get orderAlreadyTaken => 'Deze order is al geaccepteerd';

  @override
  String get nodeProtocolUnsupported =>
      'Deze Mostro-node spreekt een protocolversie die de app niet ondersteunt. Kies een andere node in Instellingen, of kijk of er een app-update is';

  @override
  String get nodeCapabilitiesUnknown =>
      'Nog aan het nagaan wat de geselecteerde Mostro-node ondersteunt. Probeer het zo weer';

  @override
  String get tradeOnOtherNode =>
      'Deze trade hoort bij een andere Mostro-node. Schakel over naar die node om verder te gaan';

  @override
  String get mostroMaintenanceMode =>
      'De Mostro-node waarmee je verbonden bent is in onderhoud. Probeer het later opnieuw, of verbind met een andere Mostro-node in Instellingen';

  @override
  String get storageUnavailable =>
      'De app kan geen orders plaatsen of accepteren zolang de lokale database niet beschikbaar is. Herstart de app en probeer het opnieuw';

  @override
  String get rangeOrderWithSats =>
      'Een bandbreedte-order kan geen vast aantal sats hebben: de prijs wordt bij het accepteren op de marktprijs vastgesteld.';

  @override
  String get orderIdCopied => 'Order-ID gekopieerd';

  @override
  String get comingSoonMessage => 'Komt binnenkort';

  @override
  String get tradeStatusCompleted => 'Afgerond';

  @override
  String get tradeStatusCancelled => 'Geannuleerd';

  @override
  String get tradeStatusDisputed => 'In dispuut';

  @override
  String get accountScreenTitle => 'Account';

  @override
  String get secretWordsTitle => 'Geheime woorden';

  @override
  String get privacyCardTitle => 'Privacy';

  @override
  String get reputationMode => 'Reputatiemodus';

  @override
  String get reputationModeSubtitle =>
      'Je trades tellen mee voor je publieke reputatie';

  @override
  String get fullPrivacyMode => 'Volledig privé';

  @override
  String get fullPrivacyModeSubtitle =>
      'Elke trade gebruikt een nieuwe identiteit, geen reputatie';

  @override
  String get generateNewUserButton => 'Nieuwe gebruiker aanmaken';

  @override
  String get importMostroUserButton => 'Mostro-gebruiker importeren';

  @override
  String get generateNewUserDialogTitle => 'Nieuwe gebruiker aanmaken?';

  @override
  String get generateNewUserDialogContent =>
      'Hiermee maak je een volledig nieuwe identiteit aan. Je huidige geheime woorden werken dan niet meer, dus zorg dat je die hebt opgeslagen voordat je doorgaat.';

  @override
  String get continueButtonLabel => 'Doorgaan';

  @override
  String get importMnemonicDialogTitle => 'Geheime woorden importeren';

  @override
  String get importMnemonicHintText => 'Vul je 12 geheime woorden in';

  @override
  String get importButtonLabel => 'Importeren';

  @override
  String get refreshUserDialogTitle => 'Gebruiker verversen?';

  @override
  String get refreshUserDialogContent =>
      'Hiermee worden je trades en orders opnieuw bij de Mostro-instantie opgehaald. Doe dit als je vermoedt dat je gegevens niet kloppen of er orders ontbreken.';

  @override
  String get hideButtonLabel => 'Verbergen';

  @override
  String get showWordsButton => 'Woorden tonen';

  @override
  String get settingsScreenTitle => 'Instellingen';

  @override
  String get languageSettingTitle => 'Taal';

  @override
  String get appearanceSettingTitle => 'Weergave';

  @override
  String get appearanceDialogTitle => 'Weergave';

  @override
  String get fiatCurrencyUnset => 'Niet ingesteld';

  @override
  String get lightningAddressSettingTitle => 'Lightning-adres';

  @override
  String get nwcWalletSettingTitle => 'NWC-wallet';

  @override
  String get relaysSettingTitle => 'Relays';

  @override
  String get pushNotificationsSettingTitle => 'Pushmeldingen';

  @override
  String get logReportSettingTitle => 'Logboekrapport';

  @override
  String get mostroNodeSettingTitle => 'Mostro-node';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeSystemDefault => 'Systeeminstelling';

  @override
  String get lightningAddressDialogTitle => 'Lightning-adres';

  @override
  String get lightningAddressHintText => 'gebruiker@domein.nl';

  @override
  String get invalidLightningAddressFormat =>
      'Moet de vorm gebruiker@domein hebben';

  @override
  String get clearButtonLabel => 'Wissen';

  @override
  String get saveButtonLabel => 'Opslaan';

  @override
  String get scanQrCodeTitle => 'QR-code scannen';

  @override
  String get selectLanguageTitle => 'Taal kiezen';

  @override
  String get selectCurrencyDialogTitle => 'Valuta kiezen';

  @override
  String get addRelayDialogTitle => 'Relay toevoegen';

  @override
  String get addButtonLabel => 'Toevoegen';

  @override
  String get relayHintText => 'wss://relay.example.com';

  @override
  String get relayErrorMustStartWithWss => 'Moet met wss:// beginnen';

  @override
  String get relayErrorUrlTooShort => 'De URL is te kort';

  @override
  String get relayErrorDuplicate => 'Deze relay staat al in de lijst';

  @override
  String get pasteQrCodeHeading => 'Inhoud van de QR-code plakken';

  @override
  String get pasteButtonLabel => 'Plakken';

  @override
  String get clipboardEmptyError => 'Het klembord is leeg';

  @override
  String get enterValueError => 'Vul een waarde in';

  @override
  String get trustedBadgeLabel => 'Vertrouwd';

  @override
  String get confirmButtonLabel => 'Bevestigen';

  @override
  String get selectMostroNode => 'Kies een node';

  @override
  String get addCustomNode => 'Je eigen node toevoegen';

  @override
  String get nodePubkeyFieldLabel => 'Publieke sleutel';

  @override
  String get nodePubkeyFieldHint => '64 tekens hex of npub…';

  @override
  String get nodeNameOptionalLabel => 'Naam (optioneel)';

  @override
  String get invalidPubkeyFormat =>
      'Vul een geldige publieke sleutel in (64 tekens hex of npub)';

  @override
  String get privateKeyNotAllowed =>
      'Dat is een privésleutel. Deel die nooit; vul de publieke sleutel van de node in';

  @override
  String get nodeAlreadyExists => 'Deze node staat al in de lijst';

  @override
  String get nodeAddedSuccess => 'Node toegevoegd';

  @override
  String nodeSwitchedSuccess(String nodeName) {
    return 'Je gebruikt nu $nodeName';
  }

  @override
  String get errorSwitchingNode =>
      'Overschakelen naar een andere node is mislukt';

  @override
  String get cannotRemoveActiveNode =>
      'De node die je nu gebruikt kun je niet verwijderen. Schakel eerst over naar een andere';

  @override
  String get deleteCustomNodeTitle => 'Node verwijderen';

  @override
  String get deleteCustomNodeMessage =>
      'Deze eigen node uit je lijst verwijderen?';

  @override
  String get deleteCustomNodeConfirm => 'Verwijderen';

  @override
  String get nodeRemovedSuccess => 'Node verwijderd';

  @override
  String get nodeStorageUnavailable =>
      'De lokale database is nog niet klaar. Herstart de app en probeer het opnieuw';

  @override
  String nodeSelectorSubtitle(String code) {
    return 'Orders en valuta voor $code, jouw valuta';
  }

  @override
  String get nodeSelectorSubtitleNoCurrency => 'Openstaande orders per node';

  @override
  String nodeMissingCurrencyChip(String code) {
    return 'GEEN $code';
  }

  @override
  String get nodeOrdersNowLabel => 'orders nu';

  @override
  String get nodeNoOrdersLabel => 'geen orders';

  @override
  String nodeOrdersInCurrency(int count, String code) {
    return '· $count in $code';
  }

  @override
  String get nodeFeeLabel => 'kosten';

  @override
  String get nodeFeeTooltip => 'Mostro verdeelt de kosten over beide partijen.';

  @override
  String get nodePerTradeLabel => 'per trade';

  @override
  String get nodeCustodyLightning => 'Lightning-bewaring';

  @override
  String nodeCustodyCashu(String mint) {
    return 'Cashu-bewaring · $mint';
  }

  @override
  String get nodeCustodyUnknown => 'Bewaring onbekend';

  @override
  String nodeBondPct(String pct) {
    return 'Borg $pct%';
  }

  @override
  String get nodeBondNone => 'Geen borg';

  @override
  String nodeStatusOnline(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString orders',
      one: '1 order',
    );
    return 'Online · $_temp0';
  }

  @override
  String get nodeStatusNoUsefulOrders => 'Geen orders in jouw valuta';

  @override
  String nodeStatusUnreachable(String ago) {
    return 'Reageert niet · laatst gezien $ago';
  }

  @override
  String get nodeStatusUnreachableNoSignal => 'Reageert niet';

  @override
  String get nodeChoiceSubtitle =>
      'Kies de Mostro-node waarop je wilt handelen';

  @override
  String get nodeOperatorDisclaimer =>
      'Het ontwikkelteam van Mostro is niet verantwoordelijk voor wat node-beheerders met het platform doen. Elke beheerder bestuurt een eigen Mostro-node en is als enige verantwoordelijk voor wat daar gebeurt. Door Mostro te gebruiken neem je de volledige verantwoordelijkheid voor je eigen trades, en erken je dat het ontwikkelteam geen zeggenschap heeft over afzonderlijke node-beheerders.';

  @override
  String get nodeChoiceConfirm => 'Deze node gebruiken';

  @override
  String get nodeChoiceSaveFailed =>
      'Je keuze kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get nodeVerifyKeyWarning =>
      'Controleer de sleutel bij de beheerder. Een valse node kan je orders zien.';

  @override
  String get nodeInvalidPubkeyShort => 'Dit is geen geldige publieke sleutel.';

  @override
  String get nodeNameFieldHint => 'Lokale Mostro';

  @override
  String get nodePubkeyCopied => 'Sleutel gekopieerd';

  @override
  String get nodeNotSelectableOffline => 'Deze node reageert niet';

  @override
  String get nodeStatsLoading => 'Nodegegevens laden';

  @override
  String get nodeSwitchConfirmTitle => 'Van node wisselen?';

  @override
  String nodeSwitchConfirmBody(String currentNode, String newNode) {
    return 'Je hebt een lopende trade op $currentNode. Die blijft daar staan; het orderboek toont voortaan $newNode.';
  }

  @override
  String get nodeSwitchConfirmAction => 'Van node wisselen';

  @override
  String get nodeTradesCheckFailed =>
      'Je trades konden niet worden gecontroleerd. Probeer het opnieuw.';

  @override
  String get notificationsScreenTitle => 'Meldingen';

  @override
  String get markAllAsReadMenuItem => 'Alles markeren als gelezen';

  @override
  String get clearAllMenuItem => 'Alles wissen';

  @override
  String get youMustBackUpYourAccount => 'Maak een back-up van je account';

  @override
  String get tapToViewAndSaveSecretWords =>
      'Tik om je geheime woorden te bekijken en op te slaan.';

  @override
  String get noNotifications => 'Geen meldingen';

  @override
  String get markAsRead => 'Markeren als gelezen';

  @override
  String get deleteNotificationLabel => 'Verwijderen';

  @override
  String get rateScreenHeader => 'BEOORDELEN';

  @override
  String get successfulOrder => 'Geslaagde order';

  @override
  String get closeRatingButton => 'SLUITEN';

  @override
  String get aboutScreenTitle => 'Over';

  @override
  String get linkCopiedToClipboard => 'Link gekopieerd';

  @override
  String get pubkeyLabel => 'Pubkey';

  @override
  String get relaysLabel => 'Relays';

  @override
  String get footerTagline => 'Open source. Non-custodial. Privé.';

  @override
  String get drawerTitle => 'Mostro';

  @override
  String get drawerTagline => 'P2P-exchange';

  @override
  String get drawerStageBadge => 'Beta';

  @override
  String drawerVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get drawerAccountMenuItem => 'Account';

  @override
  String get drawerSettingsMenuItem => 'Instellingen';

  @override
  String get drawerAboutMenuItem => 'Over';

  @override
  String get navOrderBook => 'Orderboek';

  @override
  String get navMyTrades => 'Mijn trades';

  @override
  String get navChat => 'Chat';

  @override
  String get loadingOrders => 'Orders laden…';

  @override
  String get errorLoadingOrders =>
      'De orders konden niet worden geladen. Controleer je verbinding.';

  @override
  String get retry => 'Opnieuw';

  @override
  String disableRelayLabel(String url) {
    return 'Relay $url uitschakelen';
  }

  @override
  String enableRelayLabel(String url) {
    return 'Relay $url inschakelen';
  }

  @override
  String get removeRelayTooltip => 'Relay verwijderen';

  @override
  String get relayAddFailed => 'De relay kon niet worden toegevoegd';

  @override
  String get relayRemoveFailed => 'De relay kon niet worden verwijderd';

  @override
  String get backupRitualSecondFailureMessage =>
      'Dat klopte opnieuw niet. Bekijk je geheime woorden, sla ze op en begin de controle dan van voren af aan.';

  @override
  String get cancelTradeDialogTitle => 'Trade annuleren?';

  @override
  String get cancelTradeDialogContent =>
      'Je vraagt een annulering in overleg aan. De tegenpartij moet ook akkoord gaan voordat de trade helemaal vervalt.';

  @override
  String get cancelTradeDialogContentNotStarted =>
      'De trade is nog niet begonnen, dus hij wordt meteen geannuleerd. De tegenpartij hoeft niet akkoord te gaan.';

  @override
  String get cancelTradeDialogContentMaybeStarted =>
      'Is de trade nog niet begonnen, dan wordt hij meteen geannuleerd. Is hij wel begonnen, dan moet de tegenpartij ook akkoord gaan.';

  @override
  String get noButtonLabel => 'Nee';

  @override
  String get yesButtonLabel => 'Ja';

  @override
  String get yesCancelButtonLabel => 'Ja, annuleren';

  @override
  String get cancelRequestSent => 'Annuleringsverzoek verstuurd';

  @override
  String get cancelRequestFailed =>
      'Annuleren is mislukt. Probeer het opnieuw.';

  @override
  String get tradeCardCancelRequestedByMeTitle => 'Annulering aangevraagd';

  @override
  String get tradeCardCancelRequestedByMeMessage =>
      'Je hebt gevraagd deze trade te annuleren. Hij blijft open tot de tegenpartij ook annuleert. Reageert hij niet, dan kun je een dispuut openen.';

  @override
  String get tradeCardCancelRequestedByPeerTitle =>
      'De tegenpartij wil annuleren';

  @override
  String get tradeCardCancelRequestedByPeerMessage =>
      'De tegenpartij heeft gevraagd deze trade te annuleren. Ga je akkoord, dan eindigt hij zonder dat er geld verschuift; anders gaat de trade door.';

  @override
  String get tradeCancelRequestedByMeNotice =>
      'Je hebt gevraagd deze trade te annuleren. Hij blijft open tot de tegenpartij ook annuleert. Reageert hij niet, dan kun je een dispuut openen.';

  @override
  String get tradeCancelRequestedByPeerNotice =>
      'De tegenpartij heeft gevraagd deze trade te annuleren. Ga je akkoord, dan eindigt hij zonder dat er geld verschuift; anders gaat de trade door.';

  @override
  String get acceptCancelButton => 'Annulering accepteren';

  @override
  String get cancelTradeDialogContentAccept =>
      'De tegenpartij heeft om annulering gevraagd. Nu annuleren beëindigt de trade voor jullie allebei, zonder dat er geld verschuift.';

  @override
  String get fiatSentFailed =>
      'De betaling kon niet als verstuurd worden gemeld. Probeer het opnieuw.';

  @override
  String get releaseFailed => 'Vrijgeven is mislukt. Probeer het opnieuw.';

  @override
  String get releasePendingLabel => 'Vrijgeven… wachten op de node';

  @override
  String get releaseSentNotice =>
      'Vrijgave verzonden. De node kan tot een minuut nodig hebben om die te bevestigen.';

  @override
  String get releaseUnconfirmedNotice =>
      'De node heeft de vrijgave nog niet bevestigd. Als de order niet bijwerkt, kun je opnieuw vrijgeven.';

  @override
  String get cancelTradeButton => 'Trade annuleren';

  @override
  String get payHoldInvoiceButton => 'Invoice betalen';

  @override
  String get openDisputeButton => 'Dispuut openen';

  @override
  String get releaseSatsButton => 'Sats vrijgeven';

  @override
  String get confirmReleaseSatsButton => 'Bevestigen en sats vrijgeven';

  @override
  String get shareOrderButton => 'Order delen';

  @override
  String get orderPillYouAreSelling => 'JE VERKOOPT';

  @override
  String get orderPillYouAreBuying => 'JE KOOPT';

  @override
  String get myOrderSellTitle => 'Je verkooporder';

  @override
  String get myOrderBuyTitle => 'Je kooporder';

  @override
  String get cancelOrderFailed =>
      'De order kon niet worden geannuleerd. Probeer het opnieuw.';

  @override
  String get closeButtonLabel => 'Sluiten';

  @override
  String get copyButtonLabel => 'Kopiëren';

  @override
  String get orderStatusWaitingForTaker => 'Wacht op een tegenpartij';

  @override
  String get orderStatusInProgress => 'Lopend';

  @override
  String get orderStatusExpired => 'Verlopen';

  @override
  String get copyOrderIdTooltip => 'Order-ID kopiëren';

  @override
  String get orderNotFoundTitle => 'Order niet gevonden';

  @override
  String get orderNotFoundMessage => 'Deze order is niet meer beschikbaar.';

  @override
  String get orderCancelledSuccess => 'De order is geannuleerd.';

  @override
  String get aboutDocumentationTitle => 'Documentatie';

  @override
  String get aboutMostroNodeTitle => 'Mostro-node';

  @override
  String get aboutVersionLabel => 'Versie';

  @override
  String get aboutCommitHashLabel => 'Commit-hash';

  @override
  String get aboutLicenseLabel => 'Licentie';

  @override
  String get aboutLicenseName => 'AGPLv3+';

  @override
  String get aboutGithubRepoName => 'MostroP2P/app';

  @override
  String get aboutCopiedToClipboard => 'Gekopieerd';

  @override
  String get aboutLicenseDialogTitle => 'GNU Affero General Public License v3';

  @override
  String get aboutNodeLoadingText => 'Nodegegevens laden…';

  @override
  String get aboutNodeUnavailable => 'Geen nodegegevens beschikbaar';

  @override
  String get aboutNodeRetry => 'Opnieuw';

  @override
  String get aboutLightningNetworkSection => 'Lightning Network';

  @override
  String get aboutFiatCurrenciesLabel => 'Fiatvaluta';

  @override
  String get aboutPriceSourceLabel => 'Bron';

  @override
  String get aboutPriceSection => 'Prijs';

  @override
  String get aboutPriceSourcesFootnote =>
      'De prijsbronnen zijn de aanbieders achter de koersen die de node nu publiceert; een aanbieder die faalde of werd weggelaten, staat er niet bij.';

  @override
  String get aboutMostroVersionLabel => 'Mostro-versie';

  @override
  String get aboutMostroCommitLabel => 'Mostro-commit';

  @override
  String get aboutHoldInvoiceExpLabel => 'Tijd om sats vast te zetten';

  @override
  String get aboutHoldInvoiceCltvLabel => 'CLTV bij vastzetten';

  @override
  String get aboutInvoiceExpWindowLabel => 'Geldigheidsduur invoice';

  @override
  String get aboutProofOfWorkLabel => 'Proof of work';

  @override
  String get aboutMaxOrdersPerResponseLabel => 'Max. orders per antwoord';

  @override
  String get aboutLndVersionLabel => 'LND-versie';

  @override
  String get aboutSupportedChainsLabel => 'Ondersteunde chains';

  @override
  String get aboutSupportedNetworksLabel => 'Ondersteunde netwerken';

  @override
  String get aboutSatoshisSuffix => 'Satoshi';

  @override
  String get aboutBlocksSuffix => 'blokken';

  @override
  String get aboutFiatCurrenciesAll => 'Alle';

  @override
  String get aboutAntiAbuseBondSection => 'Borg tegen misbruik';

  @override
  String get aboutBondEnabledValue => 'Aan';

  @override
  String get aboutBondDisabledValue => 'Uit';

  @override
  String get aboutBondUnsupportedValue => 'Niet ondersteund';

  @override
  String get aboutBondStatusLabel => 'Status van de borg';

  @override
  String get aboutBondAppliesToLabel => 'Geldt voor';

  @override
  String get aboutBondAppliesToTakers => 'Wie accepteert';

  @override
  String get aboutBondAppliesToMakers => 'Wie plaatst';

  @override
  String get aboutBondAppliesToBoth => 'Beide partijen';

  @override
  String get aboutBondAmountLabel => 'Hoogte van de borg';

  @override
  String get aboutBondBaseAmountLabel => 'Minimale borg';

  @override
  String get aboutBondNodeShareLabel => 'Deel voor de node bij inhouding';

  @override
  String get aboutBondSlashOnTimeoutLabel => 'Inhouden bij te lang wachten';

  @override
  String get aboutBondClaimWindowLabel => 'Ophaaltermijn';

  @override
  String aboutBondClaimWindowValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dagen',
      one: '$countString dag',
    );
    return '$_temp0';
  }

  @override
  String get openDisputeFailed =>
      'Het dispuut kon niet worden geopend. Probeer het opnieuw.';

  @override
  String get openDisputeTitle => 'Dispuut openen';

  @override
  String get openDisputeConfirmation =>
      'Weet je zeker dat je een dispuut wilt openen? Daarmee gaat de trade naar een solver en dat kan niet ongedaan worden gemaakt.';

  @override
  String get disputeAlreadyOpen => 'Voor deze trade loopt al een dispuut.';

  @override
  String get tradeNotDisputable =>
      'Een dispuut kan pas worden geopend zodra het geld voor deze trade vaststaat.';

  @override
  String get tradeWaitingInvoiceBuyerInstruction =>
      'Lever je Lightning-invoice aan, zodat de verkoper het geld kan vastzetten.';

  @override
  String get tradeWaitingInvoiceSellerInstruction =>
      'Wacht tot de koper zijn Lightning-invoice aanlevert.';

  @override
  String get tradeWaitingPaymentSellerInstruction =>
      'Betaal de invoice om de sats in je wallet vast te zetten en de trade te starten.';

  @override
  String get tradeLoadError => 'Er ging iets mis bij het laden van de trade.';

  @override
  String get tradeWaitingForHoldInvoice => 'Wachten op de invoice…';

  @override
  String get shareButtonLabel => 'Delen';

  @override
  String get shareFailed => 'De invoice kon niet worden gedeeld';

  @override
  String get waitingForPaymentConfirmation =>
      'Wachten op bevestiging van de betaling…';

  @override
  String get orderNoLongerActive => 'Deze order is niet meer actief';

  @override
  String get tradeNoLongerYours => 'Je hoort niet meer bij deze trade';

  @override
  String get sessionTimeoutMessage =>
      'Geen antwoord ontvangen, controleer je verbinding en probeer het later opnieuw';

  @override
  String get noRelayAcceptedMessage =>
      'Geen enkele relay heeft je bericht geaccepteerd. Controleer je relays in Instellingen en probeer het opnieuw';

  @override
  String get noIdentityFoundMessage =>
      'Er is geen gebruiker geladen. Open Account om te zien wat je kunt doen.';

  @override
  String get failedToLoadSecretWordsMessage =>
      'Je geheime woorden konden niet van dit apparaat worden gelezen. Sluit de app en open hem opnieuw.';

  @override
  String get privacyModesInfoTitle => 'Privacymodi';

  @override
  String get privacyModesInfoContent =>
      'In de reputatiemodus zien anderen je geslaagde trades.\n\nVolledig privé houdt alles wat je doet anoniem, maar je bouwt dan geen reputatie op.';

  @override
  String get failedToGenerateIdentityMessage =>
      'De gebruiker kon niet worden gegenereerd. Bekijk het logboek in de instellingen voor de oorzaak.';

  @override
  String get pendingWipeBannerTitle =>
      'De gegevens van de vorige gebruiker staan nog op dit apparaat';

  @override
  String get pendingWipeBannerBody =>
      'Bij het verwijderen van de vorige identiteit konden de trades en chats niet van dit apparaat worden gewist. De app probeert het opnieuw wanneer een nieuwe gebruiker wordt aangemaakt of geïmporteerd.';

  @override
  String get pendingWipeBlockedMessage =>
      'De gegevens van de vorige gebruiker konden niet van dit apparaat worden verwijderd, dus de nieuwe gebruiker is niet ingesteld en je huidige gebruiker is behouden. Probeer het opnieuw.';

  @override
  String get wipeNotRecordedMessage =>
      'De huidige gebruiker kon niet veilig worden verwijderd, dus er is niets gewijzigd. Probeer het opnieuw.';

  @override
  String get identitySwapStorageUnavailableMessage =>
      'De opslag van het apparaat is nu niet beschikbaar, dus de huidige gebruiker is behouden en er is niets gewijzigd. Start de app opnieuw en probeer het nog eens.';

  @override
  String get identitySwapPreviousNotReloadedMessage =>
      'De nieuwe gebruiker is niet ingesteld, en de huidige gebruiker kon niet volledig worden hersteld. Start de app opnieuw om hem opnieuw te laden.';

  @override
  String get invalidMnemonicMessage =>
      'Ongeldige geheime woorden. Controleer je woorden en probeer het opnieuw.';

  @override
  String get enterValidMnemonicError => 'Vul je 12 geheime woorden in.';

  @override
  String get orderBookRefreshedMessage => 'Orderboek ververst';

  @override
  String get refreshFailedMessage => 'Verversen mislukt';

  @override
  String get refreshButtonLabel => 'Verversen';

  @override
  String get okButtonLabel => 'OK';

  @override
  String get moreInformationTooltip => 'Meer informatie';

  @override
  String get backedUpBadgeLabel => 'Veiliggesteld';

  @override
  String get backupBannerTitle => 'Stel je reputatie veilig';

  @override
  String get backupBannerSubtitle =>
      'Sla je 12 woorden op. Het kost een minuut.';

  @override
  String get failedToSaveBackupStatusMessage =>
      'De back-upstatus kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get backupRitualStep1Title => 'Stap 1 van 3 · Schrijf je woorden op';

  @override
  String get backupRitualStep2Title => 'Stap 2 van 3 · Controleren';

  @override
  String get backupRitualStep3Title => 'Stap 3 van 3 · Klaar';

  @override
  String get backupRitualWarningTitle => 'Schrijf ze op papier. ';

  @override
  String get backupRitualWarningBody =>
      'Bewaar ze niet in foto’s, schermafbeeldingen of de cloud: wie deze 12 woorden heeft, kan je reputatie stelen.';

  @override
  String get wordsHiddenOnLeaveNote =>
      'Ze worden verborgen zodra je dit scherm verlaat';

  @override
  String get wroteThemDownVerifyButton => 'Opgeschreven, nu controleren';

  @override
  String get tapCorrectWordsTitle => 'Tik de juiste woorden aan';

  @override
  String get verifyInstructionsBody =>
      'We vragen er 3 willekeurig. Heb je ze goed, dan weten we dat ze veilig op papier staan.';

  @override
  String optionsForWordLabel(int number) {
    return 'KEUZES VOOR WOORD #$number';
  }

  @override
  String get wrongPickMessage =>
      'Net niet. Kijk op je papier en probeer het opnieuw.';

  @override
  String get allWordsCorrectMessage => 'Alle 3 de woorden goed';

  @override
  String get reviewWordsButton => 'Woorden bekijken';

  @override
  String get accountBackedUpTitle => 'Je account is veiliggesteld';

  @override
  String get accountBackedUpBody =>
      'Je reputatie is veilig. Raak je ooit je telefoon kwijt, dan herstel je je account met je 12 woorden.';

  @override
  String wordNumberLabel(int number) {
    return 'Woord #$number';
  }

  @override
  String get backupTriggerBody =>
      'Je reputatie zit in een sleutel die alleen jij hebt. Raak je je telefoon kwijt, dan ben je die reputatie kwijt. ';

  @override
  String get backupTriggerBodyHighlight => 'Stel hem in een minuut veilig.';

  @override
  String get backupStepWriteDown => 'Schrijf je 12 woorden op papier';

  @override
  String get backupStepVerifyRandom =>
      'We vragen er 3 willekeurig ter controle';

  @override
  String get backupStepSecured => 'Klaar: je account is veiliggesteld';

  @override
  String get backupNowButton => 'Nu veiligstellen';

  @override
  String get backupLaterButton => 'Later';

  @override
  String get nwcConnectionFailedMessage =>
      'Verbinden is mislukt. Controleer je NWC-URI en probeer het opnieuw.';

  @override
  String get clipboardInvalidNwcUriMessage =>
      'Op het klembord staat geen geldige NWC-URI.';

  @override
  String get scanQrButtonLabel => 'QR scannen';

  @override
  String get connectButtonLabel => 'Verbinden';

  @override
  String get walletDisconnectedMessage => 'Wallet losgekoppeld';

  @override
  String get relayLabel => 'Relay';

  @override
  String get disconnectButtonLabel => 'Verbreken';

  @override
  String relaysMoreSuffix(int count) {
    return '(+$count meer)';
  }

  @override
  String get chooseNotificationEventsSubtitle =>
      'Kies waarvoor je een melding in de app krijgt.';

  @override
  String get notifTradeUpdatesTitle => 'Wijzigingen in trades';

  @override
  String get notifTradeUpdatesSubtitle =>
      'Statuswijzigingen in je lopende trades';

  @override
  String get notifNewMessagesTitle => 'Nieuwe berichten';

  @override
  String get notifNewMessagesSubtitle => 'Berichten van je tegenpartij';

  @override
  String get notifPaymentAlertsTitle => 'Betaalmeldingen';

  @override
  String get notifPaymentAlertsSubtitle =>
      'Bevestigde en mislukte Lightning-betalingen';

  @override
  String get notifDisputeUpdatesTitle => 'Wijzigingen in disputen';

  @override
  String get notifDisputeUpdatesSubtitle =>
      'Acties van de solver en uitkomsten van disputen';

  @override
  String get notifAnnouncementsTitle => 'Aankondigingen';

  @override
  String get notifAnnouncementsSubtitle =>
      'Versies, storingen en relaywijzigingen, ondertekend door het Mostro-project';

  @override
  String get announcementsGroupSubtitle =>
      'Aankondigingen worden van de relays gelezen en nooit beantwoord: er wordt niets over jou verstuurd.';

  @override
  String get announcementLevelInfo => 'Aankondiging';

  @override
  String get announcementLevelWarning => 'Mededeling';

  @override
  String get announcementLevelCritical => 'Beveiligingsupdate';

  @override
  String get announcementOpenLink => 'Link openen';

  @override
  String get notificationsBellCritical =>
      'Meldingen, een ongelezen beveiligingsupdate';

  @override
  String get notificationsBellUpdateAvailable =>
      'Meldingen, er is een nieuwe versie van de app beschikbaar';

  @override
  String updateBannerTitle(String version) {
    return 'Nieuwe versie van de app beschikbaar: $version';
  }

  @override
  String get updateBannerSubtitle => 'Tik om bij te werken.';

  @override
  String updateDialogTitle(String version) {
    return 'Werk de app bij naar versie $version';
  }

  @override
  String updateDialogBody(String installed) {
    return 'Je hebt versie $installed geïnstalleerd.';
  }

  @override
  String get updateOpenZapstore => 'Openen in Zapstore';

  @override
  String get updateDownloadApk => 'De APK downloaden';

  @override
  String get updateOpenReleasePage => 'De release op GitHub bekijken';

  @override
  String get updateNotNow => 'Niet nu';

  @override
  String get updateLinkFailed => 'De link kon niet worden geopend.';

  @override
  String get searchCurrenciesHint => 'Valuta zoeken…';

  @override
  String get noCurrenciesFoundMessage => 'Geen valuta gevonden';

  @override
  String get shareLogsTooltip => 'Logboek delen';

  @override
  String get noLogsToShareTooltip => 'Geen logboek om te delen';

  @override
  String get noLogEntriesMessage => 'Geen logregels';

  @override
  String get failedToShareLogsMessage => 'Het logboek kon niet worden gedeeld';

  @override
  String get logReportShareHeading => 'Mostro-logboekrapport';

  @override
  String get tradeFilterAll => 'Alle';

  @override
  String get tradeFilterPending => 'In afwachting';

  @override
  String get tradeFilterWaitingInvoice => 'Wacht op invoice';

  @override
  String get tradeFilterWaitingPayment => 'Wacht op betaling';

  @override
  String get tradeFilterActive => 'Actief';

  @override
  String get tradeFilterFiatSent => 'Fiat verstuurd';

  @override
  String get tradeFilterSuccess => 'Gelukt';

  @override
  String get tradeFilterCanceled => 'Geannuleerd';

  @override
  String get tradeFilterDispute => 'Dispuut';

  @override
  String get menuTooltip => 'Menu';

  @override
  String get noTradesTitle => 'Geen trades';

  @override
  String get noTradesSubtitle =>
      'Je lopende en afgeronde trades verschijnen hier.';

  @override
  String get couldNotLoadTradesMessage =>
      'De trades konden niet worden geladen';

  @override
  String get sellingBitcoin => 'Bitcoin verkopen';

  @override
  String get buyingBitcoin => 'Bitcoin kopen';

  @override
  String get tradeInstructionActiveBuyer =>
      'Heb je het geld overgemaakt, meld dat dan hieronder. Open alleen een dispuut als de verkoper niet meer reageert.';

  @override
  String get tradeInstructionFiatSentBuyer =>
      'Je hebt de betaling als verstuurd gemeld. Wacht tot de verkoper de ontvangst bevestigt en je sats vrijgeeft.';

  @override
  String get tradeInstructionActiveSeller =>
      'Laat de koper via de chat hierboven weten hoe er betaald moet worden.';

  @override
  String get tradeInstructionFiatSentSeller =>
      'De koper heeft bevestigd dat de betaling is verstuurd. Controleer of het binnen is en geef daarna de sats vrij.';

  @override
  String get tradeInstructionDisputed =>
      'Er is een solver toegewezen, die via de app contact met je opneemt.';

  @override
  String get tradeInstructionPending =>
      'Je order staat gepubliceerd en wacht op een tegenpartij. Je kunt hem altijd annuleren.';

  @override
  String get tradeInstructionCancelled =>
      'Deze trade is geannuleerd. Er is geen geld overgemaakt.';

  @override
  String get tradeInstructionInProgress => 'Trade loopt.';

  @override
  String get theAgreedAmount => 'het afgesproken bedrag';

  @override
  String get tradeHeadlinePending => 'Wachten op een tegenpartij';

  @override
  String get tradeHeadlineInProgress => 'De trade wordt opgezet';

  @override
  String get tradeHeadlineWaitingInvoiceBuyer =>
      'Deel een Lightning-invoice om je sats te ontvangen';

  @override
  String get tradeHeadlineWaitingInvoiceSeller =>
      'Wachten tot de koper een invoice deelt';

  @override
  String get tradeHeadlineWaitingPaymentBuyer =>
      'Wachten tot de verkoper de sats vastzet';

  @override
  String get tradeHeadlineWaitingPaymentSeller =>
      'Betaal de invoice om de sats vast te zetten';

  @override
  String tradeHeadlineActiveBuyer(String amount) {
    return 'Maak $amount over aan de verkoper';
  }

  @override
  String tradeHeadlineActiveSeller(String amount) {
    return 'Wachten tot de koper $amount overmaakt';
  }

  @override
  String get tradeHeadlineFiatSentBuyer =>
      'Wachten tot de verkoper je sats vrijgeeft';

  @override
  String tradeHeadlineFiatSentSeller(String amount) {
    return 'Bevestig dat je $amount hebt ontvangen';
  }

  @override
  String get tradeHeadlineDisputed => 'Dispuut in behandeling';

  @override
  String get tradeHeadlineCancelled => 'Order geannuleerd';

  @override
  String get tradeHeadlineLoading => 'Trade laden…';

  @override
  String get tradeTimerPendingConsequence =>
      'Verloopt de tijd, dan gaat de order uit het orderboek. Dat raakt je reputatie niet.';

  @override
  String get tradeTimerExpiryBackToBook =>
      'Verloopt de tijd, dan komt de order terug in het orderboek.';

  @override
  String get tradeTimerExpiryCancelled =>
      'Verloopt de tijd, dan wordt de order geannuleerd.';

  @override
  String get tradeTimerEscrowCancels =>
      'Geschatte tijd. Is die om, dan annuleert Mostro de trade.';

  @override
  String get tradeTimerEscrowDisputes =>
      'Geschatte tijd. Is die om, dan opent Mostro een dispuut.';

  @override
  String get tradeTimerEscrowCancellingBuyer =>
      'Mostro annuleert zo de trade en geeft de sats terug aan de verkoper.';

  @override
  String get tradeTimerEscrowCancellingSeller =>
      'Mostro annuleert zo de trade. Je sats blijven in je wallet.';

  @override
  String get tradeTimerEscrowDisputing => 'Er wordt zo een dispuut geopend.';

  @override
  String get tradeStepOrderTaken => 'Order geaccepteerd';

  @override
  String get tradeStepWaitingTaker => 'Wacht op een tegenpartij';

  @override
  String get tradeStepInvoiceBuyer => 'De verkoper zet de sats vast';

  @override
  String get tradeStepInvoiceSeller => 'Jij zet de sats vast';

  @override
  String get tradeStepFiatBuyer => 'Jij betaalt';

  @override
  String get tradeStepFiatSeller => 'De koper betaalt';

  @override
  String get tradeStepReleaseBuyer => 'De verkoper geeft je sats vrij';

  @override
  String get tradeStepReleaseSeller => 'Jij bevestigt en geeft de sats vrij';

  @override
  String get tradeStepPayoutBuyer => 'Mostro stuurt je je sats';

  @override
  String get tradeStepRate => 'Beoordeel de trade';

  @override
  String tradeCreatedAtLabel(String date) {
    return 'aangemaakt $date';
  }

  @override
  String stepIndicator(int current, int total) {
    return 'STAP $current VAN $total';
  }

  @override
  String get addLightningInvoiceButton => 'Lightning-invoice toevoegen';

  @override
  String get viewDisputeButton => 'Dispuut bekijken';

  @override
  String get yourTradeTimelineTitle => 'JOUW TRADE';

  @override
  String get messageSendFailed =>
      'Het bericht kon niet worden verstuurd. Probeer het opnieuw.';

  @override
  String get invalidTradeId => 'Ongeldig trade-ID';

  @override
  String get selectForDetailsHint => 'Kies ℹ of 👤\nvoor details';

  @override
  String noMessagesYet(String handle) {
    return 'Nog geen berichten.\nZeg hallo tegen $handle!';
  }

  @override
  String get exchangeInfoTooltip => 'Tradegegevens';

  @override
  String get userInfoTooltip => 'Gebruikersgegevens';

  @override
  String chattingWith(String handle) {
    return 'Je chat met $handle';
  }

  @override
  String get unknownPeerHandle => 'Onbekend';

  @override
  String get messagesTab => 'Berichten';

  @override
  String get disputesTab => 'Disputen';

  @override
  String get tradeInformationTitle => 'Tradegegevens';

  @override
  String get orderIdLabel => 'Order-ID';

  @override
  String get fiatAmountLabel => 'Fiatbedrag';

  @override
  String get satsAmountLabel => 'Aantal sats';

  @override
  String get peerReputationUnavailable =>
      'De reputatie van deze gebruiker is niet beschikbaar';

  @override
  String get statusLabel => 'Status';

  @override
  String get paymentMethodLabel => 'Betaalmethode';

  @override
  String get createdLabel => 'Aangemaakt';

  @override
  String get userInformationTitle => 'Gebruikersgegevens';

  @override
  String get fileTypeVideo => 'Video';

  @override
  String get fileTypeImage => 'Afbeelding';

  @override
  String get fileTypeArchive => 'Archief';

  @override
  String get fileTypeFile => 'Bestand';

  @override
  String buyingSatsAmount(String sats) {
    return 'Je koopt $sats sats';
  }

  @override
  String sellingSatsAmount(String sats) {
    return 'Je verkoopt $sats sats';
  }

  @override
  String get viewOrderLink => 'Order bekijken';

  @override
  String timeLeftLabel(String time) {
    return 'nog $time';
  }

  @override
  String get invoiceNoLongerExpected =>
      'Deze order wacht niet meer op een invoice. De status wordt bijgewerkt…';

  @override
  String get invoicePayoutInFlight =>
      'De node betaalt je vorige factuur nog. Als die betaling mislukt, vraagt hij je om een nieuwe.';

  @override
  String get invoiceAwaitingNode =>
      'Verzonden. De node heeft nog niet geantwoord; je gaat naar de trade zodra hij dat doet.';

  @override
  String get invoiceAwaitingNodeLong =>
      'Nog steeds geen antwoord van de node. Als de trade niet verdergaat, stuur hem opnieuw.';

  @override
  String get invoiceSubmitInFlight =>
      'Er wordt al een invoice voor deze order verstuurd. Wacht op het antwoord.';

  @override
  String get waitingForTradeAmount =>
      'Wachten op het tradebedrag. Probeer het zo weer.';

  @override
  String get fetchingTradeAmount => 'Tradebedrag ophalen…';

  @override
  String get enterInvoiceManually => 'Invoice handmatig invullen';

  @override
  String get rangeAmountTakeAction => 'Order accepteren';

  @override
  String orderAmountOutOfRange(int min, int max) {
    return 'Het bedrag moet tussen $min en $max sats liggen voor deze Mostro-node';
  }

  @override
  String orderCurrencyNotAccepted(String currency) {
    return 'Deze Mostro-node accepteert geen $currency. Kies een andere valuta';
  }

  @override
  String orderAmountOutOfRangeFiat(int min, int max, String currency) {
    return 'Het bedrag moet tussen $min en $max $currency liggen voor deze Mostro-node';
  }

  @override
  String get priceTypeMarket => 'Markt';

  @override
  String get priceTypeFixed => 'Vast';

  @override
  String get priceTypeInfoTooltip => 'Over de prijssoort';

  @override
  String get premiumSectionLabel => 'Premie';

  @override
  String get fixedPriceRangeNotAvailable =>
      'Een vaste prijs kan niet bij een bandbreedte-order. Zet de bandbreedte uit om een vaste prijs te gebruiken.';

  @override
  String get priceTypesDialogTitle => 'Prijssoorten';

  @override
  String get priceTypesDialogContent =>
      'Marktprijs: je order volgt de marktkoers, met de premie of korting die je instelt.\n\nVaste prijs: je legt het exacte aantal sats vast; dat volgt de markt niet.';

  @override
  String get newOrderTitle => 'Nieuwe order';

  @override
  String get amountSectionSell => 'Hoeveel je ontvangt';

  @override
  String get amountSectionBuy => 'Hoeveel je betaalt';

  @override
  String get amountModeSingle => 'Eén bedrag';

  @override
  String get amountModeRange => 'Bandbreedte';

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
      other: '$countString geselecteerd',
      one: '1 geselecteerd',
      zero: 'niets geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodAdd => 'Toevoegen';

  @override
  String get paymentMethodSearchHint => 'Methodes zoeken';

  @override
  String get customPaymentMethodLabel => 'Eigen betaalmethode';

  @override
  String get priceSectionTitle => 'Prijs';

  @override
  String premiumSellAbove(String premium) {
    return 'Je verkoopt $premium% boven de marktprijs';
  }

  @override
  String premiumSellBelow(String premium) {
    return 'Je verkoopt $premium% onder de markt';
  }

  @override
  String premiumBuyBelow(String premium) {
    return 'Je betaalt $premium% minder dan de markt';
  }

  @override
  String premiumBuyAbove(String premium) {
    return 'Je betaalt $premium% meer';
  }

  @override
  String get premiumExactMarket => 'Precies de marktprijs';

  @override
  String get fixedPriceNote =>
      'Bij een vaste prijs volgt de order de markt niet: het aantal sats blijft precies zoals jij het invult.';

  @override
  String get fixedSatsLabelSell => 'Sats die je verkoopt';

  @override
  String get fixedSatsLabelBuy => 'Sats die je koopt';

  @override
  String get previewHintNoAmount =>
      'Vul een bedrag in, dan zie je hier hoe de order eruitziet.';

  @override
  String previewSellMarket(String amount, String premium, String active) {
    return 'Je verkoopt BTC voor $amount tegen marktprijs $premium$active';
  }

  @override
  String previewSellMarketExact(String amount, String active) {
    return 'Je verkoopt BTC voor $amount tegen marktprijs$active';
  }

  @override
  String previewBuyMarket(String amount, String premium, String active) {
    return 'Je koopt BTC voor $amount tegen marktprijs $premium$active';
  }

  @override
  String previewBuyMarketExact(String amount, String active) {
    return 'Je koopt BTC voor $amount tegen marktprijs$active';
  }

  @override
  String previewSellFixed(String sats, String amount, String active) {
    return 'Je verkoopt $sats voor $amount tegen een vaste prijs$active';
  }

  @override
  String previewBuyFixed(String sats, String amount, String active) {
    return 'Je koopt $sats voor $amount tegen een vaste prijs$active';
  }

  @override
  String previewActiveSuffix(String hours) {
    return ' · actief $hours';
  }

  @override
  String get publishOrder => 'Order publiceren';

  @override
  String removePaymentMethod(String method) {
    return '$method verwijderen';
  }

  @override
  String get satsUnitLabel => 'sats';

  @override
  String satsAmount(String amount) {
    return '$amount sats';
  }

  @override
  String durationHours(int hours) {
    return '$hours u';
  }

  @override
  String get paymentMethodsLabel => 'Betaalmethodes';

  @override
  String get customPaymentMethodHint => 'Eigen betaalmethode…';

  @override
  String amountRangeError(String min, String max) {
    return 'Het bedrag moet tussen $min en $max liggen';
  }

  @override
  String get enterAmountTitle => 'Bedrag invullen';

  @override
  String minMaxRangeLabel(String min, String max, String currency) {
    return 'Min: $min – Max: $max $currency';
  }

  @override
  String get ratingFailed => 'De beoordeling is mislukt. Probeer het opnieuw.';

  @override
  String get submitUppercaseButton => 'VERSTUREN';

  @override
  String selectStarTooltip(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sterren geven',
      one: '1 ster geven',
    );
    return '$_temp0';
  }

  @override
  String get disputeDetailsTitle => 'Dispuutgegevens';

  @override
  String get disputeIdLabel => 'Dispuut-ID';

  @override
  String disputeReasonLabel(String reason) {
    return 'Reden: $reason';
  }

  @override
  String get solverLabel => 'Solver';

  @override
  String get serberoLabel => 'Serbero';

  @override
  String get disputeSerberoAssigned =>
      'Serbero, een automatische assistent, helpt bij je dispuut. Hij stelt je hier een paar vragen en geeft de zaak zo nodig door aan een persoon.';

  @override
  String get disputeSolverTookOver =>
      'Een solver heeft je dispuut overgenomen.';

  @override
  String get disputeScreenTitle => 'Dispuut';

  @override
  String get filtersDialogTitle => 'Filters';

  @override
  String get resetButton => 'Herstellen';

  @override
  String get currencyLabel => 'Valuta';

  @override
  String get ratingLabel => 'Beoordeling';

  @override
  String get applyButton => 'Toepassen';

  @override
  String get successLabel => 'Gelukt';

  @override
  String get copyButton => 'Kopiëren';

  @override
  String get shareButton => 'Delen';

  @override
  String sendSatsToAddress(String sats) {
    return 'Stuur $sats sats naar:';
  }

  @override
  String get changeButton => 'Wijzigen';

  @override
  String get unableToOpenNotification => 'De melding kan niet worden geopend.';

  @override
  String get reasonBestPremium => 'Beste premie';

  @override
  String get reasonMostReputable => 'Beste reputatie';

  @override
  String get marketPriceCaption => 'Marktprijs';

  @override
  String get sortNewest => 'Nieuwste';

  @override
  String ordersCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString orders',
      one: '1 order',
    );
    return '$_temp0';
  }

  @override
  String get sortBestPremium => 'Beste premie';

  @override
  String get sortBestReputation => 'Beste reputatie';

  @override
  String get sortSheetTitle => 'Sorteren op';

  @override
  String get orderCardPremiumCaption => 'premie';

  @override
  String get orderCardPriceCaption => 'prijs';

  @override
  String orderFixedAmount(String sats) {
    return 'Vast bedrag · voor $sats';
  }

  @override
  String get reputationNew => 'Nieuw';

  @override
  String get bottomNavBook => 'Orderboek';

  @override
  String get bottomNavTrades => 'Trades';

  @override
  String get fabDismissHint => 'Tik ernaast om te sluiten';

  @override
  String get addOrderFabLabel => 'Order plaatsen';

  @override
  String get ordersEmptyHint =>
      'Nieuwe orders verschijnen hier zodra ze gepubliceerd worden.';

  @override
  String get ordersEmptyFilteredHint =>
      'Geen orders die aan je filters voldoen.';

  @override
  String get clearFiltersButton => 'Filters wissen';

  @override
  String get hideEarlierEvents => 'Eerdere gebeurtenissen verbergen';

  @override
  String viewEarlierEvents(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString eerdere gebeurtenissen tonen',
      one: '1 eerdere gebeurtenis tonen',
    );
    return '$_temp0';
  }

  @override
  String get goToTrade => 'Naar de trade';

  @override
  String get disputeWord => 'Dispuut';

  @override
  String get tradeWord => 'Trade';

  @override
  String get notifSectionRecent => 'Recent';

  @override
  String notificationDeletedSnack(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString meldingen verwijderd',
      one: 'Melding verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get notificationDeletedUndo => 'Ongedaan maken';

  @override
  String get payingStatus => 'Betalen…';

  @override
  String get payWithWalletButton => 'Betalen met wallet';

  @override
  String get nwcPayFailedInsufficientBalance =>
      'Je wallet kon niet betalen: onvoldoende saldo. Betaal deze invoice met een andere wallet of annuleer de trade.';

  @override
  String get nwcPayFailedQuotaExceeded =>
      'Je wallet kon niet betalen: de bestedingslimiet van deze verbinding is op. Betaal deze invoice met een andere wallet of annuleer de trade.';

  @override
  String get nwcPayFailedRestricted =>
      'Je wallet weigerde deze betaling: de verbinding mag die niet doen. Betaal deze invoice met een andere wallet of annuleer de trade.';

  @override
  String get nwcPayFailedPaymentFailed =>
      'Je wallet probeerde te betalen, maar de betaling is mislukt. Betaal deze invoice met een andere wallet of annuleer de trade.';

  @override
  String get nwcPayFailedTimeout =>
      'Je wallet antwoordde niet op tijd. Controleer de betaling daar voordat je deze invoice met een andere wallet betaalt, of annuleer de trade.';

  @override
  String get nwcPayFailedOther =>
      'Je wallet heeft deze betaling niet bevestigd. Controleer die daar voordat je deze invoice met een andere wallet betaalt, of annuleer de trade.';

  @override
  String get generatingInvoiceNwc => 'Invoice aanmaken via NWC…';

  @override
  String get unableToGenerateInvoice =>
      'De invoice kan niet automatisch worden aangemaakt';

  @override
  String get avatarIconLabel => 'Avatar';

  @override
  String get disputeDescResolvedBuyerFavour =>
      'Dispuut beslist in het voordeel van de koper';

  @override
  String get disputeDescResolvedYourFavour =>
      'Dispuut in jouw voordeel beslist';

  @override
  String get disputeDescResolvedSellerFavour =>
      'Dispuut beslist in het voordeel van de verkoper';

  @override
  String get disputeDescCooperativeCancel => 'Order in overleg geannuleerd';

  @override
  String get disputeDescResolved => 'Dispuut opgelost';

  @override
  String get disputeDescYouOpened => 'Jij hebt dit dispuut geopend';

  @override
  String get disputeDescCounterpartOpened =>
      'De tegenpartij heeft dit dispuut geopend';

  @override
  String get notificationsBellNoUnread => 'Meldingen, geen ongelezen meldingen';

  @override
  String get notificationsBellBackupActive =>
      'Meldingen, herinnering om je account veilig te stellen';

  @override
  String notificationsBellUnread(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meldingen, $countString ongelezen',
      one: 'Meldingen, 1 ongelezen',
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
      other: '$countString nieuw',
      one: '1 nieuw',
    );
    return '$_temp0';
  }

  @override
  String get bondSlashedViewPolicy => 'Voorwaarden bekijken';

  @override
  String get bondSlashedViewTrade => 'Trade bekijken';

  @override
  String bondSlashedTradeNoticeDispute(String sats) {
    return 'De node heeft je borg van $sats sats ingehouden in dit dispuut.';
  }

  @override
  String bondSlashedTradeNoticeTimeout(String sats) {
    return 'De node heeft je borg van $sats sats ingehouden nadat een stap te lang duurde.';
  }

  @override
  String get bondSlashedTitle => 'Borg ingehouden';

  @override
  String bondSlashedMessageTimeout(String amount, String orderId) {
    return 'Je borg tegen misbruik van $amount sats voor order $orderId is verbeurd nadat een wachtstap te lang duurde. De status van je order verandert niet.';
  }

  @override
  String bondSlashedMessageDispute(String amount, String orderId) {
    return 'Je borg tegen misbruik van $amount sats voor order $orderId is verbeurd na de uitkomst van een dispuut. De status van je order verandert niet.';
  }

  @override
  String get bondSlashedCauseTimeout => 'Te lang in de wachtstand';

  @override
  String get bondSlashedCauseDispute => 'Uitkomst van het dispuut';

  @override
  String get bondSlashedDetailOrder => 'Order';

  @override
  String get bondSlashedDetailAmount => 'Hoogte van de borg';

  @override
  String get bondSlashedDetailCause => 'Oorzaak';

  @override
  String get bondSlashedDetailFiat => 'Fiat';

  @override
  String get bondSlashedDetailPaymentMethod => 'Betaalmethode';

  @override
  String aboutDaysValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dagen',
      one: '$countString dag',
    );
    return '$_temp0';
  }

  @override
  String get aboutCashuEscrowSection => 'Cashu-escrow';

  @override
  String get aboutCashuMintUrlLabel => 'Mint';

  @override
  String get aboutCashuLocktimeLabel => 'Locktime van de escrow';

  @override
  String get aboutCashuSettlementMarginLabel => 'Afwikkelingsmarge';

  @override
  String get escrowModeLightning => 'Lightning';

  @override
  String get escrowModeCashu => 'Cashu';

  @override
  String get escrowModeUnknown => 'Niet opgegeven';

  @override
  String get settingsEscrowOverrideTitle => 'Escrow-backend (ontwikkelaar)';

  @override
  String get settingsEscrowOverrideSubtitle =>
      'Cashu testen tegen een node die het nog niet aanbiedt. Alleen in debug-builds.';

  @override
  String get settingsForceCashuLabel => 'Cashu-escrow afdwingen';

  @override
  String get settingsCashuMintOverrideLabel => 'Mint-URL overschrijven';

  @override
  String get settingsCashuMintOverrideApply => 'Toepassen';

  @override
  String get settingsCashuMintOverrideInvalid =>
      'Dat is geen geldige mint-URL. Gebruik http of https met een host.';

  @override
  String settingsEscrowEffectiveMode(String mode) {
    return 'Actieve backend: $mode';
  }

  @override
  String settingsEscrowEffectiveMint(String mint) {
    return 'Actieve mint: $mint';
  }

  @override
  String get settingsEscrowCashuUnavailable =>
      'Cashu werkt niet zonder mint. Stel er hieronder een in.';

  @override
  String get tradeStatusPayoutPending => 'Uitbetaling wacht';

  @override
  String get tradeHeadlinePayoutPending => 'Wachten op je sats';

  @override
  String get tradeInstructionPayoutPending =>
      'De verkoper heeft je sats vrijgegeven en Mostro stuurt ze naar je. Mislukt de betaling, dan kun je een nieuwe Lightning-invoice toevoegen.';

  @override
  String get tradeScreenTitle => 'Jouw trade';

  @override
  String get tradeChipWaiting => 'WACHTEN';

  @override
  String get tradeChipActive => 'ACTIEF';

  @override
  String get tradeChipYourTurn => 'ACTIE VEREIST';

  @override
  String get tradeChipDispute => 'DISPUUT';

  @override
  String get tradeChatLockedNote =>
      'Nog geen chat: zolang de trade niet actief is, weet geen van beiden wie de ander is.';

  @override
  String get tradeChatEncrypted => 'End-to-end versleuteld';

  @override
  String get tradeChatClosed => 'Gesprek gesloten · berichten bekijken';

  @override
  String get tradeChatWithBuyer => 'Chat met de koper';

  @override
  String get tradeChatWithSeller => 'Chat met de verkoper';

  @override
  String get tradeChatWithCounterpart => 'Chat met je tegenpartij';

  @override
  String tradeChatNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nieuwe berichten',
      one: '1 nieuw bericht',
    );
    return '$_temp0';
  }

  @override
  String get tradeChatOpen => 'Openen';

  @override
  String get tradeChatClosedAnnouncement =>
      'Het gesprek is gesloten. Je kunt de berichten nog steeds lezen';

  @override
  String get tradeBodyWaitingPaymentBuyer =>
      'De verkoper zet de sats vast. Zodra ze vaststaan, is het aan jou om te betalen.';

  @override
  String tradeBodyActiveSeller(String method) {
    return 'Deel je $method-gegevens in de chat hierboven.';
  }

  @override
  String tradeBodyActiveBuyer(String method) {
    return 'Via $method, met de gegevens die de verkoper in de chat heeft gedeeld. Heb je het overgemaakt, meld dat dan hieronder.';
  }

  @override
  String tradeBodyFiatSentSeller(String method) {
    return 'De koper heeft de betaling als verstuurd gemeld. Controleer je $method-rekening voordat je vrijgeeft.';
  }

  @override
  String tradeBodyActiveBuyerStablecoin(String method) {
    return 'Stuur het via $method naar het adres uit de chat: op een ander netwerk kan het verloren gaan. Plak daarna de transactie-ID in de chat (dat is je bewijs bij een dispuut) en meld het hieronder.';
  }

  @override
  String tradeBodyActiveSellerStablecoin(String method) {
    return 'Deel je $method-adres in de chat hierboven.';
  }

  @override
  String tradeBodyFiatSentSellerStablecoin(String method) {
    return 'De koper heeft de betaling als verstuurd gemeld. Controleer met de transactie-ID uit de chat of die op je $method-adres is aangekomen voordat je vrijgeeft.';
  }

  @override
  String tradeBodyActiveBuyerBtcPegged(String method) {
    return 'Stuur het via $method naar het adres uit de chat, met een fee die hoog genoeg is om snel te bevestigen: de verkoper geeft pas vrij na de bevestiging. Plak daarna de transactie-ID in de chat (dat is je bewijs bij een dispuut) en meld het hieronder.';
  }

  @override
  String tradeBodyActiveBuyerLiquid(String method) {
    return 'Stuur het via $method naar het adres uit de chat. Plak daarna de niet-geblindeerde transactielink in de chat: Liquid verbergt het bedrag, en de link toont het aan de verkoper en, bij een dispuut, aan de solver. Meld het hieronder.';
  }

  @override
  String tradeBodyFiatSentSellerBtcPegged(String method) {
    return 'De koper heeft de betaling als verstuurd gemeld. Geef pas vrij als die op $method is bevestigd: controleer het met de transactie-ID uit de chat.';
  }

  @override
  String tradeBodyFiatSentSellerLiquid(String method) {
    return 'De koper heeft de betaling als verstuurd gemeld. Geef pas vrij als die op $method is bevestigd: controleer het bedrag met de niet-geblindeerde link uit de chat.';
  }

  @override
  String get tradeReleaseIrreversible =>
      'De sats vrijgeven kan niet ongedaan worden gemaakt.';

  @override
  String get tradeTimerYouHave => 'Jij hebt nog';

  @override
  String get tradeTimerTheyHave => 'De tegenpartij heeft nog';

  @override
  String get tradeTimerOrderHas => 'Resterende tijd';

  @override
  String get tradeRoleBuyer => 'Koper';

  @override
  String get tradeRoleSeller => 'Verkoper';

  @override
  String get tradeFiatSentAction => 'Ik heb betaald';

  @override
  String get tradeCloseAction => 'Sluiten';

  @override
  String get tradeSendRatingAction => 'Beoordeling versturen';

  @override
  String get tradeCompletedTitle => 'Trade afgerond';

  @override
  String tradeRatedCounterpart(String alias, String score) {
    return 'Je hebt $alias $score gegeven';
  }

  @override
  String get tradeIdLabel => 'ID';

  @override
  String tradeCreatedTodayLabel(String time) {
    return 'vandaag aangemaakt om $time';
  }

  @override
  String get releaseSheetTitle => 'De sats vrijgeven?';

  @override
  String get releaseSheetBody =>
      'Dit kan niet ongedaan worden gemaakt. Geef pas vrij als het geld op je rekening staat.';

  @override
  String get releaseSheetConfirm => 'Ja, vrijgeven';

  @override
  String get releaseSheetBack => 'Terug';

  @override
  String get orderSideChipSell => 'Je verkoopt BTC';

  @override
  String get orderSideChipBuy => 'Je koopt BTC';

  @override
  String orderDetailMarketPremium(String premium) {
    return 'Marktprijs · premie $premium';
  }

  @override
  String myOrderWaitingNote(String ago) {
    return 'Gepubliceerd $ago. Je krijgt bericht zodra iemand hem accepteert: je kunt dit scherm sluiten.';
  }

  @override
  String get orderStatusTakenWaitingInvoice =>
      'Geaccepteerd · wacht op invoice';

  @override
  String get orderStatusTakenWaitingPayment =>
      'Geaccepteerd · wacht op betaling';

  @override
  String get orderDetailCreatedLabel => 'Aangemaakt';

  @override
  String get orderDetailIdLabel => 'ID';

  @override
  String paymentMethodsMore(String first, int count) {
    return '$first +$count';
  }

  @override
  String get paymentMethodsSheetTitle => 'Betaalmethodes';

  @override
  String get cancelOrderSheetTitle => 'De order annuleren?';

  @override
  String get cancelOrderSheetBody =>
      'Hij gaat uit het orderboek en dat kan niet ongedaan worden gemaakt.';

  @override
  String get goBackButtonLabel => 'Terug';

  @override
  String get takeOrderYouPay => 'Jij betaalt';

  @override
  String get takeOrderYouReceive => 'Jij ontvangt';

  @override
  String get takeOrderYouSend => 'Jij stuurt';

  @override
  String takeOrderSatsFrom(String sats) {
    return 'vanaf $sats';
  }

  @override
  String takeOrderMarketFooter(String premium) {
    return 'Marktprijs · premie $premium. Het uiteindelijke bedrag staat vast zodra je hem accepteert.';
  }

  @override
  String takeOrderFixedFooterSeller(String sats) {
    return 'Vast bedrag · de verkoper vraagt $sats';
  }

  @override
  String takeOrderFixedFooterBuyer(String sats) {
    return 'Vast bedrag · de koper biedt $sats';
  }

  @override
  String get counterpartySeller => 'Verkoper';

  @override
  String get counterpartyBuyer => 'Koper';

  @override
  String get takeOrderPayWithLabel => 'Jij betaalt met';

  @override
  String get takeOrderPaidWithLabel => 'Jij wordt betaald met';

  @override
  String get takeOrderPublishedLabel => 'Gepubliceerd';

  @override
  String get takeOrderNoteBuyer =>
      'Accepteer je hem, dan zet de verkoper de sats vast in Mostro. Jij betaalt pas als ze vaststaan.';

  @override
  String get takeOrderNoteSeller =>
      'Accepteer je hem, dan zet jij de sats vast in Mostro. De koper betaalt daarna.';

  @override
  String get takeOrderButton => 'Order accepteren';

  @override
  String get takeOrderTaking => 'Accepteren…';

  @override
  String get takeOrderUnavailable => 'Niet meer beschikbaar';

  @override
  String get takeOrderFailed =>
      'De order kon niet worden geaccepteerd. Probeer het opnieuw.';

  @override
  String get takeOrderClosed => 'Gesloten';

  @override
  String get easterEggWhitepaper =>
      '31 oktober 2008: negen pagina\'s, niemand om toestemming gevraagd. Fijne Halloween.';

  @override
  String get easterEggGenesis =>
      'The Times 03/Jan/2009 Chancellor on brink of second bailout for banks';

  @override
  String get easterEggPizzaDay =>
      '22 mei 2010: 10.000 BTC voor twee pizza\'s. Hopelijk waren ze lekker.';

  @override
  String get easterEggAdvent =>
      'De boom staat en het orderboek blijft open. Kerst komt eraan!';

  @override
  String get easterEggChristmas =>
      'Vrolijk kerstfeest! Van peer tot peer, van Mostro voor jou.';

  @override
  String get easterEggChristmastide =>
      'Fijne feestdagen! Tussen Kerst en Nieuwjaar blijft het orderboek open.';

  @override
  String get easterEggNewYear =>
      'Gelukkig nieuwjaar! Weer een jaar handelen zonder iemand om toestemming te vragen.';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get settingsGroupPayments => 'Betalingen';

  @override
  String get settingsGroupNetwork => 'Netwerk';

  @override
  String get settingsGroupHelp => 'Hulp';

  @override
  String get fiatCurrencySettingTitle => 'Fiatvaluta';

  @override
  String notificationsEnabledOfTotal(int count, int total) {
    return '$count van $total';
  }

  @override
  String get notificationsAllOff => 'Uit';

  @override
  String get lightningAddressUnset => 'Niet ingesteld';

  @override
  String get nwcWalletNotConnected => 'Niet verbonden';

  @override
  String relaysConnectedOfTotal(int connected, int total) {
    return '$connected van $total verbonden';
  }

  @override
  String get relaysSummaryHealthy =>
      'Je ontvangt orders en berichten zoals het hoort';

  @override
  String get relaysSummaryAtRisk => 'Je ziet mogelijk geen nieuwe orders meer';

  @override
  String get relayStatusConnected => 'Verbonden';

  @override
  String get relayStatusOffline => 'Geen verbinding';

  @override
  String get addRelayButtonLabel => 'Relay toevoegen';

  @override
  String get relaysFootnote =>
      'Relays dragen je orders en berichten. Met minder dan twee verbonden relays zie je mogelijk geen nieuwe orders meer.';

  @override
  String get lastRelayBlockedMessage =>
      'Houd minstens één relay actief: zonder relays kun je geen orders zien of plaatsen.';

  @override
  String get nwcExplainerTitle => 'Verbind je wallet';

  @override
  String get nwcExplainerSubtitle => 'Met Nostr Wallet Connect';

  @override
  String get nwcExplainerBody =>
      'Mostro haalt en betaalt je invoices dan uit deze wallet, zodat je nooit met de hand een invoice hoeft te kopiëren.';

  @override
  String get nwcUriFieldLabel => 'Verbindings-URI';

  @override
  String get nwcUriPlaceholder => 'nostr+walletconnect://…';

  @override
  String get nwcStorageFootnote =>
      'De URI blijft alleen op dit apparaat en wordt nooit op Nostr gepubliceerd.';

  @override
  String get walletConnectedMessage => 'Wallet verbonden';

  @override
  String get nwcConnectedStatus => 'Verbonden';

  @override
  String nwcBalanceSats(String sats) {
    return '$sats sats';
  }

  @override
  String get notificationsSystemDenied =>
      'Meldingen staan uit in je systeeminstellingen.';

  @override
  String get openSystemSettingsAction => 'Instellingen openen';

  @override
  String get notificationsPermissionNotAsked =>
      'Deze browser mag nog geen meldingen tonen.';

  @override
  String get allowNotificationsAction => 'Meldingen toestaan';

  @override
  String get notificationsPrivacyFootnote =>
      'Meldingen bevatten geen bedragen en geen tegenpartijen. Een push loopt via de servers van Google of Apple en zegt alleen dát er iets te zien is.';

  @override
  String get pushMasterToggleTitle => 'Pushmeldingen';

  @override
  String get pushMasterToggleSubtitle =>
      'Wekt de app zodra er een trade-gebeurtenis of chatbericht binnenkomt. De melding zelf bevat niets.';

  @override
  String get pushWebStopsWithTab =>
      'Stopt 30 tot 48 uur nadat dit tabblad Mostro voor het laatst draaide';

  @override
  String get pushStatusOff =>
      'Uit: er staat niets geregistreerd bij de push-server';

  @override
  String pushStatusCleanupPending(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uit: $countString push-registraties worden nog verwijderd',
      one: 'Uit: 1 push-registratie wordt nog verwijderd',
    );
    return '$_temp0';
  }

  @override
  String get pushStatusNoToken => 'Wachten op het push-token van dit apparaat';

  @override
  String get pushStatusIdle => 'Aan: geen lopende trades om te registreren';

  @override
  String pushStatusRegistered(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geregistreerd voor $countString trades',
      one: 'Geregistreerd voor 1 trade',
    );
    return '$_temp0';
  }

  @override
  String pushStatusLastRegistered(String ago) {
    return 'laatst geregistreerd $ago';
  }

  @override
  String get pushStatusUnreachable =>
      'Push-server niet bereikbaar, nieuwe poging volgt';

  @override
  String get pushStatusNodeRefused =>
      'De push-server accepteert deze Mostro-node niet';

  @override
  String get pushStatusRateLimited =>
      'Limiet voor push-verzoeken bereikt, zo volgt een nieuwe poging';

  @override
  String get pushUnsupportedPlatform =>
      'Pushmeldingen zijn niet beschikbaar op dit platform';

  @override
  String get pushToggleSaveFailed =>
      'De pushmeldingen konden niet worden gewijzigd';

  @override
  String get pushNewMessageBody => 'Je hebt een nieuw bericht';

  @override
  String get notificationPrefSaveFailed =>
      'Die voorkeur kon niet worden opgeslagen';

  @override
  String get logsScreenTitle => 'Logboek';

  @override
  String get logFilterAll => 'Alle';

  @override
  String get logFilterRelays => 'Relays';

  @override
  String get logFilterOrders => 'Orders';

  @override
  String get logFilterPayments => 'Betalingen';

  @override
  String get verboseLoggingTitle => 'Uitgebreid loggen';

  @override
  String get verboseLoggingSubtitle => 'Meer details, meer batterijverbruik';

  @override
  String get newLogsChipLabel => 'Nieuwe regels';

  @override
  String get noLogsForFilter => 'Geen regels voor dit filter';

  @override
  String get aboutAppSection => 'App';

  @override
  String get aboutSourceCodeLabel => 'Broncode';

  @override
  String get aboutUserGuideLabel => 'Handleiding';

  @override
  String get aboutTechnicalDocsLabel => 'Technische documentatie';

  @override
  String get aboutLanguageSpanish => 'Spaans';

  @override
  String get aboutLanguageEnglish => 'Engels';

  @override
  String get aboutConnectedNodeTitle => 'Verbonden node';

  @override
  String get aboutMinOrderCell => 'Min. order';

  @override
  String get aboutMaxOrderCell => 'Max. order';

  @override
  String get aboutFeeCell => 'Kosten';

  @override
  String aboutFeeValue(String value) {
    return '$value%';
  }

  @override
  String get aboutNodeDepositNone => 'Nee';

  @override
  String aboutNodeDepositFloor(String amount) {
    return 'min. $amount sats';
  }

  @override
  String get aboutDepositCell => 'Borg';

  @override
  String get aboutCurrenciesCell => 'Valuta';

  @override
  String get aboutOrderExpiryCell => 'Verlooptijd';

  @override
  String get aboutNodeTechnicalDataRow => 'Technische gegevens van de node';

  @override
  String aboutFieldCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString velden',
      one: '$countString veld',
    );
    return '$_temp0';
  }

  @override
  String get aboutTechnicalDataTitle => 'Technische gegevens';

  @override
  String get aboutPublicKeyLabel => 'Publieke sleutel';

  @override
  String get aboutOrderExpiryLabel => 'Verlooptijd van een order';

  @override
  String get aboutWaitingTimeoutLabel => 'Tijdslimiet in de wachtstand';

  @override
  String aboutHoursShort(int count) {
    return '$count u';
  }

  @override
  String aboutSecondsShort(int count) {
    return '$count s';
  }

  @override
  String get aboutAliasLabel => 'Naam';

  @override
  String get aboutNodePublicKeyLabel => 'Publieke sleutel van de node';

  @override
  String get aboutNodeUriLabel => 'URI van de node';

  @override
  String get aboutCommitLabel => 'Commit';

  @override
  String get aboutChainNetworkLabel => 'Chain en netwerk';

  @override
  String get aboutTechnicalFootnote =>
      'Deze gegevens identificeren de node waarmee je handelt. Handig bij ondersteuning, of om hem te controleren voordat je geld stuurt.';

  @override
  String get aboutCopyAllData => 'Alle gegevens kopiëren';

  @override
  String get tradesGroupNeedsAction => 'Actie vereist';

  @override
  String get tradesGroupInProgress => 'Lopend';

  @override
  String get tradesGroupClosed => 'Gesloten';

  @override
  String get tradesDirectionSell => 'Je verkoopt';

  @override
  String get tradesDirectionBondClaim => 'Borguitbetaling';

  @override
  String get tradesDirectionBuy => 'Je koopt';

  @override
  String tradesCounterpartyTo(String handle) {
    return 'aan $handle';
  }

  @override
  String tradesCounterpartyFrom(String handle) {
    return 'van $handle';
  }

  @override
  String get tradeListChipYourTurn => 'Actie vereist';

  @override
  String get tradeListChipPublished => 'Gepubliceerd';

  @override
  String get tradeListChipInProgress => 'Lopend';

  @override
  String get tradeListChipWaitingInvoice => 'Wacht op invoice';

  @override
  String get tradeListChipWaitingPayment => 'Wacht op betaling';

  @override
  String get tradeListChipWaitingSats => 'Wacht op sats';

  @override
  String get tradeListChipDispute => 'In dispuut';

  @override
  String get tradeListChipCompleted => 'Afgerond';

  @override
  String get tradeListChipCancelled => 'Geannuleerd';

  @override
  String get tradeListChipExpired => 'Verlopen';

  @override
  String get tradeVerbAddInvoice => 'Invoice toevoegen';

  @override
  String get tradeVerbPayBond => 'Borg betalen';

  @override
  String get tradeHeadlineWaitingBond => 'Zet je borg vast om door te gaan';

  @override
  String get tradeInstructionWaitingBond =>
      'Betaal de borg om deze order te krijgen. Tot dan blijft hij open, en wie als eerste zijn borg betaalt, krijgt hem. De borg wordt vastgezet, niet uitgegeven: hij komt vrij als de trade eindigt of wordt geannuleerd, en je kunt hem alleen verliezen als je een stap niet op tijd afrondt of een dispuut verliest.';

  @override
  String get tradeInstructionWaitingMakerBond =>
      'Betaal de borg om je order te publiceren. Tot dan ziet niemand hem. De borg wordt vastgezet, niet uitgegeven: hij komt vrij als de order eindigt of wordt geannuleerd, en je kunt hem alleen verliezen als je een stap niet op tijd afrondt of een dispuut verliest.';

  @override
  String get takeOrderBondNotice =>
      'Deze node vraagt wie een order accepteert eerst een terugbetaalbare borg vast te zetten; die komt terug als de trade eerlijk verloopt.';

  @override
  String takeOrderBondNoticeEstimate(String sats) {
    return 'Deze node vraagt wie een order accepteert eerst een terugbetaalbare borg van ≈ $sats sats vast te zetten; die komt terug als de trade eerlijk verloopt.';
  }

  @override
  String get tradeVerbPayInvoice => 'Invoice betalen';

  @override
  String get tradeVerbSendPayment => 'Betaling versturen';

  @override
  String get tradeVerbReleaseSats => 'Sats vrijgeven';

  @override
  String get tradeVerbRate => 'Beoordelen';

  @override
  String get tradeListFilterAll => 'Alle';

  @override
  String get tradeListFilterActive => 'Actief';

  @override
  String get tradeListFilterCompleted => 'Afgerond';

  @override
  String get tradeListFilterCancelled => 'Geannuleerd';

  @override
  String get tradeListFilterTitle => 'Trades tonen';

  @override
  String get relativeTimeNow => 'nu';

  @override
  String relativeTimeMinutes(int count) {
    return '$count min geleden';
  }

  @override
  String relativeTimeHours(int count) {
    return '$count u geleden';
  }

  @override
  String get relativeTimeYesterday => 'gisteren';

  @override
  String satsFigureEstimate(String sats) {
    return '≈ $sats sats';
  }

  @override
  String satsFigureExact(String sats) {
    return '$sats sats';
  }

  @override
  String get chatGroupActive => 'Lopende trades';

  @override
  String chatContextSellActive(String amount, String currency) {
    return 'Je verkoopt $amount $currency';
  }

  @override
  String chatContextBuyActive(String amount, String currency) {
    return 'Je koopt $amount $currency';
  }

  @override
  String chatContextSellClosed(String amount, String currency) {
    return 'Je hebt $amount $currency verkocht';
  }

  @override
  String chatContextBuyClosed(String amount, String currency) {
    return 'Je hebt $amount $currency gekocht';
  }

  @override
  String get chatTurnAddInvoice => 'jij moet de invoice toevoegen';

  @override
  String get chatTurnPayBond => 'jij moet de borg betalen';

  @override
  String get chatTurnPayInvoice => 'jij moet de invoice betalen';

  @override
  String get chatTurnSendPayment => 'jij moet betalen';

  @override
  String get chatTurnRelease => 'jij moet vrijgeven';

  @override
  String get chatTurnRate => 'jij moet beoordelen';

  @override
  String get chatYouLabel => 'Jij:';

  @override
  String get chatListFootnote =>
      'Elk gesprek hoort bij één trade en is end-to-end versleuteld. Als de trade voorbij is, blijft het hier staan om terug te lezen.';

  @override
  String get chatListEmptyTitle => 'Nog geen gesprekken';

  @override
  String get chatListEmptyBody =>
      'Er opent een chat zodra een trade actief wordt.';

  @override
  String get chatClosedNotice =>
      'Deze trade is voorbij. Het gesprek blijft hier staan om terug te lezen.';

  @override
  String disputeOpenedByYou(String time) {
    return 'Jij hebt het $time geopend';
  }

  @override
  String disputeOpenedByPeer(String time) {
    return 'De tegenpartij heeft het $time geopend';
  }

  @override
  String get invoiceReceiveTitle => 'Ontvang je sats';

  @override
  String get invoiceLockTitle => 'Zet je sats vast';

  @override
  String get bondTitle => 'Borg tegen misbruik';

  @override
  String get bondRefundableLabel => 'Terugbetaalbare borg';

  @override
  String get bondComesBack => 'komt terug zodra de trade is afgerond';

  @override
  String bondFiatComesBack(String fiat) {
    return '≈ $fiat · komt terug zodra de trade is afgerond';
  }

  @override
  String bondPaySemantics(String sats) {
    return 'Terugbetaalbare borg van $sats sats';
  }

  @override
  String bondReleasesIn(String time) {
    return 'De order komt weer vrij als je niet binnen $time betaalt';
  }

  @override
  String bondRowHeld(String bold) {
    return 'De sats blijven $bold, ze worden niet uitgegeven';
  }

  @override
  String get bondRowHeldBold => 'vastgezet in je wallet';

  @override
  String bondRowReleased(String bold) {
    return 'Verloopt de trade goed, dan $bold';
  }

  @override
  String get bondRowReleasedBold => 'komt hij vanzelf weer vrij';

  @override
  String bondRowLost(String bold) {
    return 'Je raakt hem alleen kwijt als er een dispuut komt en $bold';
  }

  @override
  String bondRowLostTimeout(String bold) {
    return 'Je raakt hem kwijt als je een stap laat verlopen, of als er een dispuut komt en $bold';
  }

  @override
  String get bondRowLostBold => 'je dat verliest';

  @override
  String get bondWhyTitle => 'Waarom Mostro om een borg vraagt';

  @override
  String get bondWhyCustody =>
      'Mostro houdt geen geld vast en kan dus niemand straffen die een trade laat lopen; dat doet de borg, en die beschermt iedereen tegen oplichters.';

  @override
  String get bondWhyHold =>
      'Je wallet zet de sats vast zonder ze te versturen; zodra de trade klaar is, komen ze vanzelf weer vrij.';

  @override
  String get bondWhyDispute =>
      'Open je een dispuut en win je dat, dan krijg je hem ook terug. Je bent hem alleen kwijt als je een dispuut verliest.';

  @override
  String get bondWhyDisputeTimeout =>
      'Open je een dispuut en win je dat, dan krijg je hem ook terug. Je bent hem alleen kwijt als je een dispuut verliest of een wachtstap laat verlopen.';

  @override
  String get bondReadDocs => 'Lees de documentatie';

  @override
  String get bondContextOrder => 'Order';

  @override
  String bondContextBuy(String fiat) {
    return 'Je koopt $fiat';
  }

  @override
  String bondContextSell(String fiat) {
    return 'Je verkoopt $fiat';
  }

  @override
  String get bondContextEquals => 'De borg bedraagt';

  @override
  String bondContextPercent(String pct) {
    return '$pct % van het bedrag';
  }

  @override
  String get bondDontPublish => 'De order niet publiceren';

  @override
  String get bondAbandoned =>
      'Order ingetrokken. Er is niets gepubliceerd en niets in rekening gebracht.';

  @override
  String bondPublishesIn(String time) {
    return 'Nog niet gepubliceerd: de order vervalt als je niet binnen $time betaalt';
  }

  @override
  String get bondInvoiceMissingMaker =>
      'Dit apparaat heeft geen kopie van de borg-invoice, en de node stuurt die niet opnieuw voor een order die jij hebt geplaatst. Laat de order vallen en maak hem opnieuw aan.';

  @override
  String get bondExpiredBodyMaker =>
      'Er is niet op tijd betaald: de order is nooit gepubliceerd en er zijn geen sats uit je wallet gegaan.';

  @override
  String get bondExpiredNoticeMaker =>
      'De borg-invoice is verlopen; de order is niet gepubliceerd';

  @override
  String get orderStatusWaitingBond =>
      'Wacht op je borg, nog niet gepubliceerd';

  @override
  String get bondAlreadyLocked =>
      'Je borg is al betaald, dus de order is gepubliceerd. Annuleer hem vanaf het orderscherm.';

  @override
  String get bondCancelRefusedTitle => 'De node heeft de borg niet geannuleerd';

  @override
  String get bondCancelRefusedBody =>
      'Deze Mostro-node ondersteunt het annuleren van een onbetaalde borg misschien nog niet, of je borg is net betaald. Heb je hem niet betaald, dan kun je de order van dit apparaat verwijderen. Wordt de invoice later betaald, dan wordt de order toch gepubliceerd.';

  @override
  String get bondRemoveFromDevice => 'Verwijderen van dit apparaat';

  @override
  String get bondLeaveMakerTitle => 'Deze order niet publiceren?';

  @override
  String get bondLeaveMakerBody =>
      'De order wordt niet gepubliceerd en de borg-invoice wordt geannuleerd.';

  @override
  String get bondLeaveTakerTitle => 'Deze order niet accepteren?';

  @override
  String get bondLeaveTakerBody =>
      'De order blijft voor anderen in het orderboek en de borg-invoice wordt geannuleerd.';

  @override
  String get bondKeepWaiting => 'Blijven wachten';

  @override
  String createOrderBondNoticeEstimate(String sats) {
    return 'Deze node vraagt je een terugbetaalbare borg van ≈ $sats sats vast te zetten voordat de order wordt gepubliceerd; die komt terug als de trade eerlijk verloopt.';
  }

  @override
  String get createOrderBondNotice =>
      'Deze node vraagt je een terugbetaalbare borg vast te zetten voordat de order wordt gepubliceerd; die komt terug als de trade eerlijk verloopt.';

  @override
  String get bondClaimTitle => 'Haal je deel op';

  @override
  String get bondClaimShareLabel => 'Jouw deel';

  @override
  String bondClaimShareSemantics(String sats) {
    return 'Deel van $sats sats om op te halen';
  }

  @override
  String bondClaimContext(String context) {
    return 'Uit de trade van $context';
  }

  @override
  String bondClaimDeadline(String date) {
    return 'Ophalen vóór $date';
  }

  @override
  String get bondClaimExplainer =>
      'De borg van de tegenpartij is in jouw voordeel verbeurd. Voeg een invoice toe voor precies dit bedrag, dan betaalt de node hem aan je uit.';

  @override
  String get bondClaimFieldLabel => 'Lightning-invoice';

  @override
  String get bondClaimFieldHint => 'lnbc… voor precies dat deel';

  @override
  String get bondClaimSubmit => 'Invoice versturen';

  @override
  String get bondClaimSent => 'Invoice naar de node verstuurd';

  @override
  String get bondClaimSubmittedTitle => 'Invoice verstuurd';

  @override
  String get bondClaimSubmittedBody => 'Wachten tot de node hem bevestigt.';

  @override
  String get bondClaimAcknowledgedTitle => 'Uitbetaling onderweg';

  @override
  String get bondClaimAcknowledgedBody =>
      'De node heeft je invoice aangenomen en betaalt hem. Lukt de routering niet, dan wordt om een nieuwe gevraagd.';

  @override
  String get bondClaimCompletedTitle => 'Betaald';

  @override
  String bondClaimCompletedBody(String sats) {
    return '$sats sats zijn in je wallet aangekomen.';
  }

  @override
  String get bondClaimExpiredTitle => 'De ophaaltermijn is voorbij';

  @override
  String bondClaimExpiredBody(String date) {
    return 'Die liep af op $date. Het deel kan niet meer worden opgehaald.';
  }

  @override
  String get bondClaimMissing => 'Geen claim gevonden voor deze order.';

  @override
  String get bondClaimErrorAmount =>
      'De invoice moet voor precies het getoonde deel zijn.';

  @override
  String get bondClaimErrorExpired =>
      'De ophaaltermijn is voorbij; het deel kan niet meer worden opgehaald.';

  @override
  String get bondClaimErrorRejected =>
      'De node heeft de invoice niet aangenomen. Probeer een andere.';

  @override
  String get bondClaimErrorNotClaimable =>
      'Voor deze claim kan nu geen invoice worden ingediend.';

  @override
  String get bondClaimErrorNoKey =>
      'Dit apparaat heeft geen sleutel voor die trade en kan het deel dus niet ophalen.';

  @override
  String get tradeVerbClaimPayout => 'Uitbetaling ophalen';

  @override
  String get chatTurnClaimPayout => 'jij moet de uitbetaling ophalen';

  @override
  String get tradeBadgePayoutPending => 'Uitbetaling wacht';

  @override
  String get tradeBadgePayoutInProgress => 'Uitbetaling onderweg';

  @override
  String get tradeBadgePayoutPaid => 'Uitbetaald';

  @override
  String bondBannerPendingTitle(String sats) {
    return '$sats sats staan klaar om naar je terug te komen';
  }

  @override
  String bondBannerPendingBody(String sats) {
    return 'De borg van de tegenpartij is in jouw voordeel verbeurd. Voeg een Lightning-invoice voor $sats sats toe om hem op te halen.';
  }

  @override
  String get bondBannerAddInvoice => 'Uitbetalingsinvoice toevoegen';

  @override
  String get bondBannerView => 'Claim bekijken';

  @override
  String get bondBannerInProgressTitle => 'Uitbetaling onderweg';

  @override
  String bondBannerInProgressBody(String sats) {
    return 'De node betaalt jouw deel van $sats sats.';
  }

  @override
  String get bondBannerPaidTitle => 'Uitbetaling ontvangen';

  @override
  String bondBannerPaidBody(String sats, String date) {
    return '$sats sats zijn op $date aan je uitbetaald.';
  }

  @override
  String bondBannerExpired(String date) {
    return 'De claim op de borg van de tegenpartij is op $date gesloten.';
  }

  @override
  String get bondClaimNewTitle => 'Uitbetaling van de borg op te halen';

  @override
  String bondClaimNewMessage(String sats) {
    return 'Je kunt $sats sats ophalen uit een ingehouden borg. Voeg een Lightning-invoice toe om ze te ontvangen.';
  }

  @override
  String get bondClaimPaidTitle => 'Uitbetaling van de borg ontvangen';

  @override
  String bondClaimPaidMessage(String sats) {
    return 'Uitbetaling van $sats sats uit de borg ontvangen.';
  }

  @override
  String get bondDontTake => 'De order niet accepteren';

  @override
  String get bondLockedNowEscrow =>
      'Borg vastgezet. Zet nu het tradebedrag vast.';

  @override
  String get bondLostRace =>
      'Een andere gebruiker heeft deze order geaccepteerd voordat je borg betaald was';

  @override
  String get bondMakerCanceled => 'De plaatser heeft deze order geannuleerd';

  @override
  String get bondExpiredNotice =>
      'De borg-invoice is verlopen; de order is terug in het orderboek';

  @override
  String get bondExpiredTitle => 'De borg-invoice is verlopen';

  @override
  String get bondExpiredBody =>
      'Er is niet op tijd betaald: de order is terug in het orderboek en er zijn geen sats uit je wallet gegaan.';

  @override
  String get bondInvoiceMissing =>
      'Dit apparaat heeft geen kopie van de borg-invoice. Vraag hem opnieuw bij de node op om de order alsnog te accepteren.';

  @override
  String get bondRequestAgain => 'De invoice opnieuw opvragen';

  @override
  String get bondRequestFailed =>
      'De node heeft de borg-invoice niet opnieuw gestuurd';

  @override
  String get invoiceYouReceiveLabel => 'Je ontvangt';

  @override
  String get invoiceToPayLabel => 'Te betalen';

  @override
  String invoiceReceiveSemantics(String sats) {
    return '$sats satoshi te ontvangen';
  }

  @override
  String invoicePaySemantics(String sats) {
    return '$sats satoshi te betalen';
  }

  @override
  String invoiceFeeIncluded(String sats) {
    return 'Inclusief $sats sats aan Mostro-kosten';
  }

  @override
  String invoiceTimeToSend(String time) {
    return 'Je hebt $time om hem te versturen';
  }

  @override
  String invoiceExpiresIn(String time) {
    return 'De invoice verloopt over $time';
  }

  @override
  String get invoiceFieldHint => 'lnbc… of gebruiker@domein';

  @override
  String get invoiceFieldPromptLabel => 'Plak hier je invoice';

  @override
  String get invoiceFieldFilledLabel => 'Lightning-invoice';

  @override
  String get invoiceFieldAddressLabel => 'Lightning-adres';

  @override
  String get invoiceScanButton => 'Scannen';

  @override
  String get invoiceReplaceButton => 'Vervangen';

  @override
  String get invoiceFieldSemantics => 'Lightning-invoice of -adres, verplicht';

  @override
  String invoiceFilledSemantics(String sats) {
    return 'Lightning-invoice voor $sats sats';
  }

  @override
  String get invoiceValidAddress =>
      'Geldig adres · de invoice wordt bij het versturen opgevraagd';

  @override
  String invoiceValidInvoice(String sats) {
    return 'Geldige invoice · $sats sats';
  }

  @override
  String invoiceErrorWrongAmount(String actual, String expected) {
    return 'De invoice is voor $actual sats, hij moet $expected zijn';
  }

  @override
  String get invoiceErrorExpired => 'De invoice is al verlopen';

  @override
  String invoiceErrorExpiresTooSoon(String minutes) {
    return 'De invoice verloopt binnen $minutes minuten; de node heeft meer tijd nodig om hem te betalen';
  }

  @override
  String get invoiceErrorMalformed =>
      'Deze invoice is onvolledig of verkeerd overgenomen';

  @override
  String get invoiceErrorUnrecognized =>
      'Geen invoice (lnbc…) en geen Lightning-adres (gebruiker@domein)';

  @override
  String get invoiceSellerLabel => 'Verkoper';

  @override
  String get invoiceBuyerLabel => 'Koper';

  @override
  String get invoiceYouPayLabel => 'Jij betaalt';

  @override
  String get invoiceYouGetLabel => 'Jij ontvangt';

  @override
  String get invoiceSendButton => 'Invoice versturen';

  @override
  String get invoiceCancelTrade => 'Trade annuleren';

  @override
  String get invoiceOpenWallet => 'Openen in mijn wallet';

  @override
  String get invoiceHoldNote =>
      'De sats blijven vastgezet: ze gaan pas uit je wallet als jij de betaling van de koper bevestigt.';

  @override
  String invoiceQrSemantics(String invoice) {
    return 'QR-code van de Lightning-invoice: $invoice';
  }

  @override
  String get invoiceBackToBook => 'Terug naar het orderboek';

  @override
  String get invoiceStepElapsed =>
      'De tijd is om. Mostro sluit deze stap binnenkort af als hij niet wordt voltooid.';

  @override
  String get stepElapsedBackToBook =>
      'De tijd is om. Wordt de stap niet voltooid, dan zet Mostro de order binnenkort terug in het orderboek.';

  @override
  String get stepElapsedCancelled =>
      'De tijd is om. Wordt de stap niet voltooid, dan annuleert Mostro de order binnenkort.';

  @override
  String invoiceErrorWrongNetwork(String invoice, String node) {
    return 'De invoice is voor $invoice, de node gebruikt $node';
  }

  @override
  String invoiceCountdownHours(String hours, String minutes) {
    return '$hours u $minutes';
  }

  @override
  String get countdownExpiresInLabel => 'Verloopt over';

  @override
  String get bondPayWithinLabel => 'Betaal binnen';

  @override
  String get tradeCardWaitingBuyerInvoiceTitle =>
      'Wachten op de invoice van de koper';

  @override
  String get tradeCardWaitingBuyerInvoiceMessage =>
      'De trade gaat verder zodra de koper een Lightning-invoice toevoegt.';

  @override
  String get tradeCardWaitingPaymentTitle =>
      'Wachten op de betaling van de verkoper';

  @override
  String get tradeCardWaitingPaymentMessage =>
      'De trade gaat verder zodra de verkoper de sats vastzet.';

  @override
  String get tradeCardWaitingTakerBondTitle => 'Borgbetaling staat open';

  @override
  String get tradeCardWaitingTakerBondMessage =>
      'De trade gaat verder zodra de borg betaald is.';

  @override
  String get tradeCardActiveTitle => 'Trade actief';

  @override
  String get tradeCardActiveMessage =>
      'De sats staan vast. De koper kan nu betalen.';

  @override
  String get tradeCardFiatSentTitle => 'Betaling als verstuurd gemeld';

  @override
  String get tradeCardFiatSentMessage =>
      'De koper heeft de betaling als verstuurd gemeld.';

  @override
  String get tradeCardSettledHoldInvoiceTitle => 'Sats vrijgegeven';

  @override
  String get tradeCardSettledHoldInvoiceMessage =>
      'De verkoper heeft de sats vrijgegeven. De uitbetaling aan de koper is onderweg.';

  @override
  String get tradeCardSuccessTitle => 'Trade afgerond';

  @override
  String get tradeCardSuccessMessage => 'De trade is goed afgelopen.';

  @override
  String get tradeCardCanceledTitle => 'Trade geannuleerd';

  @override
  String get tradeCardCanceledMessage => 'De trade is geannuleerd.';

  @override
  String get tradeCardExpiredTitle => 'Order verlopen';

  @override
  String get tradeCardExpiredMessage =>
      'De order is verlopen voordat de trade verder kon.';

  @override
  String get tradeCardCooperativelyCanceledTitle =>
      'Trade in overleg geannuleerd';

  @override
  String get tradeCardCooperativelyCanceledMessage =>
      'Beide partijen waren het eens over het annuleren van de trade.';

  @override
  String get tradeCardDisputeTitle => 'Dispuut geopend';

  @override
  String get tradeCardDisputeMessage =>
      'Er is een dispuut geopend over deze trade.';

  @override
  String get tradeCardCanceledByAdminTitle => 'Geannuleerd door de solver';

  @override
  String get tradeCardCanceledByAdminMessage =>
      'De solver heeft de trade geannuleerd.';

  @override
  String get tradeCardSettledByAdminTitle => 'Afgewikkeld door de solver';

  @override
  String get tradeCardSettledByAdminMessage =>
      'De solver heeft de sats aan de koper vrijgegeven.';

  @override
  String get tradeCardCompletedByAdminTitle => 'Afgerond door de solver';

  @override
  String get tradeCardCompletedByAdminMessage =>
      'De solver heeft de trade afgerond.';

  @override
  String get tradeCardUpdatedTitle => 'Trade bijgewerkt';

  @override
  String get tradeCardUpdatedMessage =>
      'De status van deze trade is veranderd.';

  @override
  String get tradeCardCanceledByMakerMessage =>
      'De plaatser heeft de order geannuleerd.';

  @override
  String get tradeCardCanceledBondLostRaceMessage =>
      'Een andere gebruiker heeft deze order geaccepteerd voordat de borg betaald was.';

  @override
  String get tradeCardCanceledBondExpiredMessage =>
      'De borg-invoice is onbetaald verlopen.';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerTitle => 'Voeg je invoice toe';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerMessage =>
      'Voeg een Lightning-invoice toe om de sats te ontvangen. Daarna gaat de trade verder.';

  @override
  String get tradeCardWaitingPaymentSellerTitle => 'Zet de sats vast';

  @override
  String get tradeCardWaitingPaymentSellerMessage =>
      'De trade gaat verder zodra ze in de escrow staan.';

  @override
  String get tradeCardActiveBuyerMessage =>
      'De sats staan vast. Je kunt nu betalen.';

  @override
  String get tradeCardActiveSellerMessage =>
      'Je sats staan vast. De koper kan nu betalen.';

  @override
  String get tradeCardFiatSentBuyerMessage =>
      'Je hebt de betaling als verstuurd gemeld. De verkoper controleert die en geeft de sats vrij.';

  @override
  String get tradeCardFiatSentSellerMessage =>
      'De koper heeft de betaling als verstuurd gemeld. Controleer of die is aangekomen voordat je de sats vrijgeeft.';

  @override
  String get tradeCardSettledHoldInvoiceBuyerMessage =>
      'De verkoper heeft de sats vrijgegeven. Je uitbetaling is onderweg.';

  @override
  String get tradeCardSettledHoldInvoiceSellerMessage =>
      'Je hebt de sats vrijgegeven. De uitbetaling aan de koper is onderweg.';

  @override
  String get tradeCardSettledByAdminBuyerMessage =>
      'De solver heeft de sats aan jou vrijgegeven.';

  @override
  String get chatCardTitle => 'Nieuwe berichten';

  @override
  String get chatCardSolverTitle => 'Berichten van de solver';

  @override
  String chatCardMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nieuwe berichten van je tegenpartij',
      one: '1 nieuw bericht van je tegenpartij',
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
      other: '$countString nieuwe berichten van de solver',
      one: '1 nieuw bericht van de solver',
    );
    return '$_temp0';
  }

  @override
  String get invalidTradeIndexError =>
      'Je account loopt niet gelijk met deze Mostro-node, dus de order is geweigerd. Probeer het zo weer';

  @override
  String get invalidFiatCurrencyError =>
      'Deze Mostro-node accepteert deze valuta niet, dus de order is geweigerd. Kies een andere valuta';

  @override
  String get recoveringTradesMessage =>
      'Account geïmporteerd. Je trades worden bij Mostro opgehaald…';

  @override
  String recoveredTradesMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Account geïmporteerd. $countString trades hersteld',
      one: 'Account geïmporteerd. 1 trade hersteld',
      zero: 'Account geïmporteerd. Je had geen lopende trades',
    );
    return '$_temp0';
  }

  @override
  String get recoverTradesFailedMessage =>
      'Account geïmporteerd, maar Mostro gaf geen antwoord, dus je lopende trades zijn niet hersteld';

  @override
  String get paymentMethodsChosenLabel => 'Geselecteerd';

  @override
  String paymentMethodsSelectedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString methodes geselecteerd',
      one: '1 methode geselecteerd',
      zero: 'Selecteer minstens één methode',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodsConfirm => 'Methodes bevestigen';

  @override
  String get paymentMethodAddCustom => 'Eigen betaalmethode toevoegen';

  @override
  String get paymentMethodsDiscardTitle => 'De wijzigingen weggooien?';

  @override
  String get paymentMethodsDiscardConfirm => 'Weggooien';

  @override
  String get paymentMethodsKeepEditing => 'Verder bewerken';

  @override
  String get fundsAtRiskTitle => 'Deze gebruiker heeft nog sats in het spel';

  @override
  String get fundsAtRiskBody =>
      'Als je doorgaat, worden de sleutels van deze gebruiker vervangen en kan niets van wat hier staat nog vanaf dit apparaat worden afgerond of hersteld. Dit wordt afgeraden: je kunt deze sats kwijtraken.';

  @override
  String get fundsAtRiskSellerEscrow =>
      'Sats vastgezet in escrow voor een verkoop';

  @override
  String get fundsAtRiskBondLocked => 'Borg vastgezet';

  @override
  String get fundsAtRiskPayoutClaim => 'Borguitbetaling nog niet opgehaald';

  @override
  String get fundsAtRiskTradeInProgress => 'Trade bezig';

  @override
  String get fundsAtRiskBondInvoicePending => 'Borg-invoice nog te betalen';

  @override
  String get fundsAtRiskCashuBalance => 'Ecash in de Cashu-wallet';

  @override
  String get fundsAtRiskCashuHint =>
      'Alleen de woorden van deze gebruiker brengen het terug';

  @override
  String get fundsAtRiskKeep => 'Deze gebruiker houden';

  @override
  String get fundsAtRiskContinue => 'Toch doorgaan';

  @override
  String get restoreSheetTitle => 'Je account wordt hersteld';

  @override
  String get restoreSheetWaiting => 'Dit kan een paar seconden duren';

  @override
  String restoreSheetLoading(int done, int total) {
    return '$done van $total orders hersteld';
  }

  @override
  String get restoreStageConnecting => 'Verbinden met de Mostro-node';

  @override
  String get restoreStageConnected => 'Verbonden met de Mostro-node';

  @override
  String get restoreStageRequesting => 'Je orders opvragen';

  @override
  String restoreStageFound(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString orders gevonden',
      one: '1 order gevonden',
    );
    return '$_temp0';
  }

  @override
  String get restoreStageLoading => 'Details laden';

  @override
  String get restoreStageNoResponse => 'Geen antwoord';

  @override
  String restoreLoadingCountSemantics(int done, int total) {
    return '$done van $total orders';
  }

  @override
  String get restoreFailedTitle => 'We konden je orders niet herstellen';

  @override
  String get restoreFailedSubtitle => 'Je account is wel geïmporteerd';

  @override
  String restoreFailedBody(String place) {
    return 'Controleer je verbinding en probeer het opnieuw. Je kunt het altijd opnieuw proberen via $place.';
  }

  @override
  String get restoreContinueWithout => 'Doorgaan zonder herstellen';

  @override
  String get restoreDoneTitle => 'Account hersteld';

  @override
  String get restoreDoneSubtitle => 'We hebben alles hersteld wat de node had';

  @override
  String get restoreDoneEmptySubtitle =>
      'Dit account had geen orders op de node';

  @override
  String get restoreSummaryOrders => 'Orders';

  @override
  String get restoreSummaryInProgress => 'Lopend';

  @override
  String restoreActionNotice(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Er wachten $countString actieve orders op jou',
      one: 'Er wacht 1 actieve order op jou',
    );
    return '$_temp0';
  }

  @override
  String restorePartialNotice(int missing, int total) {
    return '$missing van $total orders konden niet worden geladen';
  }

  @override
  String get attachSheetTitle => 'Bestand versturen';

  @override
  String get attachSheetBody =>
      'Het wordt op je apparaat versleuteld. Alleen je tegenpartij kan het openen.';

  @override
  String get attachSheetBodySolver =>
      'Het wordt op je apparaat versleuteld. Alleen de solver kan het openen.';

  @override
  String get attachSourcePhoto => 'Foto';

  @override
  String get attachSourceCamera => 'Camera';

  @override
  String get attachSourcePdf => 'PDF-document';

  @override
  String get attachConfirmTitle => 'Dit bestand versturen?';

  @override
  String attachConfirmBody(String fileName, String size) {
    return '$fileName ($size)';
  }

  @override
  String get attachmentTooLarge => 'Bestanden mogen maximaal 25 MB zijn.';

  @override
  String get attachmentUnsupported =>
      'Alleen JPEG-, PNG- en PDF-bestanden kunnen worden verstuurd.';

  @override
  String get attachmentInvalidImage =>
      'Deze afbeelding kon niet worden gelezen.';

  @override
  String get attachmentReadFailed => 'Het bestand kon niet worden gelezen.';

  @override
  String get attachmentPeerUnknown =>
      'Je kunt bestanden versturen zodra iemand de order heeft geaccepteerd.';

  @override
  String get attachmentUploadFailed =>
      'Uploaden mislukt. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get attachmentSendFailed => 'Het bestand kon niet worden verstuurd.';

  @override
  String get attachmentDownloadFailed =>
      'Het bestand kon niet worden gedownload.';

  @override
  String get attachmentDecryptFailed =>
      'Dit bestand kon niet worden ontsleuteld.';

  @override
  String get attachmentUploading => 'Versturen…';

  @override
  String get attachmentDiscard => 'Verwijderen';

  @override
  String get attachmentSave => 'Opslaan';

  @override
  String get attachmentSaved => 'Bestand opgeslagen';

  @override
  String get attachmentSaveFailed => 'Het bestand kon niet worden opgeslagen.';

  @override
  String attachmentImageSemantics(String fileName) {
    return 'Afbeelding: $fileName';
  }

  @override
  String get attachmentOpenImage => 'Afbeelding openen';

  @override
  String get attachmentOpenWith => 'Openen met…';

  @override
  String get attachmentShare => 'Delen';

  @override
  String get attachmentMoreActions => 'Meer opties';

  @override
  String get attachmentNoAppToOpen =>
      'Geen app op dit apparaat kan dit bestand openen.';

  @override
  String get attachmentOpenFailed => 'Het bestand kon niet worden geopend.';

  @override
  String get attachmentShareFailed => 'Het bestand kon niet worden gedeeld.';

  @override
  String get attachmentSaveOnly =>
      'Dit type bestand kan alleen worden opgeslagen.';

  @override
  String get cashuWalletTitle => 'Cashu-wallet';

  @override
  String get cashuBalanceLabel => 'Saldo';

  @override
  String cashuMintLabel(String mint) {
    return 'Mint: $mint';
  }

  @override
  String get cashuNotConnected => 'Niet verbonden met een mint';

  @override
  String get cashuNoMintSet =>
      'Geen mint ingesteld. Stel er een in, of ontvang een token om de mint daarvan te gebruiken.';

  @override
  String get cashuSetMintButton => 'Mint instellen';

  @override
  String get cashuChangeMintButton => 'Mint wijzigen';

  @override
  String get cashuMintDialogTitle => 'Cashu-mint';

  @override
  String get cashuMintFieldLabel => 'Mint-URL';

  @override
  String get cashuMintFieldHint => 'https://mint.example.com';

  @override
  String get cashuChangeMintTitle => 'Mint wijzigen?';

  @override
  String cashuChangeMintWarning(String sats, String mint) {
    return 'Je $sats sats blijven bij $mint. Ze komen terug zodra je weer met die mint verbindt.';
  }

  @override
  String get cashuErrorNoMint => 'Stel eerst een mint in de Cashu-wallet in.';

  @override
  String get cashuErrorInvalidMintUrl =>
      'Dat is geen bruikbare mint-URL. Hij moet beginnen met https://.';

  @override
  String get cashuErrorWalletOnOtherMint =>
      'Je Cashu-wallet gebruikt een andere mint. Schakel in Instellingen → Cashu-wallet over naar de mint van deze node en probeer het opnieuw.';

  @override
  String get cashuReceiveButton => 'Ontvangen';

  @override
  String get cashuSendButton => 'Versturen';

  @override
  String get cashuReceiveHint => 'Plak of scan een Cashu-token';

  @override
  String get cashuReceiveTitle => 'Token ontvangen';

  @override
  String get cashuTokenFieldLabel => 'Cashu-token';

  @override
  String get cashuPasteTokenHint => 'Plak een Cashu-token';

  @override
  String get qrScanUnavailable => 'Niet beschikbaar op dit apparaat';

  @override
  String get cashuAmountLabel => 'Bedrag in sats';

  @override
  String cashuReceived(int sats) {
    return '$sats sats ontvangen';
  }

  @override
  String get cashuSyncButton => 'Synchroniseren met mint';

  @override
  String get cashuSynced => 'Gesynchroniseerd met mint';

  @override
  String get cashuTokenTitle => 'Je token';

  @override
  String get cashuTokenWarning =>
      'Wie deze token inwisselt, houdt het geld. Behandel hem als contant geld: verstuur hem één keer, naar één persoon.';

  @override
  String get cashuCopyToken => 'Kopiëren';

  @override
  String get cashuTokenCopied => 'Token gekopieerd';

  @override
  String get cashuWalletExplanation =>
      'Deze wallet bewaart ecash van de mint die je kiest. Hij dient om Cashu-trades te financieren en te ontvangen; het is geen wallet voor algemeen gebruik.';

  @override
  String get cashuErrorNotEnabled =>
      'Deze Mostro-node rekent trades niet af met Cashu.';

  @override
  String get cashuErrorNotConnected =>
      'De wallet is nog niet verbonden met een mint.';

  @override
  String get cashuErrorMintUnreachable =>
      'De mint is niet bereikbaar. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get cashuErrorMintUnusable =>
      'Deze mint mist functies die de wallet nodig heeft. Kies een andere mint.';

  @override
  String get cashuErrorUnsupportedOnWeb =>
      'De Cashu-wallet is nog niet beschikbaar in de webversie.';

  @override
  String get cashuErrorAmountZero => 'Voer een bedrag groter dan nul in.';

  @override
  String cashuErrorAmountTooLarge(int sats) {
    return 'Je hebt maar $sats sats.';
  }

  @override
  String get cashuErrorReceiveFailed =>
      'Deze token kon niet worden ingewisseld. Hij komt misschien van een andere mint of is al uitgegeven.';

  @override
  String get cashuErrorSendFailed =>
      'De token kon niet worden aangemaakt. Misschien heb je niet genoeg saldo.';

  @override
  String get cashuErrorNoIdentity =>
      'Maak een account aan of importeer er een voordat je de wallet gebruikt.';

  @override
  String get cashuErrorGeneric =>
      'Er ging iets mis met de wallet. Probeer het opnieuw.';

  @override
  String get cashuLastTokenPending =>
      'Je hebt een token geëxporteerd. Het is geld totdat iemand hem inwisselt: bewaar hem tot je zeker weet dat hij is aangekomen.';

  @override
  String get cashuShowLastToken => 'Opnieuw tonen';

  @override
  String get cashuLastTokenDone => 'Ik heb hem verstuurd';

  @override
  String get cashuTokenTooLargeForQr =>
      'Deze token is te groot voor een QR-code. Kopieer hem in plaats daarvan.';

  @override
  String get cashuErrorNoMnemonic =>
      'Dit account is geïmporteerd met een privésleutel, dus er zijn geen geheime woorden om de wallet van af te leiden. De Cashu-wallet heeft een account nodig dat met geheime woorden is aangemaakt.';

  @override
  String get cashuErrorTokenUnverified =>
      'Deze token kon niet worden geverifieerd: hij bevat geen bewijs van de handtekening van de mint, dus hij is niet geaccepteerd.';

  @override
  String get cashuErrorUnsupportedUnit =>
      'Deze wallet bevat alleen sats en deze token is in een andere eenheid (bijvoorbeeld millisats of dollars). Hij is niet aangeraakt: je kunt hem inwisselen in een wallet die die eenheid ondersteunt.';

  @override
  String cashuErrorUnsupportedUnitNamed(String unit) {
    return 'Deze wallet bevat alleen sats en deze token is in $unit. Hij is niet aangeraakt: je kunt hem inwisselen in een wallet die deze eenheid ondersteunt.';
  }

  @override
  String get cashuUnitMsat => 'millisats';

  @override
  String get cashuUnitUsd => 'dollars (USD)';

  @override
  String get cashuUnitEur => 'euro\'s (EUR)';

  @override
  String get cashuErrorSendUnresolved =>
      'Het versturen is mislukt en de wallet kon niet bevestigen dat het geld terug is. Synchroniseer met de mint voordat je het opnieuw probeert.';

  @override
  String get cashuSendEcashOption => 'Ecash';

  @override
  String get cashuSendLightningOption => 'Lightning';

  @override
  String get cashuInvoiceDialogTitle => 'Een Lightning-factuur betalen';

  @override
  String get cashuInvoiceFieldLabel => 'Lightning-factuur';

  @override
  String get cashuPasteInvoiceHint => 'Plak een Lightning-factuur';

  @override
  String get cashuInvoiceScanHint => 'Plak of scan een Lightning-factuur';

  @override
  String get cashuMeltConfirmTitle => 'Betaling bevestigen';

  @override
  String get cashuMeltAmount => 'Bedrag';

  @override
  String get cashuMeltFees => 'Kosten, tot';

  @override
  String get cashuMeltTotal => 'Totaal, tot';

  @override
  String get cashuMeltFeesNote =>
      'Kosten die de mint niet gebruikt, komen terug in je wallet.';

  @override
  String get cashuMeltQuoteRefreshed =>
      'De prijs is veranderd. Controleer het nieuwe totaal voordat je betaalt.';

  @override
  String get cashuPayButton => 'Betalen';

  @override
  String cashuMeltPaidTitle(String sats) {
    return '$sats sats betaald';
  }

  @override
  String cashuMeltPaidFee(String fee) {
    return 'Kosten: $fee sats';
  }

  @override
  String get cashuMeltPendingTitle => 'Betaling bezig';

  @override
  String get cashuMeltPendingBody =>
      'De uitkomst is nog niet bevestigd. Die sats blijven vastgehouden; tik later op ‘Synchroniseren met mint’ om het af te ronden.';

  @override
  String get cashuMeltFailedTitle => 'Betaling mislukt';

  @override
  String get cashuErrorInvalidInvoice =>
      'Dat is geen Lightning-factuur die deze wallet kan betalen.';

  @override
  String get cashuErrorInvoiceNoAmount =>
      'Deze factuur heeft geen bedrag. Vraag om een factuur die zegt hoeveel je moet betalen.';

  @override
  String get cashuErrorInvoiceExpired =>
      'Deze factuur is verlopen. Vraag om een nieuwe.';

  @override
  String get cashuErrorMeltUnsupported =>
      'Deze mint kan geen Lightning-facturen betalen.';

  @override
  String get cashuErrorMeltAmountOutOfRange =>
      'Deze mint betaalt geen facturen van dat bedrag.';

  @override
  String get cashuErrorMeltQuoteFailed =>
      'De mint kon geen offerte voor deze betaling geven. Probeer het later opnieuw.';

  @override
  String get cashuErrorMeltQuoteExpired =>
      'De offerte voor de betaling is verlopen. Er is niets betaald; begin opnieuw.';

  @override
  String get cashuErrorMeltFeeChanged =>
      'De kosten zijn gestegen sinds je bevestigde. Er is niets betaald; begin opnieuw.';

  @override
  String get cashuErrorMeltInFlight =>
      'Er loopt nog een Lightning-betaling vanuit deze wallet. Wacht tot die klaar is en probeer het dan opnieuw.';

  @override
  String get cashuErrorMeltInsufficientFunds =>
      'Je hebt niet genoeg in de wallet om deze factuur en de kosten te betalen.';

  @override
  String get cashuErrorMeltFailed =>
      'De betaling is niet gelukt. Er is niets betaald; de sats staan weer in je saldo.';

  @override
  String get lockEscrowTitle => 'De escrow vergrendelen';

  @override
  String get lockEscrowExplanation =>
      'Vergrendel je ecash in een 2-van-3-escrow bij de mint van deze node. Noch jij noch de koper kan het alleen verplaatsen. En als de node verdwijnt, kun je het zelf terugvorderen zodra de locktime verstreken is.';

  @override
  String get lockEscrowAmount => 'Escrow';

  @override
  String get lockEscrowFee => 'Mostro-kosten';

  @override
  String get lockEscrowTotal => 'Totaal';

  @override
  String get lockEscrowBalance => 'Je saldo';

  @override
  String get lockEscrowConfirm => 'Escrow vergrendelen';

  @override
  String get lockEscrowFundWallet => 'Wallet opwaarderen';

  @override
  String get lockEscrowSubmitted => 'Escrow vergrendeld en verstuurd';

  @override
  String get lockEscrowInsufficientFunds =>
      'Je wallet bevat niet genoeg voor de escrow en de kosten.';

  @override
  String get lockEscrowNotTheSeller =>
      'Alleen de verkoper financiert de escrow.';

  @override
  String get lockEscrowInvalidToken =>
      'De escrow kon niet correct worden opgebouwd. Er is niets verstuurd.';

  @override
  String get lockEscrowFailed =>
      'De mint kon de escrow niet vergrendelen. Je geld is niet verplaatst.';

  @override
  String lockEscrowMint(String mint) {
    return 'Mint: $mint';
  }

  @override
  String lockEscrowLocktime(int days) {
    return 'Na $days dagen door jou terug te vorderen';
  }

  @override
  String get lockEscrowRequestMissing =>
      'Deze trade heeft nog geen escrow-verzoek. Wacht tot de acceptatie van de koper binnenkomt en probeer het dan opnieuw.';

  @override
  String get lockEscrowWrongTradeKey =>
      'Dit apparaat heeft niet de sleutel waarmee deze order is geaccepteerd. Herstel je account op het apparaat waarop je de trade bent begonnen.';

  @override
  String get lockEscrowLocktimeNotReached =>
      'De escrow is nog vergrendeld. Je kunt hem zelf terugvorderen zodra de locktime verstreken is.';

  @override
  String get lockEscrowClockInvalid =>
      'De klok van je apparaat klopt niet, dus de escrow kan niet correct worden getimed. Corrigeer de datum en probeer het opnieuw.';

  @override
  String get lockEscrowRetry => 'Opnieuw versturen';

  @override
  String get lockEscrowPendingSubmission =>
      'Je escrow is vergrendeld, maar de node heeft hem nog niet bevestigd. Opnieuw proberen is veilig: hij wordt niet een tweede keer vergrendeld.';

  @override
  String get lockEscrowMintNotSupported =>
      'Deze node laat elke order zijn eigen mint kiezen, en deze versie van de app kan de escrow alleen vergrendelen op een node met één mint.';

  @override
  String get lockEscrowNotRecorded =>
      'De escrow heeft de node bereikt, maar dit apparaat kon er geen kopie van opslaan. De trade kan doorgaan, maar dit apparaat kan de escrow niet terugvorderen.';

  @override
  String get lockEscrowRejectedToken =>
      'De node heeft deze escrow niet geaccepteerd. Hij is opzijgezet en komt naar je terug als zijn vergrendeling afloopt; de volgende poging vergrendelt een nieuwe.';

  @override
  String get lockEscrowRejectedMint =>
      'De node gebruikt een andere mint. Deze escrow is opzijgezet en komt naar je terug als zijn vergrendeling afloopt. Controleer de mint van de node voordat je het opnieuw probeert.';

  @override
  String get lockEscrowMintUnavailableAtNode =>
      'De node kon de mint niet bereiken om je escrow te controleren. Probeer het opnieuw: dezelfde escrow wordt opnieuw verstuurd, niets wordt twee keer vergrendeld.';

  @override
  String get lockEscrowRejectedGeneric =>
      'De node heeft de escrow geweigerd. Hij blijft op dit apparaat opgeslagen; probeer het zo meteen opnieuw.';

  @override
  String get lockEscrowNoAnswer =>
      'De node heeft nog niet geantwoord. Je escrow is opgeslagen; opnieuw proberen verstuurt dezelfde.';

  @override
  String get lockEscrowOrderMovedOn =>
      'De node zegt dat deze order niet meer op de escrow wacht. Je escrow blijft op dit apparaat opgeslagen; de status van de trade wordt bijgewerkt zodra de node die meldt.';

  @override
  String get tradeHeadlineWaitingPaymentSellerCashu =>
      'Vergrendel de escrow om de trade te starten';

  @override
  String get tradeWaitingPaymentSellerInstructionCashu =>
      'Vergrendel je ecash in de escrow bij de mint van de node. Dat start de trade, en het komt naar je terug als de node verdwijnt.';

  @override
  String get tradeBodyWaitingPaymentBuyerCashu =>
      'De verkoper vergrendelt de sats in de escrow. Zodra die vergrendeld is, ben jij aan de beurt om te betalen.';

  @override
  String get shareChatKeyAction => 'Chatsleutel delen met de solver';

  @override
  String get shareChatKeyTitle => 'Chatsleutel delen met de solver?';

  @override
  String get shareChatKeyBody =>
      'Als je bevestigt, kan de solver van dit dispuut de hele chat tussen jou en je tegenpartij in deze order lezen, en alleen die chat: niet de chats van je eerdere of latere trades. Dit kan niet ongedaan worden gemaakt. Delen is optioneel, maar het helpt de solver het dispuut sneller op te lossen.';

  @override
  String get shareChatKeyConfirm => 'Delen';

  @override
  String get chatKeySharedIndicator => 'Chatsleutel gedeeld met de solver';

  @override
  String get shareChatKeyUnavailable =>
      'De chatsleutel van deze trade is niet beschikbaar op dit apparaat.';

  @override
  String get moreReactions => 'Meer reacties';

  @override
  String get insertEmoji => 'Emoji invoegen';

  @override
  String messageReactionLabel(String emoji) {
    return 'Reactie: $emoji';
  }

  @override
  String get reactionSendFailed =>
      'De reactie kon niet worden verstuurd. Probeer het opnieuw.';

  @override
  String get messageMenuHint => 'Berichtmenu openen';

  @override
  String get cashuAnyMint => 'Elke mint';

  @override
  String get settingsMintLabel => 'Mint';

  @override
  String get settingsMintCopied => 'Mint-URL gekopieerd';

  @override
  String get pwaInstallTitle => 'Mostro installeren';

  @override
  String get pwaInstallBody =>
      'Open hem vanaf je beginscherm, schermvullend, zoals elke andere app.';

  @override
  String get pwaInstallAction => 'Installeren';

  @override
  String get pwaInstallNotNow => 'Niet nu';

  @override
  String get pwaInstallSettingTitle => 'App installeren';

  @override
  String get pwaInstallStepsTitle => 'Zet Mostro op je beginscherm';

  @override
  String get pwaInstallStepShare =>
      'Tik op de deelknop in de balk van je browser.';

  @override
  String get pwaInstallStepAdd => 'Kies ‘Zet op beginscherm’.';

  @override
  String get pwaInstallStepsDone => 'Begrepen';

  @override
  String get myReputationTitle => 'Jouw reputatie';

  @override
  String reputationRatingsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString beoordelingen',
      one: '1 beoordeling',
      zero: 'geen beoordelingen',
    );
    return '$_temp0';
  }

  @override
  String reputationSince(String date) {
    return 'sinds $date';
  }

  @override
  String get myReputationNoReviews =>
      'Nog geen beoordelingen. Je reputatie begint bij je eerste beoordeelde trade.';

  @override
  String get myReputationPrivacyMode =>
      'In de modus Volledig privé wordt geen reputatie bijgehouden. Kies hieronder Reputatiemodus om er een op te bouwen.';

  @override
  String get myReputationLoading => 'Je node raadplegen…';

  @override
  String get myReputationUnavailable => 'Je node heeft nog niet geantwoord.';

  @override
  String myReputationOnNode(String node) {
    return 'Op $node';
  }

  @override
  String get orderLinkTitle => 'Orderlink';

  @override
  String get orderLinkLooking => 'Order zoeken…';

  @override
  String orderLinkSwitching(String nodeName) {
    return 'Overschakelen naar $nodeName…';
  }

  @override
  String get orderLinkInvalidTitle => 'Deze link kan niet worden geopend';

  @override
  String get orderLinkInvalidBody =>
      'Het is geen link naar een Mostro-order, of er ontbreekt een deel.';

  @override
  String get orderLinkNotFoundBody =>
      'Geen enkele relay antwoordde met deze order. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get orderLinkUnavailableTitle => 'Order niet meer beschikbaar';

  @override
  String get orderLinkUnavailableBody =>
      'Iemand heeft hem al geaccepteerd, of hij is geannuleerd of verlopen.';

  @override
  String get orderLinkFailedTitle => 'De order kon niet worden geopend';

  @override
  String get orderLinkOtherNodeTitle => 'Order op een andere node';

  @override
  String orderLinkOtherNodeBody(String nodeName) {
    return 'Deze order is gepubliceerd op $nodeName. Schakel over naar die node om hem te zien en te accepteren.';
  }

  @override
  String get orderLinkUnknownNodeWarning =>
      'Deze node staat niet in je lijst. Schakel er alleen naar over als je vertrouwt wie je de link stuurde: de node waarop je handelt rondt je trades af en beslist over hun disputen.';

  @override
  String get nodeLinkTitle => 'Node-link';

  @override
  String get nodeLinkChecking => 'Node controleren…';

  @override
  String get nodeLinkInvalidBody =>
      'Hij noemt geen Mostro-node, of de sleutel van de node is ongeldig.';

  @override
  String get nodeLinkFailedTitle => 'Kon niet van node wisselen';

  @override
  String get nodeLinkUntrustedTitle => 'Onbekende node';

  @override
  String get nodeLinkUntrustedBody =>
      'Deze link leidt naar een Mostro-node die niet bij de vertrouwde nodes hoort, dus de app schakelt er via deze link niet naar over.';

  @override
  String get nodeLinkImpersonationWarning =>
      'Iedereen kan een node draaien en die de naam en afbeelding van een vertrouwde node geven. Vertrouw een node niet op zijn uiterlijk: de node waarop je handelt houdt je sats in escrow en beslist over je disputen.';

  @override
  String get nodeLinkAddManually =>
      'Wil je toch een niet-vertrouwde node gebruiken, voeg hem dan zelf toe in Instellingen, onder Mostro-node, of kies hem daar als je hem al hebt toegevoegd.';

  @override
  String get nodeLinkKeyLabel => 'Node-sleutel van de link';

  @override
  String get nodeLinkBackToBook => 'Terug naar het orderboek';

  @override
  String get nodeLinkOpenSettings => 'Instellingen openen';

  @override
  String get reputationNodeDoesNotExport =>
      'Deze Mostro exporteert geen reputatie.';

  @override
  String get reputationNodeDoesNotImport =>
      'Deze Mostro importeert geen reputatie.';

  @override
  String get reputationIdentityRequired =>
      'Reputatie kan alleen worden verplaatst vanaf een account dat zijn reputatie bewaart. Zet de modus Volledig privé uit en probeer het opnieuw.';

  @override
  String get reputationNotEligible =>
      'Je account kan zijn reputatie nog niet exporteren: er zijn minstens 10 voltooide trades en 5 ontvangen beoordelingen nodig.';

  @override
  String get reputationBoundToOtherIdentity =>
      'Je reputatie daar is al gekoppeld aan een andere identiteit. Geef toestemming voor de verplaatsing vanuit de identiteit waaraan ze gekoppeld is.';

  @override
  String get reputationInvalidRebind =>
      'De toestemming om je reputatie te verplaatsen is ongeldig of verlopen. Maak een nieuwe aan.';

  @override
  String get reputationExpiredAttestation =>
      'Deze reputatie is verlopen. Vraag ze opnieuw aan bij de bron.';

  @override
  String get reputationUntrustedIssuer =>
      'Deze Mostro accepteert geen reputatie van die bron.';

  @override
  String get reputationIdentityMismatch =>
      'Deze reputatie is uitgegeven voor een andere identiteit dan die je gebruikt.';

  @override
  String get reputationAlreadyImported =>
      'Deze reputatie is al geïmporteerd op deze Mostro.';

  @override
  String get reputationInvalidAttestation =>
      'Dit is geen geldige reputatie. Vraag ze opnieuw aan bij de bron.';

  @override
  String get reputationImportTitle => 'Reputatie importeren';

  @override
  String get reputationImportIntro =>
      'Breng de reputatie die je op lnp2pBot of op een andere Mostro hebt verdiend naar deze. Importeren koppelt de twee accounts: de bron en deze Mostro weten dat ze van dezelfde persoon zijn.';

  @override
  String get reputationOpenLnp2pbot => 'Ophalen bij lnp2pBot';

  @override
  String get reputationPasteHint => 'Plak de ontvangen reputatie';

  @override
  String get reputationCheck => 'Controleren';

  @override
  String get reputationImported => 'Je reputatie is geïmporteerd.';

  @override
  String get reputationImportConfirm => 'Importeren in deze Mostro';

  @override
  String get reputationFiguresNote =>
      'Geïmporteerde reputatie wordt opgeteld bij die van hier; je tegenpartijen zien ze samen.';

  @override
  String get reputationExportFailed =>
      'Deze Mostro kon je reputatie niet exporteren. Probeer het later opnieuw.';

  @override
  String get reputationExportUnexpectedIssuer =>
      'Deze Mostro heeft het antwoord ondertekend met een andere sleutel dan aangekondigd. Schakel over naar een andere Mostro en terug om zijn gegevens te vernieuwen, en probeer het dan opnieuw.';

  @override
  String get reputationOpenLnp2pbotFailed =>
      'Telegram kon niet worden geopend. Open lnp2pBot zelf in Telegram en plak hier wat hij je stuurt.';

  @override
  String get reputationIssuedByLnp2pbot => 'Uitgegeven door lnp2pBot';

  @override
  String reputationIssuedByMostro(String name) {
    return 'Uitgegeven door de Mostro $name';
  }

  @override
  String get reputationIssuedByUnknownKey =>
      'Uitgegeven door een sleutel die deze app niet kent:';

  @override
  String get reputationIdentityHint =>
      'Controleer voordat je in lnp2pBot bevestigt of dezelfde publieke sleutel wordt getoond:';

  @override
  String get reputationUnavailable =>
      'Kan niet controleren of de reputatie kan worden geïmporteerd. Probeer het opnieuw.';

  @override
  String get reputationIdentityChanged =>
      'Je identiteit is gewijzigd. Controleer de publieke sleutel die hier wordt getoond voordat je het opnieuw probeert.';

  @override
  String get reputationSettingTitle => 'Reputatie';

  @override
  String get reputationImportCardBody =>
      'Breng de reputatie die je op lnp2pBot of een andere Mostro verdiende naar deze.';

  @override
  String get reputationExportTitle => 'Mijn reputatie exporteren';

  @override
  String get reputationExportCardBody =>
      'Haal een ondertekende kopie op van de reputatie die je op deze Mostro verdiende, om ze op een andere te importeren.';

  @override
  String get reputationExportConfirmTitle => 'Exporteren naar deze identiteit?';

  @override
  String reputationExportConfirmBody(String npub) {
    return 'Je reputatie op deze Mostro wordt geëxporteerd voor deze identiteit:\n\n$npub\n\nNa het exporteren is ze eraan gekoppeld: later exporteren voor een andere identiteit vereist een toestemming ondertekend met deze.';
  }

  @override
  String get reputationExportConfirmButton => 'Exporteren';

  @override
  String get reputationExported =>
      'Je reputatie is klaar. Schakel over naar de Mostro waar je ze wilt en importeer ze; ze is 7 dagen geldig.';

  @override
  String get reputationRebindTitle => 'Overstappen op een nieuwe identiteit';

  @override
  String get reputationRebindBody =>
      'Onderteken een toestemming voor de nieuwe identiteit met de identiteit waaraan je reputatie nu gekoppeld is: voor deze Mostro, of voor lnp2pBot als je haar daar hebt opgehaald.';

  @override
  String get reputationNewIdentityHint => 'Nieuwe identiteit (npub of hex)';

  @override
  String get reputationRebindSignNode => 'Ondertekenen voor deze Mostro';

  @override
  String get reputationRebindSignBot => 'Ondertekenen voor lnp2pBot';

  @override
  String get reputationRebindSign => 'Toestemming ondertekenen';

  @override
  String get reputationRebindSignedForNode =>
      'Plak die vanaf de nieuwe identiteit in het toestemmingsveld van de exportkaart en exporteer.';

  @override
  String get reputationRebindSignedForBot =>
      'lnp2pBot neemt dit pas aan nadat de nieuwe identiteit je reputatie daar heeft opgevraagd: open, als je dat nog niet deed, lnp2pBot vanaf de nieuwe identiteit met „Ophalen bij lnp2pBot” op het importscherm, en open daarna geen andere link naar de bot. Plak dit dan in die chat en bevestig. Het is een uur geldig.';

  @override
  String get reputationInvalidIdentity =>
      'Dat is geen geldige npub- of hex-sleutel.';

  @override
  String get reputationRebindInputHint =>
      'Toestemming van je vorige identiteit (optioneel)';

  @override
  String get reputationRebindConfirmTitle =>
      'Deze identiteit toestemming geven?';

  @override
  String reputationRebindConfirmBody(String npub) {
    return 'Wie deze identiteit bezit, kan je reputatie van deze Mostro exporteren, en je huidige identiteit kan dat niet meer:\n\n$npub\n\nOnderteken alleen voor een identiteit die van jou is.';
  }

  @override
  String reputationRebindConfirmBodyBot(String npub) {
    return 'Wie deze identiteit bezit, kan je reputatie van lnp2pBot exporteren, en je huidige identiteit kan dat niet meer:\n\n$npub\n\nOnderteken alleen voor een identiteit die van jou is.';
  }

  @override
  String get payoutPaidToLabel => 'Betaald aan';

  @override
  String get payoutSendingToLabel => 'Wordt verzonden naar';

  @override
  String get payoutNotPaidLabel => 'Niet betaald aan';

  @override
  String get payoutChosenByLabel => 'Hoe gekozen';

  @override
  String get payoutAmountLabel => 'Bedrag';

  @override
  String get payoutHashLabel => 'Betalingshash';

  @override
  String get payoutTriedBeforeLabel => 'Eerder geprobeerd';

  @override
  String payoutTriedBeforeValue(String destination, String outcome) {
    return '$destination · $outcome';
  }

  @override
  String get payoutNwcWallet => 'Je NWC-wallet';

  @override
  String payoutNwcWalletNamed(String name) {
    return '$name (NWC)';
  }

  @override
  String payoutInvoice(String invoice) {
    return 'Invoice $invoice';
  }

  @override
  String get payoutSourceDefaultAddress => 'Je standaardadres';

  @override
  String get payoutSourceNwcWallet => 'Aangemaakt door je NWC-wallet';

  @override
  String get payoutSourceEntered => 'Door jou ingevoerd';

  @override
  String get payoutSourceNotRecordedHere => 'Niet vastgelegd op dit apparaat';

  @override
  String get payoutOutcomePaidVerified => 'Betaald (geverifieerd)';

  @override
  String get payoutPreimageLabel => 'Betalingsbewijs';

  @override
  String get payoutPreimageCopied => 'Betalingsbewijs gekopieerd';

  @override
  String get payoutNotRecordedHereBody =>
      'Dit apparaat heeft niet vastgelegd dat het deze invoice heeft verstuurd. Dat is niet per se een probleem: gaf je een Lightning-adres op, dan maakte de wallet daarvan deze invoice; het gebeurt ook als je de invoice vanaf een ander apparaat hebt verstuurd, of als het opslaan hier mislukte. Omdat hij hier niet is vastgelegd, is de betaling het woord van de node.\n\nHerken je hem niet, controleer dan dat niemand anders je geheime woorden heeft.';

  @override
  String get payoutReportedPaidToLabel => 'Gemelde betaling aan';

  @override
  String get payoutNodeSaysPaidLabel => 'De node zegt te hebben betaald';

  @override
  String get payoutOutcomeUnpaid => 'Niet betaald: de node betaalde een andere';

  @override
  String get payoutOutcomeProofRefused =>
      'Niet bevestigd: het bewijs van de node klopt niet';

  @override
  String get payoutOutcomeSubmitted => 'In afwachting';

  @override
  String get payoutOutcomeRetrying => 'Mislukt, nieuwe poging';

  @override
  String get payoutOutcomeFailed => 'Mislukt';

  @override
  String payoutOutcomeFailedAttempts(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mislukt na $countString pogingen',
      one: 'Mislukt na 1 poging',
    );
    return '$_temp0';
  }

  @override
  String get payoutOutcomeRejected => 'Geweigerd door de node';

  @override
  String get payoutOutcomePaid => 'Betaald, volgens de node';

  @override
  String get payoutHashCopied => 'Betalingshash gekopieerd';

  @override
  String get takeOrderPayoutLabel => 'Je sats gaan naar';

  @override
  String get takeOrderPayoutInvoice => 'Een invoice die je toevoegt';

  @override
  String get takeOrderPayoutChangeHint => 'Wijzig waar je sats naartoe gaan';

  @override
  String takeOrderPayoutNoteDefault(String address) {
    return 'Je sats worden naar $address gestuurd, je standaard Lightning-adres.';
  }

  @override
  String takeOrderPayoutNoteAddress(String address) {
    return 'Je sats worden naar $address gestuurd, alleen voor deze trade.';
  }

  @override
  String get takeOrderPayoutNoteInvoice =>
      'Nadat je de order accepteert, voeg je de invoice toe waarop je sats worden betaald.';

  @override
  String get takeOrderPayoutSheetTitle => 'Waar je sats naartoe gaan';

  @override
  String get takeOrderPayoutSheetDefault => 'Mijn standaard Lightning-adres';

  @override
  String get takeOrderPayoutSheetOther => 'Een ander Lightning-adres';

  @override
  String get takeOrderPayoutSheetInvoice =>
      'Een invoice die ik na het accepteren toevoeg';

  @override
  String get takeOrderPayoutSheetApply => 'Gebruiken voor deze trade';

  @override
  String invoicePayoutFailed(String destination) {
    return 'De betaling aan $destination is mislukt.';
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
          'De betaling aan $destination is mislukt na $countString pogingen.',
      one: 'De betaling aan $destination is mislukt na 1 poging.',
    );
    return '$_temp0';
  }

  @override
  String get invoicePayoutFailedNwc =>
      'Je NWC-wallet maakt een nieuwe invoice voor deze sats.';

  @override
  String invoicePayoutFailedNwcNamed(String name) {
    return '$name maakt een nieuwe invoice voor deze sats.';
  }

  @override
  String get invoicePayoutFailedManual =>
      'Voeg een nieuwe invoice toe om je sats te ontvangen.';

  @override
  String get tradeCardPayoutFailedTitle => 'Mostro kon je sats niet versturen';

  @override
  String get tradeCardPayoutFailedMessage =>
      'Mostro kon je sats niet versturen naar het adres of de invoice die je gaf. Open de trade om te zien welke mislukte, en voeg een nieuwe invoice toe als dat nog nodig is.';

  @override
  String get tradeCardOrderPublishedTitle => 'Order gepubliceerd';

  @override
  String get tradeCardOrderPublishedMessage =>
      'Je order staat nu in het orderboek en andere gebruikers kunnen hem aannemen.';

  @override
  String get tradeCardTakerLeftTitle => 'Order weer in het orderboek';

  @override
  String get tradeCardTakerLeftMessage =>
      'De andere partij heeft de trade niet voortgezet. Je order staat weer in het orderboek en andere gebruikers kunnen hem aannemen.';

  @override
  String get payoutInvoiceLabel => 'Invoice';

  @override
  String get payoutInvoiceCopied => 'Invoice gekopieerd';

  @override
  String get payoutWillGoToLabel => 'De sats gaan naar';

  @override
  String get payoutMaybePaidToLabel => 'Misschien betaald aan';

  @override
  String get payoutOutcomeReplaced => 'Vervangen door een latere';

  @override
  String get payoutOutcomeMaybePaid =>
      'Betaald aan deze of een andere die hier staat';

  @override
  String otherNodeCardLine(String nodeName) {
    return 'Trade op node: $nodeName';
  }

  @override
  String get otherNodeCardDialogTitle => 'Trade op een andere node';

  @override
  String otherNodeCardSwitchPrompt(String nodeName) {
    return 'Wil je overschakelen naar node $nodeName?';
  }

  @override
  String get stablecoinsGroupHeader => 'Stablecoins';

  @override
  String get bitcoinNetworksGroupHeader => 'Bitcoin op andere netwerken';

  @override
  String marketPriceNotQuotedByNode(String code) {
    return 'Deze node geeft geen marktprijs voor $code. Stel een vast bedrag in sats in.';
  }

  @override
  String get moveBannerTitle => 'Mostro heeft een nieuw adres';

  @override
  String get moveBannerBody =>
      'De web-app staat nu op app.mostro.network, een eigen adres dat je woorden beter beschermt. Verhuis je account daarheen.';

  @override
  String get moveBannerNotNow => 'Niet nu';

  @override
  String get moveBannerAction => 'Mijn account verhuizen';

  @override
  String get moveScreenTitle => 'Naar het nieuwe adres';

  @override
  String get moveScreenIntro =>
      'De web-app verhuist naar app.mostro.network. Deze browser houdt je account hier, en het nieuwe adres begint leeg: je 12 woorden brengen je account daarheen.';

  @override
  String get moveStepTradesTitle => 'Lopende trades';

  @override
  String get moveStepTradesNone => 'Geen lopende trade.';

  @override
  String moveStepTradesSome(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trades zijn niet afgerond.',
      one: '1 trade is niet afgerond.',
    );
    return '$_temp0 Rond ze hier af als dat kan. Anders komen ze terug op het nieuwe adres wanneer je je woorden importeert en de node kiest waarop je ze deed.';
  }

  @override
  String get moveStepTradesUnknown =>
      'Je trades konden niet worden gecontroleerd. Lopende trades komen terug op het nieuwe adres wanneer je je woorden importeert en de node kiest waarop je ze deed.';

  @override
  String moveStepTradesSomePrivate(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trades zijn niet afgerond.',
      one: '1 trade is niet afgerond.',
    );
    return '$_temp0 Trades in de modus Volledig privé komen niet terug met je woorden: rond ze eerst hier af, anders gaan ze verloren.';
  }

  @override
  String get moveStepTradesUnknownPrivate =>
      'Je trades konden niet worden gecontroleerd. Trades in de modus Volledig privé komen niet terug met je woorden: rond die van jou eerst hier af, anders gaan ze verloren.';

  @override
  String get moveStepFundsTitle => 'Uitbetalingen en ecash';

  @override
  String get moveStepFundsNone => 'Er blijft niets achter.';

  @override
  String get moveStepFundsSome =>
      'Je hebt een borguitbetaling te innen of ecash in de wallet van deze browser. Die verhuizen niet mee met je woorden: int of besteed ze hier eerst, anders zijn ze weg.';

  @override
  String get moveStepFundsUnknown =>
      'Borguitbetalingen of ecash in deze browser konden niet worden gecontroleerd. Int wat je hebt hier eerst, anders is het weg.';

  @override
  String get moveStepFundsAcknowledge => 'Ik begrijp dat ze verloren gaan';

  @override
  String get moveStepBackupTitle => 'Je 12 woorden';

  @override
  String get moveStepBackupDone =>
      'Back-up gemaakt. Houd ze bij de hand: je typt ze op het nieuwe adres.';

  @override
  String get moveStepBackupNeeded =>
      'Maak eerst een back-up: zij verhuizen je account.';

  @override
  String get moveStepBackupAction => 'Nu back-up maken';

  @override
  String get moveOpenNewAddress => 'app.mostro.network openen';

  @override
  String get moveOpenFailed =>
      'Het nieuwe adres kon niet worden geopend. Ga zelf naar app.mostro.network/#/migrate.';

  @override
  String get moveForgetLink => 'Mijn account in deze browser vergeten';

  @override
  String get moveForgetDialogTitle => 'Je account hier vergeten?';

  @override
  String get moveForgetDialogBody =>
      'Doe dit pas als je account werkt op app.mostro.network: je hebt daar je woorden geïmporteerd en je trades zijn terug. Deze browser wist dan je woorden, trades en chats op dit adres en begint er een leeg account voor in de plaats.';

  @override
  String get moveForgetConfirm => 'Mijn account in deze browser vergeten';

  @override
  String get moveForgetDone => 'Je account is in deze browser vergeten.';

  @override
  String get moveForgetFailed =>
      'Je account kon hier niet worden vergeten. Er is niets veranderd.';

  @override
  String get moveForgetNotSaved =>
      'Je account is uit deze sessie gehaald, maar deze browser kon de wijziging niet opslaan. Probeer het opnieuw.';

  @override
  String get walkthroughImportLink =>
      'Ik gebruik Mostro al: mijn woorden importeren';

  @override
  String get migrateTitle => 'Je account importeren';

  @override
  String get migrateHeading => 'Gebruik je Mostro al?';

  @override
  String get migrateBody =>
      'Breng je account hierheen met de 12 geheime woorden waarvan je een back-up hebt. Je reputatie komt mee, en de node stuurt je trades terug.';

  @override
  String get migrateOldAddressNote =>
      'Kom je van het oude webadres, mostro.network/app? Maak daar eerst een back-up van je woorden en importeer ze dan hier.';

  @override
  String get migrateImportButton => 'Mijn woorden importeren';

  @override
  String get migrateStartFresh => 'Ik ben nieuw bij Mostro';

  @override
  String get migrateImporting => 'Je account wordt geïmporteerd…';

  @override
  String get migrateFirstRunNotSaved =>
      'Je account is geïmporteerd, maar de app kon niet opslaan dat de installatie klaar is. Misschien zie je de introductie nog eens.';

  @override
  String deviceClockAheadTitle(String amount) {
    return 'De klok van je apparaat loopt $amount voor';
  }

  @override
  String deviceClockBehindTitle(String amount) {
    return 'De klok van je apparaat loopt $amount achter';
  }

  @override
  String get deviceClockWrongBody =>
      'Orders, chat en je wallet werken mogelijk niet. Zet automatische datum en tijd aan.';

  @override
  String get deviceClockUnverifiedTitle =>
      'De klok van je apparaat kon niet worden gecontroleerd';

  @override
  String get deviceClockUnverifiedBody =>
      'Er kon geen betrouwbare tijd van de relays worden verkregen. Als je klok verkeerd staat, werken orders, chat en je wallet mogelijk niet. Zorg dat automatische datum en tijd aanstaan.';

  @override
  String get deviceClockOpenSettings => 'Datuminstellingen';

  @override
  String deviceClockMinutes(int count) {
    return '$count min';
  }

  @override
  String get drawerSupportMenuItem => 'Ondersteuning';

  @override
  String get supportScreenTitle => 'Ondersteuning';

  @override
  String get supportGeneralSection => 'Mostro-support';

  @override
  String get supportNoNodeChannels =>
      'De app kent geen supportkanalen voor deze node. Vraag het hierboven bij Mostro-support.';

  @override
  String get supportWebsiteLabel => 'Website';

  @override
  String get supportGeneralNote =>
      'Algemene supportkanalen van Mostro en zijn node. Elke community is onafhankelijk en biedt support via haar eigen kanalen.';

  @override
  String get supportCommunitySubtitle => 'Support van de community van je node';

  @override
  String get identityUnreadableTitle =>
      'Je geheime woorden konden niet worden gelezen';

  @override
  String get identityUnreadableBody =>
      'Sluit de app volledig en open hem opnieuw. Tot die tijd kun je orders bekijken, maar er geen maken of aannemen.';

  @override
  String get identityUnreadableAccountBody =>
      'Sluit de app volledig en open hem opnieuw. Blijft dit gebeuren, importeer dan je geheime woorden of genereer een nieuwe gebruiker.';

  @override
  String get identityNotSavedTitle => 'Je gebruiker kon niet worden opgeslagen';

  @override
  String get identityNotSavedBody =>
      'Dit apparaat liet het opslaan van je geheime woorden niet toe. Sluit de app en open hem opnieuw. Tot die tijd kun je orders bekijken, maar er geen maken of aannemen.';

  @override
  String get identityProblemOpenAccount => 'Naar Account';

  @override
  String get identityNotSavedMessage =>
      'Je gebruiker kon niet op dit apparaat worden opgeslagen. Sluit de app en open hem opnieuw.';

  @override
  String get identityStorageRefusedMessage =>
      'Dit apparaat kan nu geen gebruiker opslaan, dus er is niets gewijzigd. Sluit de app en open hem opnieuw.';

  @override
  String get importFailedMessage =>
      'De gebruiker kon niet worden geïmporteerd. Bekijk het logboek in de instellingen voor de oorzaak.';

  @override
  String get replaceUnreadableIdentityTitle =>
      'De gebruiker op dit apparaat vervangen?';

  @override
  String get replaceUnreadableIdentityBody =>
      'Je huidige gebruiker kon niet worden gelezen, maar komt misschien terug als je de app sluit en opnieuw opent. Als je doorgaat zonder de geheime woorden ervan, kun je hem voorgoed verliezen, samen met de openstaande trades.';
}
