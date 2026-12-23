// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Mostro';

  @override
  String get loading => 'Cargando…';

  @override
  String get actionFailedAnnouncement => 'Acción fallida';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get done => 'Listo';

  @override
  String get skip => 'Omitir';

  @override
  String get chatTimestampYesterday => 'Ayer';

  @override
  String get disputesEmptyState => 'Tus disputas aparecerán aquí';

  @override
  String get disputeAttachFile => 'Adjuntar archivo';

  @override
  String get disputeWriteMessageHint => 'Escribe un mensaje…';

  @override
  String get disputeSend => 'Enviar';

  @override
  String get orderDispute => 'Disputa de orden';

  @override
  String get disputeSolverAssigned =>
      'Un resolutor ha tomado tu disputa. Se pondrá en contacto contigo aquí en breve.';

  @override
  String get disputeChatClosed =>
      'Esta disputa ha sido resuelta. El chat está cerrado.';

  @override
  String get messageCopied => 'Copiado';

  @override
  String get disputeLoadError =>
      'No se pudieron cargar las disputas. Por favor, inténtalo de nuevo.';

  @override
  String get disputeSolverNotAssigned =>
      'Ningún resolutor ha tomado esta disputa todavía. Podrás escribir cuando alguno lo haga.';

  @override
  String get disputeNotFound => 'Disputa no encontrada.';

  @override
  String get disputeNotFoundForOrder =>
      'No se encontró ninguna disputa para esta orden.';

  @override
  String get disputeResolved => 'Resuelta';

  @override
  String get disputeSuccessfullyCompleted => 'Completado con éxito';

  @override
  String get disputeCoopCancelMessage =>
      'La orden fue cancelada cooperativamente. No se transfirieron fondos.';

  @override
  String orderLabel(String orderId) {
    return 'Orden $orderId';
  }

  @override
  String get disputeStatusClosed => 'Cerrada';

  @override
  String disputeWith(String role, String counterparty) {
    return 'Disputa con $role: $counterparty';
  }

  @override
  String get seller => 'Vendedor';

  @override
  String get buyer => 'Comprador';

  @override
  String get disputeStatusInitiated => 'Iniciada';

  @override
  String get disputeStatusInProgress => 'En progreso';

  @override
  String get disputeStatusResolved => 'Resuelta';

  @override
  String get disputeInProgress =>
      'Esta disputa está actualmente en progreso. Un resolutor está revisando tu caso.';

  @override
  String get disputeInstruction1 =>
      'Espera a que un resolutor tome tu disputa. Una vez que llegue, comparte cualquier evidencia relevante para ayudar a aclarar la situación.';

  @override
  String get disputeInstruction2 =>
      'La decisión final se tomará en base a la evidencia presentada.';

  @override
  String get disputeInstruction3 =>
      'Si no respondes, el sistema asumirá que no deseas cooperar y podrías perder la disputa.';

  @override
  String disputeOpenedByYouAgainstSeller(String counterparty) {
    return 'Abriste esta disputa contra el vendedor $counterparty, lee atentamente a continuación:';
  }

  @override
  String disputeOpenedByYouAgainstBuyer(String counterparty) {
    return 'Abriste esta disputa contra el comprador $counterparty, lee atentamente a continuación:';
  }

  @override
  String get disputeWaitingForAdmin => 'Esperando que se asigne un resolutor';

  @override
  String get disputeLostFundsToBuyer =>
      'El resolutor decidió la disputa a favor del comprador. Los sats fueron liberados al comprador.';

  @override
  String get disputeLostFundsToSeller =>
      'El resolutor canceló la orden y devolvió los sats al vendedor. No recibiste los sats.';

  @override
  String get walkthroughWelcomeTitle => 'Bitcoin P2P sin KYC';

  @override
  String get walkthroughWelcomeBody1 =>
      'Mostro es un exchange peer-to-peer que te permite comprar y vender Bitcoin con cualquier moneda y método de pago, sin KYC y sin entregar tus datos a nadie.';

  @override
  String get walkthroughWelcomeBody2 =>
      'Está construido sobre Nostr, lo que lo hace resistente a la censura. Nadie puede impedirte operar.';

  @override
  String get walkthroughPrivacyTitle => 'Privacidad por defecto';

  @override
  String get walkthroughPrivacyBody1 =>
      'Mostro genera una identidad nueva para cada operación, así nadie puede vincular unas con otras.';

  @override
  String get walkthroughPrivacyBody2 =>
      'También puedes decidir cuánta privacidad quieres:';

  @override
  String get walkthroughReputationModeName => 'Modo reputación';

  @override
  String get walkthroughReputationModeBody =>
      'Permite que otros vean tus operaciones exitosas y tu nivel de confianza.';

  @override
  String get walkthroughFullPrivacyModeName => 'Modo privacidad total';

  @override
  String get walkthroughFullPrivacyModeBody =>
      'No se construye reputación, pero tu actividad es completamente anónima.';

  @override
  String get walkthroughPrivacyFooter =>
      'Cambia de modo cuando quieras desde la pantalla de Cuenta. Ahí también deberías guardar tus palabras secretas: son la única forma de recuperar tu cuenta.';

  @override
  String get walkthroughHeldTitle => 'Seguridad en cada paso';

  @override
  String get walkthroughHeldBody1 =>
      'Los sats del vendedor quedan bloqueados hasta que termina la operación. Esto protege a ambas partes.';

  @override
  String get walkthroughHeldBody2 =>
      'La aplicación también está pensada para que cualquier persona la use de forma intuitiva y sencilla.';

  @override
  String get walkthroughChatTitle => 'Chat totalmente cifrado';

  @override
  String get walkthroughChatBody1 =>
      'Cada operación tiene su propio chat privado, cifrado de extremo a extremo. Solo tú y tu contraparte pueden leerlo, salvo que uno de los dos comparta su clave.';

  @override
  String get walkthroughChatBody2 =>
      'En caso de disputa, compartir esa clave con un resolutor le permite leer el chat y ayudar a solucionarla.';

  @override
  String get walkthroughTakeTitle => 'Toma una orden';

  @override
  String get walkthroughTakeBody1 =>
      'Explora el libro de órdenes, elige una orden que te convenga y sigue la operación paso a paso.';

  @override
  String get walkthroughTakeBody2 =>
      'Podrás ver el perfil de tu contraparte, chatear de forma segura y completar la operación sin complicaciones.';

  @override
  String get walkthroughMakeTitle => '¿No encuentras lo que necesitas?';

  @override
  String get walkthroughMakeBody1 =>
      'También puedes crear tu propia orden y esperar a que alguien la tome.';

  @override
  String get walkthroughMakeBody2 =>
      'Indica el monto y tu método de pago preferido. Mostro se encarga del resto.';

  @override
  String get walkthroughNext => 'Siguiente';

  @override
  String walkthroughStepCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String walkthroughStepSemantics(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get tabBuyBtc => 'Comprar BTC';

  @override
  String get tabSellBtc => 'Vender BTC';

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
      other: '$countString filtros activos',
      one: '1 filtro activo',
    );
    return '$_temp0';
  }

  @override
  String get noOrdersAvailable => 'No hay órdenes disponibles';

  @override
  String get justNow => 'ahora mismo';

  @override
  String minutesAgo(int m) {
    return 'hace ${m}m';
  }

  @override
  String hoursAgo(int h) {
    return 'hace ${h}h';
  }

  @override
  String daysAgo(int d) {
    return 'hace ${d}d';
  }

  @override
  String get invoiceRejected =>
      'El nodo rechazó esta factura. Revisa su monto y su expiración y agrega una nueva.';

  @override
  String get invoiceCopied => 'Factura copiada';

  @override
  String get submitButtonLabel => 'Enviar';

  @override
  String get orderAlreadyTaken => 'La orden ya fue tomada';

  @override
  String get nodeProtocolUnsupported =>
      'Este nodo Mostro usa una versión del protocolo que esta app no soporta. Elige otro nodo en Configuración o busca una actualización de la app';

  @override
  String get nodeCapabilitiesUnknown =>
      'Aún se está comprobando qué soporta el nodo Mostro seleccionado. Inténtalo de nuevo en un momento';

  @override
  String get tradeOnOtherNode =>
      'Esta operación pertenece a otro nodo Mostro. Cambia a ese nodo para continuar con ella';

  @override
  String get mostroMaintenanceMode =>
      'El nodo Mostro al que estás conectado está en mantenimiento. Inténtalo más tarde o conéctate a otro nodo Mostro desde Configuración';

  @override
  String get storageUnavailable =>
      'La app no puede crear ni tomar órdenes mientras su base de datos local no esté disponible. Reinicia la app e inténtalo de nuevo';

  @override
  String get rangeOrderWithSats =>
      'Una orden de rango no puede tener un monto fijo en sats: se cotiza a precio de mercado al tomarla.';

  @override
  String get orderIdCopied => 'ID de orden copiado';

  @override
  String get comingSoonMessage => 'Próximamente';

  @override
  String get tradeStatusCompleted => 'Completada';

  @override
  String get tradeStatusCancelled => 'Cancelada';

  @override
  String get tradeStatusDisputed => 'En disputa';

  @override
  String get accountScreenTitle => 'Cuenta';

  @override
  String get secretWordsTitle => 'Palabras secretas';

  @override
  String get privacyCardTitle => 'Privacidad';

  @override
  String get reputationMode => 'Modo reputación';

  @override
  String get reputationModeSubtitle =>
      'Tus operaciones suman a tu reputación pública';

  @override
  String get fullPrivacyMode => 'Modo privacidad total';

  @override
  String get fullPrivacyModeSubtitle =>
      'Cada operación usa una identidad nueva, sin reputación';

  @override
  String get generateNewUserButton => 'Generar nuevo usuario';

  @override
  String get importMostroUserButton => 'Importar usuario de Mostro';

  @override
  String get generateNewUserDialogTitle => '¿Generar nuevo usuario?';

  @override
  String get generateNewUserDialogContent =>
      'Esto creará una identidad completamente nueva. Tus palabras secretas actuales dejarán de funcionar — asegúrate de tenerlas respaldadas antes de continuar.';

  @override
  String get continueButtonLabel => 'Continuar';

  @override
  String get importMnemonicDialogTitle => 'Importar palabras secretas';

  @override
  String get importMnemonicHintText => 'Ingresa tus 12 palabras secretas';

  @override
  String get importButtonLabel => 'Importar';

  @override
  String get refreshUserDialogTitle => '¿Actualizar usuario?';

  @override
  String get refreshUserDialogContent =>
      'Esto volverá a obtener tus operaciones y órdenes desde la instancia de Mostro. Úsalo si crees que tus datos están desincronizados o faltan órdenes.';

  @override
  String get hideButtonLabel => 'Ocultar';

  @override
  String get showWordsButton => 'Mostrar palabras';

  @override
  String get settingsScreenTitle => 'Configuración';

  @override
  String get languageSettingTitle => 'Idioma';

  @override
  String get appearanceSettingTitle => 'Apariencia';

  @override
  String get appearanceDialogTitle => 'Apariencia';

  @override
  String get fiatCurrencyUnset => 'Sin configurar';

  @override
  String get lightningAddressSettingTitle => 'Dirección Lightning';

  @override
  String get nwcWalletSettingTitle => 'Billetera NWC';

  @override
  String get relaysSettingTitle => 'Relays';

  @override
  String get pushNotificationsSettingTitle => 'Notificaciones push';

  @override
  String get logReportSettingTitle => 'Informe de registros';

  @override
  String get mostroNodeSettingTitle => 'Nodo Mostro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeSystemDefault => 'Predeterminado del sistema';

  @override
  String get lightningAddressDialogTitle => 'Dirección Lightning';

  @override
  String get lightningAddressHintText => 'usuario@dominio.com';

  @override
  String get invalidLightningAddressFormat =>
      'Debe tener el formato usuario@dominio';

  @override
  String get clearButtonLabel => 'Limpiar';

  @override
  String get saveButtonLabel => 'Guardar';

  @override
  String get scanQrCodeTitle => 'Escanear código QR';

  @override
  String get selectLanguageTitle => 'Seleccionar idioma';

  @override
  String get selectCurrencyDialogTitle => 'Seleccionar moneda';

  @override
  String get addRelayDialogTitle => 'Agregar relay';

  @override
  String get addButtonLabel => 'Agregar';

  @override
  String get relayHintText => 'wss://relay.example.com';

  @override
  String get relayErrorMustStartWithWss => 'Debe comenzar con wss://';

  @override
  String get relayErrorUrlTooShort => 'La URL es demasiado corta';

  @override
  String get relayErrorDuplicate => 'El relay ya está en la lista';

  @override
  String get pasteQrCodeHeading => 'Pegar contenido del código QR';

  @override
  String get pasteButtonLabel => 'Pegar';

  @override
  String get clipboardEmptyError => 'El portapapeles está vacío';

  @override
  String get enterValueError => 'Por favor ingresa un valor';

  @override
  String get trustedBadgeLabel => 'De confianza';

  @override
  String get confirmButtonLabel => 'Confirmar';

  @override
  String get selectMostroNode => 'Elegir nodo';

  @override
  String get addCustomNode => 'Agregar nodo propio';

  @override
  String get nodePubkeyFieldLabel => 'Clave pública';

  @override
  String get nodePubkeyFieldHint => 'Hex de 64 caracteres o npub…';

  @override
  String get nodeNameOptionalLabel => 'Nombre (opcional)';

  @override
  String get invalidPubkeyFormat =>
      'Ingresa una clave pública válida (hex de 64 caracteres o npub)';

  @override
  String get privateKeyNotAllowed =>
      'Eso es una clave privada — nunca la compartas. Ingresa la clave pública del nodo';

  @override
  String get nodeAlreadyExists => 'Este nodo ya está en la lista';

  @override
  String get nodeAddedSuccess => 'Nodo agregado';

  @override
  String nodeSwitchedSuccess(String nodeName) {
    return 'Ahora usas $nodeName';
  }

  @override
  String get errorSwitchingNode => 'No se pudo cambiar de nodo';

  @override
  String get cannotRemoveActiveNode =>
      'El nodo activo no se puede eliminar — cambia primero a otro nodo';

  @override
  String get deleteCustomNodeTitle => 'Eliminar nodo';

  @override
  String get deleteCustomNodeMessage =>
      '¿Eliminar este nodo personalizado de tu lista?';

  @override
  String get deleteCustomNodeConfirm => 'Eliminar';

  @override
  String get nodeRemovedSuccess => 'Nodo eliminado';

  @override
  String get nodeStorageUnavailable =>
      'La base de datos local no está lista. Reinicia la app e inténtalo de nuevo';

  @override
  String nodeSelectorSubtitle(String code) {
    return 'Órdenes y monedas de $code, tu moneda';
  }

  @override
  String get nodeSelectorSubtitleNoCurrency => 'Órdenes abiertas en cada nodo';

  @override
  String nodeMissingCurrencyChip(String code) {
    return 'SIN $code';
  }

  @override
  String get nodeOrdersNowLabel => 'órdenes ahora';

  @override
  String get nodeNoOrdersLabel => 'sin órdenes';

  @override
  String nodeOrdersInCurrency(int count, String code) {
    return '· $count en $code';
  }

  @override
  String get nodeFeeLabel => 'comisión';

  @override
  String get nodeFeeTooltip =>
      'Mostro reparte la comisión entre las dos partes.';

  @override
  String get nodePerTradeLabel => 'por operación';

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
    return 'Depósito $pct%';
  }

  @override
  String get nodeBondNone => 'Sin depósito';

  @override
  String nodeStatusOnline(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString órdenes',
      one: '1 orden',
    );
    return 'En línea · $_temp0';
  }

  @override
  String get nodeStatusNoUsefulOrders => 'Sin órdenes en tus monedas';

  @override
  String nodeStatusUnreachable(String ago) {
    return 'No responde · última señal $ago';
  }

  @override
  String get nodeStatusUnreachableNoSignal => 'No responde';

  @override
  String get nodeChoiceSubtitle =>
      'Selecciona el nodo Mostro en el que quieres operar';

  @override
  String get nodeOperatorDisclaimer =>
      'El equipo de desarrollo de Mostro no se hace responsable del uso que los operadores de nodos hagan de la plataforma. Cada operador controla su propio nodo Mostro y es el único responsable de sus acciones. Al usar Mostro, aceptas la plena responsabilidad de tus operaciones y reconoces que el equipo de desarrollo no tiene control sobre los operadores de nodos individuales.';

  @override
  String get nodeChoiceConfirm => 'Usar este nodo';

  @override
  String get nodeChoiceSaveFailed =>
      'No se pudo guardar tu elección. Inténtalo de nuevo.';

  @override
  String get nodeVerifyKeyWarning =>
      'Verifica la clave con el operador. Un nodo falso puede ver tus órdenes.';

  @override
  String get nodeInvalidPubkeyShort => 'Esta no es una clave pública válida.';

  @override
  String get nodeNameFieldHint => 'Mostro local';

  @override
  String get nodePubkeyCopied => 'Clave copiada';

  @override
  String get nodeNotSelectableOffline => 'Este nodo no responde';

  @override
  String get nodeStatsLoading => 'Cargando datos del nodo';

  @override
  String get nodeSwitchConfirmTitle => '¿Cambiar de nodo?';

  @override
  String nodeSwitchConfirmBody(String currentNode, String newNode) {
    return 'Tienes una operación en curso en $currentNode. Sigue ahí; el libro pasará a mostrar $newNode.';
  }

  @override
  String get nodeSwitchConfirmAction => 'Cambiar de nodo';

  @override
  String get nodeTradesCheckFailed =>
      'No se pudieron consultar tus operaciones. Inténtalo de nuevo.';

  @override
  String get notificationsScreenTitle => 'Notificaciones';

  @override
  String get markAllAsReadMenuItem => 'Marcar todo como leído';

  @override
  String get clearAllMenuItem => 'Borrar todo';

  @override
  String get youMustBackUpYourAccount =>
      'Debes hacer una copia de seguridad de tu cuenta';

  @override
  String get tapToViewAndSaveSecretWords =>
      'Toca para ver y guardar tus palabras secretas.';

  @override
  String get noNotifications => 'Sin notificaciones';

  @override
  String get markAsRead => 'Marcar como leído';

  @override
  String get deleteNotificationLabel => 'Eliminar';

  @override
  String get rateScreenHeader => 'CALIFICAR';

  @override
  String get successfulOrder => 'Orden exitosa';

  @override
  String get closeRatingButton => 'CERRAR';

  @override
  String get aboutScreenTitle => 'Acerca de';

  @override
  String get linkCopiedToClipboard => 'Enlace copiado al portapapeles';

  @override
  String get pubkeyLabel => 'Clave pública';

  @override
  String get relaysLabel => 'Relays';

  @override
  String get footerTagline => 'Código abierto. Sin custodia. Privado.';

  @override
  String get drawerTitle => 'Mostro';

  @override
  String get drawerTagline => 'Exchange P2P';

  @override
  String get drawerStageBadge => 'Beta';

  @override
  String drawerVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get drawerAccountMenuItem => 'Cuenta';

  @override
  String get drawerSettingsMenuItem => 'Configuración';

  @override
  String get drawerAboutMenuItem => 'Acerca de';

  @override
  String get navOrderBook => 'Libro de órdenes';

  @override
  String get navMyTrades => 'Mis operaciones';

  @override
  String get navChat => 'Chat';

  @override
  String get loadingOrders => 'Cargando órdenes…';

  @override
  String get errorLoadingOrders =>
      'No se pudieron cargar las órdenes. Comprueba tu conexión.';

  @override
  String get retry => 'Reintentar';

  @override
  String disableRelayLabel(String url) {
    return 'Desactivar relay $url';
  }

  @override
  String enableRelayLabel(String url) {
    return 'Activar relay $url';
  }

  @override
  String get removeRelayTooltip => 'Eliminar relay';

  @override
  String get relayAddFailed => 'No se pudo agregar el relay';

  @override
  String get relayRemoveFailed => 'Error al eliminar el relay';

  @override
  String get backupRitualSecondFailureMessage =>
      'Eso fue incorrecto de nuevo. Por favor revisa y respalda tus palabras secretas, luego verifica desde el principio.';

  @override
  String get cancelTradeDialogTitle => '¿Cancelar operación?';

  @override
  String get cancelTradeDialogContent =>
      'Se solicita una cancelación cooperativa. La contraparte también debe aceptar para que la operación quede cancelada.';

  @override
  String get cancelTradeDialogContentNotStarted =>
      'La operación aún no ha comenzado, así que se cancela de inmediato. No hace falta que la contraparte lo acepte.';

  @override
  String get cancelTradeDialogContentMaybeStarted =>
      'Si la operación aún no ha comenzado, se cancela de inmediato. Si ya comenzó, la contraparte también debe aceptar.';

  @override
  String get noButtonLabel => 'No';

  @override
  String get yesButtonLabel => 'Sí';

  @override
  String get yesCancelButtonLabel => 'Sí, cancelar';

  @override
  String get cancelRequestSent => 'Solicitud de cancelación enviada';

  @override
  String get cancelRequestFailed =>
      'No se pudo cancelar. Por favor, inténtalo de nuevo.';

  @override
  String get tradeCardCancelRequestedByMeTitle => 'Cancelación solicitada';

  @override
  String get tradeCardCancelRequestedByMeMessage =>
      'Pediste cancelar esta operación. Sigue abierta hasta que la contraparte también cancele. Si no responde, puedes abrir una disputa.';

  @override
  String get tradeCardCancelRequestedByPeerTitle =>
      'La contraparte quiere cancelar';

  @override
  String get tradeCardCancelRequestedByPeerMessage =>
      'Pidió cancelar esta operación. Acepta para terminarla sin mover fondos, o sigue con la operación.';

  @override
  String get tradeCancelRequestedByMeNotice =>
      'Pediste cancelar esta operación. Sigue abierta hasta que la contraparte también cancele. Si no responde, puedes abrir una disputa.';

  @override
  String get tradeCancelRequestedByPeerNotice =>
      'La contraparte pidió cancelar esta operación. Acepta para terminarla sin mover fondos, o sigue con la operación.';

  @override
  String get acceptCancelButton => 'Aceptar cancelación';

  @override
  String get cancelTradeDialogContentAccept =>
      'La contraparte pidió cancelar. Si cancelas ahora, la operación termina para ambos y no se mueven fondos.';

  @override
  String get fiatSentFailed =>
      'Error al marcar el pago como enviado. Por favor, inténtalo de nuevo.';

  @override
  String get releaseFailed =>
      'Error al liberar. Por favor, inténtalo de nuevo.';

  @override
  String get releasePendingLabel => 'Liberando… esperando al nodo';

  @override
  String get releaseSentNotice =>
      'Liberación enviada. El nodo puede tardar hasta un minuto en confirmarla.';

  @override
  String get releaseUnconfirmedNotice =>
      'El nodo todavía no confirmó la liberación. Si la orden no se actualiza, puedes liberar de nuevo.';

  @override
  String get cancelTradeButton => 'Cancelar operación';

  @override
  String get payHoldInvoiceButton => 'Pagar factura';

  @override
  String get openDisputeButton => 'Abrir disputa';

  @override
  String get releaseSatsButton => 'Liberar sats';

  @override
  String get confirmReleaseSatsButton => 'Confirmar y liberar sats';

  @override
  String get shareOrderButton => 'Compartir orden';

  @override
  String get orderPillYouAreSelling => 'ESTÁS VENDIENDO';

  @override
  String get orderPillYouAreBuying => 'ESTÁS COMPRANDO';

  @override
  String get myOrderSellTitle => 'Tu orden de venta';

  @override
  String get myOrderBuyTitle => 'Tu orden de compra';

  @override
  String get cancelOrderFailed =>
      'No se pudo cancelar la orden. Por favor, inténtalo de nuevo.';

  @override
  String get closeButtonLabel => 'Cerrar';

  @override
  String get copyButtonLabel => 'Copiar';

  @override
  String get orderStatusWaitingForTaker => 'Esperando un tomador';

  @override
  String get orderStatusInProgress => 'En progreso';

  @override
  String get orderStatusExpired => 'Expirada';

  @override
  String get copyOrderIdTooltip => 'Copiar ID de orden';

  @override
  String get orderNotFoundTitle => 'Orden no encontrada';

  @override
  String get orderNotFoundMessage => 'Esta orden ya no está disponible.';

  @override
  String get orderCancelledSuccess => 'Orden cancelada exitosamente.';

  @override
  String get aboutDocumentationTitle => 'Documentación';

  @override
  String get aboutMostroNodeTitle => 'Nodo Mostro';

  @override
  String get aboutVersionLabel => 'Versión';

  @override
  String get aboutCommitHashLabel => 'Hash del commit';

  @override
  String get aboutLicenseLabel => 'Licencia';

  @override
  String get aboutLicenseName => 'AGPLv3+';

  @override
  String get aboutGithubRepoName => 'MostroP2P/app';

  @override
  String get aboutCopiedToClipboard => 'Copiado al portapapeles';

  @override
  String get aboutLicenseDialogTitle =>
      'Licencia Pública General Affero de GNU v3';

  @override
  String get aboutNodeLoadingText => 'Cargando información del nodo…';

  @override
  String get aboutNodeUnavailable => 'Información del nodo no disponible';

  @override
  String get aboutNodeRetry => 'Reintentar';

  @override
  String get aboutLightningNetworkSection => 'Red Lightning';

  @override
  String get aboutFiatCurrenciesLabel => 'Monedas fiat';

  @override
  String get aboutPriceSourceLabel => 'Fuente';

  @override
  String get aboutPriceSection => 'Precio';

  @override
  String get aboutPriceSourcesFootnote =>
      'Las fuentes de precio son los proveedores de las tasas que el nodo publica ahora; uno que falló o se descartó no aparece.';

  @override
  String get aboutMostroVersionLabel => 'Versión de Mostro';

  @override
  String get aboutMostroCommitLabel => 'Commit de Mostro';

  @override
  String get aboutHoldInvoiceExpLabel =>
      'Vencimiento de la factura de retención';

  @override
  String get aboutHoldInvoiceCltvLabel => 'CLTV de la factura de retención';

  @override
  String get aboutInvoiceExpWindowLabel => 'Ventana de vencimiento de factura';

  @override
  String get aboutProofOfWorkLabel => 'Prueba de trabajo';

  @override
  String get aboutMaxOrdersPerResponseLabel => 'Máx. órdenes por respuesta';

  @override
  String get aboutLndVersionLabel => 'Versión de LND';

  @override
  String get aboutSupportedChainsLabel => 'Cadenas soportadas';

  @override
  String get aboutSupportedNetworksLabel => 'Redes soportadas';

  @override
  String get aboutSatoshisSuffix => 'Satoshis';

  @override
  String get aboutBlocksSuffix => 'bloques';

  @override
  String get aboutFiatCurrenciesAll => 'Todas';

  @override
  String get aboutAntiAbuseBondSection => 'Depósito antiabuso';

  @override
  String get aboutBondEnabledValue => 'Habilitado';

  @override
  String get aboutBondDisabledValue => 'Deshabilitado';

  @override
  String get aboutBondUnsupportedValue => 'No compatible';

  @override
  String get aboutBondStatusLabel => 'Estado del depósito';

  @override
  String get aboutBondAppliesToLabel => 'Se aplica a';

  @override
  String get aboutBondAppliesToTakers => 'Quien toma la orden';

  @override
  String get aboutBondAppliesToMakers => 'Quien crea la orden';

  @override
  String get aboutBondAppliesToBoth => 'Ambas partes';

  @override
  String get aboutBondAmountLabel => 'Monto del depósito';

  @override
  String get aboutBondBaseAmountLabel => 'Depósito mínimo';

  @override
  String get aboutBondNodeShareLabel => 'Parte del nodo al confiscar';

  @override
  String get aboutBondSlashOnTimeoutLabel => 'Confiscar por tiempo de espera';

  @override
  String get aboutBondClaimWindowLabel => 'Plazo para reclamar el pago';

  @override
  String aboutBondClaimWindowValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días',
      one: '$countString día',
    );
    return '$_temp0';
  }

  @override
  String get openDisputeFailed =>
      'No se pudo abrir la disputa. Por favor, inténtalo de nuevo.';

  @override
  String get openDisputeTitle => 'Abrir disputa';

  @override
  String get openDisputeConfirmation =>
      '¿Seguro que quieres abrir una disputa? Esto escala la operación a un resolutor y no se puede deshacer.';

  @override
  String get disputeAlreadyOpen =>
      'Ya hay una disputa abierta para esta operación.';

  @override
  String get tradeNotDisputable =>
      'Solo se puede abrir una disputa cuando los fondos ya están bloqueados para esta operación.';

  @override
  String get tradeWaitingInvoiceBuyerInstruction =>
      'Envía tu factura Lightning para que el vendedor pueda bloquear los fondos.';

  @override
  String get tradeWaitingInvoiceSellerInstruction =>
      'Esperando a que el comprador envíe su factura Lightning.';

  @override
  String get tradeWaitingPaymentSellerInstruction =>
      'Paga la factura para bloquear los fondos e iniciar la operación.';

  @override
  String get tradeLoadError => 'Ocurrió un error al cargar la operación.';

  @override
  String get tradeWaitingForHoldInvoice => 'Esperando la factura…';

  @override
  String get shareButtonLabel => 'Compartir';

  @override
  String get shareFailed => 'No se pudo compartir la factura';

  @override
  String get waitingForPaymentConfirmation => 'Esperando confirmación de pago…';

  @override
  String get orderNoLongerActive => 'Esta orden ya no está activa';

  @override
  String get tradeNoLongerYours => 'Ya no participas en esta operación';

  @override
  String get sessionTimeoutMessage =>
      'No hubo respuesta, verifica tu conexión e inténtalo más tarde';

  @override
  String get noRelayAcceptedMessage =>
      'Ningún relay aceptó tu mensaje. Revisa tus relays en Configuración e inténtalo de nuevo';

  @override
  String get noIdentityFoundMessage =>
      'No hay ningún usuario cargado. Abre Cuenta para ver qué hacer.';

  @override
  String get failedToLoadSecretWordsMessage =>
      'No se pudieron leer tus palabras secretas en este dispositivo. Cierra la app y vuelve a abrirla.';

  @override
  String get privacyModesInfoTitle => 'Modos de privacidad';

  @override
  String get privacyModesInfoContent =>
      'El modo reputación permite que otros vean tus operaciones exitosas.\n\nEl modo privacidad total mantiene tu actividad completamente anónima — no se construye reputación.';

  @override
  String get failedToGenerateIdentityMessage =>
      'No se pudo generar el usuario. Revisa los registros en Ajustes para ver la causa.';

  @override
  String get pendingWipeBannerTitle =>
      'Los datos del usuario anterior siguen en este dispositivo';

  @override
  String get pendingWipeBannerBody =>
      'Al eliminar la identidad anterior no se pudieron borrar sus operaciones y chats de este dispositivo. La app lo reintentará la próxima vez que se genere o importe un nuevo usuario.';

  @override
  String get pendingWipeBlockedMessage =>
      'No se pudieron borrar de este dispositivo los datos del usuario anterior, así que no se configuró el nuevo usuario y se mantuvo tu usuario actual. Inténtalo de nuevo.';

  @override
  String get wipeNotRecordedMessage =>
      'No se pudo eliminar el usuario actual de forma segura, así que no se cambió nada. Inténtalo de nuevo.';

  @override
  String get identitySwapStorageUnavailableMessage =>
      'El almacenamiento del dispositivo no está disponible ahora mismo, así que se mantuvo el usuario actual y no se cambió nada. Reinicia la app e inténtalo de nuevo.';

  @override
  String get identitySwapPreviousNotReloadedMessage =>
      'No se configuró el nuevo usuario, y el usuario actual no se pudo restaurar del todo. Reinicia la app para volver a cargarlo.';

  @override
  String get invalidMnemonicMessage =>
      'Palabras secretas inválidas. Revisa tus palabras e inténtalo de nuevo.';

  @override
  String get enterValidMnemonicError => 'Ingresa tus 12 palabras secretas.';

  @override
  String get orderBookRefreshedMessage => 'Libro de órdenes actualizado';

  @override
  String get refreshFailedMessage => 'Error al actualizar';

  @override
  String get refreshButtonLabel => 'Actualizar';

  @override
  String get okButtonLabel => 'Aceptar';

  @override
  String get moreInformationTooltip => 'Más información';

  @override
  String get backedUpBadgeLabel => 'Respaldadas';

  @override
  String get backupBannerTitle => 'Asegura tu reputación';

  @override
  String get backupBannerSubtitle =>
      'Respalda tus 12 palabras — toma 60 segundos.';

  @override
  String get failedToSaveBackupStatusMessage =>
      'No se pudo guardar el estado del respaldo. Inténtalo de nuevo.';

  @override
  String get backupRitualStep1Title => 'Paso 1 de 3 · Anota tus palabras';

  @override
  String get backupRitualStep2Title => 'Paso 2 de 3 · Verificar';

  @override
  String get backupRitualStep3Title => 'Paso 3 de 3 · Listo';

  @override
  String get backupRitualWarningTitle => 'Anótalas en papel. ';

  @override
  String get backupRitualWarningBody =>
      'No las guardes en fotos, capturas ni en la nube — cualquiera con estas 12 palabras puede robar tu reputación.';

  @override
  String get wordsHiddenOnLeaveNote =>
      'Se ocultarán cuando salgas de esta pantalla';

  @override
  String get wroteThemDownVerifyButton => 'Las anoté — verificar';

  @override
  String get tapCorrectWordsTitle => 'Toca las palabras correctas';

  @override
  String get verifyInstructionsBody =>
      'Te pedimos 3 al azar. Si las aciertas, sabemos que están bien anotadas.';

  @override
  String optionsForWordLabel(int number) {
    return 'OPCIONES PARA LA PALABRA #$number';
  }

  @override
  String get wrongPickMessage => 'Casi — revisa tu papel e inténtalo de nuevo.';

  @override
  String get allWordsCorrectMessage => 'Las 3 palabras correctas';

  @override
  String get reviewWordsButton => 'Ver palabras';

  @override
  String get accountBackedUpTitle => 'Tu cuenta está respaldada';

  @override
  String get accountBackedUpBody =>
      'Tu reputación está a salvo. Si alguna vez pierdes tu teléfono, restaura tu cuenta con tus 12 palabras.';

  @override
  String wordNumberLabel(int number) {
    return 'Palabra #$number';
  }

  @override
  String get backupTriggerBody =>
      'Tu reputación vive en una clave que solo tú posees. Si pierdes tu teléfono, pierdes esa reputación — ';

  @override
  String get backupTriggerBodyHighlight => 'respáldala en 60 segundos.';

  @override
  String get backupStepWriteDown => 'Anota tus 12 palabras en papel';

  @override
  String get backupStepVerifyRandom => 'Te pedimos 3 al azar para confirmar';

  @override
  String get backupStepSecured => 'Listo — tu cuenta está protegida';

  @override
  String get backupNowButton => 'Respaldar ahora';

  @override
  String get backupLaterButton => 'Lo haré luego';

  @override
  String get nwcConnectionFailedMessage =>
      'La conexión falló. Revisa tu URI de NWC e inténtalo de nuevo.';

  @override
  String get clipboardInvalidNwcUriMessage =>
      'El portapapeles no contiene una URI de NWC válida.';

  @override
  String get scanQrButtonLabel => 'Escanear QR';

  @override
  String get connectButtonLabel => 'Conectar';

  @override
  String get walletDisconnectedMessage => 'Billetera desconectada';

  @override
  String get relayLabel => 'Relay';

  @override
  String get disconnectButtonLabel => 'Desconectar';

  @override
  String relaysMoreSuffix(int count) {
    return '(+$count más)';
  }

  @override
  String get chooseNotificationEventsSubtitle =>
      'Elige qué eventos muestran una notificación en la app.';

  @override
  String get notifTradeUpdatesTitle => 'Actualizaciones de operaciones';

  @override
  String get notifTradeUpdatesSubtitle =>
      'Cambios de estado en tus operaciones activas';

  @override
  String get notifNewMessagesTitle => 'Nuevos mensajes';

  @override
  String get notifNewMessagesSubtitle => 'Mensajes de tu contraparte';

  @override
  String get notifPaymentAlertsTitle => 'Alertas de pago';

  @override
  String get notifPaymentAlertsSubtitle =>
      'Confirmaciones y fallos de pagos Lightning';

  @override
  String get notifDisputeUpdatesTitle => 'Actualizaciones de disputas';

  @override
  String get notifDisputeUpdatesSubtitle =>
      'Acciones de los resolutores y resoluciones de disputas';

  @override
  String get notifAnnouncementsTitle => 'Anuncios';

  @override
  String get notifAnnouncementsSubtitle =>
      'Versiones, caídas y cambios de relays, firmados por el proyecto Mostro';

  @override
  String get announcementsGroupSubtitle =>
      'Los anuncios se leen de los relays y nunca se responden: no se envía nada sobre ti.';

  @override
  String get announcementLevelInfo => 'Anuncio';

  @override
  String get announcementLevelWarning => 'Aviso';

  @override
  String get announcementLevelCritical => 'Actualización de seguridad';

  @override
  String get announcementOpenLink => 'Abrir enlace';

  @override
  String get notificationsBellCritical =>
      'Notificaciones, hay una actualización de seguridad sin leer';

  @override
  String get notificationsBellUpdateAvailable =>
      'Notificaciones, hay una nueva versión de la app';

  @override
  String updateBannerTitle(String version) {
    return 'Nueva versión de la app disponible: $version';
  }

  @override
  String get updateBannerSubtitle => 'Toca para actualizar.';

  @override
  String updateDialogTitle(String version) {
    return 'Actualiza la app a la versión $version';
  }

  @override
  String updateDialogBody(String installed) {
    return 'Tienes instalada la versión $installed.';
  }

  @override
  String get updateOpenZapstore => 'Abrir en Zapstore';

  @override
  String get updateDownloadApk => 'Descargar el APK';

  @override
  String get updateOpenReleasePage => 'Ver la versión en GitHub';

  @override
  String get updateNotNow => 'Ahora no';

  @override
  String get updateLinkFailed => 'No se pudo abrir el enlace.';

  @override
  String get searchCurrenciesHint => 'Buscar monedas…';

  @override
  String get noCurrenciesFoundMessage => 'No se encontraron monedas';

  @override
  String get shareLogsTooltip => 'Compartir registros';

  @override
  String get noLogsToShareTooltip => 'No hay registros para compartir';

  @override
  String get noLogEntriesMessage => 'No hay entradas de registro';

  @override
  String get failedToShareLogsMessage =>
      'No se pudieron compartir los registros';

  @override
  String get logReportShareHeading => 'Informe de registros de Mostro';

  @override
  String get tradeFilterAll => 'Todos';

  @override
  String get tradeFilterPending => 'Pendiente';

  @override
  String get tradeFilterWaitingInvoice => 'Esperando factura';

  @override
  String get tradeFilterWaitingPayment => 'Esperando pago';

  @override
  String get tradeFilterActive => 'Activo';

  @override
  String get tradeFilterFiatSent => 'Fiat enviado';

  @override
  String get tradeFilterSuccess => 'Exitoso';

  @override
  String get tradeFilterCanceled => 'Cancelado';

  @override
  String get tradeFilterDispute => 'Disputa';

  @override
  String get menuTooltip => 'Menú';

  @override
  String get noTradesTitle => 'Sin operaciones';

  @override
  String get noTradesSubtitle =>
      'Tus operaciones activas y completadas aparecerán aquí.';

  @override
  String get couldNotLoadTradesMessage =>
      'No se pudieron cargar las operaciones';

  @override
  String get sellingBitcoin => 'Vendiendo Bitcoin';

  @override
  String get buyingBitcoin => 'Comprando Bitcoin';

  @override
  String get tradeInstructionActiveBuyer =>
      'Una vez que hayas enviado el dinero, márcalo abajo. Abre una disputa solo si el vendedor deja de responder.';

  @override
  String get tradeInstructionFiatSentBuyer =>
      'Pago marcado como enviado. Esperando que el vendedor confirme la recepción y libere tus sats.';

  @override
  String get tradeInstructionActiveSeller =>
      'Contacta al comprador con las instrucciones de pago a través del chat de arriba.';

  @override
  String get tradeInstructionFiatSentSeller =>
      'El comprador confirmó que envió el pago. Una vez que verifiques la recepción, libera los sats.';

  @override
  String get tradeInstructionDisputed =>
      'Se asignó un resolutor de disputas. Se pondrá en contacto contigo a través de la app.';

  @override
  String get tradeInstructionPending =>
      'Tu orden está publicada y esperando a que una contraparte la tome. Puedes cancelarla en cualquier momento.';

  @override
  String get tradeInstructionCancelled =>
      'Esta operación fue cancelada. No se intercambiaron fondos.';

  @override
  String get tradeInstructionInProgress => 'Operación en curso.';

  @override
  String get theAgreedAmount => 'el monto acordado';

  @override
  String get tradeHeadlinePending => 'Esperando a que alguien tome tu orden';

  @override
  String get tradeHeadlineInProgress => 'Se está preparando la operación';

  @override
  String get tradeHeadlineWaitingInvoiceBuyer =>
      'Comparte una factura Lightning para recibir tus sats';

  @override
  String get tradeHeadlineWaitingInvoiceSeller =>
      'Esperando a que el comprador comparta una factura';

  @override
  String get tradeHeadlineWaitingPaymentBuyer =>
      'Esperando a que el vendedor bloquee los sats';

  @override
  String get tradeHeadlineWaitingPaymentSeller =>
      'Paga la factura para bloquear los sats';

  @override
  String tradeHeadlineActiveBuyer(String amount) {
    return 'Envía $amount al vendedor';
  }

  @override
  String tradeHeadlineActiveSeller(String amount) {
    return 'Esperando a que el comprador envíe $amount';
  }

  @override
  String get tradeHeadlineFiatSentBuyer =>
      'Esperando a que el vendedor libere tus sats';

  @override
  String tradeHeadlineFiatSentSeller(String amount) {
    return 'Confirma que recibiste $amount';
  }

  @override
  String get tradeHeadlineDisputed => 'Disputa en curso';

  @override
  String get tradeHeadlineCancelled => 'Orden cancelada';

  @override
  String get tradeHeadlineLoading => 'Cargando operación…';

  @override
  String get tradeTimerPendingConsequence =>
      'Si expira, la orden se elimina del libro. No afectará tu reputación.';

  @override
  String get tradeTimerExpiryBackToBook =>
      'Si expira, la orden vuelve al libro.';

  @override
  String get tradeTimerExpiryCancelled => 'Si expira, la orden se cancela.';

  @override
  String get tradeTimerEscrowCancels =>
      'Tiempo aproximado. Si se agota, Mostro cancela la operación.';

  @override
  String get tradeTimerEscrowDisputes =>
      'Tiempo aproximado. Si se agota, Mostro abre una disputa.';

  @override
  String get tradeTimerEscrowCancellingBuyer =>
      'Mostro está a punto de cancelar la operación y devolver los sats al vendedor.';

  @override
  String get tradeTimerEscrowCancellingSeller =>
      'Mostro está a punto de cancelar la operación. Tus sats se quedan en tu billetera.';

  @override
  String get tradeTimerEscrowDisputing =>
      'Está a punto de abrirse una disputa.';

  @override
  String get tradeStepOrderTaken => 'Orden tomada';

  @override
  String get tradeStepWaitingTaker => 'Esperando tomador';

  @override
  String get tradeStepInvoiceBuyer => 'El vendedor bloquea los sats';

  @override
  String get tradeStepInvoiceSeller => 'Bloqueas los sats';

  @override
  String get tradeStepFiatBuyer => 'Envías el pago';

  @override
  String get tradeStepFiatSeller => 'El comprador envía el pago';

  @override
  String get tradeStepReleaseBuyer => 'El vendedor libera tus sats';

  @override
  String get tradeStepReleaseSeller => 'Confirmas y liberas los sats';

  @override
  String get tradeStepPayoutBuyer => 'Mostro te envía tus sats';

  @override
  String get tradeStepRate => 'Calificas la operación';

  @override
  String tradeCreatedAtLabel(String date) {
    return 'creada $date';
  }

  @override
  String stepIndicator(int current, int total) {
    return 'PASO $current DE $total';
  }

  @override
  String get addLightningInvoiceButton => 'Agregar factura Lightning';

  @override
  String get viewDisputeButton => 'Ver disputa';

  @override
  String get yourTradeTimelineTitle => 'TU OPERACIÓN';

  @override
  String get messageSendFailed =>
      'No se pudo enviar el mensaje. Inténtalo de nuevo.';

  @override
  String get invalidTradeId => 'ID de operación inválido';

  @override
  String get selectForDetailsHint => 'Selecciona ℹ o 👤\npara ver detalles';

  @override
  String noMessagesYet(String handle) {
    return 'Aún no hay mensajes.\n¡Saluda a $handle!';
  }

  @override
  String get exchangeInfoTooltip => 'Info de la operación';

  @override
  String get userInfoTooltip => 'Info del usuario';

  @override
  String chattingWith(String handle) {
    return 'Estás chateando con $handle';
  }

  @override
  String get unknownPeerHandle => 'Desconocido';

  @override
  String get messagesTab => 'Mensajes';

  @override
  String get disputesTab => 'Disputas';

  @override
  String get tradeInformationTitle => 'Información de la operación';

  @override
  String get orderIdLabel => 'ID de la orden';

  @override
  String get fiatAmountLabel => 'Monto fiat';

  @override
  String get satsAmountLabel => 'Monto en sats';

  @override
  String get peerReputationUnavailable =>
      'La reputación de este usuario no está disponible';

  @override
  String get statusLabel => 'Estado';

  @override
  String get paymentMethodLabel => 'Método de pago';

  @override
  String get createdLabel => 'Creada';

  @override
  String get userInformationTitle => 'Información del usuario';

  @override
  String get fileTypeVideo => 'Vídeo';

  @override
  String get fileTypeImage => 'Imagen';

  @override
  String get fileTypeArchive => 'Archivo comprimido';

  @override
  String get fileTypeFile => 'Archivo';

  @override
  String buyingSatsAmount(String sats) {
    return 'Comprando $sats sats';
  }

  @override
  String sellingSatsAmount(String sats) {
    return 'Vendiendo $sats sats';
  }

  @override
  String get viewOrderLink => 'Ver orden';

  @override
  String timeLeftLabel(String time) {
    return 'Quedan $time';
  }

  @override
  String get invoiceNoLongerExpected =>
      'Esta orden ya no espera una factura. Actualizando su estado…';

  @override
  String get invoicePayoutInFlight =>
      'El nodo todavía está pagando tu factura anterior. Si ese pago falla, te pedirá una nueva.';

  @override
  String get invoiceAwaitingNode =>
      'Enviada. El nodo aún no responde; te llevaremos a la operación en cuanto lo haga.';

  @override
  String get invoiceAwaitingNodeLong =>
      'El nodo sigue sin responder. Si la operación no avanza, envíala de nuevo.';

  @override
  String get invoiceSubmitInFlight =>
      'Ya se está enviando una factura para esta orden. Espera la respuesta.';

  @override
  String get waitingForTradeAmount =>
      'Esperando el monto de la operación — inténtalo de nuevo en un momento.';

  @override
  String get fetchingTradeAmount => 'Obteniendo el monto de la operación…';

  @override
  String get enterInvoiceManually => 'Ingresar factura manualmente';

  @override
  String get rangeAmountTakeAction => 'Tomar orden';

  @override
  String orderAmountOutOfRange(int min, int max) {
    return 'El monto debe estar entre $min y $max sats para este nodo Mostro';
  }

  @override
  String orderCurrencyNotAccepted(String currency) {
    return 'Este nodo Mostro no acepta $currency. Elige otra moneda';
  }

  @override
  String orderAmountOutOfRangeFiat(int min, int max, String currency) {
    return 'El monto debe estar entre $min y $max $currency para este nodo Mostro';
  }

  @override
  String get priceTypeMarket => 'Mercado';

  @override
  String get priceTypeFixed => 'Fijo';

  @override
  String get priceTypeInfoTooltip => 'Info del tipo de precio';

  @override
  String get premiumSectionLabel => 'Prima';

  @override
  String get fixedPriceRangeNotAvailable =>
      'El precio fijo no está disponible para órdenes por rango. Desactiva el rango para usar un precio fijo.';

  @override
  String get priceTypesDialogTitle => 'Tipos de precio';

  @override
  String get priceTypesDialogContent =>
      'Precio de mercado: tu orden sigue la tasa del mercado, con la prima o el descuento que fijes.\n\nPrecio fijo: fijas la cantidad exacta de sats; no sigue al mercado.';

  @override
  String get newOrderTitle => 'Nueva orden';

  @override
  String get amountSectionSell => 'Cuánto recibes';

  @override
  String get amountSectionBuy => 'Cuánto pagas';

  @override
  String get amountModeSingle => 'Único';

  @override
  String get amountModeRange => 'Rango';

  @override
  String get amountMinLabel => 'Mínimo';

  @override
  String get amountMaxLabel => 'Máximo';

  @override
  String paymentMethodsChosenCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString seleccionados',
      one: '1 seleccionado',
      zero: 'ninguno seleccionado',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodAdd => 'Agregar';

  @override
  String get paymentMethodSearchHint => 'Buscar métodos';

  @override
  String get customPaymentMethodLabel => 'Método de pago personalizado';

  @override
  String get priceSectionTitle => 'Precio';

  @override
  String premiumSellAbove(String premium) {
    return 'Vendes $premium% sobre el precio de mercado';
  }

  @override
  String premiumSellBelow(String premium) {
    return 'Vendes $premium% por debajo del mercado';
  }

  @override
  String premiumBuyBelow(String premium) {
    return 'Pagas $premium% menos que el mercado';
  }

  @override
  String premiumBuyAbove(String premium) {
    return 'Pagas $premium% más';
  }

  @override
  String get premiumExactMarket => 'Precio de mercado exacto';

  @override
  String get fixedPriceNote =>
      'A precio fijo la orden no sigue al mercado: el monto en sats queda tal cual lo escribes.';

  @override
  String get fixedSatsLabelSell => 'Sats que vendes';

  @override
  String get fixedSatsLabelBuy => 'Sats que compras';

  @override
  String get previewHintNoAmount =>
      'Escribe un monto y verás aquí cómo queda la orden.';

  @override
  String previewSellMarket(String amount, String premium, String active) {
    return 'Vendes BTC por $amount a precio de mercado $premium$active';
  }

  @override
  String previewSellMarketExact(String amount, String active) {
    return 'Vendes BTC por $amount a precio de mercado$active';
  }

  @override
  String previewBuyMarket(String amount, String premium, String active) {
    return 'Compras BTC por $amount a precio de mercado $premium$active';
  }

  @override
  String previewBuyMarketExact(String amount, String active) {
    return 'Compras BTC por $amount a precio de mercado$active';
  }

  @override
  String previewSellFixed(String sats, String amount, String active) {
    return 'Vendes $sats por $amount a precio fijo$active';
  }

  @override
  String previewBuyFixed(String sats, String amount, String active) {
    return 'Compras $sats por $amount a precio fijo$active';
  }

  @override
  String previewActiveSuffix(String hours) {
    return ' · activa $hours';
  }

  @override
  String get publishOrder => 'Publicar orden';

  @override
  String removePaymentMethod(String method) {
    return 'Quitar $method';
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
  String get paymentMethodsLabel => 'Métodos de pago';

  @override
  String get customPaymentMethodHint => 'Método de pago personalizado…';

  @override
  String amountRangeError(String min, String max) {
    return 'El monto debe estar entre $min y $max';
  }

  @override
  String get enterAmountTitle => 'Ingresa el monto';

  @override
  String minMaxRangeLabel(String min, String max, String currency) {
    return 'Mín: $min – Máx: $max $currency';
  }

  @override
  String get ratingFailed => 'La calificación falló. Inténtalo de nuevo.';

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
      other: 'Seleccionar $countString estrellas',
      one: 'Seleccionar 1 estrella',
    );
    return '$_temp0';
  }

  @override
  String get disputeDetailsTitle => 'Detalles de la disputa';

  @override
  String get disputeIdLabel => 'ID de la disputa';

  @override
  String disputeReasonLabel(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get solverLabel => 'Resolutor';

  @override
  String get serberoLabel => 'Serbero';

  @override
  String get disputeSerberoAssigned =>
      'Serbero, un asistente automático, está ayudando con tu disputa. Te hará algunas preguntas aquí y pasará el caso a una persona si hace falta.';

  @override
  String get disputeSolverTookOver =>
      'Un resolutor ha tomado el relevo en tu disputa.';

  @override
  String get disputeScreenTitle => 'Disputa';

  @override
  String get filtersDialogTitle => 'Filtros';

  @override
  String get resetButton => 'Restablecer';

  @override
  String get currencyLabel => 'Moneda';

  @override
  String get ratingLabel => 'Calificación';

  @override
  String get applyButton => 'Aplicar';

  @override
  String get successLabel => 'Éxito';

  @override
  String get copyButton => 'Copiar';

  @override
  String get shareButton => 'Compartir';

  @override
  String sendSatsToAddress(String sats) {
    return 'Envía $sats sats a:';
  }

  @override
  String get changeButton => 'Cambiar';

  @override
  String get unableToOpenNotification =>
      'No se pueden abrir los detalles de la notificación.';

  @override
  String get reasonBestPremium => 'Mejor prima';

  @override
  String get reasonMostReputable => 'Mejor reputado';

  @override
  String get marketPriceCaption => 'Precio de mercado';

  @override
  String get sortNewest => 'Más recientes';

  @override
  String ordersCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString órdenes',
      one: '1 orden',
    );
    return '$_temp0';
  }

  @override
  String get sortBestPremium => 'Mejor prima';

  @override
  String get sortBestReputation => 'Mejor reputación';

  @override
  String get sortSheetTitle => 'Ordenar por';

  @override
  String get orderCardPremiumCaption => 'prima';

  @override
  String get orderCardPriceCaption => 'precio';

  @override
  String orderFixedAmount(String sats) {
    return 'Monto fijo · por $sats';
  }

  @override
  String get reputationNew => 'Nuevo';

  @override
  String get bottomNavBook => 'Libro';

  @override
  String get bottomNavTrades => 'Operaciones';

  @override
  String get fabDismissHint => 'Toca fuera para cerrar';

  @override
  String get addOrderFabLabel => 'Crear orden';

  @override
  String get ordersEmptyHint =>
      'Las órdenes nuevas aparecen aquí en cuanto se publican.';

  @override
  String get ordersEmptyFilteredHint =>
      'Ninguna orden coincide con tus filtros.';

  @override
  String get clearFiltersButton => 'Quitar filtros';

  @override
  String get hideEarlierEvents => 'Ocultar eventos anteriores';

  @override
  String viewEarlierEvents(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $countString eventos anteriores',
      one: 'Ver 1 evento anterior',
    );
    return '$_temp0';
  }

  @override
  String get goToTrade => 'Ir a la operación';

  @override
  String get disputeWord => 'Disputa';

  @override
  String get tradeWord => 'Operación';

  @override
  String get notifSectionRecent => 'Recientes';

  @override
  String notificationDeletedSnack(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString notificaciones eliminadas',
      one: 'Notificación eliminada',
    );
    return '$_temp0';
  }

  @override
  String get notificationDeletedUndo => 'Deshacer';

  @override
  String get payingStatus => 'Pagando…';

  @override
  String get payWithWalletButton => 'Pagar con billetera';

  @override
  String get nwcPayFailedInsufficientBalance =>
      'Tu billetera no pudo pagar: saldo insuficiente. Paga esta factura desde otra billetera o cancela la operación.';

  @override
  String get nwcPayFailedQuotaExceeded =>
      'Tu billetera no pudo pagar: se agotó el límite de gasto de esta conexión. Paga esta factura desde otra billetera o cancela la operación.';

  @override
  String get nwcPayFailedRestricted =>
      'Tu billetera rechazó este pago: la conexión no tiene permiso para hacerlo. Paga esta factura desde otra billetera o cancela la operación.';

  @override
  String get nwcPayFailedPaymentFailed =>
      'Tu billetera intentó pagar, pero el pago falló. Paga esta factura desde otra billetera o cancela la operación.';

  @override
  String get nwcPayFailedTimeout =>
      'Tu billetera no respondió a tiempo. Revisa el pago en ella antes de pagar esta factura desde otra billetera, o cancela la operación.';

  @override
  String get nwcPayFailedOther =>
      'Tu billetera no confirmó este pago. Revísalo en ella antes de pagar esta factura desde otra billetera, o cancela la operación.';

  @override
  String get generatingInvoiceNwc => 'Generando factura vía NWC…';

  @override
  String get unableToGenerateInvoice =>
      'No se pudo generar la factura automáticamente';

  @override
  String get avatarIconLabel => 'Icono de avatar';

  @override
  String get disputeDescResolvedBuyerFavour =>
      'Disputa resuelta a favor del comprador';

  @override
  String get disputeDescResolvedYourFavour => 'Disputa resuelta a tu favor';

  @override
  String get disputeDescResolvedSellerFavour =>
      'Disputa resuelta a favor del vendedor';

  @override
  String get disputeDescCooperativeCancel => 'Orden cancelada cooperativamente';

  @override
  String get disputeDescResolved => 'Disputa resuelta';

  @override
  String get disputeDescYouOpened => 'Abriste esta disputa';

  @override
  String get disputeDescCounterpartOpened =>
      'La contraparte abrió esta disputa';

  @override
  String get notificationsBellNoUnread =>
      'Notificaciones, sin notificaciones sin leer';

  @override
  String get notificationsBellBackupActive =>
      'Notificaciones, recordatorio de respaldo activo';

  @override
  String notificationsBellUnread(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificaciones, $countString sin leer',
      one: 'Notificaciones, 1 sin leer',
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
      other: '$countString nuevos',
      one: '1 nuevo',
    );
    return '$_temp0';
  }

  @override
  String get bondSlashedViewPolicy => 'Ver política';

  @override
  String get bondSlashedViewTrade => 'Ver operación';

  @override
  String bondSlashedTradeNoticeDispute(String sats) {
    return 'El nodo confiscó tu depósito de $sats sats en esta disputa.';
  }

  @override
  String bondSlashedTradeNoticeTimeout(String sats) {
    return 'El nodo confiscó tu depósito de $sats sats porque un paso venció.';
  }

  @override
  String get bondSlashedTitle => 'Depósito confiscado';

  @override
  String bondSlashedMessageTimeout(String amount, String orderId) {
    return 'Tu depósito antiabuso de $amount sats para la orden $orderId fue confiscado tras agotarse el tiempo de espera. El estado de tu orden no cambió.';
  }

  @override
  String bondSlashedMessageDispute(String amount, String orderId) {
    return 'Tu depósito antiabuso de $amount sats para la orden $orderId fue confiscado tras la resolución de una disputa. El estado de tu orden no cambió.';
  }

  @override
  String get bondSlashedCauseTimeout => 'Tiempo de espera agotado';

  @override
  String get bondSlashedCauseDispute => 'Resolución de disputa';

  @override
  String get bondSlashedDetailOrder => 'Orden';

  @override
  String get bondSlashedDetailAmount => 'Monto del depósito';

  @override
  String get bondSlashedDetailCause => 'Motivo';

  @override
  String get bondSlashedDetailFiat => 'Fiat';

  @override
  String get bondSlashedDetailPaymentMethod => 'Método de pago';

  @override
  String aboutDaysValue(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días',
      one: '$countString día',
    );
    return '$_temp0';
  }

  @override
  String get aboutCashuEscrowSection => 'Custodia Cashu';

  @override
  String get aboutCashuMintUrlLabel => 'Mint';

  @override
  String get aboutCashuLocktimeLabel => 'Plazo de bloqueo de la custodia';

  @override
  String get aboutCashuSettlementMarginLabel => 'Margen de liquidación';

  @override
  String get escrowModeLightning => 'Lightning';

  @override
  String get escrowModeCashu => 'Cashu';

  @override
  String get escrowModeUnknown => 'No anunciado';

  @override
  String get settingsEscrowOverrideTitle => 'Backend de custodia (desarrollo)';

  @override
  String get settingsEscrowOverrideSubtitle =>
      'Prueba Cashu contra un nodo que aún no lo anuncia. Solo en compilaciones de depuración.';

  @override
  String get settingsForceCashuLabel => 'Forzar custodia Cashu';

  @override
  String get settingsCashuMintOverrideLabel => 'URL de mint alternativa';

  @override
  String get settingsCashuMintOverrideApply => 'Aplicar';

  @override
  String get settingsCashuMintOverrideInvalid =>
      'Esa no es una URL de mint válida. Usa http o https con un host.';

  @override
  String settingsEscrowEffectiveMode(String mode) {
    return 'Backend efectivo: $mode';
  }

  @override
  String settingsEscrowEffectiveMint(String mint) {
    return 'Mint efectivo: $mint';
  }

  @override
  String get settingsEscrowCashuUnavailable =>
      'Cashu no puede funcionar sin un mint: configura uno abajo.';

  @override
  String get tradeStatusPayoutPending => 'Pago pendiente';

  @override
  String get tradeHeadlinePayoutPending => 'Esperando tus sats';

  @override
  String get tradeInstructionPayoutPending =>
      'El vendedor liberó tus sats y Mostro te los envía. Si el pago falla, puedes agregar una nueva factura Lightning.';

  @override
  String get tradeScreenTitle => 'Tu operación';

  @override
  String get tradeChipWaiting => 'ESPERANDO';

  @override
  String get tradeChipActive => 'ACTIVA';

  @override
  String get tradeChipYourTurn => 'TE TOCA';

  @override
  String get tradeChipDispute => 'DISPUTA';

  @override
  String get tradeChatLockedNote =>
      'Todavía no hay chat: hasta que la operación esté activa, ninguna de las dos partes sabe quién es la otra.';

  @override
  String get tradeChatEncrypted => 'Cifrado de extremo a extremo';

  @override
  String get tradeChatClosed => 'Conversación cerrada · ver mensajes';

  @override
  String get tradeChatWithBuyer => 'Chatea con el comprador';

  @override
  String get tradeChatWithSeller => 'Chatea con el vendedor';

  @override
  String get tradeChatWithCounterpart => 'Chatea con tu contraparte';

  @override
  String tradeChatNewMessages(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensajes nuevos',
      one: '1 mensaje nuevo',
    );
    return '$_temp0';
  }

  @override
  String get tradeChatOpen => 'Abrir';

  @override
  String get tradeChatClosedAnnouncement =>
      'La conversación se cerró. Aún puedes leer sus mensajes';

  @override
  String get tradeBodyWaitingPaymentBuyer =>
      'Está pagando la factura. Cuando los sats estén bloqueados, te toca pagar.';

  @override
  String tradeBodyActiveSeller(String method) {
    return 'Pásale tus datos de $method por el chat de arriba.';
  }

  @override
  String tradeBodyActiveBuyer(String method) {
    return 'Por $method, con los datos que te pasó por el chat. Cuando lo hayas enviado, márcalo abajo.';
  }

  @override
  String tradeBodyFiatSentSeller(String method) {
    return 'El comprador marcó el pago como enviado. Revisa tu cuenta de $method antes de liberar.';
  }

  @override
  String tradeBodyActiveBuyerStablecoin(String method) {
    return 'Envíalo por $method, a la dirección que te pasó por el chat: por otra red se puede perder. Luego pega el ID de la transacción en el chat (es tu prueba en una disputa) y márcalo abajo.';
  }

  @override
  String tradeBodyActiveSellerStablecoin(String method) {
    return 'Pásale tu dirección de $method por el chat de arriba.';
  }

  @override
  String tradeBodyFiatSentSellerStablecoin(String method) {
    return 'El comprador marcó el pago como enviado. Antes de liberar, comprueba que llegó a tu dirección de $method, con el ID de la transacción del chat.';
  }

  @override
  String tradeBodyActiveBuyerBtcPegged(String method) {
    return 'Envíalo por $method, a la dirección que te pasó por el chat, con una comisión suficiente para que confirme pronto: el vendedor libera solo cuando esté confirmado. Luego pega el ID de la transacción en el chat (es tu prueba en una disputa) y márcalo abajo.';
  }

  @override
  String tradeBodyActiveBuyerLiquid(String method) {
    return 'Envíalo por $method, a la dirección que te pasó por el chat. Luego pega en el chat el enlace desbloqueado de la transacción: Liquid oculta el monto, y el enlace se lo muestra al vendedor y, en una disputa, al resolutor. Márcalo abajo.';
  }

  @override
  String tradeBodyFiatSentSellerBtcPegged(String method) {
    return 'El comprador marcó el pago como enviado. Libera solo cuando esté confirmado en $method: compruébalo con el ID de la transacción del chat.';
  }

  @override
  String tradeBodyFiatSentSellerLiquid(String method) {
    return 'El comprador marcó el pago como enviado. Libera solo cuando esté confirmado en $method: comprueba el monto con el enlace desbloqueado del chat.';
  }

  @override
  String get tradeReleaseIrreversible =>
      'Liberar los sats no se puede deshacer.';

  @override
  String get tradeTimerYouHave => 'Te quedan';

  @override
  String get tradeTimerTheyHave => 'Le quedan';

  @override
  String get tradeTimerOrderHas => 'Queda';

  @override
  String get tradeRoleBuyer => 'Comprador';

  @override
  String get tradeRoleSeller => 'Vendedor';

  @override
  String get tradeFiatSentAction => 'Ya envié el pago';

  @override
  String get tradeCloseAction => 'Cerrar';

  @override
  String get tradeSendRatingAction => 'Enviar calificación';

  @override
  String get tradeCompletedTitle => 'Operación completada';

  @override
  String tradeRatedCounterpart(String alias, String score) {
    return 'Calificaste a $alias con $score';
  }

  @override
  String get tradeIdLabel => 'ID';

  @override
  String tradeCreatedTodayLabel(String time) {
    return 'creada hoy $time';
  }

  @override
  String get releaseSheetTitle => '¿Liberar los sats?';

  @override
  String get releaseSheetBody =>
      'No se puede deshacer. Libera solo si el dinero ya está en tu cuenta.';

  @override
  String get releaseSheetConfirm => 'Sí, liberar';

  @override
  String get releaseSheetBack => 'Volver';

  @override
  String get orderSideChipSell => 'Vendes BTC';

  @override
  String get orderSideChipBuy => 'Compras BTC';

  @override
  String orderDetailMarketPremium(String premium) {
    return 'Precio de mercado · $premium de prima';
  }

  @override
  String myOrderWaitingNote(String ago) {
    return 'Publicada $ago. Te avisamos apenas alguien la tome: puedes cerrar esta pantalla.';
  }

  @override
  String get orderStatusTakenWaitingInvoice => 'Tomada · esperando factura';

  @override
  String get orderStatusTakenWaitingPayment => 'Tomada · esperando pago';

  @override
  String get orderDetailCreatedLabel => 'Creada';

  @override
  String get orderDetailIdLabel => 'ID';

  @override
  String paymentMethodsMore(String first, int count) {
    return '$first +$count';
  }

  @override
  String get paymentMethodsSheetTitle => 'Métodos de pago';

  @override
  String get cancelOrderSheetTitle => '¿Cancelar la orden?';

  @override
  String get cancelOrderSheetBody =>
      'Se retira del libro de órdenes y no se puede deshacer.';

  @override
  String get goBackButtonLabel => 'Volver';

  @override
  String get takeOrderYouPay => 'Pagas';

  @override
  String get takeOrderYouReceive => 'Recibes';

  @override
  String get takeOrderYouSend => 'Entregas';

  @override
  String takeOrderSatsFrom(String sats) {
    return 'desde $sats';
  }

  @override
  String takeOrderMarketFooter(String premium) {
    return 'Precio de mercado · $premium de prima. La cifra final se fija al tomarla.';
  }

  @override
  String takeOrderFixedFooterSeller(String sats) {
    return 'Monto fijo · el vendedor pide $sats';
  }

  @override
  String takeOrderFixedFooterBuyer(String sats) {
    return 'Monto fijo · el comprador ofrece $sats';
  }

  @override
  String get counterpartySeller => 'Vendedor';

  @override
  String get counterpartyBuyer => 'Comprador';

  @override
  String get takeOrderPayWithLabel => 'Pagas con';

  @override
  String get takeOrderPaidWithLabel => 'Te pagan con';

  @override
  String get takeOrderPublishedLabel => 'Publicada';

  @override
  String get takeOrderNoteBuyer =>
      'Al tomarla, el vendedor bloquea los sats en Mostro. Recién pagas cuando estén bloqueados.';

  @override
  String get takeOrderNoteSeller =>
      'Al tomarla, bloqueas los sats en Mostro. El comprador paga después.';

  @override
  String get takeOrderButton => 'Tomar orden';

  @override
  String get takeOrderTaking => 'Tomando…';

  @override
  String get takeOrderUnavailable => 'Ya no está disponible';

  @override
  String get takeOrderFailed =>
      'No se pudo tomar la orden. Inténtalo de nuevo.';

  @override
  String get takeOrderClosed => 'Cerrada';

  @override
  String get easterEggWhitepaper =>
      '31 de octubre de 2008: nueve páginas, sin pedirle permiso a nadie. Feliz Halloween.';

  @override
  String get easterEggGenesis =>
      'The Times 03/Jan/2009 Chancellor on brink of second bailout for banks';

  @override
  String get easterEggPizzaDay =>
      '22 de mayo de 2010: 10.000 BTC por dos pizzas. Ojalá estuvieran ricas.';

  @override
  String get easterEggAdvent =>
      'El árbol ya está puesto y el libro de órdenes sigue abierto. ¡Ya viene la Navidad!';

  @override
  String get easterEggChristmas =>
      '¡Feliz Navidad! De par a par, de Mostro para ti.';

  @override
  String get easterEggChristmastide =>
      '¡Felices fiestas! Entre Navidad y Año Nuevo, el libro de órdenes sigue abierto.';

  @override
  String get easterEggNewYear =>
      '¡Feliz Año Nuevo! Otro año de intercambios sin pedirle permiso a nadie.';

  @override
  String get settingsGroupApp => 'Aplicación';

  @override
  String get settingsGroupPayments => 'Pagos';

  @override
  String get settingsGroupNetwork => 'Red';

  @override
  String get settingsGroupHelp => 'Ayuda';

  @override
  String get fiatCurrencySettingTitle => 'Moneda fiat';

  @override
  String notificationsEnabledOfTotal(int count, int total) {
    return '$count de $total';
  }

  @override
  String get notificationsAllOff => 'Desactivadas';

  @override
  String get lightningAddressUnset => 'Sin configurar';

  @override
  String get nwcWalletNotConnected => 'Sin conectar';

  @override
  String relaysConnectedOfTotal(int connected, int total) {
    return '$connected de $total conectados';
  }

  @override
  String get relaysSummaryHealthy =>
      'Recibes órdenes y mensajes con normalidad';

  @override
  String get relaysSummaryAtRisk => 'Puedes dejar de ver órdenes nuevas';

  @override
  String get relayStatusConnected => 'Conectado';

  @override
  String get relayStatusOffline => 'Sin conexión';

  @override
  String get addRelayButtonLabel => 'Agregar relay';

  @override
  String get relaysFootnote =>
      'Los relays transportan tus órdenes y mensajes. Con menos de dos conectados puedes dejar de ver órdenes nuevas.';

  @override
  String get lastRelayBlockedMessage =>
      'Mantén al menos un relay activo: sin relays no puedes ver ni publicar órdenes.';

  @override
  String get nwcExplainerTitle => 'Conectar tu billetera';

  @override
  String get nwcExplainerSubtitle => 'Con Nostr Wallet Connect';

  @override
  String get nwcExplainerBody =>
      'Mostro cobrará y pagará las facturas de tus operaciones desde esta billetera, sin que tengas que copiar facturas a mano.';

  @override
  String get nwcUriFieldLabel => 'URI de conexión';

  @override
  String get nwcUriPlaceholder => 'nostr+walletconnect://…';

  @override
  String get nwcStorageFootnote =>
      'La URI se guarda solo en este dispositivo y nunca se publica en Nostr.';

  @override
  String get walletConnectedMessage => 'Billetera conectada';

  @override
  String get nwcConnectedStatus => 'Conectada';

  @override
  String nwcBalanceSats(String sats) {
    return '$sats sats';
  }

  @override
  String get notificationsSystemDenied =>
      'Las notificaciones están desactivadas en el sistema.';

  @override
  String get openSystemSettingsAction => 'Abrir ajustes';

  @override
  String get notificationsPermissionNotAsked =>
      'Este navegador aún no tiene permiso para mostrar notificaciones.';

  @override
  String get allowNotificationsAction => 'Permitir notificaciones';

  @override
  String get notificationsPrivacyFootnote =>
      'Las notificaciones no incluyen montos ni contrapartes. Un push pasa por los servidores de Google o de Apple y solo dice que hay algo que ver.';

  @override
  String get pushMasterToggleTitle => 'Notificaciones push';

  @override
  String get pushMasterToggleSubtitle =>
      'Despierta la app cuando llega una actualización de operación o un mensaje. La notificación en sí no lleva nada.';

  @override
  String get pushWebStopsWithTab =>
      'Se detiene entre 30 y 48 h después de la última vez que esta pestaña abrió Mostro';

  @override
  String get pushStatusOff =>
      'Desactivadas: nada registrado en el servidor push';

  @override
  String pushStatusCleanupPending(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Desactivadas — quedan $countString registros push por eliminar',
      one: 'Desactivadas — queda 1 registro push por eliminar',
    );
    return '$_temp0';
  }

  @override
  String get pushStatusNoToken => 'Esperando el token push de este dispositivo';

  @override
  String get pushStatusIdle =>
      'Activadas: no hay operaciones abiertas que registrar';

  @override
  String pushStatusRegistered(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Registrado para $countString operaciones',
      one: 'Registrado para 1 operación',
    );
    return '$_temp0';
  }

  @override
  String pushStatusLastRegistered(String ago) {
    return 'último registro $ago';
  }

  @override
  String get pushStatusUnreachable => 'Servidor push inaccesible: reintentando';

  @override
  String get pushStatusNodeRefused =>
      'El servidor push no acepta este nodo Mostro';

  @override
  String get pushStatusRateLimited =>
      'Límite de solicitudes push alcanzado: reintentando en breve';

  @override
  String get pushUnsupportedPlatform =>
      'Las notificaciones push no están disponibles en esta plataforma';

  @override
  String get pushToggleSaveFailed =>
      'No se pudieron cambiar las notificaciones push';

  @override
  String get pushNewMessageBody => 'Tienes un mensaje nuevo';

  @override
  String get notificationPrefSaveFailed => 'No se pudo guardar la preferencia';

  @override
  String get logsScreenTitle => 'Registros';

  @override
  String get logFilterAll => 'Todos';

  @override
  String get logFilterRelays => 'Relays';

  @override
  String get logFilterOrders => 'Órdenes';

  @override
  String get logFilterPayments => 'Pagos';

  @override
  String get verboseLoggingTitle => 'Registro detallado';

  @override
  String get verboseLoggingSubtitle => 'Más detalle, más consumo';

  @override
  String get newLogsChipLabel => 'Nuevos registros';

  @override
  String get noLogsForFilter => 'Sin entradas para este filtro';

  @override
  String get aboutAppSection => 'Aplicación';

  @override
  String get aboutSourceCodeLabel => 'Código fuente';

  @override
  String get aboutUserGuideLabel => 'Guía de usuario';

  @override
  String get aboutTechnicalDocsLabel => 'Documentación técnica';

  @override
  String get aboutLanguageSpanish => 'Español';

  @override
  String get aboutLanguageEnglish => 'Inglés';

  @override
  String get aboutConnectedNodeTitle => 'Nodo conectado';

  @override
  String get aboutMinOrderCell => 'Orden mínima';

  @override
  String get aboutMaxOrderCell => 'Orden máxima';

  @override
  String get aboutFeeCell => 'Comisión';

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
  String get aboutDepositCell => 'Depósito';

  @override
  String get aboutCurrenciesCell => 'Monedas';

  @override
  String get aboutOrderExpiryCell => 'Expiración';

  @override
  String get aboutNodeTechnicalDataRow => 'Datos técnicos del nodo';

  @override
  String aboutFieldCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString campos',
      one: '$countString campo',
    );
    return '$_temp0';
  }

  @override
  String get aboutTechnicalDataTitle => 'Datos técnicos';

  @override
  String get aboutPublicKeyLabel => 'Clave pública';

  @override
  String get aboutOrderExpiryLabel => 'Expiración de orden';

  @override
  String get aboutWaitingTimeoutLabel => 'Tiempo máx. de espera';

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
  String get aboutNodePublicKeyLabel => 'Clave pública del nodo';

  @override
  String get aboutNodeUriLabel => 'URI del nodo';

  @override
  String get aboutCommitLabel => 'Commit';

  @override
  String get aboutChainNetworkLabel => 'Cadena y red';

  @override
  String get aboutTechnicalFootnote =>
      'Estos datos identifican al nodo con el que operas. Útiles para soporte o para verificarlo antes de enviar fondos.';

  @override
  String get aboutCopyAllData => 'Copiar todos los datos';

  @override
  String get tradesGroupNeedsAction => 'Requieren tu acción';

  @override
  String get tradesGroupInProgress => 'En curso';

  @override
  String get tradesGroupClosed => 'Cerradas';

  @override
  String get tradesDirectionSell => 'Vendes';

  @override
  String get tradesDirectionBondClaim => 'Reclamo de depósito';

  @override
  String get tradesDirectionBuy => 'Compras';

  @override
  String tradesCounterpartyTo(String handle) {
    return 'a $handle';
  }

  @override
  String tradesCounterpartyFrom(String handle) {
    return 'a $handle';
  }

  @override
  String get tradeListChipYourTurn => 'Te toca';

  @override
  String get tradeListChipPublished => 'Publicada';

  @override
  String get tradeListChipInProgress => 'En curso';

  @override
  String get tradeListChipWaitingInvoice => 'Esperando factura';

  @override
  String get tradeListChipWaitingPayment => 'Esperando pago';

  @override
  String get tradeListChipWaitingSats => 'Esperando sats';

  @override
  String get tradeListChipDispute => 'En disputa';

  @override
  String get tradeListChipCompleted => 'Completada';

  @override
  String get tradeListChipCancelled => 'Cancelada';

  @override
  String get tradeListChipExpired => 'Expirada';

  @override
  String get tradeVerbAddInvoice => 'Agregar factura';

  @override
  String get tradeVerbPayBond => 'Pagar depósito';

  @override
  String get tradeHeadlineWaitingBond => 'Bloquea tu depósito para continuar';

  @override
  String get tradeInstructionWaitingBond =>
      'Paga el depósito para quedarte con esta orden. Hasta entonces sigue disponible, y se la queda quien pague primero su depósito. El depósito queda bloqueado, no se cobra: se libera al terminar o cancelar la operación, y solo puedes perderlo si no cumples un paso a tiempo o pierdes una disputa.';

  @override
  String get tradeInstructionWaitingMakerBond =>
      'Paga el depósito para publicar tu orden. Hasta entonces nadie la ve. El depósito queda bloqueado, no se cobra: se libera al terminar o cancelar la orden, y solo puedes perderlo si no cumples un paso a tiempo o pierdes una disputa.';

  @override
  String get takeOrderBondNotice =>
      'Este nodo pide a quien toma la orden bloquear primero un depósito reembolsable; vuelve al terminar la operación de buena fe.';

  @override
  String takeOrderBondNoticeEstimate(String sats) {
    return 'Este nodo pide a quien toma la orden bloquear primero un depósito reembolsable de ≈ $sats sats; vuelve al terminar la operación de buena fe.';
  }

  @override
  String get tradeVerbPayInvoice => 'Pagar factura';

  @override
  String get tradeVerbSendPayment => 'Enviar pago';

  @override
  String get tradeVerbReleaseSats => 'Liberar sats';

  @override
  String get tradeVerbRate => 'Calificar';

  @override
  String get tradeListFilterAll => 'Todas';

  @override
  String get tradeListFilterActive => 'Activas';

  @override
  String get tradeListFilterCompleted => 'Completadas';

  @override
  String get tradeListFilterCancelled => 'Canceladas';

  @override
  String get tradeListFilterTitle => 'Mostrar operaciones';

  @override
  String get relativeTimeNow => 'ahora';

  @override
  String relativeTimeMinutes(int count) {
    return 'hace $count min';
  }

  @override
  String relativeTimeHours(int count) {
    return 'hace $count h';
  }

  @override
  String get relativeTimeYesterday => 'ayer';

  @override
  String satsFigureEstimate(String sats) {
    return '≈ $sats sats';
  }

  @override
  String satsFigureExact(String sats) {
    return '$sats sats';
  }

  @override
  String get chatGroupActive => 'Operaciones activas';

  @override
  String chatContextSellActive(String amount, String currency) {
    return 'Le vendes $amount $currency';
  }

  @override
  String chatContextBuyActive(String amount, String currency) {
    return 'Le compras $amount $currency';
  }

  @override
  String chatContextSellClosed(String amount, String currency) {
    return 'Le vendiste $amount $currency';
  }

  @override
  String chatContextBuyClosed(String amount, String currency) {
    return 'Le compraste $amount $currency';
  }

  @override
  String get chatTurnAddInvoice => 'te toca agregar la factura';

  @override
  String get chatTurnPayBond => 'te toca pagar el depósito';

  @override
  String get chatTurnPayInvoice => 'te toca pagar la factura';

  @override
  String get chatTurnSendPayment => 'te toca pagar';

  @override
  String get chatTurnRelease => 'te toca liberar';

  @override
  String get chatTurnRate => 'te toca calificar';

  @override
  String get chatYouLabel => 'Tú:';

  @override
  String get chatListFootnote =>
      'Cada conversación pertenece a una operación y está cifrada de extremo a extremo. Cuando la operación termina, queda aquí para consulta.';

  @override
  String get chatListEmptyTitle => 'Todavía no tienes conversaciones';

  @override
  String get chatListEmptyBody =>
      'El chat se abre cuando una operación queda activa.';

  @override
  String get chatClosedNotice =>
      'La operación terminó. La conversación queda aquí para consulta.';

  @override
  String disputeOpenedByYou(String time) {
    return 'La abriste $time';
  }

  @override
  String disputeOpenedByPeer(String time) {
    return 'La abrió la contraparte $time';
  }

  @override
  String get invoiceReceiveTitle => 'Recibir tus sats';

  @override
  String get invoiceLockTitle => 'Bloquear tus sats';

  @override
  String get bondTitle => 'Depósito antiabuso';

  @override
  String get bondRefundableLabel => 'Depósito reembolsable';

  @override
  String get bondComesBack => 'vuelve a ti al completarse la operación';

  @override
  String bondFiatComesBack(String fiat) {
    return '≈ $fiat · vuelve a ti al completarse la operación';
  }

  @override
  String bondPaySemantics(String sats) {
    return 'Depósito reembolsable de $sats sats';
  }

  @override
  String bondReleasesIn(String time) {
    return 'La orden se libera si no pagas en $time';
  }

  @override
  String bondRowHeld(String bold) {
    return 'Los sats quedan $bold, no se gastan';
  }

  @override
  String get bondRowHeldBold => 'retenidos en tu billetera';

  @override
  String bondRowReleased(String bold) {
    return 'Si la operación termina bien, $bold';
  }

  @override
  String get bondRowReleasedBold => 'se libera solo';

  @override
  String bondRowLost(String bold) {
    return 'Solo lo pierdes si hay disputa y $bold';
  }

  @override
  String bondRowLostTimeout(String bold) {
    return 'Lo pierdes si dejas vencer un paso, o si hay disputa y $bold';
  }

  @override
  String get bondRowLostBold => 'la pierdes';

  @override
  String get bondWhyTitle => 'Por qué Mostro pide un depósito';

  @override
  String get bondWhyCustody =>
      'Mostro no custodia fondos, así que no puede castigar a quien abandona una operación; el depósito hace ese trabajo, y protege a todos los usuarios contra estafadores.';

  @override
  String get bondWhyHold =>
      'Tu billetera retiene los sats sin enviarlos; al completar la operación, se liberan solos.';

  @override
  String get bondWhyDispute =>
      'Si abres disputa y ganas, también lo recuperas. Solo se cobra al perder una disputa.';

  @override
  String get bondWhyDisputeTimeout =>
      'Si abres disputa y ganas, también lo recuperas. Solo se cobra al perder una disputa o al dejar vencer un paso.';

  @override
  String get bondReadDocs => 'Leer la documentación';

  @override
  String get bondContextOrder => 'Orden';

  @override
  String bondContextBuy(String fiat) {
    return 'Compras $fiat';
  }

  @override
  String bondContextSell(String fiat) {
    return 'Vendes $fiat';
  }

  @override
  String get bondContextEquals => 'Depósito equivale a';

  @override
  String bondContextPercent(String pct) {
    return '$pct % del monto';
  }

  @override
  String get bondDontPublish => 'No publicar la orden';

  @override
  String get bondAbandoned =>
      'Orden descartada. No se publicó nada ni se cobró nada.';

  @override
  String bondPublishesIn(String time) {
    return 'Aún no publicada: la orden se descarta si no pagas en $time';
  }

  @override
  String get bondInvoiceMissingMaker =>
      'Este dispositivo no tiene copia de la factura del depósito y el nodo no la reenvía para una orden que creaste. Descarta la orden y créala de nuevo.';

  @override
  String get bondExpiredBodyMaker =>
      'No se pagó a tiempo: la orden nunca se publicó y no salió ningún sat de tu billetera.';

  @override
  String get bondExpiredNoticeMaker =>
      'La factura del depósito expiró; la orden no se publicó';

  @override
  String get orderStatusWaitingBond =>
      'Esperando tu depósito — aún no publicada';

  @override
  String get bondAlreadyLocked =>
      'Tu depósito ya se pagó, así que la orden está publicada. Cancélala desde la pantalla de la orden.';

  @override
  String get bondCancelRefusedTitle => 'El nodo no canceló el depósito';

  @override
  String get bondCancelRefusedBody =>
      'Puede que este nodo Mostro aún no permita cancelar un depósito sin pagar, o que tu depósito se acabe de pagar. Si no lo pagaste, puedes quitar la orden de este dispositivo. Si la factura se paga después, la orden igual se publicará.';

  @override
  String get bondRemoveFromDevice => 'Quitar de este dispositivo';

  @override
  String get bondLeaveMakerTitle => '¿No publicar esta orden?';

  @override
  String get bondLeaveMakerBody =>
      'La orden no se publica y su factura de depósito se cancela.';

  @override
  String get bondLeaveTakerTitle => '¿No tomar esta orden?';

  @override
  String get bondLeaveTakerBody =>
      'La orden sigue en el libro para otros y la factura de depósito se cancela.';

  @override
  String get bondKeepWaiting => 'Seguir esperando';

  @override
  String createOrderBondNoticeEstimate(String sats) {
    return 'Este nodo te pide bloquear un depósito reembolsable de ≈ $sats sats antes de publicar la orden; vuelve al terminar la operación de buena fe.';
  }

  @override
  String get createOrderBondNotice =>
      'Este nodo te pide bloquear un depósito reembolsable antes de publicar la orden; vuelve al terminar la operación de buena fe.';

  @override
  String get bondClaimTitle => 'Reclama tu parte';

  @override
  String get bondClaimShareLabel => 'Tu parte';

  @override
  String bondClaimShareSemantics(String sats) {
    return 'Parte de $sats sats por reclamar';
  }

  @override
  String bondClaimContext(String context) {
    return 'De la operación de $context';
  }

  @override
  String bondClaimDeadline(String date) {
    return 'Reclama antes del $date';
  }

  @override
  String get bondClaimExplainer =>
      'El depósito de la contraparte fue confiscado a tu favor. Agrega una factura por exactamente este monto y el nodo te lo paga.';

  @override
  String get bondClaimFieldLabel => 'Factura Lightning';

  @override
  String get bondClaimFieldHint => 'lnbc… por exactamente la parte';

  @override
  String get bondClaimSubmit => 'Enviar factura';

  @override
  String get bondClaimSent => 'Factura enviada al nodo';

  @override
  String get bondClaimSubmittedTitle => 'Factura enviada';

  @override
  String get bondClaimSubmittedBody => 'Esperando a que el nodo la confirme.';

  @override
  String get bondClaimAcknowledgedTitle => 'Pago en curso';

  @override
  String get bondClaimAcknowledgedBody =>
      'El nodo aceptó tu factura y la está pagando. Si no puede enrutarla, te pedirá una nueva.';

  @override
  String get bondClaimCompletedTitle => 'Pagado';

  @override
  String bondClaimCompletedBody(String sats) {
    return '$sats sats llegaron a tu billetera.';
  }

  @override
  String get bondClaimExpiredTitle => 'La ventana para reclamar terminó';

  @override
  String bondClaimExpiredBody(String date) {
    return 'Cerró el $date. La parte ya no se puede reclamar.';
  }

  @override
  String get bondClaimMissing => 'No hay ningún reclamo para esta orden.';

  @override
  String get bondClaimErrorAmount =>
      'La factura debe ser por exactamente la parte indicada.';

  @override
  String get bondClaimErrorExpired =>
      'La ventana para reclamar terminó; la parte ya no se puede reclamar.';

  @override
  String get bondClaimErrorRejected =>
      'El nodo no aceptó la factura. Prueba con otra.';

  @override
  String get bondClaimErrorNotClaimable =>
      'Este reclamo no acepta una factura en este momento.';

  @override
  String get bondClaimErrorNoKey =>
      'Este dispositivo no tiene la clave de esa operación, así que no puede reclamar la parte.';

  @override
  String get tradeVerbClaimPayout => 'Reclamar pago';

  @override
  String get chatTurnClaimPayout => 'te toca reclamar el pago';

  @override
  String get tradeBadgePayoutPending => 'Pago pendiente';

  @override
  String get tradeBadgePayoutInProgress => 'Pago en curso';

  @override
  String get tradeBadgePayoutPaid => 'Pago recibido';

  @override
  String bondBannerPendingTitle(String sats) {
    return '$sats sats están listos para volver a ti';
  }

  @override
  String bondBannerPendingBody(String sats) {
    return 'El depósito de la contraparte fue confiscado a tu favor. Agrega cualquier factura Lightning por $sats sats para reclamarlo.';
  }

  @override
  String get bondBannerAddInvoice => 'Agregar factura de pago';

  @override
  String get bondBannerView => 'Ver reclamo';

  @override
  String get bondBannerInProgressTitle => 'Pago en curso';

  @override
  String bondBannerInProgressBody(String sats) {
    return 'El nodo está pagando tu parte de $sats sats.';
  }

  @override
  String get bondBannerPaidTitle => 'Pago recibido';

  @override
  String bondBannerPaidBody(String sats, String date) {
    return 'Se te pagaron $sats sats el $date.';
  }

  @override
  String bondBannerExpired(String date) {
    return 'El reclamo sobre el depósito de la contraparte cerró el $date.';
  }

  @override
  String get bondClaimNewTitle => 'Pago de depósito por reclamar';

  @override
  String bondClaimNewMessage(String sats) {
    return 'Puedes reclamar $sats sats de un depósito confiscado. Agrega una factura Lightning para recibirlos.';
  }

  @override
  String get bondClaimPaidTitle => 'Pago de depósito recibido';

  @override
  String bondClaimPaidMessage(String sats) {
    return 'Pago de depósito de $sats sats recibido.';
  }

  @override
  String get bondDontTake => 'No tomar la orden';

  @override
  String get bondLockedNowEscrow =>
      'Depósito bloqueado. Ahora bloquea el monto de la operación.';

  @override
  String get bondLostRace =>
      'Otro usuario tomó esta orden antes de que pagaras el depósito';

  @override
  String get bondMakerCanceled => 'El creador canceló esta orden';

  @override
  String get bondExpiredNotice =>
      'La factura del depósito venció; la orden volvió al libro';

  @override
  String get bondExpiredTitle => 'La factura del depósito venció';

  @override
  String get bondExpiredBody =>
      'No se pagó a tiempo: la orden volvió al libro y ningún sat salió de tu billetera.';

  @override
  String get bondInvoiceMissing =>
      'Este dispositivo no tiene copia de la factura del depósito. Pídesela de nuevo al nodo para seguir tomando la orden.';

  @override
  String get bondRequestAgain => 'Pedir la factura de nuevo';

  @override
  String get bondRequestFailed => 'El nodo no reenvió la factura del depósito';

  @override
  String get invoiceYouReceiveLabel => 'Vas a recibir';

  @override
  String get invoiceToPayLabel => 'A pagar';

  @override
  String invoiceReceiveSemantics(String sats) {
    return '$sats satoshis a recibir';
  }

  @override
  String invoicePaySemantics(String sats) {
    return '$sats satoshis a pagar';
  }

  @override
  String invoiceFeeIncluded(String sats) {
    return 'Incluye $sats sats de comisión de Mostro';
  }

  @override
  String invoiceTimeToSend(String time) {
    return 'Tienes $time para enviarla';
  }

  @override
  String invoiceExpiresIn(String time) {
    return 'La factura vence en $time';
  }

  @override
  String get invoiceFieldHint => 'lnbc… o usuario@dominio';

  @override
  String get invoiceFieldPromptLabel => 'Pega tu factura aquí';

  @override
  String get invoiceFieldFilledLabel => 'Factura Lightning';

  @override
  String get invoiceFieldAddressLabel => 'Dirección Lightning';

  @override
  String get invoiceScanButton => 'Escanear';

  @override
  String get invoiceReplaceButton => 'Reemplazar';

  @override
  String get invoiceFieldSemantics =>
      'Factura o dirección Lightning, requerido';

  @override
  String invoiceFilledSemantics(String sats) {
    return 'Factura Lightning de $sats sats';
  }

  @override
  String get invoiceValidAddress =>
      'Dirección válida · se pedirá la factura al enviar';

  @override
  String invoiceValidInvoice(String sats) {
    return 'Factura válida · $sats sats';
  }

  @override
  String invoiceErrorWrongAmount(String actual, String expected) {
    return 'La factura es por $actual sats, deben ser $expected';
  }

  @override
  String get invoiceErrorExpired => 'La factura ya expiró';

  @override
  String invoiceErrorExpiresTooSoon(String minutes) {
    return 'La factura vence en menos de $minutes minutos, el nodo necesita más tiempo para pagarla';
  }

  @override
  String get invoiceErrorMalformed =>
      'Esta factura está incompleta o mal copiada';

  @override
  String get invoiceErrorUnrecognized =>
      'No es una factura (lnbc…) ni una dirección Lightning (usuario@dominio)';

  @override
  String get invoiceSellerLabel => 'Vendedor';

  @override
  String get invoiceBuyerLabel => 'Comprador';

  @override
  String get invoiceYouPayLabel => 'Pagas';

  @override
  String get invoiceYouGetLabel => 'Recibes';

  @override
  String get invoiceSendButton => 'Enviar factura';

  @override
  String get invoiceCancelTrade => 'Cancelar operación';

  @override
  String get invoiceOpenWallet => 'Abrir en mi billetera';

  @override
  String get invoiceHoldNote =>
      'Los sats quedan retenidos: no salen de tu billetera hasta que confirmes el pago del comprador.';

  @override
  String invoiceQrSemantics(String invoice) {
    return 'Código QR de la factura Lightning: $invoice';
  }

  @override
  String get invoiceBackToBook => 'Volver al libro de órdenes';

  @override
  String get invoiceStepElapsed =>
      'El plazo terminó. Mostro cerrará este paso en breve si no se completa.';

  @override
  String get stepElapsedBackToBook =>
      'El plazo terminó. Si no se completa, Mostro devolverá la orden al libro en breve.';

  @override
  String get stepElapsedCancelled =>
      'El plazo terminó. Si no se completa, Mostro cancelará la orden en breve.';

  @override
  String invoiceErrorWrongNetwork(String invoice, String node) {
    return 'La factura es de $invoice, el nodo usa $node';
  }

  @override
  String invoiceCountdownHours(String hours, String minutes) {
    return '$hours h $minutes';
  }

  @override
  String get countdownExpiresInLabel => 'Vence en';

  @override
  String get bondPayWithinLabel => 'Paga en';

  @override
  String get tradeCardWaitingBuyerInvoiceTitle =>
      'Esperando la factura del comprador';

  @override
  String get tradeCardWaitingBuyerInvoiceMessage =>
      'La operación continúa cuando el comprador agregue una factura Lightning.';

  @override
  String get tradeCardWaitingPaymentTitle => 'Esperando el pago del vendedor';

  @override
  String get tradeCardWaitingPaymentMessage =>
      'La operación continúa cuando el vendedor bloquee los sats.';

  @override
  String get tradeCardWaitingTakerBondTitle => 'Pago de depósito pendiente';

  @override
  String get tradeCardWaitingTakerBondMessage =>
      'La operación continúa cuando se pague el depósito.';

  @override
  String get tradeCardActiveTitle => 'Operación activa';

  @override
  String get tradeCardActiveMessage =>
      'Los sats están bloqueados. El comprador ya puede enviar el pago.';

  @override
  String get tradeCardFiatSentTitle => 'Pago marcado como enviado';

  @override
  String get tradeCardFiatSentMessage =>
      'El comprador marcó el pago como enviado.';

  @override
  String get tradeCardSettledHoldInvoiceTitle => 'Sats liberados';

  @override
  String get tradeCardSettledHoldInvoiceMessage =>
      'El vendedor liberó los sats. El pago al comprador está en camino.';

  @override
  String get tradeCardSuccessTitle => 'Operación completada';

  @override
  String get tradeCardSuccessMessage => 'La operación terminó con éxito.';

  @override
  String get tradeCardCanceledTitle => 'Operación cancelada';

  @override
  String get tradeCardCanceledMessage => 'La operación fue cancelada.';

  @override
  String get tradeCardExpiredTitle => 'Orden expirada';

  @override
  String get tradeCardExpiredMessage =>
      'La orden expiró antes de que la operación pudiera continuar.';

  @override
  String get tradeCardCooperativelyCanceledTitle =>
      'Operación cancelada de mutuo acuerdo';

  @override
  String get tradeCardCooperativelyCanceledMessage =>
      'Ambas partes acordaron cancelar la operación.';

  @override
  String get tradeCardDisputeTitle => 'Disputa abierta';

  @override
  String get tradeCardDisputeMessage =>
      'Se abrió una disputa en esta operación.';

  @override
  String get tradeCardCanceledByAdminTitle => 'Cancelado por el resolutor';

  @override
  String get tradeCardCanceledByAdminMessage =>
      'El resolutor de disputas canceló la operación.';

  @override
  String get tradeCardSettledByAdminTitle => 'Resuelto por el resolutor';

  @override
  String get tradeCardSettledByAdminMessage =>
      'El resolutor de disputas liberó los sats al comprador.';

  @override
  String get tradeCardCompletedByAdminTitle => 'Completado por el resolutor';

  @override
  String get tradeCardCompletedByAdminMessage =>
      'El resolutor de disputas completó la operación.';

  @override
  String get tradeCardUpdatedTitle => 'Operación actualizada';

  @override
  String get tradeCardUpdatedMessage => 'El estado de esta operación cambió.';

  @override
  String get tradeCardCanceledByMakerMessage => 'El creador canceló la orden.';

  @override
  String get tradeCardCanceledBondLostRaceMessage =>
      'Otro usuario tomó esta orden antes de que se pagara el depósito.';

  @override
  String get tradeCardCanceledBondExpiredMessage =>
      'La factura del depósito expiró sin pagarse.';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerTitle => 'Agrega tu factura';

  @override
  String get tradeCardWaitingBuyerInvoiceBuyerMessage =>
      'Agrega una factura Lightning para recibir los sats. La operación continúa cuando lo hagas.';

  @override
  String get tradeCardWaitingPaymentSellerTitle => 'Bloquea los sats';

  @override
  String get tradeCardWaitingPaymentSellerMessage =>
      'La operación continúa cuando estén en custodia.';

  @override
  String get tradeCardActiveBuyerMessage =>
      'Los sats están bloqueados. Ya puedes enviar el pago.';

  @override
  String get tradeCardActiveSellerMessage =>
      'Tus sats están bloqueados. El comprador ya puede enviar el pago.';

  @override
  String get tradeCardFiatSentBuyerMessage =>
      'Marcaste el pago como enviado. El vendedor lo verifica y libera los sats.';

  @override
  String get tradeCardFiatSentSellerMessage =>
      'El comprador marcó el pago como enviado. Verifica que llegó antes de liberar los sats.';

  @override
  String get tradeCardSettledHoldInvoiceBuyerMessage =>
      'El vendedor liberó los sats. Tu pago está en camino.';

  @override
  String get tradeCardSettledHoldInvoiceSellerMessage =>
      'Liberaste los sats. El pago al comprador está en camino.';

  @override
  String get tradeCardSettledByAdminBuyerMessage =>
      'El resolutor de disputas te liberó los sats.';

  @override
  String get chatCardTitle => 'Mensajes nuevos';

  @override
  String get chatCardSolverTitle => 'Mensajes del resolutor';

  @override
  String chatCardMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensajes nuevos de tu contraparte',
      one: '1 mensaje nuevo de tu contraparte',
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
      other: '$countString mensajes nuevos del resolutor de disputas',
      one: '1 mensaje nuevo del resolutor de disputas',
    );
    return '$_temp0';
  }

  @override
  String get invalidTradeIndexError =>
      'Tu cuenta no está sincronizada con este nodo Mostro, así que rechazó la orden. Inténtalo de nuevo en un momento';

  @override
  String get invalidFiatCurrencyError =>
      'Este nodo Mostro no acepta esa moneda, así que rechazó la orden. Elige otra moneda';

  @override
  String get recoveringTradesMessage =>
      'Cuenta importada. Recuperando tus operaciones desde Mostro…';

  @override
  String recoveredTradesMessage(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cuenta importada. Se recuperaron $countString operaciones',
      one: 'Cuenta importada. Se recuperó 1 operación',
      zero: 'Cuenta importada. No tenías operaciones en curso',
    );
    return '$_temp0';
  }

  @override
  String get recoverTradesFailedMessage =>
      'Cuenta importada, pero Mostro no respondió, así que no se recuperaron tus operaciones en curso';

  @override
  String get paymentMethodsChosenLabel => 'Seleccionados';

  @override
  String paymentMethodsSelectedCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString métodos seleccionados',
      one: '1 método seleccionado',
      zero: 'Selecciona al menos un método',
    );
    return '$_temp0';
  }

  @override
  String get paymentMethodsConfirm => 'Confirmar métodos';

  @override
  String get paymentMethodAddCustom => 'Agregar método personalizado';

  @override
  String get paymentMethodsDiscardTitle => '¿Descartar los cambios?';

  @override
  String get paymentMethodsDiscardConfirm => 'Descartar';

  @override
  String get paymentMethodsKeepEditing => 'Seguir editando';

  @override
  String get fundsAtRiskTitle => 'Este usuario todavía tiene sats en juego';

  @override
  String get fundsAtRiskBody =>
      'Si continúas, las claves de este usuario se reemplazan y nada de lo que aparece aquí podrá terminarse ni recuperarse desde este dispositivo. No se recomienda: puedes perder estos sats.';

  @override
  String get fundsAtRiskSellerEscrow => 'Sats bloqueados por una venta';

  @override
  String get fundsAtRiskBondLocked => 'Depósito bloqueado';

  @override
  String get fundsAtRiskPayoutClaim => 'Pago de depósito aún sin cobrar';

  @override
  String get fundsAtRiskTradeInProgress => 'Operación en curso';

  @override
  String get fundsAtRiskBondInvoicePending =>
      'Factura del depósito aún pagable';

  @override
  String get fundsAtRiskCashuBalance => 'Ecash en la billetera Cashu';

  @override
  String get fundsAtRiskCashuHint =>
      'Solo las palabras de este usuario lo recuperan';

  @override
  String get fundsAtRiskKeep => 'Conservar este usuario';

  @override
  String get fundsAtRiskContinue => 'Continuar de todos modos';

  @override
  String get restoreSheetTitle => 'Restaurando tu cuenta';

  @override
  String get restoreSheetWaiting => 'Puede tardar unos segundos';

  @override
  String restoreSheetLoading(int done, int total) {
    return '$done de $total órdenes recuperadas';
  }

  @override
  String get restoreStageConnecting => 'Conectando con el nodo Mostro';

  @override
  String get restoreStageConnected => 'Conectado con el nodo Mostro';

  @override
  String get restoreStageRequesting => 'Solicitando tus órdenes';

  @override
  String restoreStageFound(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString órdenes encontradas',
      one: '1 orden encontrada',
    );
    return '$_temp0';
  }

  @override
  String get restoreStageLoading => 'Cargando detalles';

  @override
  String get restoreStageNoResponse => 'Sin respuesta';

  @override
  String restoreLoadingCountSemantics(int done, int total) {
    return '$done de $total órdenes';
  }

  @override
  String get restoreFailedTitle => 'No pudimos restaurar tus órdenes';

  @override
  String get restoreFailedSubtitle => 'Tu cuenta sí quedó importada';

  @override
  String restoreFailedBody(String place) {
    return 'Revisa tu conexión e inténtalo de nuevo. Puedes reintentar cuando quieras desde $place.';
  }

  @override
  String get restoreContinueWithout => 'Continuar sin restaurar';

  @override
  String get restoreDoneTitle => 'Cuenta restaurada';

  @override
  String get restoreDoneSubtitle => 'Recuperamos todo lo que el nodo tenía';

  @override
  String get restoreDoneEmptySubtitle =>
      'Esta cuenta no tenía órdenes en el nodo';

  @override
  String get restoreSummaryOrders => 'Órdenes';

  @override
  String get restoreSummaryInProgress => 'En curso';

  @override
  String restoreActionNotice(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tienes $countString órdenes activas esperando tu acción',
      one: 'Tienes 1 orden activa esperando tu acción',
    );
    return '$_temp0';
  }

  @override
  String restorePartialNotice(int missing, int total) {
    return '$missing de $total órdenes no se pudieron cargar';
  }

  @override
  String get attachSheetTitle => 'Enviar un archivo';

  @override
  String get attachSheetBody =>
      'Se cifra en tu dispositivo. Solo tu contraparte puede abrirlo.';

  @override
  String get attachSheetBodySolver =>
      'Se cifra en tu dispositivo. Solo el resolutor puede abrirlo.';

  @override
  String get attachSourcePhoto => 'Foto';

  @override
  String get attachSourceCamera => 'Cámara';

  @override
  String get attachSourcePdf => 'Documento PDF';

  @override
  String get attachConfirmTitle => '¿Enviar este archivo?';

  @override
  String attachConfirmBody(String fileName, String size) {
    return '$fileName ($size)';
  }

  @override
  String get attachmentTooLarge => 'Los archivos pueden pesar hasta 25 MB.';

  @override
  String get attachmentUnsupported =>
      'Solo se pueden enviar archivos JPEG, PNG y PDF.';

  @override
  String get attachmentInvalidImage => 'No se pudo leer esta imagen.';

  @override
  String get attachmentReadFailed => 'No se pudo leer el archivo.';

  @override
  String get attachmentPeerUnknown =>
      'Podrás enviar archivos cuando alguien tome la orden.';

  @override
  String get attachmentUploadFailed =>
      'La subida falló. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get attachmentSendFailed => 'No se pudo enviar el archivo.';

  @override
  String get attachmentDownloadFailed => 'No se pudo descargar el archivo.';

  @override
  String get attachmentDecryptFailed => 'No se pudo descifrar este archivo.';

  @override
  String get attachmentUploading => 'Enviando…';

  @override
  String get attachmentDiscard => 'Descartar';

  @override
  String get attachmentSave => 'Guardar';

  @override
  String get attachmentSaved => 'Archivo guardado';

  @override
  String get attachmentSaveFailed => 'No se pudo guardar el archivo.';

  @override
  String attachmentImageSemantics(String fileName) {
    return 'Imagen: $fileName';
  }

  @override
  String get attachmentOpenImage => 'Abrir imagen';

  @override
  String get attachmentOpenWith => 'Abrir con…';

  @override
  String get attachmentShare => 'Compartir';

  @override
  String get attachmentMoreActions => 'Más opciones';

  @override
  String get attachmentNoAppToOpen =>
      'Ninguna app de este dispositivo puede abrir este archivo.';

  @override
  String get attachmentOpenFailed => 'No se pudo abrir el archivo.';

  @override
  String get attachmentShareFailed => 'No se pudo compartir el archivo.';

  @override
  String get attachmentSaveOnly =>
      'Este tipo de archivo solo se puede guardar.';

  @override
  String get cashuWalletTitle => 'Billetera Cashu';

  @override
  String get cashuBalanceLabel => 'Saldo';

  @override
  String cashuMintLabel(String mint) {
    return 'Mint: $mint';
  }

  @override
  String get cashuNotConnected => 'Sin conexión a un mint';

  @override
  String get cashuNoMintSet =>
      'No hay mint configurado. Configura uno o recibe un token para usar su mint.';

  @override
  String get cashuSetMintButton => 'Configurar mint';

  @override
  String get cashuChangeMintButton => 'Cambiar mint';

  @override
  String get cashuMintDialogTitle => 'Mint de Cashu';

  @override
  String get cashuMintFieldLabel => 'URL del mint';

  @override
  String get cashuMintFieldHint => 'https://mint.example.com';

  @override
  String get cashuChangeMintTitle => '¿Cambiar de mint?';

  @override
  String cashuChangeMintWarning(String sats, String mint) {
    return 'Tus $sats sats quedan en $mint. Vuelven cuando te conectes de nuevo a ese mint.';
  }

  @override
  String get cashuErrorNoMint =>
      'Primero configura un mint en la Billetera Cashu.';

  @override
  String get cashuErrorInvalidMintUrl =>
      'Esa no es una URL de mint que puedas usar. Tiene que empezar con https://.';

  @override
  String get cashuErrorWalletOnOtherMint =>
      'Tu billetera Cashu usa otro mint. Cámbiala al mint de este nodo en Configuración → Billetera Cashu e inténtalo de nuevo.';

  @override
  String get cashuReceiveButton => 'Recibir';

  @override
  String get cashuSendButton => 'Enviar';

  @override
  String get cashuReceiveHint => 'Pega o escanea un token Cashu';

  @override
  String get cashuReceiveTitle => 'Recibir un token';

  @override
  String get cashuTokenFieldLabel => 'Token Cashu';

  @override
  String get cashuPasteTokenHint => 'Pega un token Cashu';

  @override
  String get qrScanUnavailable => 'No disponible en este dispositivo';

  @override
  String get cashuAmountLabel => 'Monto en sats';

  @override
  String cashuReceived(int sats) {
    return 'Recibiste $sats sats';
  }

  @override
  String get cashuSyncButton => 'Sincronizar con el mint';

  @override
  String get cashuSynced => 'Sincronizado con el mint';

  @override
  String get cashuTokenTitle => 'Tu token';

  @override
  String get cashuTokenWarning =>
      'Quien canjee este token se queda con los fondos. Trátalo como efectivo: envíalo una sola vez, a una sola persona.';

  @override
  String get cashuCopyToken => 'Copiar';

  @override
  String get cashuTokenCopied => 'Token copiado';

  @override
  String get cashuWalletExplanation =>
      'Esta billetera guarda ecash del mint que elijas. Existe para financiar y cobrar operaciones con Cashu: no es una billetera de uso general.';

  @override
  String get cashuErrorNotEnabled =>
      'Este nodo Mostro no liquida operaciones con Cashu.';

  @override
  String get cashuErrorNotConnected =>
      'La billetera todavía no está conectada a un mint.';

  @override
  String get cashuErrorMintUnreachable =>
      'No se pudo contactar al mint. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get cashuErrorMintUnusable =>
      'A este mint le faltan funciones que la billetera necesita. Elige otro mint.';

  @override
  String get cashuErrorUnsupportedOnWeb =>
      'La billetera Cashu todavía no está disponible en la versión web.';

  @override
  String get cashuErrorAmountZero => 'Ingresa un monto mayor que cero.';

  @override
  String cashuErrorAmountTooLarge(int sats) {
    return 'Solo tienes $sats sats.';
  }

  @override
  String get cashuErrorReceiveFailed =>
      'No se pudo canjear ese token. Puede ser de otro mint o ya estar gastado.';

  @override
  String get cashuErrorSendFailed =>
      'No se pudo crear el token. Puede que no tengas fondos suficientes.';

  @override
  String get cashuErrorNoIdentity =>
      'Crea o importa una cuenta antes de usar la billetera.';

  @override
  String get cashuErrorGeneric =>
      'Algo salió mal con la billetera. Inténtalo de nuevo.';

  @override
  String get cashuLastTokenPending =>
      'Exportaste un token. Es dinero hasta que alguien lo canjee: guárdalo hasta estar seguro de que llegó.';

  @override
  String get cashuShowLastToken => 'Mostrarlo de nuevo';

  @override
  String get cashuLastTokenDone => 'Ya lo envié';

  @override
  String get cashuTokenTooLargeForQr =>
      'Este token es demasiado grande para un código QR. Cópialo en su lugar.';

  @override
  String get cashuErrorNoMnemonic =>
      'Esta cuenta se importó desde una clave privada, así que no hay palabras secretas de las que derivar la billetera. La billetera Cashu necesita una cuenta creada a partir de palabras secretas.';

  @override
  String get cashuErrorTokenUnverified =>
      'No se pudo verificar este token: no trae prueba de la firma del mint, así que no se aceptó.';

  @override
  String get cashuErrorUnsupportedUnit =>
      'Esta billetera solo guarda sats y este token está en otra unidad (por ejemplo, milisats o dólares). No se tocó: puedes canjearlo en una billetera que acepte esa unidad.';

  @override
  String cashuErrorUnsupportedUnitNamed(String unit) {
    return 'Esta billetera solo guarda sats y este token está en $unit. No se tocó: puedes canjearlo en una billetera que acepte esa unidad.';
  }

  @override
  String get cashuUnitMsat => 'milisats';

  @override
  String get cashuUnitUsd => 'dólares (USD)';

  @override
  String get cashuUnitEur => 'euros (EUR)';

  @override
  String get cashuErrorSendUnresolved =>
      'El envío falló y la billetera no pudo confirmar que los fondos volvieron. Sincroniza con el mint antes de intentar de nuevo.';

  @override
  String get cashuSendEcashOption => 'Ecash';

  @override
  String get cashuSendLightningOption => 'Lightning';

  @override
  String get cashuInvoiceDialogTitle => 'Pagar una factura Lightning';

  @override
  String get cashuInvoiceFieldLabel => 'Factura Lightning';

  @override
  String get cashuPasteInvoiceHint => 'Pega una factura Lightning';

  @override
  String get cashuInvoiceScanHint => 'Pega o escanea una factura Lightning';

  @override
  String get cashuMeltConfirmTitle => 'Confirmar pago';

  @override
  String get cashuMeltAmount => 'Monto';

  @override
  String get cashuMeltFees => 'Comisiones, hasta';

  @override
  String get cashuMeltTotal => 'Total, hasta';

  @override
  String get cashuMeltFeesNote =>
      'Las comisiones que el mint no use vuelven a tu billetera.';

  @override
  String get cashuMeltQuoteRefreshed =>
      'El precio cambió. Revisa el nuevo total antes de pagar.';

  @override
  String get cashuPayButton => 'Pagar';

  @override
  String cashuMeltPaidTitle(String sats) {
    return 'Pagaste $sats sats';
  }

  @override
  String cashuMeltPaidFee(String fee) {
    return 'Comisión: $fee sats';
  }

  @override
  String get cashuMeltPendingTitle => 'Pago en curso';

  @override
  String get cashuMeltPendingBody =>
      'El resultado aún no está confirmado. Esos sats quedan retenidos; toca «Sincronizar con el mint» más tarde para resolverlo.';

  @override
  String get cashuMeltFailedTitle => 'El pago falló';

  @override
  String get cashuErrorInvalidInvoice =>
      'Eso no es una factura Lightning que esta billetera pueda pagar.';

  @override
  String get cashuErrorInvoiceNoAmount =>
      'Esta factura no tiene monto. Pide una que indique cuánto pagar.';

  @override
  String get cashuErrorInvoiceExpired => 'Esta factura venció. Pide una nueva.';

  @override
  String get cashuErrorMeltUnsupported =>
      'Este mint no puede pagar facturas Lightning.';

  @override
  String get cashuErrorMeltAmountOutOfRange =>
      'Este mint no paga facturas de ese monto.';

  @override
  String get cashuErrorMeltQuoteFailed =>
      'El mint no pudo cotizar este pago. Inténtalo más tarde.';

  @override
  String get cashuErrorMeltQuoteExpired =>
      'La cotización del pago venció. No se pagó nada; empieza de nuevo.';

  @override
  String get cashuErrorMeltFeeChanged =>
      'Las comisiones subieron desde que confirmaste. No se pagó nada; empieza de nuevo.';

  @override
  String get cashuErrorMeltInFlight =>
      'Todavía hay un pago Lightning de esta billetera en curso. Espera a que termine y vuelve a intentarlo.';

  @override
  String get cashuErrorMeltInsufficientFunds =>
      'No tienes suficiente en la billetera para pagar esta factura y sus comisiones.';

  @override
  String get cashuErrorMeltFailed =>
      'El pago no se completó. No se pagó nada; los sats volvieron a tu saldo.';

  @override
  String get lockEscrowTitle => 'Bloquear la custodia';

  @override
  String get lockEscrowExplanation =>
      'Bloquea tu ecash en una custodia 2 de 3 en el mint de este nodo. Ni tú ni el comprador pueden moverlo solos, y si el nodo desaparece puedes recuperarlo tú mismo cuando pase el plazo de bloqueo.';

  @override
  String get lockEscrowAmount => 'Custodia';

  @override
  String get lockEscrowFee => 'Comisión de Mostro';

  @override
  String get lockEscrowTotal => 'Total';

  @override
  String get lockEscrowBalance => 'Tu saldo';

  @override
  String get lockEscrowConfirm => 'Bloquear custodia';

  @override
  String get lockEscrowFundWallet => 'Carga tu billetera';

  @override
  String get lockEscrowSubmitted => 'Custodia bloqueada y enviada';

  @override
  String get lockEscrowInsufficientFunds =>
      'Tu billetera no alcanza para la custodia más la comisión.';

  @override
  String get lockEscrowNotTheSeller => 'Solo el vendedor financia la custodia.';

  @override
  String get lockEscrowInvalidToken =>
      'No se pudo construir la custodia correctamente. No se envió nada.';

  @override
  String get lockEscrowFailed =>
      'El mint no pudo bloquear la custodia. Tus fondos no se movieron.';

  @override
  String lockEscrowMint(String mint) {
    return 'Mint: $mint';
  }

  @override
  String lockEscrowLocktime(int days) {
    return 'Puedes recuperarlo tras $days días';
  }

  @override
  String get lockEscrowRequestMissing =>
      'Esta operación todavía no tiene pedido de custodia. Espera a que llegue la toma del comprador e inténtalo de nuevo.';

  @override
  String get lockEscrowWrongTradeKey =>
      'Este dispositivo no tiene la clave con la que se tomó esta orden. Restaura tu cuenta en el dispositivo donde empezaste la operación.';

  @override
  String get lockEscrowLocktimeNotReached =>
      'La custodia sigue bloqueada. Podrás recuperarla tú mismo cuando pase el plazo de bloqueo.';

  @override
  String get lockEscrowClockInvalid =>
      'El reloj de tu dispositivo está mal, así que la custodia no se puede fechar bien. Corrige la fecha e inténtalo de nuevo.';

  @override
  String get lockEscrowRetry => 'Reintentar envío';

  @override
  String get lockEscrowPendingSubmission =>
      'Tu custodia está bloqueada pero el nodo no la confirmó. Reintentar es seguro: no se bloquea una segunda vez.';

  @override
  String get lockEscrowMintNotSupported =>
      'Este nodo deja que cada orden elija su mint, y esta versión de la app solo puede bloquear la custodia en un nodo con un único mint.';

  @override
  String get lockEscrowNotRecorded =>
      'La custodia llegó al nodo, pero este dispositivo no pudo guardar una copia. La operación puede seguir, pero desde este dispositivo no podrás recuperar la custodia.';

  @override
  String get lockEscrowRejectedToken =>
      'El nodo no aceptó esta custodia. Quedó apartada —vuelve a ti cuando venza su bloqueo— y el próximo intento bloquea una nueva.';

  @override
  String get lockEscrowRejectedMint =>
      'El nodo usa otro mint. Esta custodia quedó apartada —vuelve a ti cuando venza su bloqueo—. Revisa el mint del nodo antes de reintentar.';

  @override
  String get lockEscrowMintUnavailableAtNode =>
      'El nodo no pudo contactar al mint para verificar tu custodia. Reintenta: se reenvía la misma custodia, nada se bloquea dos veces.';

  @override
  String get lockEscrowRejectedGeneric =>
      'El nodo rechazó la custodia. Sigue guardada en este dispositivo; reintenta en un momento.';

  @override
  String get lockEscrowNoAnswer =>
      'El nodo todavía no respondió. Tu custodia está guardada; reintentar reenvía la misma.';

  @override
  String get lockEscrowOrderMovedOn =>
      'El nodo dice que esta orden ya no espera la custodia. Tu custodia sigue guardada en este dispositivo; el estado de la operación se actualizará cuando el nodo lo informe.';

  @override
  String get tradeHeadlineWaitingPaymentSellerCashu =>
      'Bloquea la custodia para empezar la operación';

  @override
  String get tradeWaitingPaymentSellerInstructionCashu =>
      'Bloquea tu ecash en la custodia del mint del nodo. Eso inicia la operación, y vuelve a ti si el nodo desaparece.';

  @override
  String get tradeBodyWaitingPaymentBuyerCashu =>
      'Está bloqueando los sats en la custodia. Cuando estén bloqueados, te toca pagar.';

  @override
  String get shareChatKeyAction =>
      'Compartir la clave del chat con el resolutor';

  @override
  String get shareChatKeyTitle =>
      '¿Compartir la clave del chat con el resolutor?';

  @override
  String get shareChatKeyBody =>
      'Si confirmas, el resolutor de esta disputa podrá leer el chat completo entre tú y tu contraparte en esta orden, y solo ese chat: no los chats de tus operaciones anteriores ni futuras. Esto no se puede deshacer. Compartirla es opcional, pero ayuda al resolutor a resolver la disputa más rápido.';

  @override
  String get shareChatKeyConfirm => 'Compartir';

  @override
  String get chatKeySharedIndicator =>
      'Clave del chat compartida con el resolutor';

  @override
  String get shareChatKeyUnavailable =>
      'La clave del chat de esta operación no está disponible en este dispositivo.';

  @override
  String get moreReactions => 'Más reacciones';

  @override
  String get insertEmoji => 'Insertar emoji';

  @override
  String messageReactionLabel(String emoji) {
    return 'Reacción: $emoji';
  }

  @override
  String get reactionSendFailed =>
      'No se pudo enviar la reacción. Inténtalo de nuevo.';

  @override
  String get messageMenuHint => 'Abrir el menú del mensaje';

  @override
  String get cashuAnyMint => 'Cualquier mint';

  @override
  String get settingsMintLabel => 'Mint';

  @override
  String get settingsMintCopied => 'URL del mint copiada';

  @override
  String get pwaInstallTitle => 'Instalar Mostro';

  @override
  String get pwaInstallBody =>
      'Ábrela desde tu pantalla de inicio, a pantalla completa, como cualquier otra app.';

  @override
  String get pwaInstallAction => 'Instalar';

  @override
  String get pwaInstallNotNow => 'Ahora no';

  @override
  String get pwaInstallSettingTitle => 'Instalar app';

  @override
  String get pwaInstallStepsTitle => 'Agrega Mostro a tu pantalla de inicio';

  @override
  String get pwaInstallStepShare =>
      'Toca el botón Compartir en la barra de tu navegador.';

  @override
  String get pwaInstallStepAdd => 'Elige «Agregar a pantalla de inicio».';

  @override
  String get pwaInstallStepsDone => 'Entendido';

  @override
  String get myReputationTitle => 'Tu reputación';

  @override
  String reputationRatingsCount(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString calificaciones',
      one: '1 calificación',
      zero: 'sin calificaciones',
    );
    return '$_temp0';
  }

  @override
  String reputationSince(String date) {
    return 'desde $date';
  }

  @override
  String get myReputationNoReviews =>
      'Aún no tienes calificaciones. Tu reputación empieza con tu primera operación calificada.';

  @override
  String get myReputationPrivacyMode =>
      'El modo de privacidad total no guarda reputación. Elige el modo reputación abajo para construirla.';

  @override
  String get myReputationLoading => 'Consultando a tu nodo…';

  @override
  String get myReputationUnavailable => 'Tu nodo aún no ha respondido.';

  @override
  String myReputationOnNode(String node) {
    return 'En $node';
  }

  @override
  String get orderLinkTitle => 'Enlace a una orden';

  @override
  String get orderLinkLooking => 'Buscando la orden…';

  @override
  String orderLinkSwitching(String nodeName) {
    return 'Cambiando a $nodeName…';
  }

  @override
  String get orderLinkInvalidTitle => 'No se puede abrir este enlace';

  @override
  String get orderLinkInvalidBody =>
      'No es un enlace a una orden de Mostro, o le falta una parte.';

  @override
  String get orderLinkNotFoundBody =>
      'Ningún relay respondió con esta orden. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get orderLinkUnavailableTitle => 'La orden ya no está disponible';

  @override
  String get orderLinkUnavailableBody =>
      'Alguien ya la tomó, o se canceló o expiró.';

  @override
  String get orderLinkFailedTitle => 'No se pudo abrir la orden';

  @override
  String get orderLinkOtherNodeTitle => 'Orden en otro nodo';

  @override
  String orderLinkOtherNodeBody(String nodeName) {
    return 'Esta orden se publicó en $nodeName. Para verla y tomarla, cambia a ese nodo.';
  }

  @override
  String get orderLinkUnknownNodeWarning =>
      'Este nodo no está en tu lista. Cambia a él solo si confías en quien te envió el enlace: el nodo en el que operas liquida tus operaciones y resuelve sus disputas.';

  @override
  String get nodeLinkTitle => 'Enlace a nodo';

  @override
  String get nodeLinkChecking => 'Comprobando el nodo…';

  @override
  String get nodeLinkInvalidBody =>
      'No indica un nodo Mostro, o la clave del nodo no es válida.';

  @override
  String get nodeLinkFailedTitle => 'No se pudo cambiar de nodo';

  @override
  String get nodeLinkUntrustedTitle => 'Nodo desconocido';

  @override
  String get nodeLinkUntrustedBody =>
      'Este enlace lleva a un nodo Mostro que no es uno de los nodos de confianza, así que la app no cambiará a él desde este enlace.';

  @override
  String get nodeLinkImpersonationWarning =>
      'Cualquiera puede montar un nodo y ponerle el nombre y la imagen de uno de confianza. No confíes en un nodo por su aspecto: el nodo en el que operas custodia tus sats y resuelve tus disputas.';

  @override
  String get nodeLinkAddManually =>
      'Si aun así quieres usar un nodo no confiable, añádelo tú mismo en Configuración, en Nodo Mostro, o selecciónalo ahí si ya lo añadiste.';

  @override
  String get nodeLinkKeyLabel => 'Clave del nodo del enlace';

  @override
  String get nodeLinkBackToBook => 'Volver al libro de órdenes';

  @override
  String get nodeLinkOpenSettings => 'Abrir Configuración';

  @override
  String get reputationNodeDoesNotExport =>
      'Este Mostro no exporta reputación.';

  @override
  String get reputationNodeDoesNotImport =>
      'Este Mostro no importa reputación.';

  @override
  String get reputationIdentityRequired =>
      'La reputación solo se puede mover desde una cuenta que la conserva. Desactiva el modo de privacidad total e inténtalo de nuevo.';

  @override
  String get reputationNotEligible =>
      'Tu cuenta todavía no puede exportar su reputación: necesita al menos 10 operaciones completadas y 5 calificaciones recibidas.';

  @override
  String get reputationBoundToOtherIdentity =>
      'Tu reputación allí ya está ligada a otra identidad. Autoriza el cambio desde la identidad a la que está ligada.';

  @override
  String get reputationInvalidRebind =>
      'La autorización para mover tu reputación no es válida o expiró. Crea una nueva.';

  @override
  String get reputationExpiredAttestation =>
      'Esta reputación expiró. Pídela de nuevo a su origen.';

  @override
  String get reputationUntrustedIssuer =>
      'Este Mostro no acepta reputación de ese origen.';

  @override
  String get reputationIdentityMismatch =>
      'Esta reputación se emitió para otra identidad distinta de la que estás usando.';

  @override
  String get reputationAlreadyImported =>
      'Esta reputación ya se importó en este Mostro.';

  @override
  String get reputationInvalidAttestation =>
      'Esta no es una reputación válida. Pídela de nuevo a su origen.';

  @override
  String get reputationImportTitle => 'Importar reputación';

  @override
  String get reputationImportIntro =>
      'Trae a este Mostro la reputación que ganaste en lnp2pBot o en otro Mostro. Importar vincula las dos cuentas: el origen y este Mostro saben que son de la misma persona.';

  @override
  String get reputationOpenLnp2pbot => 'Obtenerla de lnp2pBot';

  @override
  String get reputationPasteHint => 'Pega la reputación que recibiste';

  @override
  String get reputationCheck => 'Comprobar';

  @override
  String get reputationImported => 'Tu reputación se importó.';

  @override
  String get reputationImportConfirm => 'Importar en este Mostro';

  @override
  String get reputationFiguresNote =>
      'La reputación importada se suma a la que tienes aquí; tus contrapartes las ven juntas.';

  @override
  String get reputationExportFailed =>
      'Este Mostro no pudo exportar tu reputación. Inténtalo más tarde.';

  @override
  String get reputationExportUnexpectedIssuer =>
      'Este Mostro firmó la respuesta con una clave distinta de la que anunció. Cambia a otro Mostro y vuelve para actualizar su información, y luego inténtalo de nuevo.';

  @override
  String get reputationOpenLnp2pbotFailed =>
      'No se pudo abrir Telegram. Abre lnp2pBot en Telegram por tu cuenta y pega aquí lo que te envíe.';

  @override
  String get reputationIssuedByLnp2pbot => 'Emitida por lnp2pBot';

  @override
  String reputationIssuedByMostro(String name) {
    return 'Emitida por el Mostro $name';
  }

  @override
  String get reputationIssuedByUnknownKey =>
      'Emitida por una clave que esta app no conoce:';

  @override
  String get reputationIdentityHint =>
      'Antes de confirmar en lnp2pBot, comprueba que muestre esta misma clave pública:';

  @override
  String get reputationUnavailable =>
      'No se pudo comprobar si se puede importar la reputación. Inténtalo de nuevo.';

  @override
  String get reputationIdentityChanged =>
      'Tu identidad cambió. Comprueba la clave pública que se muestra aquí antes de volver a intentarlo.';

  @override
  String get reputationSettingTitle => 'Reputación';

  @override
  String get reputationImportCardBody =>
      'Trae a este Mostro la reputación que ganaste en lnp2pBot o en otro Mostro.';

  @override
  String get reputationExportTitle => 'Exportar mi reputación';

  @override
  String get reputationExportCardBody =>
      'Obtén una copia firmada de la reputación que ganaste en este Mostro para importarla en otro.';

  @override
  String get reputationExportConfirmTitle => '¿Exportar a esta identidad?';

  @override
  String reputationExportConfirmBody(String npub) {
    return 'Tu reputación en este Mostro se exportará para esta identidad:\n\n$npub\n\nUna vez exportada queda ligada a ella: exportarla después para otra identidad requiere una autorización firmada con esta.';
  }

  @override
  String get reputationExportConfirmButton => 'Exportar';

  @override
  String get reputationExported =>
      'Tu reputación está lista. Cambia al Mostro donde la quieres e impórtala; es válida durante 7 días.';

  @override
  String get reputationRebindTitle => 'Mudarse a una identidad nueva';

  @override
  String get reputationRebindBody =>
      'Firma una autorización para la identidad nueva con la identidad a la que está ligada tu reputación ahora: para este Mostro, o para lnp2pBot si la obtuviste allí.';

  @override
  String get reputationNewIdentityHint => 'Identidad nueva (npub o hex)';

  @override
  String get reputationRebindSignNode => 'Firmar para este Mostro';

  @override
  String get reputationRebindSignBot => 'Firmar para lnp2pBot';

  @override
  String get reputationRebindSign => 'Firmar autorización';

  @override
  String get reputationRebindSignedForNode =>
      'Desde la identidad nueva, pégala en el campo de autorización de la tarjeta de exportar y exporta.';

  @override
  String get reputationRebindSignedForBot =>
      'lnp2pBot solo acepta esto después de que la identidad nueva le haya pedido tu reputación: si aún no lo hiciste, abre lnp2pBot desde la identidad nueva con «Obtenerla de lnp2pBot» en la pantalla de importar, y no abras después ningún otro enlace al bot. Luego pega esto en ese chat y confirma. Vale una hora.';

  @override
  String get reputationInvalidIdentity =>
      'Ese no es un npub ni una clave hex válidos.';

  @override
  String get reputationRebindInputHint =>
      'Autorización de tu identidad anterior (opcional)';

  @override
  String get reputationRebindConfirmTitle => '¿Autorizar esta identidad?';

  @override
  String reputationRebindConfirmBody(String npub) {
    return 'Quien tenga esta identidad podrá exportar tu reputación de este Mostro, y tu identidad actual ya no podrá:\n\n$npub\n\nFirma solo para una identidad que sea tuya.';
  }

  @override
  String reputationRebindConfirmBodyBot(String npub) {
    return 'Quien tenga esta identidad podrá exportar tu reputación de lnp2pBot, y tu identidad actual ya no podrá:\n\n$npub\n\nFirma solo para una identidad que sea tuya.';
  }

  @override
  String get payoutPaidToLabel => 'Pagado a';

  @override
  String get payoutSendingToLabel => 'Enviando a';

  @override
  String get payoutNotPaidLabel => 'No se pudo pagar a';

  @override
  String get payoutChosenByLabel => 'Cómo se eligió';

  @override
  String get payoutAmountLabel => 'Monto';

  @override
  String get payoutHashLabel => 'Hash del pago';

  @override
  String get payoutTriedBeforeLabel => 'Intento anterior';

  @override
  String payoutTriedBeforeValue(String destination, String outcome) {
    return '$destination · $outcome';
  }

  @override
  String get payoutNwcWallet => 'Tu billetera NWC';

  @override
  String payoutNwcWalletNamed(String name) {
    return '$name (NWC)';
  }

  @override
  String payoutInvoice(String invoice) {
    return 'Factura $invoice';
  }

  @override
  String get payoutSourceDefaultAddress => 'Tu dirección predeterminada';

  @override
  String get payoutSourceNwcWallet => 'La generó tu billetera NWC';

  @override
  String get payoutSourceEntered => 'La ingresaste manualmente';

  @override
  String get payoutSourceNotRecordedHere => 'No registrada en este dispositivo';

  @override
  String get payoutOutcomePaidVerified => 'Pagado (verificado)';

  @override
  String get payoutPreimageLabel => 'Prueba de pago';

  @override
  String get payoutPreimageCopied => 'Prueba de pago copiada';

  @override
  String get payoutNotRecordedHereBody =>
      'Este dispositivo no tiene registro de haber enviado esta factura. No tiene por qué ser un problema: si diste una dirección Lightning, su billetera creó esta factura; también pasa si enviaste la factura desde otro dispositivo, o si algo falló al guardarla aquí. Como no está registrada aquí, que el nodo la pagó es palabra del nodo.\n\nSi no la reconoces, comprueba que nadie más tenga tus palabras secretas.';

  @override
  String get payoutReportedPaidToLabel => 'Pago informado a';

  @override
  String get payoutNodeSaysPaidLabel => 'El nodo dice que pagó';

  @override
  String get payoutOutcomeUnpaid => 'No pagado: el nodo pagó otro';

  @override
  String get payoutOutcomeProofRefused =>
      'Sin confirmar: la prueba del nodo no es válida';

  @override
  String get payoutOutcomeSubmitted => 'En espera';

  @override
  String get payoutOutcomeRetrying => 'Falló, reintentando';

  @override
  String get payoutOutcomeFailed => 'Falló';

  @override
  String payoutOutcomeFailedAttempts(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Falló tras $countString intentos',
      one: 'Falló tras 1 intento',
    );
    return '$_temp0';
  }

  @override
  String get payoutOutcomeRejected => 'Rechazado por el nodo';

  @override
  String get payoutOutcomePaid => 'Pagado, según el nodo';

  @override
  String get payoutHashCopied => 'Hash del pago copiado';

  @override
  String get takeOrderPayoutLabel => 'Tus sats van a';

  @override
  String get takeOrderPayoutInvoice => 'Una factura que agregues';

  @override
  String get takeOrderPayoutChangeHint => 'Cambiar a dónde van tus sats';

  @override
  String takeOrderPayoutNoteDefault(String address) {
    return 'Tus sats se enviarán a $address, tu dirección Lightning predeterminada.';
  }

  @override
  String takeOrderPayoutNoteAddress(String address) {
    return 'Tus sats se enviarán a $address, solo para esta operación.';
  }

  @override
  String get takeOrderPayoutNoteInvoice =>
      'Después de tomar la orden, agregarás la factura a la que se pagan tus sats.';

  @override
  String get takeOrderPayoutSheetTitle => 'A dónde van tus sats';

  @override
  String get takeOrderPayoutSheetDefault =>
      'Mi dirección Lightning predeterminada';

  @override
  String get takeOrderPayoutSheetOther => 'Otra dirección Lightning';

  @override
  String get takeOrderPayoutSheetInvoice =>
      'Una factura que agrego después de tomar';

  @override
  String get takeOrderPayoutSheetApply => 'Usar en esta operación';

  @override
  String invoicePayoutFailed(String destination) {
    return 'El pago a $destination falló.';
  }

  @override
  String invoicePayoutFailedAttempts(String destination, int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'El pago a $destination falló tras $countString intentos.',
      one: 'El pago a $destination falló tras 1 intento.',
    );
    return '$_temp0';
  }

  @override
  String get invoicePayoutFailedNwc =>
      'Tu billetera NWC está creando una nueva factura para estos sats.';

  @override
  String invoicePayoutFailedNwcNamed(String name) {
    return '$name está creando una nueva factura para estos sats.';
  }

  @override
  String get invoicePayoutFailedManual =>
      'Agrega una nueva factura para recibir tus sats.';

  @override
  String get tradeCardPayoutFailedTitle => 'Mostro no pudo enviarte tus sats';

  @override
  String get tradeCardPayoutFailedMessage =>
      'Mostro no pudo enviar tus sats a la dirección o factura que diste. Abre la operación para ver cuál falló y agrega una nueva factura si todavía hace falta.';

  @override
  String get tradeCardOrderPublishedTitle => 'Orden publicada';

  @override
  String get tradeCardOrderPublishedMessage =>
      'Tu orden ya está en el libro y otros usuarios pueden tomarla.';

  @override
  String get tradeCardTakerLeftTitle => 'Orden de nuevo en el libro';

  @override
  String get tradeCardTakerLeftMessage =>
      'La contraparte no continuó la operación. Tu orden volvió al libro y otros usuarios pueden tomarla.';

  @override
  String get payoutInvoiceLabel => 'Factura';

  @override
  String get payoutInvoiceCopied => 'Factura copiada';

  @override
  String get payoutWillGoToLabel => 'Los sats irán a';

  @override
  String get payoutMaybePaidToLabel => 'Quizá pagado a';

  @override
  String get payoutOutcomeReplaced => 'Reemplazado por uno posterior';

  @override
  String get payoutOutcomeMaybePaid =>
      'Pagado a este o a otro de los listados aquí';

  @override
  String otherNodeCardLine(String nodeName) {
    return 'Operación en el nodo: $nodeName';
  }

  @override
  String get otherNodeCardDialogTitle => 'Operación en otro nodo';

  @override
  String otherNodeCardSwitchPrompt(String nodeName) {
    return '¿Quieres cambiar al nodo $nodeName?';
  }

  @override
  String get stablecoinsGroupHeader => 'Stablecoins';

  @override
  String get bitcoinNetworksGroupHeader => 'Bitcoin en otras redes';

  @override
  String marketPriceNotQuotedByNode(String code) {
    return 'Este nodo no cotiza $code a precio de mercado. Indica un monto fijo en sats.';
  }

  @override
  String get moveBannerTitle => 'Mostro tiene una nueva dirección';

  @override
  String get moveBannerBody =>
      'La app web ahora vive en app.mostro.network, una dirección propia que protege mejor tus palabras. Muda tu cuenta allí.';

  @override
  String get moveBannerNotNow => 'Ahora no';

  @override
  String get moveBannerAction => 'Mudar mi cuenta';

  @override
  String get moveScreenTitle => 'Mudarse a la nueva dirección';

  @override
  String get moveScreenIntro =>
      'La app web se muda a app.mostro.network. Este navegador guarda tu cuenta aquí, y la nueva dirección empieza vacía: tus 12 palabras llevan tu cuenta allí.';

  @override
  String get moveStepTradesTitle => 'Operaciones en curso';

  @override
  String get moveStepTradesNone => 'No hay operaciones en curso.';

  @override
  String moveStepTradesSome(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString operaciones no han terminado.',
      one: '1 operación no ha terminado.',
    );
    return '$_temp0 Termínalas aquí si puedes. Si no, vuelven en la nueva dirección al importar tus palabras y elegir el nodo donde las hiciste.';
  }

  @override
  String get moveStepTradesUnknown =>
      'No se pudieron revisar tus operaciones. Las operaciones en curso vuelven en la nueva dirección al importar tus palabras y elegir el nodo donde las hiciste.';

  @override
  String moveStepTradesSomePrivate(int count) {
    final intl.NumberFormat countNumberFormat = intl
        .NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString operaciones no han terminado.',
      one: '1 operación no ha terminado.',
    );
    return '$_temp0 Las operaciones hechas en modo privacidad total no vuelven con tus palabras: termínalas aquí primero, o se pierden.';
  }

  @override
  String get moveStepTradesUnknownPrivate =>
      'No se pudieron revisar tus operaciones. Las operaciones hechas en modo privacidad total no vuelven con tus palabras: termina aquí primero las que tengas, o se pierden.';

  @override
  String get moveStepFundsTitle => 'Pagos y ecash';

  @override
  String get moveStepFundsNone => 'No queda nada atrás.';

  @override
  String get moveStepFundsSome =>
      'Tienes un pago de depósito por cobrar o ecash en la billetera de este navegador. No se mudan con tus palabras: cóbralos o gástalos aquí primero, o se pierden.';

  @override
  String get moveStepFundsUnknown =>
      'No se pudo revisar si hay pagos de depósito o ecash en este navegador. Cobra los que tengas aquí primero, o se pierden.';

  @override
  String get moveStepFundsAcknowledge => 'Entiendo que se perderán';

  @override
  String get moveStepBackupTitle => 'Tus 12 palabras';

  @override
  String get moveStepBackupDone =>
      'Respaldadas. Tenlas a mano: las escribirás en la nueva dirección.';

  @override
  String get moveStepBackupNeeded =>
      'Respáldalas primero: son las que mudan tu cuenta.';

  @override
  String get moveStepBackupAction => 'Respaldar ahora';

  @override
  String get moveOpenNewAddress => 'Abrir app.mostro.network';

  @override
  String get moveOpenFailed =>
      'No se pudo abrir la nueva dirección. Entra tú a app.mostro.network/#/migrate.';

  @override
  String get moveForgetLink => 'Olvidar mi cuenta en este navegador';

  @override
  String get moveForgetDialogTitle => '¿Olvidar tu cuenta aquí?';

  @override
  String get moveForgetDialogBody =>
      'Hazlo solo cuando tu cuenta funcione en app.mostro.network: importaste allí tus palabras y tus operaciones volvieron. Este navegador borra entonces tus palabras, operaciones y chats en esta dirección, y empieza una cuenta vacía en su lugar.';

  @override
  String get moveForgetConfirm => 'Olvidar mi cuenta en este navegador';

  @override
  String get moveForgetDone => 'Tu cuenta quedó olvidada en este navegador.';

  @override
  String get moveForgetFailed =>
      'No se pudo olvidar tu cuenta aquí. No se cambió nada.';

  @override
  String get moveForgetNotSaved =>
      'Tu cuenta se quitó de esta sesión, pero este navegador no pudo guardar el cambio. Inténtalo de nuevo.';

  @override
  String get walkthroughImportLink => 'Ya uso Mostro: importar mis palabras';

  @override
  String get migrateTitle => 'Importar tu cuenta';

  @override
  String get migrateHeading => '¿Ya usas Mostro?';

  @override
  String get migrateBody =>
      'Trae tu cuenta aquí con las 12 palabras secretas que respaldaste. Tu reputación viene con ellas, y el nodo te devuelve tus operaciones.';

  @override
  String get migrateOldAddressNote =>
      '¿Vienes de la dirección web anterior, mostro.network/app? Respalda allí tus palabras primero y luego impórtalas aquí.';

  @override
  String get migrateImportButton => 'Importar mis palabras';

  @override
  String get migrateStartFresh => 'Soy nuevo en Mostro';

  @override
  String get migrateImporting => 'Importando tu cuenta…';

  @override
  String get migrateFirstRunNotSaved =>
      'Tu cuenta está importada, pero la app no pudo guardar que terminaste la configuración. Es posible que veas la introducción otra vez.';

  @override
  String deviceClockAheadTitle(String amount) {
    return 'El reloj de tu dispositivo va $amount adelantado';
  }

  @override
  String deviceClockBehindTitle(String amount) {
    return 'El reloj de tu dispositivo va $amount atrasado';
  }

  @override
  String get deviceClockWrongBody =>
      'Es posible que las órdenes, el chat y tu billetera no funcionen. Activa la fecha y hora automáticas.';

  @override
  String get deviceClockUnverifiedTitle =>
      'No se pudo comprobar la hora de tu dispositivo';

  @override
  String get deviceClockUnverifiedBody =>
      'No se pudo obtener una hora fiable de los relays. Si tu reloj está mal, es posible que las órdenes, el chat y tu billetera no funcionen. Asegúrate de tener activadas la fecha y hora automáticas.';

  @override
  String get deviceClockOpenSettings => 'Ajustes de fecha';

  @override
  String deviceClockMinutes(int count) {
    return '$count min';
  }

  @override
  String get drawerSupportMenuItem => 'Soporte';

  @override
  String get supportScreenTitle => 'Soporte';

  @override
  String get supportGeneralSection => 'Soporte de Mostro';

  @override
  String get supportNoNodeChannels =>
      'La app no conoce canales de soporte de este nodo. Pregunta arriba, en el soporte de Mostro.';

  @override
  String get supportWebsiteLabel => 'Sitio web';

  @override
  String get supportGeneralNote =>
      'Canales de soporte general de Mostro y de su nodo. Cada comunidad es independiente y da soporte en sus propios canales.';

  @override
  String get supportCommunitySubtitle => 'Soporte de la comunidad de tu nodo';

  @override
  String get identityUnreadableTitle => 'No pudimos leer tus palabras secretas';

  @override
  String get identityUnreadableBody =>
      'Cierra la app por completo y vuelve a abrirla. Hasta entonces puedes ver las órdenes, pero no crear ni tomar ninguna.';

  @override
  String get identityUnreadableAccountBody =>
      'Cierra la app por completo y vuelve a abrirla. Si sigue ocurriendo, importa tus palabras secretas o genera un nuevo usuario.';

  @override
  String get identityNotSavedTitle => 'No pudimos guardar tu usuario';

  @override
  String get identityNotSavedBody =>
      'Este dispositivo no permitió guardar tus palabras secretas. Cierra la app y vuelve a abrirla. Hasta entonces puedes ver las órdenes, pero no crear ni tomar ninguna.';

  @override
  String get identityProblemOpenAccount => 'Ir a Cuenta';

  @override
  String get identityNotSavedMessage =>
      'No se pudo guardar tu usuario en este dispositivo. Cierra la app y vuelve a abrirla.';

  @override
  String get identityStorageRefusedMessage =>
      'Este dispositivo no puede guardar un usuario ahora mismo, así que no se cambió nada. Cierra la app y vuelve a abrirla.';

  @override
  String get importFailedMessage =>
      'No se pudo importar el usuario. Revisa los registros en Ajustes para ver la causa.';

  @override
  String get replaceUnreadableIdentityTitle =>
      '¿Reemplazar el usuario de este dispositivo?';

  @override
  String get replaceUnreadableIdentityBody =>
      'No se pudo leer tu usuario actual, pero es posible que vuelva al cerrar y abrir la app. Si continúas sin tener sus palabras secretas, puedes perderlo para siempre, junto con sus intercambios abiertos.';
}
