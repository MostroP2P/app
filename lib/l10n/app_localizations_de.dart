// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Mostro';

  @override
  String get loading => 'Laden…';

  @override
  String get actionFailedAnnouncement => 'Aktion fehlgeschlagen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get done => 'Fertig';

  @override
  String get skip => 'Überspringen';

  @override
  String get chatTimestampYesterday => 'Gestern';

  @override
  String get disputesEmptyState => 'Deine Streitfälle werden hier angezeigt';

  @override
  String get disputeAttachFile => 'Datei anhängen';

  @override
  String get disputeWriteMessageHint => 'Nachricht schreiben…';

  @override
  String get disputeSend => 'Senden';

  @override
  String get orderDispute => 'Order-Streitfall';

  @override
  String get disputeSolverAssigned =>
      'Ein Schlichter hat deinen Streitfall übernommen. Er meldet sich hier in Kürze bei dir.';

  @override
  String get disputeChatClosed =>
      'Dieser Streitfall wurde gelöst. Der Chat ist geschlossen.';

  @override
  String get messageCopied => 'Kopiert';

  @override
  String get disputeLoadError =>
      'Streitfälle konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get disputeSolverNotAssigned =>
      'Noch hat kein Schlichter diesen Streitfall übernommen. Du kannst schreiben, sobald einer ihn übernimmt.';

  @override
  String get disputeNotFound => 'Streitfall nicht gefunden.';

  @override
  String get disputeNotFoundForOrder =>
      'Kein Streitfall für diese Order gefunden.';

  @override
  String get disputeResolved => 'Gelöst';

  @override
  String get disputeSuccessfullyCompleted => 'Erfolgreich abgeschlossen';

  @override
  String get disputeCoopCancelMessage =>
      'Die Order wurde kooperativ storniert. Es wurden keine Mittel übertragen.';

  @override
  String orderLabel(String orderId) {
    return 'Order $orderId';
  }

  @override
  String get disputeStatusClosed => 'Geschlossen';

  @override
  String disputeWith(String role, String counterparty) {
    return 'Streitfall mit $role: $counterparty';
  }

  @override
  String get seller => 'Verkäufer';

  @override
  String get buyer => 'Käufer';

  @override
  String get disputeStatusInitiated => 'Eingeleitet';

  @override
  String get disputeStatusInProgress => 'In Bearbeitung';

  @override
  String get disputeStatusResolved => 'Gelöst';

  @override
  String get disputeInProgress =>
      'Dieser Streitfall wird derzeit bearbeitet. Ein Schlichter prüft deinen Fall.';

  @override
  String get disputeInstruction1 =>
      'Warte darauf, dass ein Schlichter deinen Streitfall übernimmt. Sobald er da ist, teile alle relevanten Beweise mit, um die Situation zu klären.';

  @override
  String get disputeInstruction2 =>
      'Die endgültige Entscheidung wird auf Basis der vorgelegten Beweise getroffen.';

  @override
  String get disputeInstruction3 =>
      'Wenn du nicht antwortest, geht das System davon aus, dass du nicht kooperieren möchtest, und du könntest den Streitfall verlieren.';

  @override
  String disputeOpenedByYouAgainstSeller(String counterparty) {
    return 'Du hast diesen Streitfall gegen den Verkäufer $counterparty eröffnet, bitte lies das Folgende sorgfältig durch:';
  }

  @override
  String disputeOpenedByYouAgainstBuyer(String counterparty) {
    return 'Du hast diesen Streitfall gegen den Käufer $counterparty eröffnet, bitte lies das Folgende sorgfältig durch:';
  }

  @override
  String get disputeWaitingForAdmin => 'Wartet auf einen Schlichter';

  @override
  String get disputeLostFundsToBuyer =>
      'Der Schlichter hat den Streitfall zugunsten des Käufers entschieden. Die Sats wurden an den Käufer freigegeben.';

  @override
  String get disputeLostFundsToSeller =>
      'Der Schlichter hat die Order storniert und die Sats an den Verkäufer zurückgegeben. Du hast keine Sats erhalten.';

  @override
  String get walkthroughWelcomeTitle => 'P2P-Bitcoin ohne KYC';

  @override
  String get walkthroughWelcomeBody1 =>
      'Mostro ist eine Peer-to-Peer-Börse, auf der du Bitcoin in jeder Währung und mit jeder Zahlungsmethode handelst, ohne KYC und ohne deine Daten an irgendjemanden weiterzugeben.';

  @override
  String get walkthroughWelcomeBody2 =>
      'Es basiert auf Nostr und ist dadurch zensurresistent. Niemand kann dich am Handeln hindern.';

  @override
  String get walkthroughPrivacyTitle => 'Privatsphäre als Standard';

  @override
  String get walkthroughPrivacyBody1 =>
      'Mostro erzeugt für jeden Trade eine neue Identität, sodass sich deine Trades nicht miteinander verknüpfen lassen.';

  @override
  String get walkthroughPrivacyBody2 =>
      'Du entscheidest außerdem, wie privat du sein möchtest:';

  @override
  String get walkthroughReputationModeName => 'Reputationsmodus';

  @override
  String get walkthroughReputationModeBody =>
      'Andere sehen deine erfolgreichen Trades und dein Vertrauenslevel.';

  @override
  String get walkthroughFullPrivacyModeName =>
      'Vollständiger Privatsphäre-Modus';

  @override
  String get walkthroughFullPrivacyModeBody =>
      'Es wird keine Reputation aufgebaut, aber deine Aktivität bleibt vollständig anonym.';

  @override
  String get walkthroughPrivacyFooter =>
      'Du kannst den Modus jederzeit auf dem Konto-Bildschirm wechseln. Dort solltest du auch deine geheimen Wörter sichern: Sie sind die einzige Möglichkeit, dein Konto wiederherzustellen.';

  @override
  String get walkthroughHeldTitle => 'Sicherheit bei jedem Schritt';

  @override
  String get walkthroughHeldBody1 =>
      'Die Sats des Verkäufers bleiben bis zum Ende des Trades gesperrt. Das schützt beide Seiten.';

  @override
  String get walkthroughHeldBody2 =>
      'Die App ist außerdem so gestaltet, dass sie für alle intuitiv und einfach zu bedienen ist.';

  @override
  String get walkthroughChatTitle => 'Vollständig verschlüsselter Chat';

  @override
  String get walkthroughChatBody1 =>
      'Jeder Trade hat seinen eigenen privaten Chat, Ende-zu-Ende-verschlüsselt. Nur du und deine Gegenpartei könnt ihn lesen, außer einer von euch teilt seinen Schlüssel.';

  @override
  String get walkthroughChatBody2 =>
      'Im Streitfall kann ein Schlichter den Chat lesen, wenn du diesen Schlüssel mit ihm teilst, und so bei der Lösung helfen.';

  @override
  String get walkthroughTakeTitle => 'Eine Order annehmen';

  @override
  String get walkthroughTakeBody1 =>
      'Durchsuche das Orderbuch, wähle eine Order, die zu dir passt, und folge dem Trade Schritt für Schritt.';

  @override
  String get walkthroughTakeBody2 =>
      'Du kannst das Profil deiner Gegenpartei prüfen, sicher chatten und den Trade problemlos abschließen.';

  @override
  String get walkthroughMakeTitle => 'Findest du nicht, was du brauchst?';

  @override
  String get walkthroughMakeBody1 =>
      'Du kannst auch deine eigene Order erstellen und warten, bis jemand sie annimmt.';

  @override
  String get walkthroughMakeBody2 =>
      'Lege den Betrag und die bevorzugte Zahlungsmethode fest. Mostro erledigt den Rest.';

  @override
  String get walkthroughNext => 'Weiter';

  @override
  String walkthroughStepCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String walkthroughStepSemantics(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get tabBuyBtc => 'BTC kaufen';

  @override
  String get tabSellBtc => 'BTC verkaufen';

  @override
  String get filterButtonLabel => 'Filtern';

  @override
  String filtersActiveCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Filter aktiv',
      one: '1 Filter aktiv',
    );
    return '$_temp0';
  }

  @override
  String get noOrdersAvailable => 'Keine Orders verfügbar';

  @override
  String get justNow => 'gerade eben';

  @override
  String minutesAgo(int m) {
    return 'vor ${m}m';
  }

  @override
  String hoursAgo(int h) {
    return 'vor ${h}h';
  }

  @override
  String daysAgo(int d) {
    return 'vor ${d}T';
  }

  @override
  String get invoiceRejected =>
      'Der Node hat diese Rechnung abgelehnt. Prüfe Betrag und Ablauf und füge eine neue hinzu.';

  @override
  String get invoiceCopied => 'Rechnung kopiert';

  @override
  String get submitButtonLabel => 'Absenden';

  @override
  String get orderAlreadyTaken => 'Die Order wurde bereits angenommen';

  @override
  String get nodeProtocolUnsupported =>
      'Dieser Mostro-Node nutzt eine Protokollversion, die diese App nicht unterstützt. Wähle in den Einstellungen einen anderen Node oder prüfe, ob ein App-Update verfügbar ist';

  @override
  String get nodeCapabilitiesUnknown =>
      'Es wird noch geprüft, was der ausgewählte Mostro-Node unterstützt. Versuche es gleich noch einmal';

  @override
  String get tradeOnOtherNode =>
      'Dieser Trade gehört zu einem anderen Mostro-Node. Wechsle zu diesem Node, um ihn fortzusetzen';

  @override
  String get mostroMaintenanceMode =>
      'Der Mostro-Node, mit dem du verbunden bist, wird gerade gewartet. Versuche es später noch einmal oder verbinde dich in den Einstellungen mit einem anderen Mostro-Node';

  @override
  String get storageUnavailable =>
      'Die App kann keine Orders erstellen oder annehmen, solange ihre lokale Datenbank nicht verfügbar ist. Starte die App neu und versuche es erneut';

  @override
  String get rangeOrderWithSats =>
      'Eine Order mit Betragsspanne kann keinen festen Sats-Betrag haben: Sie wird bei der Annahme zum Marktpreis bewertet.';

  @override
  String get orderIdCopied => 'Order-ID kopiert';

  @override
  String get comingSoonMessage => 'Demnächst verfügbar';

  @override
  String get tradeStatusCompleted => 'Abgeschlossen';

  @override
  String get tradeStatusCancelled => 'Storniert';

  @override
  String get tradeStatusDisputed => 'Streitfall offen';

  @override
  String get accountScreenTitle => 'Konto';

  @override
  String get secretWordsTitle => 'Geheime Wörter';

  @override
  String get privacyCardTitle => 'Privatsphäre';

  @override
  String get reputationMode => 'Reputationsmodus';

  @override
  String get reputationModeSubtitle =>
      'Deine Trades zählen für deine öffentliche Reputation';

  @override
  String get fullPrivacyMode => 'Vollständiger Privatsphäre-Modus';

  @override
  String get fullPrivacyModeSubtitle =>
      'Jeder Trade nutzt eine neue Identität, ohne Reputation';

  @override
  String get generateNewUserButton => 'Neuen Benutzer generieren';

  @override
  String get importMostroUserButton => 'Mostro-Benutzer importieren';

  @override
  String get generateNewUserDialogTitle => 'Neuen Benutzer generieren?';

  @override
  String get generateNewUserDialogContent =>
      'Dadurch wird eine brandneue Identität erstellt. Deine aktuellen geheimen Wörter werden nicht mehr funktionieren — stelle sicher, dass du sie gesichert hast, bevor du fortfährst.';

  @override
  String get continueButtonLabel => 'Weiter';

  @override
  String get importMnemonicDialogTitle => 'Geheime Wörter importieren';

  @override
  String get importMnemonicHintText => 'Gib deine 12 geheimen Wörter ein';

  @override
  String get importButtonLabel => 'Importieren';

  @override
  String get refreshUserDialogTitle => 'Benutzer aktualisieren?';

  @override
  String get refreshUserDialogContent =>
      'Dadurch werden deine Trades und Orders von der Mostro-Instanz erneut abgerufen. Verwende dies, wenn du glaubst, dass deine Daten nicht synchron sind oder Orders fehlen.';

  @override
  String get hideButtonLabel => 'Verbergen';

  @override
  String get showWordsButton => 'Wörter anzeigen';

  @override
  String get settingsScreenTitle => 'Einstellungen';

  @override
  String get languageSettingTitle => 'Sprache';

  @override
  String get appearanceSettingTitle => 'Erscheinungsbild';

  @override
  String get appearanceDialogTitle => 'Erscheinungsbild';

  @override
  String get fiatCurrencyUnset => 'Nicht festgelegt';

  @override
  String get lightningAddressSettingTitle => 'Lightning-Adresse';

  @override
  String get nwcWalletSettingTitle => 'NWC-Wallet';

  @override
  String get relaysSettingTitle => 'Relays';

  @override
  String get pushNotificationsSettingTitle => 'Push-Benachrichtigungen';

  @override
  String get logReportSettingTitle => 'Protokollbericht';

  @override
  String get mostroNodeSettingTitle => 'Mostro-Node';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeSystemDefault => 'Systemstandard';

  @override
  String get lightningAddressDialogTitle => 'Lightning-Adresse';

  @override
  String get lightningAddressHintText => 'benutzer@domain.com';

  @override
  String get invalidLightningAddressFormat =>
      'Muss im Format benutzer@domain sein';

  @override
  String get clearButtonLabel => 'Löschen';

  @override
  String get saveButtonLabel => 'Speichern';

  @override
  String get scanQrCodeTitle => 'QR-Code scannen';

  @override
  String get selectLanguageTitle => 'Sprache auswählen';

  @override
  String get selectCurrencyDialogTitle => 'Währung auswählen';

  @override
  String get addRelayDialogTitle => 'Relay hinzufügen';

  @override
  String get addButtonLabel => 'Hinzufügen';

  @override
  String get relayHintText => 'wss://relay.example.com';

  @override
  String get relayErrorMustStartWithWss => 'Muss mit wss:// beginnen';

  @override
  String get relayErrorUrlTooShort => 'URL ist zu kurz';

  @override
  String get relayErrorDuplicate => 'Relay bereits in der Liste';

  @override
  String get pasteQrCodeHeading => 'QR-Code-Inhalt einfügen';

  @override
  String get pasteButtonLabel => 'Einfügen';

  @override
  String get clipboardEmptyError => 'Zwischenablage ist leer';

  @override
  String get enterValueError => 'Bitte einen Wert eingeben';

  @override
  String get trustedBadgeLabel => 'Vertrauenswürdig';

  @override
  String get confirmButtonLabel => 'Bestätigen';

  @override
  String get selectMostroNode => 'Node wählen';

  @override
  String get addCustomNode => 'Eigenen Node hinzufügen';

  @override
  String get nodePubkeyFieldLabel => 'Öffentlicher Schlüssel';

  @override
  String get nodePubkeyFieldHint => '64-stelliges Hex oder npub…';

  @override
  String get nodeNameOptionalLabel => 'Name (optional)';

  @override
  String get invalidPubkeyFormat =>
      'Gib einen gültigen öffentlichen Schlüssel ein (64-stelliges Hex oder npub)';

  @override
  String get privateKeyNotAllowed =>
      'Das ist ein privater Schlüssel — teile ihn niemals. Gib den öffentlichen Schlüssel des Nodes ein';

  @override
  String get nodeAlreadyExists => 'Dieser Node ist bereits in der Liste';

  @override
  String get nodeAddedSuccess => 'Node hinzugefügt';

  @override
  String nodeSwitchedSuccess(String nodeName) {
    return 'Du verwendest jetzt $nodeName';
  }

  @override
  String get errorSwitchingNode => 'Node-Wechsel fehlgeschlagen';

  @override
  String get cannotRemoveActiveNode =>
      'Der aktive Node kann nicht entfernt werden — wechsle zuerst zu einem anderen Node';

  @override
  String get deleteCustomNodeTitle => 'Node entfernen';

  @override
  String get deleteCustomNodeMessage =>
      'Diesen eigenen Node aus deiner Liste entfernen?';

  @override
  String get deleteCustomNodeConfirm => 'Entfernen';

  @override
  String get nodeRemovedSuccess => 'Node entfernt';

  @override
  String get nodeStorageUnavailable =>
      'Die lokale Datenbank ist nicht bereit. Starte die App neu und versuche es erneut';

  @override
  String nodeSelectorSubtitle(String code) {
    return 'Orders und Währungen für $code, deine Währung';
  }

  @override
  String get nodeSelectorSubtitleNoCurrency => 'Offene Orders je Node';

  @override
  String nodeMissingCurrencyChip(String code) {
    return 'OHNE $code';
  }

  @override
  String get nodeOrdersNowLabel => 'Orders jetzt';

  @override
  String get nodeNoOrdersLabel => 'keine Orders';

  @override
  String nodeOrdersInCurrency(int count, String code) {
    return '· $count in $code';
  }

  @override
  String get nodeFeeLabel => 'Gebühr';

  @override
  String get nodeFeeTooltip =>
      'Mostro teilt die Gebühr zwischen beiden Parteien auf.';

  @override
  String get nodePerTradeLabel => 'pro Trade';

  @override
  String get nodeCustodyLightning => 'Lightning-Verwahrung';

  @override
  String nodeCustodyCashu(String mint) {
    return 'Cashu-Verwahrung · $mint';
  }

  @override
  String get nodeCustodyUnknown => 'Verwahrung —';

  @override
  String nodeBondPct(String pct) {
    return 'Einlage $pct%';
  }

  @override
  String get nodeBondNone => 'Keine Einlage';

  @override
  String nodeStatusOnline(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Orders',
      one: '1 Order',
    );
    return 'Online · $_temp0';
  }

  @override
  String get nodeStatusNoUsefulOrders => 'Keine Orders in deinen Währungen';

  @override
  String nodeStatusUnreachable(String ago) {
    return 'Antwortet nicht · letztes Signal $ago';
  }

  @override
  String get nodeStatusUnreachableNoSignal => 'Antwortet nicht';

  @override
  String get nodeChoiceSubtitle =>
      'Wähle den Mostro-Node, auf dem du handeln möchtest';

  @override
  String get nodeOperatorDisclaimer =>
      'Das Mostro-Entwicklungsteam ist nicht verantwortlich für die Nutzung der Plattform durch Node-Betreiber. Jeder Betreiber kontrolliert seinen eigenen Mostro-Node und ist allein verantwortlich für seine Handlungen. Mit der Nutzung von Mostro akzeptierst du die volle Verantwortung für deine Trades und erkennst an, dass das Entwicklungsteam keine Kontrolle über einzelne Node-Betreiber hat.';

  @override
  String get nodeChoiceConfirm => 'Diesen Node verwenden';

  @override
  String get nodeChoiceSaveFailed =>
      'Deine Auswahl konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get nodeVerifyKeyWarning =>
      'Prüfe den Schlüssel beim Betreiber. Ein gefälschter Node kann deine Orders sehen.';

  @override
  String get nodeInvalidPubkeyShort =>
      'Das ist kein gültiger öffentlicher Schlüssel.';

  @override
  String get nodeNameFieldHint => 'Lokaler Mostro';

  @override
  String get nodePubkeyCopied => 'Schlüssel kopiert';

  @override
  String get nodeNotSelectableOffline => 'Dieser Node antwortet nicht';

  @override
  String get nodeStatsLoading => 'Node-Daten werden geladen';

  @override
  String get nodeSwitchConfirmTitle => 'Node wechseln?';

  @override
  String nodeSwitchConfirmBody(String currentNode, String newNode) {
    return 'Du hast einen laufenden Trade auf $currentNode. Er bleibt dort; das Orderbuch zeigt jetzt $newNode.';
  }

  @override
  String get nodeSwitchConfirmAction => 'Node wechseln';

  @override
  String get nodeTradesCheckFailed =>
      'Deine Trades konnten nicht geprüft werden. Versuche es erneut.';

  @override
  String get notificationsScreenTitle => 'Benachrichtigungen';

  @override
  String get markAllAsReadMenuItem => 'Alle als gelesen markieren';

  @override
  String get clearAllMenuItem => 'Alle löschen';

  @override
  String get youMustBackUpYourAccount => 'Du musst dein Konto sichern';

  @override
  String get tapToViewAndSaveSecretWords =>
      'Tippe, um deine geheimen Wörter anzuzeigen und zu speichern.';

  @override
  String get noNotifications => 'Keine Benachrichtigungen';

  @override
  String get markAsRead => 'Als gelesen markieren';

  @override
  String get deleteNotificationLabel => 'Löschen';

  @override
  String get rateScreenHeader => 'BEWERTEN';

  @override
  String get successfulOrder => 'Erfolgreiche Order';

  @override
  String get closeRatingButton => 'SCHLIESSEN';

  @override
  String get aboutScreenTitle => 'Über';

  @override
  String get linkCopiedToClipboard => 'Link in die Zwischenablage kopiert';

  @override
  String get pubkeyLabel => 'Öffentlicher Schlüssel';

  @override
  String get relaysLabel => 'Relays';

  @override
  String get footerTagline => 'Open-Source. Ohne Verwahrung. Privat.';

  @override
  String get drawerTitle => 'Mostro';

  @override
  String get drawerTagline => 'P2P-Handel';

  @override
  String get drawerStageBadge => 'Beta';

  @override
  String drawerVersion(String version) {
    return 'Version $version';
  }

  @override
  String get drawerAccountMenuItem => 'Konto';

  @override
  String get drawerSettingsMenuItem => 'Einstellungen';

  @override
  String get drawerAboutMenuItem => 'Über';

  @override
  String get navOrderBook => 'Orderbuch';

  @override
  String get navMyTrades => 'Meine Trades';

  @override
  String get navChat => 'Chat';

  @override
  String get loadingOrders => 'Orders werden geladen…';

  @override
  String get errorLoadingOrders =>
      'Orders konnten nicht geladen werden. Bitte Verbindung prüfen.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String disableRelayLabel(String url) {
    return 'Relay $url deaktivieren';
  }

  @override
  String enableRelayLabel(String url) {
    return 'Relay $url aktivieren';
  }

  @override
  String get removeRelayTooltip => 'Relay entfernen';

  @override
  String get relayAddFailed => 'Relay konnte nicht hinzugefügt werden';

  @override
  String get relayRemoveFailed => 'Relay konnte nicht entfernt werden';

  @override
  String get backupRitualSecondFailureMessage =>
      'Das war erneut falsch. Bitte überprüfe und sichere deine geheimen Wörter und verifiziere dann von vorne.';

  @override
  String get cancelTradeDialogTitle => 'Trade stornieren?';

  @override
  String get cancelTradeDialogContent =>
      'Du fragst eine kooperative Stornierung an. Die Gegenpartei muss ebenfalls zustimmen, damit der Trade vollständig storniert wird.';

  @override
  String get cancelTradeDialogContentNotStarted =>
      'Der Trade hat noch nicht begonnen und wird daher sofort storniert. Die Gegenpartei muss nicht zustimmen.';

  @override
  String get cancelTradeDialogContentMaybeStarted =>
      'Hat der Trade noch nicht begonnen, wird er sofort storniert. Hat er bereits begonnen, muss die Gegenpartei ebenfalls zustimmen.';

  @override
  String get noButtonLabel => 'Nein';

  @override
  String get yesButtonLabel => 'Ja';

  @override
  String get yesCancelButtonLabel => 'Ja, abbrechen';

  @override
  String get cancelRequestSent => 'Stornierungsanfrage gesendet';

  @override
  String get cancelRequestFailed =>
      'Stornierung fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get tradeCardCancelRequestedByMeTitle => 'Stornierung angefragt';

  @override
  String get tradeCardCancelRequestedByMeMessage =>
      'Du hast die Stornierung dieses Trades angefragt. Er bleibt offen, bis die Gegenpartei ebenfalls storniert. Antwortet sie nicht, kannst du einen Streitfall eröffnen.';

  @override
  String get tradeCardCancelRequestedByPeerTitle =>
      'Die Gegenpartei möchte stornieren';

  @override
  String get tradeCardCancelRequestedByPeerMessage =>
      'Sie hat die Stornierung dieses Trades angefragt. Nimm an, um ihn ohne Geldbewegung zu beenden, oder setze den Trade fort.';

  @override
  String get tradeCancelRequestedByMeNotice =>
      'Du hast die Stornierung dieses Trades angefragt. Er bleibt offen, bis die Gegenpartei ebenfalls storniert. Antwortet sie nicht, kannst du einen Streitfall eröffnen.';

  @override
  String get tradeCancelRequestedByPeerNotice =>
      'Die Gegenpartei hat die Stornierung dieses Trades angefragt. Nimm an, um ihn ohne Geldbewegung zu beenden, oder handle weiter.';

  @override
  String get acceptCancelButton => 'Stornierung annehmen';

  @override
  String get cancelTradeDialogContentAccept =>
      'Die Gegenpartei hat die Stornierung angefragt. Wenn du jetzt stornierst, endet der Trade für beide, ohne dass Geld bewegt wird.';

  @override
  String get fiatSentFailed =>
      'Zahlung konnte nicht bestätigt werden. Bitte erneut versuchen.';

  @override
  String get releaseFailed =>
      'Freigabe fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get releasePendingLabel => 'Freigabe läuft… warte auf den Node';

  @override
  String get releaseSentNotice =>
      'Freigabe gesendet. Der Node kann bis zu einer Minute brauchen, um sie zu bestätigen.';

  @override
  String get releaseUnconfirmedNotice =>
      'Der Node hat die Freigabe noch nicht bestätigt. Wenn sich die Order nicht aktualisiert, kannst du erneut freigeben.';

  @override
  String get cancelTradeButton => 'Trade stornieren';

  @override
  String get payHoldInvoiceButton => 'Rechnung bezahlen';

  @override
  String get openDisputeButton => 'Streitfall eröffnen';

  @override
  String get releaseSatsButton => 'Sats freigeben';

  @override
  String get confirmReleaseSatsButton => 'Bestätigen und Sats freigeben';

  @override
  String get shareOrderButton => 'Order teilen';

  @override
  String get orderPillYouAreSelling => 'DU VERKAUFST';

  @override
  String get orderPillYouAreBuying => 'DU KAUFST';

  @override
  String get myOrderSellTitle => 'Deine Verkaufsorder';

  @override
  String get myOrderBuyTitle => 'Deine Kauforder';

  @override
  String get cancelOrderFailed =>
      'Stornierung fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get closeButtonLabel => 'Schließen';

  @override
  String get copyButtonLabel => 'Kopieren';

  @override
  String get orderStatusWaitingForTaker => 'Warte auf Annahme';

  @override
  String get orderStatusInProgress => 'In Bearbeitung';

  @override
  String get orderStatusExpired => 'Abgelaufen';

  @override
  String get copyOrderIdTooltip => 'Order-ID kopieren';

  @override
  String get orderNotFoundTitle => 'Order nicht gefunden';

  @override
  String get orderNotFoundMessage => 'Diese Order ist nicht mehr verfügbar.';

  @override
  String get orderCancelledSuccess => 'Order erfolgreich storniert.';

  @override
  String get aboutDocumentationTitle => 'Dokumentation';

  @override
  String get aboutMostroNodeTitle => 'Mostro-Node';

  @override
  String get aboutVersionLabel => 'Version';

  @override
  String get aboutCommitHashLabel => 'Commit-Hash';

  @override
  String get aboutLicenseLabel => 'Lizenz';

  @override
  String get aboutLicenseName => 'AGPLv3+';

  @override
  String get aboutGithubRepoName => 'MostroP2P/app';

  @override
  String get aboutCopiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get aboutLicenseDialogTitle => 'GNU Affero General Public License v3';

  @override
  String get aboutNodeLoadingText => 'Node-Informationen werden geladen…';

  @override
  String get aboutNodeUnavailable => 'Node-Informationen nicht verfügbar';

  @override
  String get aboutNodeRetry => 'Erneut versuchen';

  @override
  String get aboutLightningNetworkSection => 'Lightning-Netzwerk';

  @override
  String get aboutFiatCurrenciesLabel => 'Fiat-Währungen';

  @override
  String get aboutPriceSourceLabel => 'Quelle';

  @override
  String get aboutPriceSection => 'Preis';

  @override
  String get aboutPriceSourcesFootnote =>
      'Die Preisquellen sind die Anbieter hinter den Kursen, die der Node gerade veröffentlicht; ein ausgefallener oder aussortierter Anbieter fehlt.';

  @override
  String get aboutMostroVersionLabel => 'Mostro-Version';

  @override
  String get aboutMostroCommitLabel => 'Mostro-Commit';

  @override
  String get aboutHoldInvoiceExpLabel => 'Ablauf der Sperr-Rechnung';

  @override
  String get aboutHoldInvoiceCltvLabel => 'CLTV der Sperr-Rechnung';

  @override
  String get aboutInvoiceExpWindowLabel => 'Rechnungsablauffenster';

  @override
  String get aboutProofOfWorkLabel => 'Proof of Work';

  @override
  String get aboutMaxOrdersPerResponseLabel => 'Max. Orders/Antwort';

  @override
  String get aboutLndVersionLabel => 'LND-Version';

  @override
  String get aboutSupportedChainsLabel => 'Unterstützte Chains';

  @override
  String get aboutSupportedNetworksLabel => 'Unterstützte Netzwerke';

  @override
  String get aboutSatoshisSuffix => 'Satoshis';

  @override
  String get aboutBlocksSuffix => 'Blöcke';

  @override
  String get aboutFiatCurrenciesAll => 'Alle';

  @override
  String get aboutAntiAbuseBondSection => 'Anti-Missbrauchs-Einlage';

  @override
  String get aboutBondEnabledValue => 'Aktiviert';

  @override
  String get aboutBondDisabledValue => 'Deaktiviert';

  @override
  String get aboutBondUnsupportedValue => 'Nicht unterstützt';

  @override
  String get aboutBondStatusLabel => 'Status der Einlage';

  @override
  String get aboutBondAppliesToLabel => 'Gilt für';

  @override
  String get aboutBondAppliesToTakers => 'Annehmende Seite';

  @override
  String get aboutBondAppliesToMakers => 'Erstellende Seite';

  @override
  String get aboutBondAppliesToBoth => 'Beide Seiten';

  @override
  String get aboutBondAmountLabel => 'Höhe der Einlage';

  @override
  String get aboutBondBaseAmountLabel => 'Mindesteinlage';

  @override
  String get aboutBondNodeShareLabel => 'Anteil des Nodes beim Einzug';

  @override
  String get aboutBondSlashOnTimeoutLabel => 'Einzug bei Zeitüberschreitung';

  @override
  String get aboutBondClaimWindowLabel => 'Frist zum Einfordern';

  @override
  String aboutBondClaimWindowValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Tage',
      one: '$countString Tag',
    );
    return '$_temp0';
  }

  @override
  String get openDisputeFailed =>
      'Streitfall konnte nicht eröffnet werden. Bitte erneut versuchen.';

  @override
  String get openDisputeTitle => 'Streitfall eröffnen';

  @override
  String get openDisputeConfirmation =>
      'Möchtest du wirklich einen Streitfall eröffnen? Dies eskaliert den Trade an einen Schlichter und kann nicht rückgängig gemacht werden.';

  @override
  String get disputeAlreadyOpen =>
      'Für diesen Trade ist bereits ein Streitfall eröffnet.';

  @override
  String get tradeNotDisputable =>
      'Ein Streitfall kann erst eröffnet werden, wenn die Gelder für diesen Trade gesperrt sind.';

  @override
  String get tradeWaitingInvoiceBuyerInstruction =>
      'Sende deine Lightning-Rechnung, damit der Verkäufer die Gelder sperren kann.';

  @override
  String get tradeWaitingInvoiceSellerInstruction =>
      'Warte auf die Lightning-Rechnung des Käufers.';

  @override
  String get tradeWaitingPaymentSellerInstruction =>
      'Bezahle die Rechnung, um die Gelder zu sperren und den Trade zu starten.';

  @override
  String get tradeLoadError =>
      'Beim Laden des Trades ist ein Fehler aufgetreten.';

  @override
  String get tradeWaitingForHoldInvoice => 'Warte auf die Rechnung…';

  @override
  String get shareButtonLabel => 'Teilen';

  @override
  String get shareFailed => 'Rechnung konnte nicht geteilt werden';

  @override
  String get waitingForPaymentConfirmation => 'Warte auf Zahlungsbestätigung…';

  @override
  String get orderNoLongerActive => 'Diese Order ist nicht mehr aktiv';

  @override
  String get tradeNoLongerYours =>
      'Du bist nicht mehr an diesem Trade beteiligt';

  @override
  String get sessionTimeoutMessage =>
      'Keine Antwort erhalten; prüfe deine Verbindung und versuche es später erneut';

  @override
  String get noRelayAcceptedMessage =>
      'Kein Relay hat deine Nachricht angenommen. Prüfe deine Relays in den Einstellungen und versuche es erneut';

  @override
  String get noIdentityFoundMessage =>
      'Es ist kein Nutzer geladen. Öffne das Konto, um zu sehen, was zu tun ist.';

  @override
  String get failedToLoadSecretWordsMessage =>
      'Deine geheimen Wörter konnten auf diesem Gerät nicht gelesen werden. Schließe die App und öffne sie erneut.';

  @override
  String get privacyModesInfoTitle => 'Privatsphäre-Modi';

  @override
  String get privacyModesInfoContent =>
      'Im Reputationsmodus können andere deine erfolgreichen Trades sehen.\n\nDer vollständige Privatsphäre-Modus hält deine Aktivität völlig anonym — es wird keine Reputation aufgebaut.';

  @override
  String get failedToGenerateIdentityMessage =>
      'Der Nutzer konnte nicht generiert werden. Die Ursache findest du in den Protokollen in den Einstellungen.';

  @override
  String get pendingWipeBannerTitle =>
      'Die Daten des vorherigen Nutzers sind noch auf diesem Gerät';

  @override
  String get pendingWipeBannerBody =>
      'Beim Löschen der vorherigen Identität konnten deren Trades und Chats nicht von diesem Gerät entfernt werden. Die App versucht es erneut, sobald ein neuer Nutzer erstellt oder importiert wird.';

  @override
  String get pendingWipeBlockedMessage =>
      'Die Daten des vorherigen Nutzers konnten nicht von diesem Gerät entfernt werden, daher wurde der neue Nutzer nicht eingerichtet und dein aktueller Nutzer beibehalten. Bitte versuche es erneut.';

  @override
  String get wipeNotRecordedMessage =>
      'Der aktuelle Nutzer konnte nicht sicher entfernt werden, daher wurde nichts geändert. Bitte versuche es erneut.';

  @override
  String get identitySwapStorageUnavailableMessage =>
      'Der Speicher des Geräts ist gerade nicht verfügbar, daher wurde der aktuelle Nutzer beibehalten und nichts geändert. Starte die App neu und versuche es erneut.';

  @override
  String get identitySwapPreviousNotReloadedMessage =>
      'Der neue Nutzer wurde nicht eingerichtet, und der aktuelle Nutzer konnte nicht vollständig wiederhergestellt werden. Starte die App neu, um ihn wieder zu laden.';

  @override
  String get invalidMnemonicMessage =>
      'Ungültige geheime Wörter. Bitte überprüfe deine Wörter und versuche es erneut.';

  @override
  String get enterValidMnemonicError => 'Gib deine 12 geheimen Wörter ein.';

  @override
  String get orderBookRefreshedMessage => 'Orderbuch aktualisiert';

  @override
  String get refreshFailedMessage => 'Aktualisierung fehlgeschlagen';

  @override
  String get refreshButtonLabel => 'Aktualisieren';

  @override
  String get okButtonLabel => 'OK';

  @override
  String get moreInformationTooltip => 'Weitere Informationen';

  @override
  String get backedUpBadgeLabel => 'Gesichert';

  @override
  String get backupBannerTitle => 'Sichere deine Reputation';

  @override
  String get backupBannerSubtitle =>
      'Sichere deine 12 Wörter — es dauert 60 Sekunden.';

  @override
  String get failedToSaveBackupStatusMessage =>
      'Sicherungsstatus konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get backupRitualStep1Title =>
      'Schritt 1 von 3 · Schreibe deine Wörter auf';

  @override
  String get backupRitualStep2Title => 'Schritt 2 von 3 · Überprüfen';

  @override
  String get backupRitualStep3Title => 'Schritt 3 von 3 · Fertig';

  @override
  String get backupRitualWarningTitle => 'Schreibe sie auf Papier. ';

  @override
  String get backupRitualWarningBody =>
      'Speichere sie nicht in Fotos, Screenshots oder der Cloud — wer diese 12 Wörter hat, kann deine Reputation stehlen.';

  @override
  String get wordsHiddenOnLeaveNote =>
      'Sie werden ausgeblendet, wenn du diesen Bildschirm verlässt';

  @override
  String get wroteThemDownVerifyButton =>
      'Ich habe sie aufgeschrieben — überprüfen';

  @override
  String get tapCorrectWordsTitle => 'Tippe auf die richtigen Wörter';

  @override
  String get verifyInstructionsBody =>
      'Wir fragen 3 zufällig ab. Wenn du sie richtig hast, wissen wir, dass sie sicher aufgeschrieben sind.';

  @override
  String optionsForWordLabel(int number) {
    return 'OPTIONEN FÜR WORT #$number';
  }

  @override
  String get wrongPickMessage =>
      'Nicht ganz — überprüfe dein Papier und versuche es erneut.';

  @override
  String get allWordsCorrectMessage => 'Alle 3 Wörter richtig';

  @override
  String get reviewWordsButton => 'Wörter ansehen';

  @override
  String get accountBackedUpTitle => 'Dein Konto ist gesichert';

  @override
  String get accountBackedUpBody =>
      'Deine Reputation ist sicher. Falls du dein Telefon verlierst, stelle dein Konto mit deinen 12 Wörtern wieder her.';

  @override
  String wordNumberLabel(int number) {
    return 'Wort #$number';
  }

  @override
  String get backupTriggerBody =>
      'Deine Reputation liegt in einem Schlüssel, den nur du besitzt. Wenn du dein Telefon verlierst, verlierst du diese Reputation — ';

  @override
  String get backupTriggerBodyHighlight => 'sichere ihn in 60 Sekunden.';

  @override
  String get backupStepWriteDown => 'Schreibe deine 12 Wörter auf Papier';

  @override
  String get backupStepVerifyRandom =>
      'Wir fragen 3 zufällig zur Bestätigung ab';

  @override
  String get backupStepSecured => 'Fertig — dein Konto ist gesichert';

  @override
  String get backupNowButton => 'Jetzt sichern';

  @override
  String get backupLaterButton => 'Mache ich später';

  @override
  String get nwcConnectionFailedMessage =>
      'Verbindung fehlgeschlagen. Bitte überprüfe deine NWC-URI und versuche es erneut.';

  @override
  String get clipboardInvalidNwcUriMessage =>
      'Die Zwischenablage enthält keine gültige NWC-URI.';

  @override
  String get scanQrButtonLabel => 'QR scannen';

  @override
  String get connectButtonLabel => 'Verbinden';

  @override
  String get walletDisconnectedMessage => 'Wallet getrennt';

  @override
  String get relayLabel => 'Relay';

  @override
  String get disconnectButtonLabel => 'Trennen';

  @override
  String relaysMoreSuffix(int count) {
    return '(+$count weitere)';
  }

  @override
  String get chooseNotificationEventsSubtitle =>
      'Wähle, welche Ereignisse eine Benachrichtigung in der App anzeigen.';

  @override
  String get notifTradeUpdatesTitle => 'Trade-Updates';

  @override
  String get notifTradeUpdatesSubtitle =>
      'Statusänderungen bei deinen aktiven Trades';

  @override
  String get notifNewMessagesTitle => 'Neue Nachrichten';

  @override
  String get notifNewMessagesSubtitle => 'Nachrichten von deiner Gegenpartei';

  @override
  String get notifPaymentAlertsTitle => 'Zahlungshinweise';

  @override
  String get notifPaymentAlertsSubtitle =>
      'Bestätigungen und Fehler von Lightning-Zahlungen';

  @override
  String get notifDisputeUpdatesTitle => 'Streitfall-Updates';

  @override
  String get notifDisputeUpdatesSubtitle =>
      'Schlichter-Aktionen und Streitbeilegungen';

  @override
  String get notifAnnouncementsTitle => 'Ankündigungen';

  @override
  String get notifAnnouncementsSubtitle =>
      'Versionen, Ausfälle und Relay-Änderungen, signiert vom Mostro-Projekt';

  @override
  String get announcementsGroupSubtitle =>
      'Ankündigungen werden von den Relays gelesen und nie beantwortet: Nichts über dich wird gesendet.';

  @override
  String get announcementLevelInfo => 'Ankündigung';

  @override
  String get announcementLevelWarning => 'Hinweis';

  @override
  String get announcementLevelCritical => 'Sicherheitsupdate';

  @override
  String get announcementOpenLink => 'Link öffnen';

  @override
  String get notificationsBellCritical =>
      'Benachrichtigungen, ein ungelesenes Sicherheitsupdate';

  @override
  String get notificationsBellUpdateAvailable =>
      'Benachrichtigungen, eine neue Version der App ist verfügbar';

  @override
  String updateBannerTitle(String version) {
    return 'Neue App-Version verfügbar: $version';
  }

  @override
  String get updateBannerSubtitle => 'Tippe zum Aktualisieren.';

  @override
  String updateDialogTitle(String version) {
    return 'App auf Version $version aktualisieren';
  }

  @override
  String updateDialogBody(String installed) {
    return 'Du hast Version $installed installiert.';
  }

  @override
  String get updateOpenZapstore => 'In Zapstore öffnen';

  @override
  String get updateDownloadApk => 'APK herunterladen';

  @override
  String get updateOpenReleasePage => 'Version auf GitHub ansehen';

  @override
  String get updateNotNow => 'Nicht jetzt';

  @override
  String get updateLinkFailed => 'Der Link konnte nicht geöffnet werden.';

  @override
  String get searchCurrenciesHint => 'Währungen suchen…';

  @override
  String get noCurrenciesFoundMessage => 'Keine Währungen gefunden';

  @override
  String get shareLogsTooltip => 'Protokolle teilen';

  @override
  String get noLogsToShareTooltip => 'Keine Protokolle zum Teilen';

  @override
  String get noLogEntriesMessage => 'Keine Protokolleinträge';

  @override
  String get failedToShareLogsMessage =>
      'Protokolle konnten nicht geteilt werden';

  @override
  String get logReportShareHeading => 'Mostro-Protokollbericht';

  @override
  String get tradeFilterAll => 'Alle';

  @override
  String get tradeFilterPending => 'Ausstehend';

  @override
  String get tradeFilterWaitingInvoice => 'Warte auf Rechnung';

  @override
  String get tradeFilterWaitingPayment => 'Warte auf Zahlung';

  @override
  String get tradeFilterActive => 'Aktiv';

  @override
  String get tradeFilterFiatSent => 'Fiat gesendet';

  @override
  String get tradeFilterSuccess => 'Erfolgreich';

  @override
  String get tradeFilterCanceled => 'Storniert';

  @override
  String get tradeFilterDispute => 'Streitfall';

  @override
  String get menuTooltip => 'Menü';

  @override
  String get noTradesTitle => 'Keine Trades';

  @override
  String get noTradesSubtitle =>
      'Deine aktiven und abgeschlossenen Trades erscheinen hier.';

  @override
  String get couldNotLoadTradesMessage => 'Trades konnten nicht geladen werden';

  @override
  String get sellingBitcoin => 'Du verkaufst Bitcoin';

  @override
  String get buyingBitcoin => 'Du kaufst Bitcoin';

  @override
  String get tradeInstructionActiveBuyer =>
      'Sobald du das Geld gesendet hast, markiere es unten. Öffne nur einen Streitfall, wenn der Verkäufer nicht mehr antwortet.';

  @override
  String get tradeInstructionFiatSentBuyer =>
      'Zahlung als gesendet markiert. Warte darauf, dass der Verkäufer den Empfang bestätigt und deine Sats freigibt.';

  @override
  String get tradeInstructionActiveSeller =>
      'Kontaktiere den Käufer mit den Zahlungsanweisungen über den Chat oben.';

  @override
  String get tradeInstructionFiatSentSeller =>
      'Der Käufer hat bestätigt, die Zahlung gesendet zu haben. Sobald du den Empfang prüfst, gib die Sats frei.';

  @override
  String get tradeInstructionDisputed =>
      'Ein Schlichter wurde zugewiesen. Er wird dich über die App kontaktieren.';

  @override
  String get tradeInstructionPending =>
      'Deine Order ist veröffentlicht und wartet darauf, dass eine Gegenpartei sie annimmt. Du kannst sie jederzeit stornieren.';

  @override
  String get tradeInstructionCancelled =>
      'Dieser Trade wurde storniert. Es wurden keine Gelder ausgetauscht.';

  @override
  String get tradeInstructionInProgress => 'Trade läuft.';

  @override
  String get theAgreedAmount => 'den vereinbarten Betrag';

  @override
  String get tradeHeadlinePending =>
      'Warte darauf, dass jemand deine Order annimmt';

  @override
  String get tradeHeadlineInProgress => 'Der Trade wird vorbereitet';

  @override
  String get tradeHeadlineWaitingInvoiceBuyer =>
      'Teile eine Lightning-Rechnung, um deine Sats zu erhalten';

  @override
  String get tradeHeadlineWaitingInvoiceSeller =>
      'Warte darauf, dass der Käufer eine Rechnung teilt';

  @override
  String get tradeHeadlineWaitingPaymentBuyer =>
      'Warte darauf, dass der Verkäufer die Sats sperrt';

  @override
  String get tradeHeadlineWaitingPaymentSeller =>
      'Bezahle die Rechnung, um die Sats zu sperren';

  @override
  String tradeHeadlineActiveBuyer(String amount) {
    return 'Sende $amount an den Verkäufer';
  }

  @override
  String tradeHeadlineActiveSeller(String amount) {
    return 'Warte darauf, dass der Käufer $amount sendet';
  }

  @override
  String get tradeHeadlineFiatSentBuyer =>
      'Warte darauf, dass der Verkäufer deine Sats freigibt';

  @override
  String tradeHeadlineFiatSentSeller(String amount) {
    return 'Bestätige, dass du $amount erhalten hast';
  }

  @override
  String get tradeHeadlineDisputed => 'Streitfall läuft';

  @override
  String get tradeHeadlineCancelled => 'Order storniert';

  @override
  String get tradeHeadlineLoading => 'Trade wird geladen…';

  @override
  String get tradeTimerPendingConsequence =>
      'Bei Ablauf wird die Order aus dem Buch entfernt. Es wirkt sich nicht auf deine Reputation aus.';

  @override
  String get tradeTimerExpiryBackToBook =>
      'Bei Ablauf kehrt die Order ins Buch zurück.';

  @override
  String get tradeTimerExpiryCancelled =>
      'Bei Ablauf wird die Order storniert.';

  @override
  String get tradeTimerEscrowCancels =>
      'Ungefähre Zeit. Läuft sie ab, storniert Mostro den Trade.';

  @override
  String get tradeTimerEscrowDisputes =>
      'Ungefähre Zeit. Läuft sie ab, eröffnet Mostro einen Streitfall.';

  @override
  String get tradeTimerEscrowCancellingBuyer =>
      'Mostro storniert gleich den Trade und gibt die Sats an den Verkäufer zurück.';

  @override
  String get tradeTimerEscrowCancellingSeller =>
      'Mostro storniert gleich den Trade. Deine Sats bleiben in deiner Wallet.';

  @override
  String get tradeTimerEscrowDisputing =>
      'Gleich wird ein Streitfall eröffnet.';

  @override
  String get tradeStepOrderTaken => 'Order angenommen';

  @override
  String get tradeStepWaitingTaker => 'Warte auf Annahme';

  @override
  String get tradeStepInvoiceBuyer => 'Der Verkäufer sperrt die Sats';

  @override
  String get tradeStepInvoiceSeller => 'Du sperrst die Sats';

  @override
  String get tradeStepFiatBuyer => 'Du sendest die Zahlung';

  @override
  String get tradeStepFiatSeller => 'Der Käufer sendet die Zahlung';

  @override
  String get tradeStepReleaseBuyer => 'Der Verkäufer gibt deine Sats frei';

  @override
  String get tradeStepReleaseSeller => 'Du bestätigst und gibst die Sats frei';

  @override
  String get tradeStepPayoutBuyer => 'Mostro sendet dir deine Sats';

  @override
  String get tradeStepRate => 'Trade bewerten';

  @override
  String tradeCreatedAtLabel(String date) {
    return 'erstellt $date';
  }

  @override
  String stepIndicator(int current, int total) {
    return 'SCHRITT $current VON $total';
  }

  @override
  String get addLightningInvoiceButton => 'Lightning-Rechnung hinzufügen';

  @override
  String get viewDisputeButton => 'Streitfall ansehen';

  @override
  String get yourTradeTimelineTitle => 'DEIN TRADE';

  @override
  String get messageSendFailed =>
      'Nachricht konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get invalidTradeId => 'Ungültige Trade-ID';

  @override
  String get selectForDetailsHint => 'Wähle ℹ oder 👤\nfür Details';

  @override
  String noMessagesYet(String handle) {
    return 'Noch keine Nachrichten.\nSag $handle hallo!';
  }

  @override
  String get exchangeInfoTooltip => 'Trade-Info';

  @override
  String get userInfoTooltip => 'Benutzer-Info';

  @override
  String chattingWith(String handle) {
    return 'Du chattest mit $handle';
  }

  @override
  String get unknownPeerHandle => 'Unbekannt';

  @override
  String get messagesTab => 'Nachrichten';

  @override
  String get disputesTab => 'Streitfälle';

  @override
  String get tradeInformationTitle => 'Trade-Informationen';

  @override
  String get orderIdLabel => 'Order-ID';

  @override
  String get fiatAmountLabel => 'Fiat-Betrag';

  @override
  String get satsAmountLabel => 'Sats-Betrag';

  @override
  String get peerReputationUnavailable =>
      'Die Reputation dieses Nutzers ist nicht verfügbar';

  @override
  String get statusLabel => 'Status';

  @override
  String get paymentMethodLabel => 'Zahlungsmethode';

  @override
  String get createdLabel => 'Erstellt';

  @override
  String get userInformationTitle => 'Benutzerinformationen';

  @override
  String get fileTypeVideo => 'Video';

  @override
  String get fileTypeImage => 'Bild';

  @override
  String get fileTypeArchive => 'Archiv';

  @override
  String get fileTypeFile => 'Datei';

  @override
  String buyingSatsAmount(String sats) {
    return 'Du kaufst $sats Sats';
  }

  @override
  String sellingSatsAmount(String sats) {
    return 'Du verkaufst $sats Sats';
  }

  @override
  String get viewOrderLink => 'Order ansehen';

  @override
  String timeLeftLabel(String time) {
    return '$time übrig';
  }

  @override
  String get invoiceNoLongerExpected =>
      'Diese Order wartet nicht mehr auf eine Rechnung. Status wird aktualisiert…';

  @override
  String get invoicePayoutInFlight =>
      'Der Node bezahlt noch deine vorherige Rechnung. Schlägt diese Zahlung fehl, fragt er dich nach einer neuen.';

  @override
  String get invoiceAwaitingNode =>
      'Gesendet. Der Node hat noch nicht geantwortet – du wirst zum Trade weitergeleitet, sobald er es tut.';

  @override
  String get invoiceAwaitingNodeLong =>
      'Der Node antwortet immer noch nicht. Wenn der Trade nicht weitergeht, sende sie erneut.';

  @override
  String get invoiceSubmitInFlight =>
      'Für diese Order wird bereits eine Rechnung gesendet. Warte auf die Antwort.';

  @override
  String get waitingForTradeAmount =>
      'Warte auf den Trade-Betrag — bitte versuche es gleich noch einmal.';

  @override
  String get fetchingTradeAmount => 'Trade-Betrag wird abgerufen…';

  @override
  String get enterInvoiceManually => 'Rechnung manuell eingeben';

  @override
  String get rangeAmountTakeAction => 'Order annehmen';

  @override
  String orderAmountOutOfRange(int min, int max) {
    return 'Der Betrag muss für diesen Mostro-Node zwischen $min und $max Sats liegen';
  }

  @override
  String orderCurrencyNotAccepted(String currency) {
    return 'Dieser Mostro-Node akzeptiert $currency nicht. Wähle eine andere Währung';
  }

  @override
  String orderAmountOutOfRangeFiat(int min, int max, String currency) {
    return 'Der Betrag muss für diesen Mostro-Node zwischen $min und $max $currency liegen';
  }

  @override
  String get priceTypeMarket => 'Markt';

  @override
  String get priceTypeFixed => 'Fest';

  @override
  String get priceTypeInfoTooltip => 'Info zum Preistyp';

  @override
  String get premiumSectionLabel => 'Aufschlag';

  @override
  String get fixedPriceRangeNotAvailable =>
      'Festpreis ist für Orders mit Betragsbereich nicht verfügbar. Deaktiviere den Bereich, um einen Festpreis zu verwenden.';

  @override
  String get priceTypesDialogTitle => 'Preistypen';

  @override
  String get priceTypesDialogContent =>
      'Marktpreis: Deine Order folgt dem Marktkurs, mit dem Aufschlag oder Abschlag, den du festlegst.\n\nFestpreis: Du legst den genauen Sats-Betrag fest; er folgt nicht dem Markt.';

  @override
  String get newOrderTitle => 'Neue Order';

  @override
  String get amountSectionSell => 'Wie viel du erhältst';

  @override
  String get amountSectionBuy => 'Wie viel du zahlst';

  @override
  String get amountModeSingle => 'Einzeln';

  @override
  String get amountModeRange => 'Bereich';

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
      other: '$countString ausgewählt',
      one: '1 ausgewählt',
      zero: 'keine ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodAdd => 'Hinzufügen';

  @override
  String get paymentMethodSearchHint => 'Methoden suchen';

  @override
  String get customPaymentMethodLabel => 'Eigene Zahlungsmethode';

  @override
  String get priceSectionTitle => 'Preis';

  @override
  String premiumSellAbove(String premium) {
    return 'Du verkaufst $premium% über dem Marktpreis';
  }

  @override
  String premiumSellBelow(String premium) {
    return 'Du verkaufst $premium% unter dem Markt';
  }

  @override
  String premiumBuyBelow(String premium) {
    return 'Du zahlst $premium% weniger als der Markt';
  }

  @override
  String premiumBuyAbove(String premium) {
    return 'Du zahlst $premium% mehr';
  }

  @override
  String get premiumExactMarket => 'Exakter Marktpreis';

  @override
  String get fixedPriceNote =>
      'Bei Festpreis folgt die Order nicht dem Markt: der Sats-Betrag bleibt genau so, wie du ihn eingibst.';

  @override
  String get fixedSatsLabelSell => 'Sats, die du verkaufst';

  @override
  String get fixedSatsLabelBuy => 'Sats, die du kaufst';

  @override
  String get previewHintNoAmount =>
      'Gib einen Betrag ein und du siehst hier, wie die Order aussieht.';

  @override
  String previewSellMarket(String amount, String premium, String active) {
    return 'Du verkaufst BTC für $amount zum Marktpreis $premium$active';
  }

  @override
  String previewSellMarketExact(String amount, String active) {
    return 'Du verkaufst BTC für $amount zum Marktpreis$active';
  }

  @override
  String previewBuyMarket(String amount, String premium, String active) {
    return 'Du kaufst BTC für $amount zum Marktpreis $premium$active';
  }

  @override
  String previewBuyMarketExact(String amount, String active) {
    return 'Du kaufst BTC für $amount zum Marktpreis$active';
  }

  @override
  String previewSellFixed(String sats, String amount, String active) {
    return 'Du verkaufst $sats für $amount zum Festpreis$active';
  }

  @override
  String previewBuyFixed(String sats, String amount, String active) {
    return 'Du kaufst $sats für $amount zum Festpreis$active';
  }

  @override
  String previewActiveSuffix(String hours) {
    return ' · $hours aktiv';
  }

  @override
  String get publishOrder => 'Order veröffentlichen';

  @override
  String removePaymentMethod(String method) {
    return '$method entfernen';
  }

  @override
  String get satsUnitLabel => 'Sats';

  @override
  String satsAmount(String amount) {
    return '$amount Sats';
  }

  @override
  String durationHours(int hours) {
    return '$hours h';
  }

  @override
  String get paymentMethodsLabel => 'Zahlungsmethoden';

  @override
  String get customPaymentMethodHint => 'Eigene Zahlungsmethode…';

  @override
  String amountRangeError(String min, String max) {
    return 'Der Betrag muss zwischen $min und $max liegen';
  }

  @override
  String get enterAmountTitle => 'Betrag eingeben';

  @override
  String minMaxRangeLabel(String min, String max, String currency) {
    return 'Min: $min – Max: $max $currency';
  }

  @override
  String get ratingFailed =>
      'Bewertung fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get submitUppercaseButton => 'ABSENDEN';

  @override
  String selectStarTooltip(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Sterne auswählen',
      one: '1 Stern auswählen',
    );
    return '$_temp0';
  }

  @override
  String get disputeDetailsTitle => 'Streitfall-Details';

  @override
  String get disputeIdLabel => 'Streitfall-ID';

  @override
  String disputeReasonLabel(String reason) {
    return 'Grund: $reason';
  }

  @override
  String get solverLabel => 'Schlichter';

  @override
  String get serberoLabel => 'Serbero';

  @override
  String get disputeSerberoAssigned =>
      'Serbero, ein automatischer Assistent, hilft bei deinem Streitfall. Er stellt dir hier ein paar Fragen und übergibt den Fall bei Bedarf an einen Menschen.';

  @override
  String get disputeSolverTookOver =>
      'Ein Schlichter hat deinen Streitfall übernommen.';

  @override
  String get disputeScreenTitle => 'Streitfall';

  @override
  String get filtersDialogTitle => 'Filter';

  @override
  String get resetButton => 'Zurücksetzen';

  @override
  String get currencyLabel => 'Währung';

  @override
  String get ratingLabel => 'Bewertung';

  @override
  String get applyButton => 'Anwenden';

  @override
  String get successLabel => 'Erfolg';

  @override
  String get copyButton => 'Kopieren';

  @override
  String get shareButton => 'Teilen';

  @override
  String sendSatsToAddress(String sats) {
    return 'Sende $sats Sats an:';
  }

  @override
  String get changeButton => 'Ändern';

  @override
  String get unableToOpenNotification =>
      'Benachrichtigungsdetails können nicht geöffnet werden.';

  @override
  String get reasonBestPremium => 'Bester Aufschlag';

  @override
  String get reasonMostReputable => 'Am angesehensten';

  @override
  String get marketPriceCaption => 'Marktpreis';

  @override
  String get sortNewest => 'Neueste';

  @override
  String ordersCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Orders',
      one: '1 Order',
    );
    return '$_temp0';
  }

  @override
  String get sortBestPremium => 'Bester Aufschlag';

  @override
  String get sortBestReputation => 'Beste Reputation';

  @override
  String get sortSheetTitle => 'Sortieren nach';

  @override
  String get orderCardPremiumCaption => 'Aufschlag';

  @override
  String get orderCardPriceCaption => 'Preis';

  @override
  String orderFixedAmount(String sats) {
    return 'Fester Betrag · für $sats';
  }

  @override
  String get reputationNew => 'Neu';

  @override
  String get bottomNavBook => 'Orderbuch';

  @override
  String get bottomNavTrades => 'Trades';

  @override
  String get fabDismissHint => 'Zum Schließen außerhalb tippen';

  @override
  String get addOrderFabLabel => 'Order erstellen';

  @override
  String get ordersEmptyHint =>
      'Neue Orders erscheinen hier, sobald sie veröffentlicht werden.';

  @override
  String get ordersEmptyFilteredHint =>
      'Keine Orders entsprechen deinen Filtern.';

  @override
  String get clearFiltersButton => 'Filter entfernen';

  @override
  String get hideEarlierEvents => 'Frühere Ereignisse ausblenden';

  @override
  String viewEarlierEvents(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString frühere Ereignisse anzeigen',
      one: '1 früheres Ereignis anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get goToTrade => 'Zum Trade';

  @override
  String get disputeWord => 'Streitfall';

  @override
  String get tradeWord => 'Trade';

  @override
  String get notifSectionRecent => 'Neueste';

  @override
  String notificationDeletedSnack(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Benachrichtigungen gelöscht',
      one: 'Benachrichtigung gelöscht',
    );
    return '$_temp0';
  }

  @override
  String get notificationDeletedUndo => 'Rückgängig';

  @override
  String get payingStatus => 'Zahlung läuft…';

  @override
  String get payWithWalletButton => 'Mit Wallet bezahlen';

  @override
  String get nwcPayFailedInsufficientBalance =>
      'Deine Wallet konnte nicht bezahlen: Guthaben reicht nicht. Bezahle diese Rechnung mit einer anderen Wallet oder storniere den Trade.';

  @override
  String get nwcPayFailedQuotaExceeded =>
      'Deine Wallet konnte nicht bezahlen: Das Ausgabelimit dieser Verbindung ist aufgebraucht. Bezahle diese Rechnung mit einer anderen Wallet oder storniere den Trade.';

  @override
  String get nwcPayFailedRestricted =>
      'Deine Wallet hat diese Zahlung abgelehnt: Die Verbindung darf sie nicht ausführen. Bezahle diese Rechnung mit einer anderen Wallet oder storniere den Trade.';

  @override
  String get nwcPayFailedPaymentFailed =>
      'Deine Wallet hat versucht zu bezahlen, aber die Zahlung ist fehlgeschlagen. Bezahle diese Rechnung mit einer anderen Wallet oder storniere den Trade.';

  @override
  String get nwcPayFailedTimeout =>
      'Deine Wallet hat nicht rechtzeitig geantwortet. Prüfe die Zahlung dort, bevor du diese Rechnung mit einer anderen Wallet bezahlst, oder storniere den Trade.';

  @override
  String get nwcPayFailedOther =>
      'Deine Wallet hat diese Zahlung nicht bestätigt. Prüfe sie dort, bevor du diese Rechnung mit einer anderen Wallet bezahlst, oder storniere den Trade.';

  @override
  String get generatingInvoiceNwc => 'Rechnung wird über NWC erstellt…';

  @override
  String get unableToGenerateInvoice =>
      'Rechnung konnte nicht automatisch erstellt werden';

  @override
  String get avatarIconLabel => 'Avatar-Symbol';

  @override
  String get disputeDescResolvedBuyerFavour =>
      'Streitfall zugunsten des Käufers entschieden';

  @override
  String get disputeDescResolvedYourFavour =>
      'Streitfall zu deinen Gunsten entschieden';

  @override
  String get disputeDescResolvedSellerFavour =>
      'Streitfall zugunsten des Verkäufers entschieden';

  @override
  String get disputeDescCooperativeCancel => 'Order kooperativ storniert';

  @override
  String get disputeDescResolved => 'Streitfall gelöst';

  @override
  String get disputeDescYouOpened => 'Du hast diesen Streitfall eröffnet';

  @override
  String get disputeDescCounterpartOpened =>
      'Die Gegenpartei hat diesen Streitfall eröffnet';

  @override
  String get notificationsBellNoUnread =>
      'Benachrichtigungen, keine ungelesenen Benachrichtigungen';

  @override
  String get notificationsBellBackupActive =>
      'Benachrichtigungen, Backup-Erinnerung aktiv';

  @override
  String notificationsBellUnread(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Benachrichtigungen, $countString ungelesen',
      one: 'Benachrichtigungen, 1 ungelesen',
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
      other: '$countString neu',
      one: '1 neu',
    );
    return '$_temp0';
  }

  @override
  String get bondSlashedViewPolicy => 'Richtlinie ansehen';

  @override
  String get bondSlashedViewTrade => 'Trade ansehen';

  @override
  String bondSlashedTradeNoticeDispute(String sats) {
    return 'Der Node hat deine Einlage von $sats Sats in diesem Streitfall eingezogen.';
  }

  @override
  String bondSlashedTradeNoticeTimeout(String sats) {
    return 'Der Node hat deine Einlage von $sats Sats eingezogen, weil ein Schritt abgelaufen ist.';
  }

  @override
  String get bondSlashedTitle => 'Einlage eingezogen';

  @override
  String bondSlashedMessageTimeout(String amount, String orderId) {
    return 'Deine Anti-Missbrauchs-Einlage von $amount Sats für Order $orderId wurde nach einer Zeitüberschreitung im Wartezustand eingezogen. Der Status deiner Order bleibt unverändert.';
  }

  @override
  String bondSlashedMessageDispute(String amount, String orderId) {
    return 'Deine Anti-Missbrauchs-Einlage von $amount Sats für Order $orderId wurde nach der Beilegung eines Streitfalls eingezogen. Der Status deiner Order bleibt unverändert.';
  }

  @override
  String get bondSlashedCauseTimeout => 'Zeitüberschreitung im Wartezustand';

  @override
  String get bondSlashedCauseDispute => 'Streitbeilegung';

  @override
  String get bondSlashedDetailOrder => 'Order';

  @override
  String get bondSlashedDetailAmount => 'Höhe der Einlage';

  @override
  String get bondSlashedDetailCause => 'Grund';

  @override
  String get bondSlashedDetailFiat => 'Fiat';

  @override
  String get bondSlashedDetailPaymentMethod => 'Zahlungsmethode';

  @override
  String aboutDaysValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Tage',
      one: '$countString Tag',
    );
    return '$_temp0';
  }

  @override
  String get aboutCashuEscrowSection => 'Cashu-Treuhand';

  @override
  String get aboutCashuMintUrlLabel => 'Mint';

  @override
  String get aboutCashuLocktimeLabel => 'Treuhand-Sperrfrist';

  @override
  String get aboutCashuSettlementMarginLabel => 'Abwicklungspuffer';

  @override
  String get escrowModeLightning => 'Lightning';

  @override
  String get escrowModeCashu => 'Cashu';

  @override
  String get escrowModeUnknown => 'Nicht angegeben';

  @override
  String get settingsEscrowOverrideTitle => 'Treuhand-Backend (Entwicklung)';

  @override
  String get settingsEscrowOverrideSubtitle =>
      'Cashu gegen einen Node testen, der es noch nicht angibt. Nur in Debug-Builds.';

  @override
  String get settingsForceCashuLabel => 'Cashu-Treuhand erzwingen';

  @override
  String get settingsCashuMintOverrideLabel => 'Abweichende Mint-URL';

  @override
  String get settingsCashuMintOverrideApply => 'Übernehmen';

  @override
  String get settingsCashuMintOverrideInvalid =>
      'Das ist keine gültige Mint-URL. Verwende http oder https mit einem Host.';

  @override
  String settingsEscrowEffectiveMode(String mode) {
    return 'Effektives Backend: $mode';
  }

  @override
  String settingsEscrowEffectiveMint(String mint) {
    return 'Effektive Mint: $mint';
  }

  @override
  String get settingsEscrowCashuUnavailable =>
      'Cashu funktioniert ohne Mint nicht – unten eine festlegen.';

  @override
  String get tradeStatusPayoutPending => 'Auszahlung ausstehend';

  @override
  String get tradeHeadlinePayoutPending => 'Warten auf deine Sats';

  @override
  String get tradeInstructionPayoutPending =>
      'Der Verkäufer hat deine Sats freigegeben und Mostro sendet sie dir. Schlägt die Zahlung fehl, kannst du eine neue Lightning-Rechnung hinzufügen.';

  @override
  String get tradeScreenTitle => 'Dein Trade';

  @override
  String get tradeChipWaiting => 'WARTEN';

  @override
  String get tradeChipActive => 'AKTIV';

  @override
  String get tradeChipYourTurn => 'DU BIST DRAN';

  @override
  String get tradeChipDispute => 'STREITFALL';

  @override
  String get tradeChatLockedNote =>
      'Noch kein Chat: Bis der Trade aktiv ist, weiß keine Seite, wer die andere ist.';

  @override
  String get tradeChatEncrypted => 'Ende-zu-Ende-verschlüsselt';

  @override
  String get tradeChatClosed => 'Unterhaltung beendet · Nachrichten ansehen';

  @override
  String get tradeChatWithBuyer => 'Mit dem Käufer chatten';

  @override
  String get tradeChatWithSeller => 'Mit dem Verkäufer chatten';

  @override
  String get tradeChatWithCounterpart => 'Mit deiner Gegenpartei chatten';

  @override
  String tradeChatNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neue Nachrichten',
      one: '1 neue Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get tradeChatOpen => 'Öffnen';

  @override
  String get tradeChatClosedAnnouncement =>
      'Die Unterhaltung ist beendet. Du kannst ihre Nachrichten weiterhin lesen';

  @override
  String get tradeBodyWaitingPaymentBuyer =>
      'Der Verkäufer sperrt gerade die Sats. Sobald sie gesperrt sind, bist du mit der Zahlung dran.';

  @override
  String tradeBodyActiveSeller(String method) {
    return 'Teile deine $method-Daten im Chat oben.';
  }

  @override
  String tradeBodyActiveBuyer(String method) {
    return 'Per $method, mit den Daten aus dem Chat. Sobald du gezahlt hast, bestätige es unten.';
  }

  @override
  String tradeBodyFiatSentSeller(String method) {
    return 'Der Käufer hat die Zahlung als gesendet markiert. Prüfe dein $method-Konto, bevor du freigibst.';
  }

  @override
  String tradeBodyActiveBuyerStablecoin(String method) {
    return 'Sende es über $method an die Adresse aus dem Chat: In einem anderen Netzwerk kann es verloren gehen. Füge danach die Transaktions-ID in den Chat ein (sie ist dein Nachweis im Streitfall) und bestätige es unten.';
  }

  @override
  String tradeBodyActiveSellerStablecoin(String method) {
    return 'Teile deine $method-Adresse im Chat oben.';
  }

  @override
  String tradeBodyFiatSentSellerStablecoin(String method) {
    return 'Der Käufer hat die Zahlung als gesendet markiert. Prüfe vor der Freigabe anhand der Transaktions-ID aus dem Chat, ob sie auf deiner $method-Adresse angekommen ist.';
  }

  @override
  String tradeBodyActiveBuyerBtcPegged(String method) {
    return 'Sende es über $method an die Adresse aus dem Chat, mit einer Gebühr, die für eine baldige Bestätigung reicht: Der Verkäufer gibt erst nach der Bestätigung frei. Füge danach die Transaktions-ID in den Chat ein (sie ist dein Nachweis im Streitfall) und bestätige es unten.';
  }

  @override
  String tradeBodyActiveBuyerLiquid(String method) {
    return 'Sende es über $method an die Adresse aus dem Chat. Füge danach den entblindeten Transaktionslink in den Chat ein: Liquid verbirgt den Betrag, und der Link zeigt ihn dem Verkäufer und im Streitfall dem Schlichter. Bestätige es unten.';
  }

  @override
  String tradeBodyFiatSentSellerBtcPegged(String method) {
    return 'Der Käufer hat die Zahlung als gesendet markiert. Gib erst frei, wenn sie auf $method bestätigt ist: Prüfe sie anhand der Transaktions-ID aus dem Chat.';
  }

  @override
  String tradeBodyFiatSentSellerLiquid(String method) {
    return 'Der Käufer hat die Zahlung als gesendet markiert. Gib erst frei, wenn sie auf $method bestätigt ist: Prüfe den Betrag anhand des entblindeten Links aus dem Chat.';
  }

  @override
  String get tradeReleaseIrreversible =>
      'Das Freigeben der Sats lässt sich nicht rückgängig machen.';

  @override
  String get tradeTimerYouHave => 'Du hast noch';

  @override
  String get tradeTimerTheyHave => 'Gegenpartei hat noch';

  @override
  String get tradeTimerOrderHas => 'Verbleibend';

  @override
  String get tradeRoleBuyer => 'Käufer';

  @override
  String get tradeRoleSeller => 'Verkäufer';

  @override
  String get tradeFiatSentAction => 'Ich habe bezahlt';

  @override
  String get tradeCloseAction => 'Schließen';

  @override
  String get tradeSendRatingAction => 'Bewertung senden';

  @override
  String get tradeCompletedTitle => 'Trade abgeschlossen';

  @override
  String tradeRatedCounterpart(String alias, String score) {
    return 'Du hast $alias mit $score bewertet';
  }

  @override
  String get tradeIdLabel => 'ID';

  @override
  String tradeCreatedTodayLabel(String time) {
    return 'erstellt heute $time';
  }

  @override
  String get releaseSheetTitle => 'Sats freigeben?';

  @override
  String get releaseSheetBody =>
      'Das lässt sich nicht rückgängig machen. Gib nur frei, wenn das Geld bereits auf deinem Konto ist.';

  @override
  String get releaseSheetConfirm => 'Ja, freigeben';

  @override
  String get releaseSheetBack => 'Zurück';

  @override
  String get orderSideChipSell => 'Du verkaufst BTC';

  @override
  String get orderSideChipBuy => 'Du kaufst BTC';

  @override
  String orderDetailMarketPremium(String premium) {
    return 'Marktpreis · $premium Aufschlag';
  }

  @override
  String myOrderWaitingNote(String ago) {
    return 'Veröffentlicht $ago. Wir sagen dir Bescheid, sobald jemand sie annimmt: Du kannst diesen Bildschirm schließen.';
  }

  @override
  String get orderStatusTakenWaitingInvoice =>
      'Angenommen · warte auf Rechnung';

  @override
  String get orderStatusTakenWaitingPayment => 'Angenommen · warte auf Zahlung';

  @override
  String get orderDetailCreatedLabel => 'Erstellt';

  @override
  String get orderDetailIdLabel => 'ID';

  @override
  String paymentMethodsMore(String first, int count) {
    return '$first +$count';
  }

  @override
  String get paymentMethodsSheetTitle => 'Zahlungsmethoden';

  @override
  String get cancelOrderSheetTitle => 'Order stornieren?';

  @override
  String get cancelOrderSheetBody =>
      'Sie wird aus dem Orderbuch entfernt; das lässt sich nicht rückgängig machen.';

  @override
  String get goBackButtonLabel => 'Zurück';

  @override
  String get takeOrderYouPay => 'Du zahlst';

  @override
  String get takeOrderYouReceive => 'Du erhältst';

  @override
  String get takeOrderYouSend => 'Du sendest';

  @override
  String takeOrderSatsFrom(String sats) {
    return 'ab $sats';
  }

  @override
  String takeOrderMarketFooter(String premium) {
    return 'Marktpreis · $premium Aufschlag. Der endgültige Betrag wird beim Annehmen festgelegt.';
  }

  @override
  String takeOrderFixedFooterSeller(String sats) {
    return 'Fester Betrag · der Verkäufer verlangt $sats';
  }

  @override
  String takeOrderFixedFooterBuyer(String sats) {
    return 'Fester Betrag · der Käufer bietet $sats';
  }

  @override
  String get counterpartySeller => 'Verkäufer';

  @override
  String get counterpartyBuyer => 'Käufer';

  @override
  String get takeOrderPayWithLabel => 'Du zahlst mit';

  @override
  String get takeOrderPaidWithLabel => 'Du wirst bezahlt mit';

  @override
  String get takeOrderPublishedLabel => 'Veröffentlicht';

  @override
  String get takeOrderNoteBuyer =>
      'Wenn du sie annimmst, sperrt der Verkäufer die Sats in Mostro. Du zahlst erst, wenn sie gesperrt sind.';

  @override
  String get takeOrderNoteSeller =>
      'Wenn du sie annimmst, sperrst du die Sats in Mostro. Der Käufer zahlt danach.';

  @override
  String get takeOrderButton => 'Order annehmen';

  @override
  String get takeOrderTaking => 'Wird angenommen…';

  @override
  String get takeOrderUnavailable => 'Nicht mehr verfügbar';

  @override
  String get takeOrderFailed =>
      'Die Order konnte nicht angenommen werden. Bitte versuche es erneut.';

  @override
  String get takeOrderClosed => 'Geschlossen';

  @override
  String get easterEggWhitepaper =>
      '31. Oktober 2008: neun Seiten, niemandes Erlaubnis. Frohes Halloween.';

  @override
  String get easterEggGenesis =>
      'The Times 03/Jan/2009 Chancellor on brink of second bailout for banks';

  @override
  String get easterEggPizzaDay =>
      '22. Mai 2010: 10.000 BTC für zwei Pizzen. Hoffentlich haben sie geschmeckt.';

  @override
  String get easterEggAdvent =>
      'Der Baum steht und das Orderbuch bleibt offen. Weihnachten ist nicht mehr weit!';

  @override
  String get easterEggChristmas =>
      'Frohe Weihnachten! Von Peer zu Peer, von Mostro für dich.';

  @override
  String get easterEggChristmastide =>
      'Frohe Feiertage! Zwischen Weihnachten und Neujahr bleibt das Orderbuch offen.';

  @override
  String get easterEggNewYear =>
      'Frohes neues Jahr! Ein weiteres Jahr Handel, ohne jemanden um Erlaubnis zu fragen.';

  @override
  String get settingsGroupApp => 'Anwendung';

  @override
  String get settingsGroupPayments => 'Zahlungen';

  @override
  String get settingsGroupNetwork => 'Netzwerk';

  @override
  String get settingsGroupHelp => 'Hilfe';

  @override
  String get fiatCurrencySettingTitle => 'Fiat-Währung';

  @override
  String notificationsEnabledOfTotal(int count, int total) {
    return '$count von $total';
  }

  @override
  String get notificationsAllOff => 'Aus';

  @override
  String get lightningAddressUnset => 'Nicht eingerichtet';

  @override
  String get nwcWalletNotConnected => 'Nicht verbunden';

  @override
  String relaysConnectedOfTotal(int connected, int total) {
    return '$connected von $total verbunden';
  }

  @override
  String get relaysSummaryHealthy =>
      'Du empfängst Orders und Nachrichten wie gewohnt';

  @override
  String get relaysSummaryAtRisk =>
      'Du siehst möglicherweise keine neuen Orders mehr';

  @override
  String get relayStatusConnected => 'Verbunden';

  @override
  String get relayStatusOffline => 'Keine Verbindung';

  @override
  String get addRelayButtonLabel => 'Relay hinzufügen';

  @override
  String get relaysFootnote =>
      'Relays übertragen deine Orders und Nachrichten. Mit weniger als zwei verbundenen siehst du möglicherweise keine neuen Orders mehr.';

  @override
  String get lastRelayBlockedMessage =>
      'Lass mindestens ein Relay aktiv: Ohne Relays kannst du keine Orders sehen oder veröffentlichen.';

  @override
  String get nwcExplainerTitle => 'Wallet verbinden';

  @override
  String get nwcExplainerSubtitle => 'Mit Nostr Wallet Connect';

  @override
  String get nwcExplainerBody =>
      'Mostro zieht und zahlt die Rechnungen deiner Trades aus dieser Wallet, sodass du keine Rechnung mehr von Hand kopieren musst.';

  @override
  String get nwcUriFieldLabel => 'Verbindungs-URI';

  @override
  String get nwcUriPlaceholder => 'nostr+walletconnect://…';

  @override
  String get nwcStorageFootnote =>
      'Die URI wird nur auf diesem Gerät gespeichert und nie auf Nostr veröffentlicht.';

  @override
  String get walletConnectedMessage => 'Wallet verbunden';

  @override
  String get nwcConnectedStatus => 'Verbunden';

  @override
  String nwcBalanceSats(String sats) {
    return '$sats Sats';
  }

  @override
  String get notificationsSystemDenied =>
      'Benachrichtigungen sind in den Systemeinstellungen deaktiviert.';

  @override
  String get openSystemSettingsAction => 'Einstellungen öffnen';

  @override
  String get notificationsPermissionNotAsked =>
      'Dieser Browser darf noch keine Benachrichtigungen anzeigen.';

  @override
  String get allowNotificationsAction => 'Benachrichtigungen erlauben';

  @override
  String get notificationsPrivacyFootnote =>
      'Benachrichtigungen enthalten keine Beträge und keine Gegenparteien. Ein Push läuft über die Server von Google oder Apple und sagt nur, dass es etwas zu sehen gibt.';

  @override
  String get pushMasterToggleTitle => 'Push-Benachrichtigungen';

  @override
  String get pushMasterToggleSubtitle =>
      'Weckt die App, wenn ein Trade-Update oder eine Nachricht eintrifft. Die Benachrichtigung selbst enthält nichts.';

  @override
  String get pushWebStopsWithTab =>
      'Endet 30 bis 48 h, nachdem Mostro zuletzt in diesem Tab lief';

  @override
  String get pushStatusOff => 'Aus – nichts ist beim Push-Server registriert';

  @override
  String pushStatusCleanupPending(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Aus — $countString Push-Registrierungen müssen noch entfernt werden',
      one: 'Aus — 1 Push-Registrierung muss noch entfernt werden',
    );
    return '$_temp0';
  }

  @override
  String get pushStatusNoToken => 'Warten auf das Push-Token dieses Geräts';

  @override
  String get pushStatusIdle => 'An – keine offenen Trades zu registrieren';

  @override
  String pushStatusRegistered(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Für $countString Trades registriert',
      one: 'Für 1 Trade registriert',
    );
    return '$_temp0';
  }

  @override
  String pushStatusLastRegistered(String ago) {
    return 'Letzte Registrierung: $ago';
  }

  @override
  String get pushStatusUnreachable =>
      'Push-Server nicht erreichbar – neuer Versuch läuft';

  @override
  String get pushStatusNodeRefused =>
      'Dieser Mostro-Node wird vom Push-Server nicht akzeptiert';

  @override
  String get pushStatusRateLimited =>
      'Push-Anfragelimit erreicht – gleich neuer Versuch';

  @override
  String get pushUnsupportedPlatform =>
      'Push-Benachrichtigungen sind auf dieser Plattform nicht verfügbar';

  @override
  String get pushToggleSaveFailed =>
      'Push-Benachrichtigungen konnten nicht geändert werden';

  @override
  String get pushNewMessageBody => 'Du hast eine neue Nachricht';

  @override
  String get notificationPrefSaveFailed =>
      'Einstellung konnte nicht gespeichert werden';

  @override
  String get logsScreenTitle => 'Protokolle';

  @override
  String get logFilterAll => 'Alle';

  @override
  String get logFilterRelays => 'Relays';

  @override
  String get logFilterOrders => 'Orders';

  @override
  String get logFilterPayments => 'Zahlungen';

  @override
  String get verboseLoggingTitle => 'Ausführliches Protokoll';

  @override
  String get verboseLoggingSubtitle => 'Mehr Detail, mehr Verbrauch';

  @override
  String get newLogsChipLabel => 'Neue Einträge';

  @override
  String get noLogsForFilter => 'Keine Einträge für diesen Filter';

  @override
  String get aboutAppSection => 'Anwendung';

  @override
  String get aboutSourceCodeLabel => 'Quellcode';

  @override
  String get aboutUserGuideLabel => 'Benutzerhandbuch';

  @override
  String get aboutTechnicalDocsLabel => 'Technische Dokumentation';

  @override
  String get aboutLanguageSpanish => 'Spanisch';

  @override
  String get aboutLanguageEnglish => 'Englisch';

  @override
  String get aboutConnectedNodeTitle => 'Verbundener Node';

  @override
  String get aboutMinOrderCell => 'Min. Order';

  @override
  String get aboutMaxOrderCell => 'Max. Order';

  @override
  String get aboutFeeCell => 'Gebühr';

  @override
  String aboutFeeValue(String value) {
    return '$value %';
  }

  @override
  String get aboutNodeDepositNone => 'Nein';

  @override
  String aboutNodeDepositFloor(String amount) {
    return 'mind. $amount Sats';
  }

  @override
  String get aboutDepositCell => 'Einlage';

  @override
  String get aboutCurrenciesCell => 'Währungen';

  @override
  String get aboutOrderExpiryCell => 'Ablauf';

  @override
  String get aboutNodeTechnicalDataRow => 'Technische Node-Daten';

  @override
  String aboutFieldCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Felder',
      one: '$countString Feld',
    );
    return '$_temp0';
  }

  @override
  String get aboutTechnicalDataTitle => 'Technische Daten';

  @override
  String get aboutPublicKeyLabel => 'Öffentlicher Schlüssel';

  @override
  String get aboutOrderExpiryLabel => 'Ablauf der Order';

  @override
  String get aboutWaitingTimeoutLabel => 'Warte-Timeout';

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
  String get aboutNodePublicKeyLabel => 'Öffentlicher Node-Schlüssel';

  @override
  String get aboutNodeUriLabel => 'Node-URI';

  @override
  String get aboutCommitLabel => 'Commit';

  @override
  String get aboutChainNetworkLabel => 'Chain und Netzwerk';

  @override
  String get aboutTechnicalFootnote =>
      'Diese Daten identifizieren den Node, mit dem du handelst. Nützlich für den Support oder um ihn zu prüfen, bevor du Geld sendest.';

  @override
  String get aboutCopyAllData => 'Alle Daten kopieren';

  @override
  String get tradesGroupNeedsAction => 'Du bist dran';

  @override
  String get tradesGroupInProgress => 'Laufend';

  @override
  String get tradesGroupClosed => 'Beendet';

  @override
  String get tradesDirectionSell => 'Du verkaufst';

  @override
  String get tradesDirectionBondClaim => 'Einlage-Anspruch';

  @override
  String get tradesDirectionBuy => 'Du kaufst';

  @override
  String tradesCounterpartyTo(String handle) {
    return 'an $handle';
  }

  @override
  String tradesCounterpartyFrom(String handle) {
    return 'von $handle';
  }

  @override
  String get tradeListChipYourTurn => 'Du bist dran';

  @override
  String get tradeListChipPublished => 'Veröffentlicht';

  @override
  String get tradeListChipInProgress => 'Laufend';

  @override
  String get tradeListChipWaitingInvoice => 'Warte auf Rechnung';

  @override
  String get tradeListChipWaitingPayment => 'Warte auf Zahlung';

  @override
  String get tradeListChipWaitingSats => 'Warte auf Sats';

  @override
  String get tradeListChipDispute => 'Streitfall offen';

  @override
  String get tradeListChipCompleted => 'Abgeschlossen';

  @override
  String get tradeListChipCancelled => 'Storniert';

  @override
  String get tradeListChipExpired => 'Abgelaufen';

  @override
  String get tradeVerbAddInvoice => 'Rechnung hinzufügen';

  @override
  String get tradeVerbPayBond => 'Einlage zahlen';

  @override
  String get tradeHeadlineWaitingBond =>
      'Sperre deine Einlage, um fortzufahren';

  @override
  String get tradeInstructionWaitingBond =>
      'Bezahle die Einlage, um dir diese Order zu sichern. Bis dahin bleibt sie offen, und wer zuerst seine Einlage bezahlt, bekommt sie. Die Einlage wird gesperrt, nicht ausgegeben: Sie wird freigegeben, wenn der Trade endet oder storniert wird, und du kannst sie nur verlieren, wenn du eine Frist verpasst oder einen Streitfall verlierst.';

  @override
  String get tradeInstructionWaitingMakerBond =>
      'Bezahle die Einlage, um deine Order zu veröffentlichen. Bis dahin sieht sie niemand. Die Einlage wird gesperrt, nicht ausgegeben: Sie wird freigegeben, wenn die Order endet oder storniert wird, und du kannst sie nur verlieren, wenn du eine Frist verpasst oder einen Streitfall verlierst.';

  @override
  String get takeOrderBondNotice =>
      'Dieser Node verlangt von Annehmenden zuerst eine rückzahlbare Einlage; sie kommt zurück, wenn der Trade ehrlich endet.';

  @override
  String takeOrderBondNoticeEstimate(String sats) {
    return 'Dieser Node verlangt von Annehmenden zuerst eine rückzahlbare Einlage von ≈ $sats Sats; sie kommt zurück, wenn der Trade ehrlich endet.';
  }

  @override
  String get tradeVerbPayInvoice => 'Rechnung bezahlen';

  @override
  String get tradeVerbSendPayment => 'Zahlung senden';

  @override
  String get tradeVerbReleaseSats => 'Sats freigeben';

  @override
  String get tradeVerbRate => 'Bewerten';

  @override
  String get tradeListFilterAll => 'Alle';

  @override
  String get tradeListFilterActive => 'Aktiv';

  @override
  String get tradeListFilterCompleted => 'Abgeschlossen';

  @override
  String get tradeListFilterCancelled => 'Storniert';

  @override
  String get tradeListFilterTitle => 'Trades anzeigen';

  @override
  String get relativeTimeNow => 'jetzt';

  @override
  String relativeTimeMinutes(int count) {
    return 'vor $count Min.';
  }

  @override
  String relativeTimeHours(int count) {
    return 'vor $count Std.';
  }

  @override
  String get relativeTimeYesterday => 'gestern';

  @override
  String satsFigureEstimate(String sats) {
    return '≈ $sats Sats';
  }

  @override
  String satsFigureExact(String sats) {
    return '$sats Sats';
  }

  @override
  String get chatGroupActive => 'Aktive Trades';

  @override
  String chatContextSellActive(String amount, String currency) {
    return 'Du verkaufst $amount $currency';
  }

  @override
  String chatContextBuyActive(String amount, String currency) {
    return 'Du kaufst $amount $currency';
  }

  @override
  String chatContextSellClosed(String amount, String currency) {
    return 'Du hast $amount $currency verkauft';
  }

  @override
  String chatContextBuyClosed(String amount, String currency) {
    return 'Du hast $amount $currency gekauft';
  }

  @override
  String get chatTurnAddInvoice => 'du fügst die Rechnung hinzu';

  @override
  String get chatTurnPayBond => 'du zahlst die Einlage';

  @override
  String get chatTurnPayInvoice => 'du zahlst die Rechnung';

  @override
  String get chatTurnSendPayment => 'du zahlst';

  @override
  String get chatTurnRelease => 'du gibst frei';

  @override
  String get chatTurnRate => 'du bewertest';

  @override
  String get chatYouLabel => 'Du:';

  @override
  String get chatListFootnote =>
      'Jede Unterhaltung gehört zu einem Trade und ist Ende-zu-Ende-verschlüsselt. Nach dem Trade bleibt sie hier lesbar.';

  @override
  String get chatListEmptyTitle => 'Noch keine Unterhaltungen';

  @override
  String get chatListEmptyBody =>
      'Der Chat öffnet sich, sobald ein Trade aktiv wird.';

  @override
  String get chatClosedNotice =>
      'Der Trade ist beendet. Die Unterhaltung bleibt hier lesbar.';

  @override
  String disputeOpenedByYou(String time) {
    return 'Von dir eröffnet, $time';
  }

  @override
  String disputeOpenedByPeer(String time) {
    return 'Von der Gegenpartei eröffnet, $time';
  }

  @override
  String get invoiceReceiveTitle => 'Deine Sats erhalten';

  @override
  String get invoiceLockTitle => 'Deine Sats sperren';

  @override
  String get bondTitle => 'Sicherheitseinlage';

  @override
  String get bondRefundableLabel => 'Rückzahlbare Einlage';

  @override
  String get bondComesBack => 'kommt beim Abschluss zu dir zurück';

  @override
  String bondFiatComesBack(String fiat) {
    return '≈ $fiat · kommt beim Abschluss zu dir zurück';
  }

  @override
  String bondPaySemantics(String sats) {
    return 'Rückzahlbare Einlage von $sats Sats';
  }

  @override
  String bondReleasesIn(String time) {
    return 'Die Order wird freigegeben, wenn du nicht in $time zahlst';
  }

  @override
  String bondRowHeld(String bold) {
    return 'Die Sats bleiben $bold, sie werden nicht ausgegeben';
  }

  @override
  String get bondRowHeldBold => 'in deiner Wallet zurückgehalten';

  @override
  String bondRowReleased(String bold) {
    return 'Endet der Trade gut, $bold';
  }

  @override
  String get bondRowReleasedBold => 'wird sie von selbst freigegeben';

  @override
  String bondRowLost(String bold) {
    return 'Du verlierst sie nur, wenn es einen Streitfall gibt und $bold';
  }

  @override
  String bondRowLostTimeout(String bold) {
    return 'Du verlierst sie, wenn du einen Schritt verstreichen lässt oder wenn es einen Streitfall gibt und $bold';
  }

  @override
  String get bondRowLostBold => 'du ihn verlierst';

  @override
  String get bondWhyTitle => 'Warum Mostro eine Einlage verlangt';

  @override
  String get bondWhyCustody =>
      'Mostro verwahrt keine Gelder und kann daher niemanden bestrafen, der einen Trade abbricht; das übernimmt die Einlage, und sie schützt alle Nutzer vor Betrügern.';

  @override
  String get bondWhyHold =>
      'Deine Wallet hält die Sats zurück, ohne sie zu senden; beim Abschluss des Trades werden sie von selbst freigegeben.';

  @override
  String get bondWhyDispute =>
      'Wenn du einen Streitfall eröffnest und gewinnst, bekommst du sie ebenfalls zurück. Sie wird nur eingezogen, wenn du einen Streitfall verlierst.';

  @override
  String get bondWhyDisputeTimeout =>
      'Wenn du einen Streitfall eröffnest und gewinnst, bekommst du sie ebenfalls zurück. Sie wird nur eingezogen, wenn du einen Streitfall verlierst oder einen Schritt verstreichen lässt.';

  @override
  String get bondReadDocs => 'Dokumentation lesen';

  @override
  String get bondContextOrder => 'Order';

  @override
  String bondContextBuy(String fiat) {
    return 'Du kaufst $fiat';
  }

  @override
  String bondContextSell(String fiat) {
    return 'Du verkaufst $fiat';
  }

  @override
  String get bondContextEquals => 'Einlage entspricht';

  @override
  String bondContextPercent(String pct) {
    return '$pct % des Betrags';
  }

  @override
  String get bondDontPublish => 'Order nicht veröffentlichen';

  @override
  String get bondAbandoned =>
      'Order verworfen. Nichts wurde veröffentlicht und nichts berechnet.';

  @override
  String bondPublishesIn(String time) {
    return 'Noch nicht veröffentlicht: die Order verfällt, wenn du nicht innerhalb von $time zahlst';
  }

  @override
  String get bondInvoiceMissingMaker =>
      'Dieses Gerät hat keine Kopie der Einlage-Rechnung, und der Node sendet sie für eine von dir erstellte Order nicht erneut. Verwirf die Order und erstelle sie neu.';

  @override
  String get bondExpiredBodyMaker =>
      'Sie wurde nicht rechtzeitig bezahlt: die Order wurde nie veröffentlicht und keine Sats haben deine Wallet verlassen.';

  @override
  String get bondExpiredNoticeMaker =>
      'Die Einlage-Rechnung ist abgelaufen; die Order wurde nicht veröffentlicht';

  @override
  String get orderStatusWaitingBond =>
      'Warte auf deine Einlage — noch nicht veröffentlicht';

  @override
  String get bondAlreadyLocked =>
      'Deine Einlage wurde bereits bezahlt, die Order ist veröffentlicht. Storniere sie auf dem Order-Bildschirm.';

  @override
  String get bondCancelRefusedTitle =>
      'Der Node hat die Einlage nicht storniert';

  @override
  String get bondCancelRefusedBody =>
      'Dieser Mostro-Node unterstützt das Stornieren einer unbezahlten Einlage vielleicht noch nicht, oder deine Einlage wurde gerade bezahlt. Wenn du sie nicht bezahlt hast, kannst du die Order von diesem Gerät entfernen. Wird die Rechnung später bezahlt, wird die Order trotzdem veröffentlicht.';

  @override
  String get bondRemoveFromDevice => 'Von diesem Gerät entfernen';

  @override
  String get bondLeaveMakerTitle => 'Diese Order nicht veröffentlichen?';

  @override
  String get bondLeaveMakerBody =>
      'Die Order wird nicht veröffentlicht und ihre Einlage-Rechnung wird storniert.';

  @override
  String get bondLeaveTakerTitle => 'Diese Order nicht annehmen?';

  @override
  String get bondLeaveTakerBody =>
      'Die Order bleibt für andere im Orderbuch und die Einlage-Rechnung wird storniert.';

  @override
  String get bondKeepWaiting => 'Weiter warten';

  @override
  String createOrderBondNoticeEstimate(String sats) {
    return 'Dieser Node verlangt eine rückzahlbare Einlage von ≈ $sats Sats, bevor die Order veröffentlicht wird; sie kommt zurück, wenn der Trade ehrlich endet.';
  }

  @override
  String get createOrderBondNotice =>
      'Dieser Node verlangt eine rückzahlbare Einlage, bevor die Order veröffentlicht wird; sie kommt zurück, wenn der Trade ehrlich endet.';

  @override
  String get bondClaimTitle => 'Deinen Anteil einfordern';

  @override
  String get bondClaimShareLabel => 'Dein Anteil';

  @override
  String bondClaimShareSemantics(String sats) {
    return 'Anteil von $sats Sats einzufordern';
  }

  @override
  String bondClaimContext(String context) {
    return 'Aus dem Trade über $context';
  }

  @override
  String bondClaimDeadline(String date) {
    return 'Vor dem $date einfordern';
  }

  @override
  String get bondClaimExplainer =>
      'Die Einlage der Gegenpartei ist zu deinen Gunsten verfallen. Füge eine Rechnung über genau diesen Betrag hinzu und der Node zahlt ihn dir aus.';

  @override
  String get bondClaimFieldLabel => 'Lightning-Rechnung';

  @override
  String get bondClaimFieldHint => 'lnbc… über genau den Anteil';

  @override
  String get bondClaimSubmit => 'Rechnung senden';

  @override
  String get bondClaimSent => 'Rechnung an den Node gesendet';

  @override
  String get bondClaimSubmittedTitle => 'Rechnung gesendet';

  @override
  String get bondClaimSubmittedBody => 'Warte auf die Bestätigung des Nodes.';

  @override
  String get bondClaimAcknowledgedTitle => 'Auszahlung läuft';

  @override
  String get bondClaimAcknowledgedBody =>
      'Der Node hat deine Rechnung angenommen und zahlt sie. Kann sie nicht geroutet werden, wirst du um eine neue gebeten.';

  @override
  String get bondClaimCompletedTitle => 'Bezahlt';

  @override
  String bondClaimCompletedBody(String sats) {
    return '$sats Sats sind in deiner Wallet angekommen.';
  }

  @override
  String get bondClaimExpiredTitle => 'Das Zeitfenster ist abgelaufen';

  @override
  String bondClaimExpiredBody(String date) {
    return 'Es endete am $date. Der Anteil kann nicht mehr eingefordert werden.';
  }

  @override
  String get bondClaimMissing => 'Kein Anspruch für diese Order gefunden.';

  @override
  String get bondClaimErrorAmount =>
      'Die Rechnung muss über genau den angezeigten Anteil lauten.';

  @override
  String get bondClaimErrorExpired =>
      'Das Zeitfenster ist abgelaufen; der Anteil kann nicht mehr eingefordert werden.';

  @override
  String get bondClaimErrorRejected =>
      'Der Node hat die Rechnung nicht angenommen. Versuche eine andere.';

  @override
  String get bondClaimErrorNotClaimable =>
      'Dieser Anspruch nimmt gerade keine Rechnung an.';

  @override
  String get bondClaimErrorNoKey =>
      'Dieses Gerät hat keinen Schlüssel für diesen Trade und kann den Anteil nicht einfordern.';

  @override
  String get tradeVerbClaimPayout => 'Auszahlung einfordern';

  @override
  String get chatTurnClaimPayout => 'du forderst die Auszahlung ein';

  @override
  String get tradeBadgePayoutPending => 'Auszahlung ausstehend';

  @override
  String get tradeBadgePayoutInProgress => 'Auszahlung läuft';

  @override
  String get tradeBadgePayoutPaid => 'Auszahlung erhalten';

  @override
  String bondBannerPendingTitle(String sats) {
    return '$sats Sats warten darauf, zu dir zurückzukommen';
  }

  @override
  String bondBannerPendingBody(String sats) {
    return 'Die Einlage der Gegenpartei ist zu deinen Gunsten verfallen. Füge eine Lightning-Rechnung über $sats Sats hinzu, um sie einzufordern.';
  }

  @override
  String get bondBannerAddInvoice => 'Auszahlungsrechnung hinzufügen';

  @override
  String get bondBannerView => 'Anspruch ansehen';

  @override
  String get bondBannerInProgressTitle => 'Auszahlung läuft';

  @override
  String bondBannerInProgressBody(String sats) {
    return 'Der Node zahlt deinen Anteil von $sats Sats aus.';
  }

  @override
  String get bondBannerPaidTitle => 'Auszahlung erhalten';

  @override
  String bondBannerPaidBody(String sats, String date) {
    return '$sats Sats wurden dir am $date ausgezahlt.';
  }

  @override
  String bondBannerExpired(String date) {
    return 'Der Anspruch auf die Einlage der Gegenpartei endete am $date.';
  }

  @override
  String get bondClaimNewTitle => 'Einlage-Auszahlung einzufordern';

  @override
  String bondClaimNewMessage(String sats) {
    return 'Du kannst $sats Sats aus einer verfallenen Einlage einfordern. Füge eine Lightning-Rechnung hinzu, um sie zu erhalten.';
  }

  @override
  String get bondClaimPaidTitle => 'Einlage-Auszahlung erhalten';

  @override
  String bondClaimPaidMessage(String sats) {
    return 'Einlage-Auszahlung von $sats Sats erhalten.';
  }

  @override
  String get bondDontTake => 'Order nicht annehmen';

  @override
  String get bondLockedNowEscrow =>
      'Einlage gesperrt. Sperre jetzt den Trade-Betrag.';

  @override
  String get bondLostRace =>
      'Ein anderer Nutzer hat diese Order angenommen, bevor deine Einlage bezahlt war';

  @override
  String get bondMakerCanceled => 'Der Ersteller hat diese Order storniert';

  @override
  String get bondExpiredNotice =>
      'Die Einlage-Rechnung ist abgelaufen; die Order ist zurück im Orderbuch';

  @override
  String get bondExpiredTitle => 'Die Einlage-Rechnung ist abgelaufen';

  @override
  String get bondExpiredBody =>
      'Sie wurde nicht rechtzeitig bezahlt: Die Order ist zurück im Orderbuch, und keine Sats haben deine Wallet verlassen.';

  @override
  String get bondInvoiceMissing =>
      'Dieses Gerät hat keine Kopie der Einlage-Rechnung. Fordere sie erneut vom Node an, um die Order weiter anzunehmen.';

  @override
  String get bondRequestAgain => 'Rechnung erneut anfordern';

  @override
  String get bondRequestFailed =>
      'Der Node hat die Einlage-Rechnung nicht erneut gesendet';

  @override
  String get invoiceYouReceiveLabel => 'Du erhältst';

  @override
  String get invoiceToPayLabel => 'Zu zahlen';

  @override
  String invoiceReceiveSemantics(String sats) {
    return '$sats Satoshis zu erhalten';
  }

  @override
  String invoicePaySemantics(String sats) {
    return '$sats Satoshis zu zahlen';
  }

  @override
  String invoiceFeeIncluded(String sats) {
    return 'Inklusive $sats Sats Mostro-Gebühr';
  }

  @override
  String invoiceTimeToSend(String time) {
    return 'Du hast $time, um sie zu senden';
  }

  @override
  String invoiceExpiresIn(String time) {
    return 'Die Rechnung läuft in $time ab';
  }

  @override
  String get invoiceFieldHint => 'lnbc… oder nutzer@domain';

  @override
  String get invoiceFieldPromptLabel => 'Rechnung hier einfügen';

  @override
  String get invoiceFieldFilledLabel => 'Lightning-Rechnung';

  @override
  String get invoiceFieldAddressLabel => 'Lightning-Adresse';

  @override
  String get invoiceScanButton => 'Scannen';

  @override
  String get invoiceReplaceButton => 'Ersetzen';

  @override
  String get invoiceFieldSemantics =>
      'Lightning-Rechnung oder -Adresse, erforderlich';

  @override
  String invoiceFilledSemantics(String sats) {
    return 'Lightning-Rechnung über $sats Sats';
  }

  @override
  String get invoiceValidAddress =>
      'Gültige Adresse · die Rechnung wird beim Senden angefordert';

  @override
  String invoiceValidInvoice(String sats) {
    return 'Gültige Rechnung · $sats Sats';
  }

  @override
  String invoiceErrorWrongAmount(String actual, String expected) {
    return 'Die Rechnung lautet auf $actual Sats, es müssen $expected sein';
  }

  @override
  String get invoiceErrorExpired => 'Die Rechnung ist bereits abgelaufen';

  @override
  String invoiceErrorExpiresTooSoon(String minutes) {
    return 'Die Rechnung läuft in weniger als $minutes Minuten ab, der Node braucht mehr Zeit zum Bezahlen';
  }

  @override
  String get invoiceErrorMalformed =>
      'Diese Rechnung ist unvollständig oder falsch kopiert';

  @override
  String get invoiceErrorUnrecognized =>
      'Weder eine Rechnung (lnbc…) noch eine Lightning-Adresse (nutzer@domain)';

  @override
  String get invoiceSellerLabel => 'Verkäufer';

  @override
  String get invoiceBuyerLabel => 'Käufer';

  @override
  String get invoiceYouPayLabel => 'Du zahlst';

  @override
  String get invoiceYouGetLabel => 'Du erhältst';

  @override
  String get invoiceSendButton => 'Rechnung senden';

  @override
  String get invoiceCancelTrade => 'Trade stornieren';

  @override
  String get invoiceOpenWallet => 'In meiner Wallet öffnen';

  @override
  String get invoiceHoldNote =>
      'Die Sats werden zurückgehalten: Sie verlassen deine Wallet erst, wenn du die Zahlung des Käufers bestätigst.';

  @override
  String invoiceQrSemantics(String invoice) {
    return 'QR-Code der Lightning-Rechnung: $invoice';
  }

  @override
  String get invoiceBackToBook => 'Zurück zum Orderbuch';

  @override
  String get invoiceStepElapsed =>
      'Die Zeit ist abgelaufen. Mostro schließt diesen Schritt in Kürze, falls er nicht abgeschlossen wird.';

  @override
  String get stepElapsedBackToBook =>
      'Die Zeit ist abgelaufen. Wird der Schritt nicht abgeschlossen, stellt Mostro die Order in Kürze zurück ins Buch.';

  @override
  String get stepElapsedCancelled =>
      'Die Zeit ist abgelaufen. Wird der Schritt nicht abgeschlossen, storniert Mostro die Order in Kürze.';

  @override
  String invoiceErrorWrongNetwork(String invoice, String node) {
    return 'Die Rechnung ist für $invoice, der Node nutzt $node';
  }

  @override
  String invoiceCountdownHours(String hours, String minutes) {
    return '$hours Std. $minutes';
  }

  @override
  String get countdownExpiresInLabel => 'Läuft ab in';

  @override
  String get bondPayWithinLabel => 'Zahlen in';

  @override
  String get tradeCardWaitingBuyerInvoiceTitle =>
      'Warte auf die Rechnung des Käufers';

  @override
  String get tradeCardWaitingBuyerInvoiceMessage =>
      'Der Trade geht weiter, sobald der Käufer eine Lightning-Rechnung hinzufügt.';

  @override
  String get tradeCardWaitingPaymentTitle =>
      'Warte auf die Zahlung des Verkäufers';

  @override
  String get tradeCardWaitingPaymentMessage =>
      'Der Trade geht weiter, sobald der Verkäufer die Sats sperrt.';

  @override
  String get tradeCardWaitingTakerBondTitle => 'Zahlung der Einlage ausstehend';

  @override
  String get tradeCardWaitingTakerBondMessage =>
      'Der Trade geht weiter, sobald die Einlage bezahlt ist.';

  @override
  String get tradeCardActiveTitle => 'Trade aktiv';

  @override
  String get tradeCardActiveMessage =>
      'Die Sats sind gesperrt. Der Käufer kann jetzt die Zahlung senden.';

  @override
  String get tradeCardFiatSentTitle => 'Zahlung als gesendet markiert';

  @override
  String get tradeCardFiatSentMessage =>
      'Der Käufer hat die Zahlung als gesendet markiert.';

  @override
  String get tradeCardSettledHoldInvoiceTitle => 'Sats freigegeben';

  @override
  String get tradeCardSettledHoldInvoiceMessage =>
      'Der Verkäufer hat die Sats freigegeben. Die Auszahlung an den Käufer ist unterwegs.';

  @override
  String get tradeCardSuccessTitle => 'Trade abgeschlossen';

  @override
  String get tradeCardSuccessMessage =>
      'Der Trade wurde erfolgreich abgeschlossen.';

  @override
  String get tradeCardCanceledTitle => 'Trade storniert';

  @override
  String get tradeCardCanceledMessage => 'Der Trade wurde storniert.';

  @override
  String get tradeCardExpiredTitle => 'Order abgelaufen';

  @override
  String get tradeCardExpiredMessage =>
      'Die Order ist abgelaufen, bevor der Trade weitergehen konnte.';

  @override
  String get tradeCardCooperativelyCanceledTitle =>
      'Trade einvernehmlich storniert';

  @override
  String get tradeCardCooperativelyCanceledMessage =>
      'Beide Parteien haben der Stornierung des Trades zugestimmt.';

  @override
  String get tradeCardDisputeTitle => 'Streitfall eröffnet';

  @override
  String get tradeCardDisputeMessage =>
      'Zu diesem Trade wurde ein Streitfall eröffnet.';

  @override
  String get tradeCardCanceledByAdminTitle => 'Vom Schlichter storniert';

  @override
  String get tradeCardCanceledByAdminMessage =>
      'Der Schlichter hat den Trade storniert.';

  @override
  String get tradeCardSettledByAdminTitle => 'Vom Schlichter beigelegt';

  @override
  String get tradeCardSettledByAdminMessage =>
      'Der Schlichter hat die Sats an den Käufer freigegeben.';

  @override
  String get tradeCardCompletedByAdminTitle => 'Vom Schlichter abgeschlossen';

  @override
  String get tradeCardCompletedByAdminMessage =>
      'Der Schlichter hat den Trade abgeschlossen.';

  @override
  String get tradeCardUpdatedTitle => 'Trade aktualisiert';

  @override
  String get tradeCardUpdatedMessage =>
      'Der Status dieses Trades hat sich geändert.';

  @override
  String get tradeCardCanceledByMakerMessage =>
      'Der Ersteller hat die Order storniert.';

  @override
  String get tradeCardCanceledBondLostRaceMessage =>
      'Ein anderer Nutzer hat diese Order angenommen, bevor die Einlage bezahlt wurde.';

  @override
  String get tradeCardCanceledBondExpiredMessage =>
      'Die Einlage-Rechnung ist unbezahlt abgelaufen.';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerTitle =>
      'Füge deine Rechnung hinzu';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerMessage =>
      'Füge eine Lightning-Rechnung hinzu, um die Sats zu erhalten. Danach geht der Trade weiter.';

  @override
  String get tradeCardWaitingPaymentSellerTitle => 'Sperre die Sats';

  @override
  String get tradeCardWaitingPaymentSellerMessage =>
      'Der Trade geht weiter, sobald sie in der Treuhand sind.';

  @override
  String get tradeCardActiveBuyerMessage =>
      'Die Sats sind gesperrt. Du kannst jetzt die Zahlung senden.';

  @override
  String get tradeCardActiveSellerMessage =>
      'Deine Sats sind gesperrt. Der Käufer kann jetzt die Zahlung senden.';

  @override
  String get tradeCardFiatSentBuyerMessage =>
      'Du hast die Zahlung als gesendet markiert. Der Verkäufer prüft sie und gibt die Sats frei.';

  @override
  String get tradeCardFiatSentSellerMessage =>
      'Der Käufer hat die Zahlung als gesendet markiert. Prüfe, ob sie angekommen ist, bevor du die Sats freigibst.';

  @override
  String get tradeCardSettledHoldInvoiceBuyerMessage =>
      'Der Verkäufer hat die Sats freigegeben. Deine Auszahlung ist unterwegs.';

  @override
  String get tradeCardSettledHoldInvoiceSellerMessage =>
      'Du hast die Sats freigegeben. Die Auszahlung an den Käufer ist unterwegs.';

  @override
  String get tradeCardSettledByAdminBuyerMessage =>
      'Der Schlichter hat die Sats an dich freigegeben.';

  @override
  String get chatCardTitle => 'Neue Nachrichten';

  @override
  String get chatCardSolverTitle => 'Nachrichten vom Schlichter';

  @override
  String chatCardMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neue Nachrichten von deiner Gegenpartei',
      one: '1 neue Nachricht von deiner Gegenpartei',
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
      other: '$countString neue Nachrichten vom Schlichter',
      one: '1 neue Nachricht vom Schlichter',
    );
    return '$_temp0';
  }

  @override
  String get invalidTradeIndexError =>
      'Dein Konto ist nicht mit diesem Mostro-Node synchronisiert, daher wurde die Order abgelehnt. Versuche es gleich noch einmal';

  @override
  String get invalidFiatCurrencyError =>
      'Dieser Mostro-Node akzeptiert diese Währung nicht, daher wurde die Order abgelehnt. Wähle eine andere Währung';

  @override
  String get recoveringTradesMessage =>
      'Konto importiert. Deine Trades werden von Mostro wiederhergestellt…';

  @override
  String recoveredTradesMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Konto importiert. $countString Trades wiederhergestellt',
      one: 'Konto importiert. 1 Trade wiederhergestellt',
      zero: 'Konto importiert. Du hattest keine laufenden Trades',
    );
    return '$_temp0';
  }

  @override
  String get recoverTradesFailedMessage =>
      'Konto importiert, aber Mostro hat nicht geantwortet, daher wurden deine laufenden Trades nicht wiederhergestellt';

  @override
  String get paymentMethodsChosenLabel => 'Ausgewählt';

  @override
  String paymentMethodsSelectedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Methoden ausgewählt',
      one: '1 Methode ausgewählt',
      zero: 'Wähle mindestens eine Methode aus',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodsConfirm => 'Methoden bestätigen';

  @override
  String get paymentMethodAddCustom => 'Eigene Zahlungsmethode hinzufügen';

  @override
  String get paymentMethodsDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get paymentMethodsDiscardConfirm => 'Verwerfen';

  @override
  String get paymentMethodsKeepEditing => 'Weiter bearbeiten';

  @override
  String get fundsAtRiskTitle => 'Dieser Benutzer hat noch Sats im Spiel';

  @override
  String get fundsAtRiskBody =>
      'Wenn du fortfährst, werden die Schlüssel dieses Benutzers ersetzt, und nichts von dem hier Aufgeführten kann von diesem Gerät aus abgeschlossen oder wiederhergestellt werden. Das wird nicht empfohlen: Du kannst diese Sats verlieren.';

  @override
  String get fundsAtRiskSellerEscrow =>
      'Sats für einen Verkauf treuhänderisch gesperrt';

  @override
  String get fundsAtRiskBondLocked => 'Einlage gesperrt';

  @override
  String get fundsAtRiskPayoutClaim => 'Einlage-Auszahlung noch nicht abgeholt';

  @override
  String get fundsAtRiskTradeInProgress => 'Trade läuft';

  @override
  String get fundsAtRiskBondInvoicePending => 'Einlage-Rechnung noch zahlbar';

  @override
  String get fundsAtRiskCashuBalance => 'E-Cash in der Cashu-Wallet';

  @override
  String get fundsAtRiskCashuHint =>
      'Nur die Wörter dieses Benutzers stellen es wieder her';

  @override
  String get fundsAtRiskKeep => 'Diesen Benutzer behalten';

  @override
  String get fundsAtRiskContinue => 'Trotzdem fortfahren';

  @override
  String get restoreSheetTitle => 'Dein Konto wird wiederhergestellt';

  @override
  String get restoreSheetWaiting => 'Das kann ein paar Sekunden dauern';

  @override
  String restoreSheetLoading(int done, int total) {
    return '$done von $total Orders wiederhergestellt';
  }

  @override
  String get restoreStageConnecting => 'Verbindung zum Mostro-Node';

  @override
  String get restoreStageConnected => 'Mit dem Mostro-Node verbunden';

  @override
  String get restoreStageRequesting => 'Deine Orders werden angefragt';

  @override
  String restoreStageFound(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Orders gefunden',
      one: '1 Order gefunden',
    );
    return '$_temp0';
  }

  @override
  String get restoreStageLoading => 'Details werden geladen';

  @override
  String get restoreStageNoResponse => 'Keine Antwort';

  @override
  String restoreLoadingCountSemantics(int done, int total) {
    return '$done von $total Orders';
  }

  @override
  String get restoreFailedTitle =>
      'Deine Orders konnten nicht wiederhergestellt werden';

  @override
  String get restoreFailedSubtitle => 'Dein Konto wurde trotzdem importiert';

  @override
  String restoreFailedBody(String place) {
    return 'Prüfe deine Verbindung und versuche es erneut. Du kannst es jederzeit unter $place wiederholen.';
  }

  @override
  String get restoreContinueWithout => 'Ohne Wiederherstellung fortfahren';

  @override
  String get restoreDoneTitle => 'Konto wiederhergestellt';

  @override
  String get restoreDoneSubtitle =>
      'Alles, was der Node hatte, ist wiederhergestellt';

  @override
  String get restoreDoneEmptySubtitle =>
      'Dieses Konto hatte keine Orders auf dem Node';

  @override
  String get restoreSummaryOrders => 'Orders';

  @override
  String get restoreSummaryInProgress => 'Laufend';

  @override
  String restoreActionNotice(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aktive Orders warten auf dich',
      one: '1 aktive Order wartet auf dich',
    );
    return '$_temp0';
  }

  @override
  String restorePartialNotice(int missing, int total) {
    return '$missing von $total Orders konnten nicht geladen werden';
  }

  @override
  String get attachSheetTitle => 'Datei senden';

  @override
  String get attachSheetBody =>
      'Die Datei wird auf deinem Gerät verschlüsselt. Nur deine Gegenpartei kann sie öffnen.';

  @override
  String get attachSheetBodySolver =>
      'Die Datei wird auf deinem Gerät verschlüsselt. Nur der Schlichter kann sie öffnen.';

  @override
  String get attachSourcePhoto => 'Foto';

  @override
  String get attachSourceCamera => 'Kamera';

  @override
  String get attachSourcePdf => 'PDF-Dokument';

  @override
  String get attachConfirmTitle => 'Diese Datei senden?';

  @override
  String attachConfirmBody(String fileName, String size) {
    return '$fileName ($size)';
  }

  @override
  String get attachmentTooLarge => 'Dateien dürfen höchstens 25 MB groß sein.';

  @override
  String get attachmentUnsupported =>
      'Nur JPEG-, PNG- und PDF-Dateien können gesendet werden.';

  @override
  String get attachmentInvalidImage =>
      'Dieses Bild konnte nicht gelesen werden.';

  @override
  String get attachmentReadFailed => 'Die Datei konnte nicht gelesen werden.';

  @override
  String get attachmentPeerUnknown =>
      'Du kannst Dateien senden, sobald jemand die Order angenommen hat.';

  @override
  String get attachmentUploadFailed =>
      'Das Hochladen ist fehlgeschlagen. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get attachmentSendFailed => 'Die Datei konnte nicht gesendet werden.';

  @override
  String get attachmentDownloadFailed =>
      'Die Datei konnte nicht heruntergeladen werden.';

  @override
  String get attachmentDecryptFailed =>
      'Diese Datei konnte nicht entschlüsselt werden.';

  @override
  String get attachmentUploading => 'Wird gesendet…';

  @override
  String get attachmentDiscard => 'Verwerfen';

  @override
  String get attachmentSave => 'Speichern';

  @override
  String get attachmentSaved => 'Datei gespeichert';

  @override
  String get attachmentSaveFailed =>
      'Die Datei konnte nicht gespeichert werden.';

  @override
  String attachmentImageSemantics(String fileName) {
    return 'Bild: $fileName';
  }

  @override
  String get attachmentOpenImage => 'Bild öffnen';

  @override
  String get attachmentOpenWith => 'Öffnen mit…';

  @override
  String get attachmentShare => 'Teilen';

  @override
  String get attachmentMoreActions => 'Weitere Optionen';

  @override
  String get attachmentNoAppToOpen =>
      'Keine App auf diesem Gerät kann diese Datei öffnen.';

  @override
  String get attachmentOpenFailed => 'Die Datei konnte nicht geöffnet werden.';

  @override
  String get attachmentShareFailed => 'Die Datei konnte nicht geteilt werden.';

  @override
  String get attachmentSaveOnly =>
      'Dieser Dateityp kann nur gespeichert werden.';

  @override
  String get cashuWalletTitle => 'Cashu-Wallet';

  @override
  String get cashuBalanceLabel => 'Guthaben';

  @override
  String cashuMintLabel(String mint) {
    return 'Mint: $mint';
  }

  @override
  String get cashuNotConnected => 'Mit keiner Mint verbunden';

  @override
  String get cashuNoMintSet =>
      'Keine Mint festgelegt. Leg eine fest oder empfange ein Token, um dessen Mint zu verwenden.';

  @override
  String get cashuSetMintButton => 'Mint festlegen';

  @override
  String get cashuChangeMintButton => 'Mint wechseln';

  @override
  String get cashuMintDialogTitle => 'Cashu-Mint';

  @override
  String get cashuMintFieldLabel => 'Mint-URL';

  @override
  String get cashuMintFieldHint => 'https://mint.example.com';

  @override
  String get cashuChangeMintTitle => 'Mint wechseln?';

  @override
  String cashuChangeMintWarning(String sats, String mint) {
    return 'Deine $sats Sats bleiben bei $mint. Sie sind wieder da, sobald du dich erneut mit dieser Mint verbindest.';
  }

  @override
  String get cashuErrorNoMint =>
      'Leg zuerst eine Mint in der Cashu-Wallet fest.';

  @override
  String get cashuErrorInvalidMintUrl =>
      'Das ist keine nutzbare Mint-URL. Sie muss mit https:// beginnen.';

  @override
  String get cashuErrorWalletOnOtherMint =>
      'Deine Cashu-Wallet nutzt eine andere Mint. Wechsle unter Einstellungen → Cashu-Wallet zur Mint dieses Nodes und versuch es erneut.';

  @override
  String get cashuReceiveButton => 'Empfangen';

  @override
  String get cashuSendButton => 'Senden';

  @override
  String get cashuReceiveHint => 'Cashu-Token einfügen oder scannen';

  @override
  String get cashuReceiveTitle => 'Token empfangen';

  @override
  String get cashuTokenFieldLabel => 'Cashu-Token';

  @override
  String get cashuPasteTokenHint => 'Cashu-Token einfügen';

  @override
  String get qrScanUnavailable => 'Auf diesem Gerät nicht verfügbar';

  @override
  String get cashuAmountLabel => 'Betrag in Sats';

  @override
  String cashuReceived(int sats) {
    return '$sats Sats empfangen';
  }

  @override
  String get cashuSyncButton => 'Mit der Mint synchronisieren';

  @override
  String get cashuSynced => 'Mit der Mint synchronisiert';

  @override
  String get cashuTokenTitle => 'Dein Token';

  @override
  String get cashuTokenWarning =>
      'Wer dieses Token einlöst, behält das Geld. Behandle es wie Bargeld: einmal senden, an eine Person.';

  @override
  String get cashuCopyToken => 'Kopieren';

  @override
  String get cashuTokenCopied => 'Token kopiert';

  @override
  String get cashuWalletExplanation =>
      'Diese Wallet hält E-Cash der Mint, die du wählst. Sie dient dazu, Cashu-Trades zu finanzieren und zu vereinnahmen – sie ist keine Allzweck-Wallet.';

  @override
  String get cashuErrorNotEnabled =>
      'Dieser Mostro-Node wickelt Trades nicht über Cashu ab.';

  @override
  String get cashuErrorNotConnected =>
      'Die Wallet ist noch mit keiner Mint verbunden.';

  @override
  String get cashuErrorMintUnreachable =>
      'Die Mint war nicht erreichbar. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get cashuErrorMintUnusable =>
      'Dieser Mint fehlen Funktionen, die die Wallet braucht. Wähle eine andere Mint.';

  @override
  String get cashuErrorUnsupportedOnWeb =>
      'Die Cashu-Wallet ist in der Web-Version noch nicht verfügbar.';

  @override
  String get cashuErrorAmountZero => 'Gib einen Betrag größer als null ein.';

  @override
  String cashuErrorAmountTooLarge(int sats) {
    return 'Du hast nur $sats Sats.';
  }

  @override
  String get cashuErrorReceiveFailed =>
      'Dieses Token konnte nicht eingelöst werden. Es stammt womöglich von einer anderen Mint oder wurde bereits ausgegeben.';

  @override
  String get cashuErrorSendFailed =>
      'Das Token konnte nicht erstellt werden. Womöglich reicht dein Guthaben nicht.';

  @override
  String get cashuErrorNoIdentity =>
      'Lege ein Konto an oder importiere eines, bevor du die Wallet nutzt.';

  @override
  String get cashuErrorGeneric =>
      'Mit der Wallet ist etwas schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get cashuLastTokenPending =>
      'Du hast ein Token exportiert. Es ist Geld, bis jemand es einlöst — behalte es, bis du sicher bist, dass es angekommen ist.';

  @override
  String get cashuShowLastToken => 'Erneut anzeigen';

  @override
  String get cashuLastTokenDone => 'Ich habe es gesendet';

  @override
  String get cashuTokenTooLargeForQr =>
      'Dieses Token ist zu groß für einen QR-Code. Kopiere es stattdessen.';

  @override
  String get cashuErrorNoMnemonic =>
      'Dieses Konto wurde aus einem privaten Schlüssel importiert, daher gibt es keine geheimen Wörter, aus denen die Wallet abgeleitet werden kann. Die Cashu-Wallet braucht ein Konto, das aus geheimen Wörtern erstellt wurde.';

  @override
  String get cashuErrorTokenUnverified =>
      'Dieses Token konnte nicht überprüft werden: Es enthält keinen Nachweis der Mint-Signatur und wurde daher nicht angenommen.';

  @override
  String get cashuErrorUnsupportedUnit =>
      'Diese Wallet enthält nur Sats, und dieses Token lautet auf eine andere Einheit (etwa Millisats oder Dollar). Es wurde nicht angetastet: Du kannst es in einer Wallet einlösen, die seine Einheit unterstützt.';

  @override
  String cashuErrorUnsupportedUnitNamed(String unit) {
    return 'Diese Wallet enthält nur Sats, und dieses Token lautet auf $unit. Es wurde nicht angetastet: Du kannst es in einer Wallet einlösen, die diese Einheit unterstützt.';
  }

  @override
  String get cashuUnitMsat => 'Millisats';

  @override
  String get cashuUnitUsd => 'US-Dollar (USD)';

  @override
  String get cashuUnitEur => 'Euro (EUR)';

  @override
  String get cashuErrorSendUnresolved =>
      'Das Senden ist fehlgeschlagen und die Wallet konnte nicht bestätigen, dass das Guthaben zurück ist. Synchronisiere mit der Mint, bevor du es erneut versuchst.';

  @override
  String get cashuSendEcashOption => 'Ecash';

  @override
  String get cashuSendLightningOption => 'Lightning';

  @override
  String get cashuInvoiceDialogTitle => 'Lightning-Rechnung bezahlen';

  @override
  String get cashuInvoiceFieldLabel => 'Lightning-Rechnung';

  @override
  String get cashuPasteInvoiceHint => 'Lightning-Rechnung einfügen';

  @override
  String get cashuInvoiceScanHint => 'Lightning-Rechnung einfügen oder scannen';

  @override
  String get cashuMeltConfirmTitle => 'Zahlung bestätigen';

  @override
  String get cashuMeltAmount => 'Betrag';

  @override
  String get cashuMeltFees => 'Gebühren, bis zu';

  @override
  String get cashuMeltTotal => 'Gesamt, bis zu';

  @override
  String get cashuMeltFeesNote =>
      'Gebühren, die die Mint nicht verbraucht, gehen zurück in deine Wallet.';

  @override
  String get cashuMeltQuoteRefreshed =>
      'Der Preis hat sich geändert. Prüfe den neuen Gesamtbetrag, bevor du zahlst.';

  @override
  String get cashuPayButton => 'Bezahlen';

  @override
  String cashuMeltPaidTitle(String sats) {
    return '$sats Sats bezahlt';
  }

  @override
  String cashuMeltPaidFee(String fee) {
    return 'Gebühr: $fee Sats';
  }

  @override
  String get cashuMeltPendingTitle => 'Zahlung läuft';

  @override
  String get cashuMeltPendingBody =>
      'Das Ergebnis ist noch nicht bestätigt. Diese Sats bleiben reserviert; tippe später auf „Mit der Mint synchronisieren“, um es zu klären.';

  @override
  String get cashuMeltFailedTitle => 'Zahlung fehlgeschlagen';

  @override
  String get cashuErrorInvalidInvoice =>
      'Das ist keine Lightning-Rechnung, die diese Wallet bezahlen kann.';

  @override
  String get cashuErrorInvoiceNoAmount =>
      'Diese Rechnung hat keinen Betrag. Bitte um eine, die angibt, wie viel zu zahlen ist.';

  @override
  String get cashuErrorInvoiceExpired =>
      'Diese Rechnung ist abgelaufen. Bitte um eine neue.';

  @override
  String get cashuErrorMeltUnsupported =>
      'Diese Mint kann keine Lightning-Rechnungen bezahlen.';

  @override
  String get cashuErrorMeltAmountOutOfRange =>
      'Diese Mint bezahlt keine Rechnungen über diesen Betrag.';

  @override
  String get cashuErrorMeltQuoteFailed =>
      'Die Mint konnte für diese Zahlung kein Angebot erstellen. Versuche es später erneut.';

  @override
  String get cashuErrorMeltQuoteExpired =>
      'Das Zahlungsangebot ist abgelaufen. Es wurde nichts bezahlt; fang neu an.';

  @override
  String get cashuErrorMeltFeeChanged =>
      'Die Gebühren sind seit deiner Bestätigung gestiegen. Es wurde nichts bezahlt; fang neu an.';

  @override
  String get cashuErrorMeltInFlight =>
      'Eine Lightning-Zahlung aus dieser Wallet läuft noch. Warte, bis sie abgeschlossen ist, und versuche es dann erneut.';

  @override
  String get cashuErrorMeltInsufficientFunds =>
      'Du hast nicht genug in der Wallet, um diese Rechnung und ihre Gebühren zu bezahlen.';

  @override
  String get cashuErrorMeltFailed =>
      'Die Zahlung ist nicht durchgegangen. Es wurde nichts bezahlt; die Sats sind wieder in deinem Guthaben.';

  @override
  String get lockEscrowTitle => 'Treuhand sperren';

  @override
  String get lockEscrowExplanation =>
      'Sperre dein E-Cash in einer 2-von-3-Treuhand bei der Mint dieses Nodes. Weder du noch der Käufer könnt es allein bewegen — und verschwindet der Node, holst du es nach Ablauf der Sperrfrist selbst zurück.';

  @override
  String get lockEscrowAmount => 'Treuhand';

  @override
  String get lockEscrowFee => 'Mostro-Gebühr';

  @override
  String get lockEscrowTotal => 'Gesamt';

  @override
  String get lockEscrowBalance => 'Dein Guthaben';

  @override
  String get lockEscrowConfirm => 'Treuhand sperren';

  @override
  String get lockEscrowFundWallet => 'Wallet aufladen';

  @override
  String get lockEscrowSubmitted => 'Treuhand gesperrt und gesendet';

  @override
  String get lockEscrowInsufficientFunds =>
      'Dein Guthaben deckt Treuhand und Gebühr nicht.';

  @override
  String get lockEscrowNotTheSeller =>
      'Nur der Verkäufer finanziert die Treuhand.';

  @override
  String get lockEscrowInvalidToken =>
      'Die Treuhand konnte nicht korrekt erstellt werden. Es wurde nichts gesendet.';

  @override
  String get lockEscrowFailed =>
      'Die Mint konnte die Treuhand nicht sperren. Dein Geld wurde nicht bewegt.';

  @override
  String lockEscrowMint(String mint) {
    return 'Mint: $mint';
  }

  @override
  String lockEscrowLocktime(int days) {
    return 'Von dir rückholbar nach $days Tagen';
  }

  @override
  String get lockEscrowRequestMissing =>
      'Für diesen Trade gibt es noch keine Treuhand-Anfrage. Warte, bis die Annahme des Käufers eintrifft, und versuche es erneut.';

  @override
  String get lockEscrowWrongTradeKey =>
      'Dieses Gerät hat nicht den Schlüssel, mit dem diese Order angenommen wurde. Stelle dein Konto auf dem Gerät wieder her, auf dem du den Trade begonnen hast.';

  @override
  String get lockEscrowLocktimeNotReached =>
      'Die Treuhand ist noch gesperrt. Nach Ablauf der Sperrfrist kannst du sie selbst zurückholen.';

  @override
  String get lockEscrowClockInvalid =>
      'Die Uhr deines Geräts geht falsch, daher lässt sich die Treuhand nicht korrekt datieren. Korrigiere das Datum und versuche es erneut.';

  @override
  String get lockEscrowRetry => 'Senden erneut versuchen';

  @override
  String get lockEscrowPendingSubmission =>
      'Deine Treuhand ist gesperrt, aber der Node hat sie nicht bestätigt. Ein erneuter Versuch ist sicher — es wird kein zweites Mal gesperrt.';

  @override
  String get lockEscrowMintNotSupported =>
      'Dieser Node lässt jede Order ihre Mint wählen, und diese App-Version kann die Treuhand nur auf einem Node mit einer einzigen Mint sperren.';

  @override
  String get lockEscrowNotRecorded =>
      'Die Treuhand hat den Node erreicht, aber dieses Gerät konnte keine Kopie speichern. Der Trade kann weiterlaufen, aber dieses Gerät kann die Treuhand nicht zurückfordern.';

  @override
  String get lockEscrowRejectedToken =>
      'Der Node hat diese Treuhand nicht angenommen. Sie wurde beiseitegelegt — sie kommt zu dir zurück, wenn ihre Sperre abläuft — und der nächste Versuch sperrt eine neue.';

  @override
  String get lockEscrowRejectedMint =>
      'Der Node verwendet eine andere Mint. Diese Treuhand wurde beiseitegelegt — sie kommt zu dir zurück, wenn ihre Sperre abläuft. Prüfe die Mint des Nodes, bevor du es erneut versuchst.';

  @override
  String get lockEscrowMintUnavailableAtNode =>
      'Der Node konnte die Mint nicht erreichen, um deine Treuhand zu prüfen. Versuche es erneut: Dieselbe Treuhand wird erneut gesendet, nichts wird doppelt gesperrt.';

  @override
  String get lockEscrowRejectedGeneric =>
      'Der Node hat die Treuhand abgelehnt. Sie bleibt auf diesem Gerät gespeichert; versuche es gleich noch einmal.';

  @override
  String get lockEscrowNoAnswer =>
      'Der Node hat noch nicht geantwortet. Deine Treuhand ist gespeichert; ein erneuter Versuch sendet dieselbe.';

  @override
  String get lockEscrowOrderMovedOn =>
      'Der Node meldet, dass diese Order nicht mehr auf die Treuhand wartet. Deine Treuhand bleibt auf diesem Gerät gespeichert; der Status des Trades aktualisiert sich, sobald der Node ihn meldet.';

  @override
  String get tradeHeadlineWaitingPaymentSellerCashu =>
      'Sperre die Treuhand, um den Trade zu starten';

  @override
  String get tradeWaitingPaymentSellerInstructionCashu =>
      'Sperre dein E-Cash in der Treuhand bei der Mint des Nodes. Das startet den Trade, und es kommt zu dir zurück, falls der Node verschwindet.';

  @override
  String get tradeBodyWaitingPaymentBuyerCashu =>
      'Der Verkäufer sperrt die Sats in der Treuhand. Sobald die Treuhand gesperrt ist, bist du mit der Zahlung dran.';

  @override
  String get shareChatKeyAction => 'Chat-Schlüssel mit dem Schlichter teilen';

  @override
  String get shareChatKeyTitle => 'Chat-Schlüssel mit dem Schlichter teilen?';

  @override
  String get shareChatKeyBody =>
      'Wenn du bestätigst, kann der Schlichter dieses Streitfalls den gesamten Chat zwischen dir und deiner Gegenpartei in dieser Order lesen, und nur diesen Chat: nicht die Chats deiner früheren oder späteren Trades. Das kann nicht rückgängig gemacht werden. Das Teilen ist freiwillig, hilft dem Schlichter aber, den Streitfall schneller zu lösen.';

  @override
  String get shareChatKeyConfirm => 'Teilen';

  @override
  String get chatKeySharedIndicator =>
      'Chat-Schlüssel mit dem Schlichter geteilt';

  @override
  String get shareChatKeyUnavailable =>
      'Der Chat-Schlüssel dieses Trades ist auf diesem Gerät nicht verfügbar.';

  @override
  String get moreReactions => 'Weitere Reaktionen';

  @override
  String get insertEmoji => 'Emoji einfügen';

  @override
  String messageReactionLabel(String emoji) {
    return 'Reaktion: $emoji';
  }

  @override
  String get reactionSendFailed =>
      'Die Reaktion konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get messageMenuHint => 'Nachrichtenmenü öffnen';

  @override
  String get cashuAnyMint => 'Beliebige Mint';

  @override
  String get settingsMintLabel => 'Mint';

  @override
  String get settingsMintCopied => 'Mint-URL kopiert';

  @override
  String get pwaInstallTitle => 'Mostro installieren';

  @override
  String get pwaInstallBody =>
      'Öffne sie vom Home-Bildschirm aus, im Vollbild, wie jede andere App.';

  @override
  String get pwaInstallAction => 'Installieren';

  @override
  String get pwaInstallNotNow => 'Nicht jetzt';

  @override
  String get pwaInstallSettingTitle => 'App installieren';

  @override
  String get pwaInstallStepsTitle => 'Mostro zum Home-Bildschirm hinzufügen';

  @override
  String get pwaInstallStepShare =>
      'Tippe in der Leiste deines Browsers auf „Teilen“.';

  @override
  String get pwaInstallStepAdd => 'Wähle „Zum Home-Bildschirm“.';

  @override
  String get pwaInstallStepsDone => 'Verstanden';

  @override
  String get myReputationTitle => 'Deine Reputation';

  @override
  String reputationRatingsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Bewertungen',
      one: '1 Bewertung',
      zero: 'keine Bewertungen',
    );
    return '$_temp0';
  }

  @override
  String reputationSince(String date) {
    return 'seit $date';
  }

  @override
  String get myReputationNoReviews =>
      'Noch keine Bewertungen. Deine Reputation beginnt mit deinem ersten bewerteten Trade.';

  @override
  String get myReputationPrivacyMode =>
      'Im vollständigen Privatsphäre-Modus wird keine Reputation geführt. Wähle unten den Reputationsmodus, um eine aufzubauen.';

  @override
  String get myReputationLoading => 'Dein Node wird gefragt…';

  @override
  String get myReputationUnavailable => 'Dein Node hat noch nicht geantwortet.';

  @override
  String myReputationOnNode(String node) {
    return 'Auf $node';
  }

  @override
  String get orderLinkTitle => 'Order-Link';

  @override
  String get orderLinkLooking => 'Order wird gesucht…';

  @override
  String orderLinkSwitching(String nodeName) {
    return 'Wechsel zu $nodeName…';
  }

  @override
  String get orderLinkInvalidTitle => 'Dieser Link lässt sich nicht öffnen';

  @override
  String get orderLinkInvalidBody =>
      'Er ist kein Link zu einer Mostro-Order, oder ein Teil fehlt.';

  @override
  String get orderLinkNotFoundBody =>
      'Kein Relay hat mit dieser Order geantwortet. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get orderLinkUnavailableTitle => 'Order nicht mehr verfügbar';

  @override
  String get orderLinkUnavailableBody =>
      'Jemand hat sie bereits angenommen, oder sie wurde storniert oder ist abgelaufen.';

  @override
  String get orderLinkFailedTitle => 'Die Order konnte nicht geöffnet werden';

  @override
  String get orderLinkOtherNodeTitle => 'Order auf einem anderen Node';

  @override
  String orderLinkOtherNodeBody(String nodeName) {
    return 'Diese Order wurde auf $nodeName veröffentlicht. Um sie zu sehen und anzunehmen, wechsle zu diesem Node.';
  }

  @override
  String get orderLinkUnknownNodeWarning =>
      'Dieser Node ist nicht in deiner Liste. Wechsle nur zu ihm, wenn du der Person vertraust, die dir den Link geschickt hat: Der Node, auf dem du handelst, wickelt deine Trades ab und entscheidet ihre Streitfälle.';

  @override
  String get nodeLinkTitle => 'Node-Link';

  @override
  String get nodeLinkChecking => 'Node wird geprüft…';

  @override
  String get nodeLinkInvalidBody =>
      'Er nennt keinen Mostro-Node, oder der Schlüssel des Nodes ist ungültig.';

  @override
  String get nodeLinkFailedTitle => 'Node konnte nicht gewechselt werden';

  @override
  String get nodeLinkUntrustedTitle => 'Unbekannter Node';

  @override
  String get nodeLinkUntrustedBody =>
      'Dieser Link führt zu einem Mostro-Node, der nicht zu den vertrauenswürdigen Nodes gehört. Die App wechselt über diesen Link nicht zu ihm.';

  @override
  String get nodeLinkImpersonationWarning =>
      'Jeder kann einen Node betreiben und ihm Namen und Bild eines vertrauenswürdigen geben. Vertraue einem Node nicht wegen seines Aussehens: Der Node, auf dem du handelst, verwahrt deine Sats treuhänderisch und entscheidet deine Streitfälle.';

  @override
  String get nodeLinkAddManually =>
      'Wenn du trotzdem einen nicht vertrauenswürdigen Node nutzen willst, füge ihn selbst in den Einstellungen unter Mostro-Node hinzu, oder wähle ihn dort aus, wenn du ihn schon hinzugefügt hast.';

  @override
  String get nodeLinkKeyLabel => 'Node-Schlüssel des Links';

  @override
  String get nodeLinkBackToBook => 'Zurück zum Orderbuch';

  @override
  String get nodeLinkOpenSettings => 'Einstellungen öffnen';

  @override
  String get reputationNodeDoesNotExport =>
      'Dieser Mostro exportiert keine Reputation.';

  @override
  String get reputationNodeDoesNotImport =>
      'Dieser Mostro importiert keine Reputation.';

  @override
  String get reputationIdentityRequired =>
      'Reputation kann nur von einem Konto übertragen werden, das seine Reputation behält. Schalte den vollständigen Privatsphäre-Modus aus und versuche es erneut.';

  @override
  String get reputationNotEligible =>
      'Dein Konto kann seine Reputation noch nicht exportieren: Es braucht mindestens 10 abgeschlossene Trades und 5 erhaltene Bewertungen.';

  @override
  String get reputationBoundToOtherIdentity =>
      'Deine Reputation dort ist bereits an eine andere Identität gebunden. Autorisiere den Wechsel mit der Identität, an die sie gebunden ist.';

  @override
  String get reputationInvalidRebind =>
      'Die Autorisierung zum Übertragen deiner Reputation ist ungültig oder abgelaufen. Erstelle eine neue.';

  @override
  String get reputationExpiredAttestation =>
      'Diese Reputation ist abgelaufen. Fordere sie erneut bei ihrer Quelle an.';

  @override
  String get reputationUntrustedIssuer =>
      'Dieser Mostro akzeptiert keine Reputation aus dieser Quelle.';

  @override
  String get reputationIdentityMismatch =>
      'Diese Reputation wurde für eine andere Identität ausgestellt als die, die du verwendest.';

  @override
  String get reputationAlreadyImported =>
      'Diese Reputation wurde auf diesem Mostro bereits importiert.';

  @override
  String get reputationInvalidAttestation =>
      'Das ist keine gültige Reputation. Fordere sie erneut bei ihrer Quelle an.';

  @override
  String get reputationImportTitle => 'Reputation importieren';

  @override
  String get reputationImportIntro =>
      'Bring die Reputation, die du auf lnp2pBot oder einem anderen Mostro verdient hast, auf diesen. Der Import verknüpft die beiden Konten: Die Quelle und dieser Mostro wissen, dass sie derselben Person gehören.';

  @override
  String get reputationOpenLnp2pbot => 'Von lnp2pBot holen';

  @override
  String get reputationPasteHint => 'Füge die erhaltene Reputation ein';

  @override
  String get reputationCheck => 'Prüfen';

  @override
  String get reputationImported => 'Deine Reputation wurde importiert.';

  @override
  String get reputationImportConfirm => 'In diesen Mostro importieren';

  @override
  String get reputationFiguresNote =>
      'Importierte Reputation wird zu deiner hiesigen addiert; deine Gegenparteien sehen beide zusammen.';

  @override
  String get reputationExportFailed =>
      'Dieser Mostro konnte deine Reputation nicht exportieren. Versuche es später noch einmal.';

  @override
  String get reputationExportUnexpectedIssuer =>
      'Dieser Mostro hat die Antwort mit einem anderen Schlüssel signiert als dem angekündigten. Wechsle zu einem anderen Mostro und zurück, um seine Angaben zu aktualisieren, und versuche es dann erneut.';

  @override
  String get reputationOpenLnp2pbotFailed =>
      'Telegram konnte nicht geöffnet werden. Öffne lnp2pBot selbst in Telegram und füge hier ein, was er dir schickt.';

  @override
  String get reputationIssuedByLnp2pbot => 'Ausgestellt von lnp2pBot';

  @override
  String reputationIssuedByMostro(String name) {
    return 'Ausgestellt vom Mostro $name';
  }

  @override
  String get reputationIssuedByUnknownKey =>
      'Ausgestellt von einem Schlüssel, den diese App nicht kennt:';

  @override
  String get reputationIdentityHint =>
      'Prüfe vor der Bestätigung in lnp2pBot, dass dort derselbe öffentliche Schlüssel angezeigt wird:';

  @override
  String get reputationUnavailable =>
      'Es konnte nicht geprüft werden, ob die Reputation importiert werden kann. Versuch es erneut.';

  @override
  String get reputationIdentityChanged =>
      'Deine Identität hat sich geändert. Prüfe den hier angezeigten öffentlichen Schlüssel, bevor du es erneut versuchst.';

  @override
  String get reputationSettingTitle => 'Reputation';

  @override
  String get reputationImportCardBody =>
      'Bring die auf lnp2pBot oder einem anderen Mostro verdiente Reputation hierher.';

  @override
  String get reputationExportTitle => 'Meine Reputation exportieren';

  @override
  String get reputationExportCardBody =>
      'Hol dir eine signierte Kopie der auf diesem Mostro verdienten Reputation, um sie auf einem anderen zu importieren.';

  @override
  String get reputationExportConfirmTitle => 'An diese Identität exportieren?';

  @override
  String reputationExportConfirmBody(String npub) {
    return 'Deine Reputation auf diesem Mostro wird für diese Identität exportiert:\n\n$npub\n\nNach dem Export ist sie an sie gebunden: Ein späterer Export für eine andere Identität erfordert eine mit dieser signierte Autorisierung.';
  }

  @override
  String get reputationExportConfirmButton => 'Exportieren';

  @override
  String get reputationExported =>
      'Deine Reputation ist bereit. Wechsle zu dem Mostro, auf dem du sie haben willst, und importiere sie; sie ist 7 Tage gültig.';

  @override
  String get reputationRebindTitle => 'Zu einer neuen Identität wechseln';

  @override
  String get reputationRebindBody =>
      'Signiere mit der Identität, an die deine Reputation jetzt gebunden ist, eine Autorisierung für die neue Identität: für diesen Mostro, oder für lnp2pBot, wenn du sie von dort geholt hast.';

  @override
  String get reputationNewIdentityHint => 'Neue Identität (npub oder Hex)';

  @override
  String get reputationRebindSignNode => 'Für diesen Mostro signieren';

  @override
  String get reputationRebindSignBot => 'Für lnp2pBot signieren';

  @override
  String get reputationRebindSign => 'Autorisierung signieren';

  @override
  String get reputationRebindSignedForNode =>
      'Füge sie mit der neuen Identität in das Autorisierungsfeld der Export-Karte ein und exportiere.';

  @override
  String get reputationRebindSignedForBot =>
      'lnp2pBot nimmt dies erst an, nachdem die neue Identität dort deine Reputation angefragt hat: falls noch nicht geschehen, öffne lnp2pBot mit der neuen Identität über „Von lnp2pBot holen“ im Import-Bildschirm und öffne danach keinen anderen Link zum Bot. Füge dies dann in diesem Chat ein und bestätige. Es gilt eine Stunde.';

  @override
  String get reputationInvalidIdentity =>
      'Das ist kein gültiger npub- oder Hex-Schlüssel.';

  @override
  String get reputationRebindInputHint =>
      'Autorisierung deiner bisherigen Identität (optional)';

  @override
  String get reputationRebindConfirmTitle => 'Diese Identität autorisieren?';

  @override
  String reputationRebindConfirmBody(String npub) {
    return 'Wer diese Identität besitzt, kann deine Reputation von diesem Mostro exportieren, und deine aktuelle Identität kann es nicht mehr:\n\n$npub\n\nSigniere nur für eine Identität, die dir gehört.';
  }

  @override
  String reputationRebindConfirmBodyBot(String npub) {
    return 'Wer diese Identität besitzt, kann deine Reputation von lnp2pBot exportieren, und deine aktuelle Identität kann es nicht mehr:\n\n$npub\n\nSigniere nur für eine Identität, die dir gehört.';
  }

  @override
  String get payoutPaidToLabel => 'Bezahlt an';

  @override
  String get payoutSendingToLabel => 'Wird gesendet an';

  @override
  String get payoutNotPaidLabel => 'Nicht bezahlt an';

  @override
  String get payoutChosenByLabel => 'Wie gewählt';

  @override
  String get payoutAmountLabel => 'Betrag';

  @override
  String get payoutHashLabel => 'Zahlungs-Hash';

  @override
  String get payoutTriedBeforeLabel => 'Vorher versucht';

  @override
  String payoutTriedBeforeValue(String destination, String outcome) {
    return '$destination · $outcome';
  }

  @override
  String get payoutNwcWallet => 'Deine NWC-Wallet';

  @override
  String payoutNwcWalletNamed(String name) {
    return '$name (NWC)';
  }

  @override
  String payoutInvoice(String invoice) {
    return 'Rechnung $invoice';
  }

  @override
  String get payoutSourceDefaultAddress => 'Deine Standardadresse';

  @override
  String get payoutSourceNwcWallet => 'Von deiner NWC-Wallet erstellt';

  @override
  String get payoutSourceEntered => 'Von dir eingegeben';

  @override
  String get payoutSourceNotRecordedHere => 'Auf diesem Gerät nicht erfasst';

  @override
  String get payoutOutcomePaidVerified => 'Bezahlt (verifiziert)';

  @override
  String get payoutPreimageLabel => 'Zahlungsnachweis';

  @override
  String get payoutPreimageCopied => 'Zahlungsnachweis kopiert';

  @override
  String get payoutNotRecordedHereBody =>
      'Dieses Gerät hat nicht erfasst, dass es diese Rechnung gesendet hat. Das ist nicht unbedingt ein Problem: Hast du eine Lightning-Adresse angegeben, hat deren Wallet diese Rechnung erstellt; es passiert auch, wenn du die Rechnung auf einem anderen Gerät gesendet hast oder wenn beim Speichern hier etwas schiefging. Da sie hier nicht erfasst ist, beruht die Zahlung auf dem Wort des Nodes.\n\nWenn du sie nicht erkennst, stelle sicher, dass niemand sonst deine geheimen Wörter hat.';

  @override
  String get payoutReportedPaidToLabel => 'Gemeldet an';

  @override
  String get payoutNodeSaysPaidLabel => 'Der Node sagt, er hat bezahlt';

  @override
  String get payoutOutcomeUnpaid =>
      'Nicht bezahlt: Der Node hat eine andere bezahlt';

  @override
  String get payoutOutcomeProofRefused =>
      'Nicht bestätigt: Der Nachweis des Nodes stimmt nicht';

  @override
  String get payoutOutcomeSubmitted => 'Ausstehend';

  @override
  String get payoutOutcomeRetrying => 'Fehlgeschlagen, neuer Versuch';

  @override
  String get payoutOutcomeFailed => 'Fehlgeschlagen';

  @override
  String payoutOutcomeFailedAttempts(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nach $countString Versuchen fehlgeschlagen',
      one: 'Nach 1 Versuch fehlgeschlagen',
    );
    return '$_temp0';
  }

  @override
  String get payoutOutcomeRejected => 'Vom Node abgelehnt';

  @override
  String get payoutOutcomePaid => 'Bezahlt, laut Node';

  @override
  String get payoutHashCopied => 'Zahlungs-Hash kopiert';

  @override
  String get takeOrderPayoutLabel => 'Deine Sats gehen an';

  @override
  String get takeOrderPayoutInvoice => 'Eine Rechnung, die du hinzufügst';

  @override
  String get takeOrderPayoutChangeHint => 'Ändern, wohin deine Sats gehen';

  @override
  String takeOrderPayoutNoteDefault(String address) {
    return 'Deine Sats werden an $address gesendet, deine Standard-Lightning-Adresse.';
  }

  @override
  String takeOrderPayoutNoteAddress(String address) {
    return 'Deine Sats werden an $address gesendet, nur für diesen Trade.';
  }

  @override
  String get takeOrderPayoutNoteInvoice =>
      'Nachdem du die Order angenommen hast, fügst du die Rechnung hinzu, an die deine Sats gezahlt werden.';

  @override
  String get takeOrderPayoutSheetTitle => 'Wohin deine Sats gehen';

  @override
  String get takeOrderPayoutSheetDefault => 'Meine Standard-Lightning-Adresse';

  @override
  String get takeOrderPayoutSheetOther => 'Eine andere Lightning-Adresse';

  @override
  String get takeOrderPayoutSheetInvoice =>
      'Eine Rechnung, die ich nach dem Annehmen hinzufüge';

  @override
  String get takeOrderPayoutSheetApply => 'Für diesen Trade verwenden';

  @override
  String invoicePayoutFailed(String destination) {
    return 'Die Zahlung an $destination ist fehlgeschlagen.';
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
          'Die Zahlung an $destination ist nach $countString Versuchen fehlgeschlagen.',
      one: 'Die Zahlung an $destination ist nach 1 Versuch fehlgeschlagen.',
    );
    return '$_temp0';
  }

  @override
  String get invoicePayoutFailedNwc =>
      'Deine NWC-Wallet erstellt eine neue Rechnung für diese Sats.';

  @override
  String invoicePayoutFailedNwcNamed(String name) {
    return '$name erstellt eine neue Rechnung für diese Sats.';
  }

  @override
  String get invoicePayoutFailedManual =>
      'Füge eine neue Rechnung hinzu, um deine Sats zu erhalten.';

  @override
  String get tradeCardPayoutFailedTitle =>
      'Mostro konnte dir deine Sats nicht senden';

  @override
  String get tradeCardPayoutFailedMessage =>
      'Mostro konnte deine Sats nicht an die angegebene Adresse oder Rechnung senden. Öffne den Trade, um zu sehen, welche fehlgeschlagen ist, und füge eine neue Rechnung hinzu, falls noch nötig.';

  @override
  String get tradeCardOrderPublishedTitle => 'Order veröffentlicht';

  @override
  String get tradeCardOrderPublishedMessage =>
      'Deine Order ist jetzt im Orderbuch, und andere Nutzer können sie annehmen.';

  @override
  String get tradeCardTakerLeftTitle => 'Order wieder im Orderbuch';

  @override
  String get tradeCardTakerLeftMessage =>
      'Die Gegenpartei hat den Trade nicht fortgesetzt. Deine Order ist wieder im Orderbuch, und andere Nutzer können sie annehmen.';

  @override
  String get payoutInvoiceLabel => 'Rechnung';

  @override
  String get payoutInvoiceCopied => 'Rechnung kopiert';

  @override
  String get payoutWillGoToLabel => 'Die Sats gehen an';

  @override
  String get payoutMaybePaidToLabel => 'Vielleicht bezahlt an';

  @override
  String get payoutOutcomeReplaced => 'Durch einen späteren ersetzt';

  @override
  String get payoutOutcomeMaybePaid =>
      'An diesen oder einen anderen hier gelisteten bezahlt';

  @override
  String otherNodeCardLine(String nodeName) {
    return 'Trade auf Node: $nodeName';
  }

  @override
  String get otherNodeCardDialogTitle => 'Trade auf einem anderen Node';

  @override
  String otherNodeCardSwitchPrompt(String nodeName) {
    return 'Möchtest du zum Node $nodeName wechseln?';
  }

  @override
  String get stablecoinsGroupHeader => 'Stablecoins';

  @override
  String get bitcoinNetworksGroupHeader => 'Bitcoin in anderen Netzwerken';

  @override
  String marketPriceNotQuotedByNode(String code) {
    return 'Dieser Node bietet für $code keinen Marktpreis an. Gib einen festen Betrag in Sats an.';
  }

  @override
  String get moveBannerTitle => 'Mostro hat eine neue Adresse';

  @override
  String get moveBannerBody =>
      'Die Web-App ist jetzt unter app.mostro.network, einer eigenen Adresse, die deine Wörter besser schützt. Zieh dein Konto dorthin um.';

  @override
  String get moveBannerNotNow => 'Nicht jetzt';

  @override
  String get moveBannerAction => 'Konto umziehen';

  @override
  String get moveScreenTitle => 'Zur neuen Adresse umziehen';

  @override
  String get moveScreenIntro =>
      'Die Web-App zieht nach app.mostro.network um. Dieser Browser behält dein Konto hier, und die neue Adresse startet leer: deine 12 Wörter bringen dein Konto dorthin.';

  @override
  String get moveStepTradesTitle => 'Laufende Trades';

  @override
  String get moveStepTradesNone => 'Kein laufender Trade.';

  @override
  String moveStepTradesSome(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Trades sind nicht abgeschlossen.',
      one: '1 Trade ist nicht abgeschlossen.',
    );
    return '$_temp0 Schließ sie hier ab, wenn du kannst. Sonst kommen sie an der neuen Adresse zurück, wenn du deine Wörter importierst und den Node wählst, auf dem du sie gemacht hast.';
  }

  @override
  String get moveStepTradesUnknown =>
      'Deine Trades konnten nicht geprüft werden. Laufende Trades kommen an der neuen Adresse zurück, wenn du deine Wörter importierst und den Node wählst, auf dem du sie gemacht hast.';

  @override
  String moveStepTradesSomePrivate(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Trades sind nicht abgeschlossen.',
      one: '1 Trade ist nicht abgeschlossen.',
    );
    return '$_temp0 Trades im vollständigen Privatsphäre-Modus kommen mit deinen Wörtern nicht zurück: Schließ sie zuerst hier ab, sonst gehen sie verloren.';
  }

  @override
  String get moveStepTradesUnknownPrivate =>
      'Deine Trades konnten nicht geprüft werden. Trades im vollständigen Privatsphäre-Modus kommen mit deinen Wörtern nicht zurück: Schließ deine zuerst hier ab, sonst gehen sie verloren.';

  @override
  String get moveStepFundsTitle => 'Auszahlungen und Ecash';

  @override
  String get moveStepFundsNone => 'Nichts bleibt zurück.';

  @override
  String get moveStepFundsSome =>
      'Du hast eine Einlage-Auszahlung offen oder Ecash in der Wallet dieses Browsers. Sie ziehen nicht mit deinen Wörtern um: hol sie dir oder gib sie hier zuerst aus, sonst sind sie verloren.';

  @override
  String get moveStepFundsUnknown =>
      'Einlage-Auszahlungen oder Ecash in diesem Browser konnten nicht geprüft werden. Hol dir vorhandene hier zuerst, sonst sind sie verloren.';

  @override
  String get moveStepFundsAcknowledge =>
      'Ich verstehe, dass sie verloren gehen';

  @override
  String get moveStepBackupTitle => 'Deine 12 Wörter';

  @override
  String get moveStepBackupDone =>
      'Gesichert. Halte sie bereit: du gibst sie an der neuen Adresse ein.';

  @override
  String get moveStepBackupNeeded =>
      'Sichere sie zuerst: mit ihnen ziehst du dein Konto um.';

  @override
  String get moveStepBackupAction => 'Jetzt sichern';

  @override
  String get moveOpenNewAddress => 'app.mostro.network öffnen';

  @override
  String get moveOpenFailed =>
      'Die neue Adresse konnte nicht geöffnet werden. Geh selbst auf app.mostro.network/#/migrate.';

  @override
  String get moveForgetLink => 'Mein Konto in diesem Browser vergessen';

  @override
  String get moveForgetDialogTitle => 'Konto hier vergessen?';

  @override
  String get moveForgetDialogBody =>
      'Tu das erst, wenn dein Konto auf app.mostro.network funktioniert: du hast dort deine Wörter importiert und deine Trades sind zurück. Dieser Browser löscht dann deine Wörter, Trades und Chats an dieser Adresse und legt stattdessen ein leeres Konto an.';

  @override
  String get moveForgetConfirm => 'Mein Konto in diesem Browser vergessen';

  @override
  String get moveForgetDone => 'Dein Konto ist in diesem Browser vergessen.';

  @override
  String get moveForgetFailed =>
      'Dein Konto konnte hier nicht vergessen werden. Nichts wurde geändert.';

  @override
  String get moveForgetNotSaved =>
      'Dein Konto wurde aus dieser Sitzung entfernt, aber dieser Browser konnte die Änderung nicht speichern. Versuch es noch einmal.';

  @override
  String get walkthroughImportLink =>
      'Ich nutze Mostro schon: meine Wörter importieren';

  @override
  String get migrateTitle => 'Konto importieren';

  @override
  String get migrateHeading => 'Du nutzt Mostro schon?';

  @override
  String get migrateBody =>
      'Hol dein Konto mit den 12 geheimen Wörtern hierher, die du gesichert hast. Deine Reputation kommt mit, und der Node schickt dir deine Trades zurück.';

  @override
  String get migrateOldAddressNote =>
      'Du kommst von der alten Webadresse, mostro.network/app? Sichere dort zuerst deine Wörter und importiere sie dann hier.';

  @override
  String get migrateImportButton => 'Meine Wörter importieren';

  @override
  String get migrateStartFresh => 'Ich bin neu bei Mostro';

  @override
  String get migrateImporting => 'Konto wird importiert…';

  @override
  String get migrateFirstRunNotSaved =>
      'Dein Konto ist importiert, aber die App konnte nicht speichern, dass die Einrichtung fertig ist. Vielleicht siehst du die Einführung noch einmal.';

  @override
  String deviceClockAheadTitle(String amount) {
    return 'Die Uhr deines Geräts geht $amount vor';
  }

  @override
  String deviceClockBehindTitle(String amount) {
    return 'Die Uhr deines Geräts geht $amount nach';
  }

  @override
  String get deviceClockWrongBody =>
      'Orders, Chat und deine Wallet funktionieren möglicherweise nicht. Aktiviere Datum und Uhrzeit automatisch.';

  @override
  String get deviceClockUnverifiedTitle =>
      'Die Uhr deines Geräts konnte nicht geprüft werden';

  @override
  String get deviceClockUnverifiedBody =>
      'Von den Relays war keine zuverlässige Uhrzeit zu erhalten. Wenn deine Uhr falsch geht, funktionieren Orders, Chat und deine Wallet möglicherweise nicht. Stelle sicher, dass Datum und Uhrzeit automatisch eingestellt werden.';

  @override
  String get deviceClockOpenSettings => 'Datumseinstellungen';

  @override
  String deviceClockMinutes(int count) {
    return '$count Min.';
  }

  @override
  String get drawerSupportMenuItem => 'Support';

  @override
  String get supportScreenTitle => 'Support';

  @override
  String get supportGeneralSection => 'Mostro-Support';

  @override
  String get supportNoNodeChannels =>
      'Die App kennt keine Support-Kanäle für diesen Node. Frag oben beim Mostro-Support.';

  @override
  String get supportWebsiteLabel => 'Website';

  @override
  String get supportGeneralNote =>
      'Allgemeine Support-Kanäle von Mostro und seinem Node. Jede Community ist unabhängig und bietet Support über ihre eigenen Kanäle.';

  @override
  String get supportCommunitySubtitle => 'Support der Community deines Nodes';

  @override
  String get identityUnreadableTitle =>
      'Deine geheimen Wörter konnten nicht gelesen werden';

  @override
  String get identityUnreadableBody =>
      'Schließe die App vollständig und öffne sie erneut. Bis dahin kannst du Aufträge ansehen, aber keine erstellen oder annehmen.';

  @override
  String get identityUnreadableAccountBody =>
      'Schließe die App vollständig und öffne sie erneut. Wenn das weiterhin passiert, importiere deine geheimen Wörter oder generiere einen neuen Nutzer.';

  @override
  String get identityNotSavedTitle =>
      'Dein Nutzer konnte nicht gespeichert werden';

  @override
  String get identityNotSavedBody =>
      'Dieses Gerät hat das Speichern deiner geheimen Wörter nicht zugelassen. Schließe die App und öffne sie erneut. Bis dahin kannst du Aufträge ansehen, aber keine erstellen oder annehmen.';

  @override
  String get identityProblemOpenAccount => 'Zum Konto';

  @override
  String get identityNotSavedMessage =>
      'Dein Nutzer konnte auf diesem Gerät nicht gespeichert werden. Schließe die App und öffne sie erneut.';

  @override
  String get identityStorageRefusedMessage =>
      'Dieses Gerät kann gerade keinen Nutzer speichern, daher wurde nichts geändert. Schließe die App und öffne sie erneut.';

  @override
  String get importFailedMessage =>
      'Der Nutzer konnte nicht importiert werden. Die Ursache findest du in den Protokollen in den Einstellungen.';

  @override
  String get replaceUnreadableIdentityTitle =>
      'Nutzer auf diesem Gerät ersetzen?';

  @override
  String get replaceUnreadableIdentityBody =>
      'Dein aktueller Nutzer konnte nicht gelesen werden, ist aber nach einem Neustart der App vielleicht wieder da. Wenn du ohne seine geheimen Wörter fortfährst, kannst du ihn samt seinen offenen Trades endgültig verlieren.';
}
