import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('nl'),
    Locale('pt'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'Mostro'**
  String get appName;

  /// Generic loading label
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// Screen-reader-only announcement when a button action fails and the button enters its cooldown state
  ///
  /// In en, this message translates to:
  /// **'Action failed'**
  String get actionFailedAnnouncement;

  /// Cancel action
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Confirm action
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// Done action
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Skip action
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// Timestamp label for messages from yesterday
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chatTimestampYesterday;

  /// Empty state message on the disputes list screen
  ///
  /// In en, this message translates to:
  /// **'Your disputes will appear here'**
  String get disputesEmptyState;

  /// Tooltip for the attach file button in dispute chat
  ///
  /// In en, this message translates to:
  /// **'Attach file'**
  String get disputeAttachFile;

  /// Hint text for the dispute chat message input field
  ///
  /// In en, this message translates to:
  /// **'Write a message…'**
  String get disputeWriteMessageHint;

  /// Tooltip for the send button in dispute chat
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get disputeSend;

  /// Title label for a dispute list item
  ///
  /// In en, this message translates to:
  /// **'Order dispute'**
  String get orderDispute;

  /// Banner shown when a person took the dispute but no messages exist yet
  ///
  /// In en, this message translates to:
  /// **'A dispute resolver has taken your dispute. They will contact you here shortly.'**
  String get disputeSolverAssigned;

  /// Lock banner shown when the dispute is resolved
  ///
  /// In en, this message translates to:
  /// **'This dispute has been resolved. The chat is closed.'**
  String get disputeChatClosed;

  /// Snackbar text after copying a chat message to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get messageCopied;

  /// Error message shown when disputes fail to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load disputes. Please try again.'**
  String get disputeLoadError;

  /// Shown when the user tries to write in a dispute chat before a solver has taken the dispute
  ///
  /// In en, this message translates to:
  /// **'No resolver has taken this dispute yet. You can write once one does.'**
  String get disputeSolverNotAssigned;

  /// Body text shown when a dispute cannot be found by ID
  ///
  /// In en, this message translates to:
  /// **'Dispute not found.'**
  String get disputeNotFound;

  /// Snackbar shown when no dispute exists for the current trade
  ///
  /// In en, this message translates to:
  /// **'Dispute not found for this order.'**
  String get disputeNotFoundForOrder;

  /// Badge label shown on a resolved dispute banner
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get disputeResolved;

  /// Heading shown when the viewing party won the dispute
  ///
  /// In en, this message translates to:
  /// **'Successfully completed'**
  String get disputeSuccessfullyCompleted;

  /// Body text in the cooperative-cancel resolved banner
  ///
  /// In en, this message translates to:
  /// **'The order was cooperatively cancelled. No funds were transferred.'**
  String get disputeCoopCancelMessage;

  /// Sub-title showing the truncated order/trade ID
  ///
  /// In en, this message translates to:
  /// **'Order {orderId}'**
  String orderLabel(String orderId);

  /// Dispute info card chip: the dispute ended without a verdict (e.g. a cooperative cancel)
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get disputeStatusClosed;

  /// Dispute info card title: the counterparty's role (seller or buyer) and pseudonym
  ///
  /// In en, this message translates to:
  /// **'Dispute with {role}: {counterparty}'**
  String disputeWith(String role, String counterparty);

  /// Role name for the seller, used inside disputeWith
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get seller;

  /// Role name for the buyer, used inside disputeWith
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get buyer;

  /// Dispute info card chip: opened, no solver yet
  ///
  /// In en, this message translates to:
  /// **'Initiated'**
  String get disputeStatusInitiated;

  /// Dispute info card chip: a solver has the dispute
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get disputeStatusInProgress;

  /// Dispute info card chip: a solver's verdict ended the dispute
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get disputeStatusResolved;

  /// Dispute info card: status sentence while a solver reviews the dispute (or one has taken it)
  ///
  /// In en, this message translates to:
  /// **'This dispute is currently in progress. A resolver is reviewing your case.'**
  String get disputeInProgress;

  /// Dispute info card: first instruction bullet
  ///
  /// In en, this message translates to:
  /// **'Wait for a resolver to take your dispute. Once they arrive, share any relevant evidence to help clarify the situation.'**
  String get disputeInstruction1;

  /// Dispute info card: second instruction bullet
  ///
  /// In en, this message translates to:
  /// **'The final decision will be made based on the evidence presented.'**
  String get disputeInstruction2;

  /// Dispute info card: third instruction bullet
  ///
  /// In en, this message translates to:
  /// **'If you don\'t respond, the system will assume you don\'t want to cooperate and you might lose the dispute.'**
  String get disputeInstruction3;

  /// Dispute info card: status sentence when the user (buyer) opened the dispute and no solver took it yet
  ///
  /// In en, this message translates to:
  /// **'You opened this dispute against the seller {counterparty}. Please read the following carefully:'**
  String disputeOpenedByYouAgainstSeller(String counterparty);

  /// Dispute info card: status sentence when the user (seller) opened the dispute and no solver took it yet
  ///
  /// In en, this message translates to:
  /// **'You opened this dispute against the buyer {counterparty}. Please read the following carefully:'**
  String disputeOpenedByYouAgainstBuyer(String counterparty);

  /// Dispute info card: status sentence when the peer opened the dispute and no solver took it yet
  ///
  /// In en, this message translates to:
  /// **'Waiting for a resolver to take the dispute'**
  String get disputeWaitingForAdmin;

  /// Resolution text shown to the seller when admin released funds to the buyer
  ///
  /// In en, this message translates to:
  /// **'The dispute resolver settled the dispute in the buyer\'s favour. The sats were released to the buyer.'**
  String get disputeLostFundsToBuyer;

  /// Resolution text shown to the buyer when admin returned funds to the seller
  ///
  /// In en, this message translates to:
  /// **'The dispute resolver cancelled the order and returned the sats to the seller. You did not receive the sats.'**
  String get disputeLostFundsToSeller;

  /// Walkthrough slide 1: title
  ///
  /// In en, this message translates to:
  /// **'P2P Bitcoin, no KYC'**
  String get walkthroughWelcomeTitle;

  /// Walkthrough slide 1: first paragraph
  ///
  /// In en, this message translates to:
  /// **'Mostro is a peer-to-peer exchange that lets you trade Bitcoin for any currency and payment method, with no KYC and no need to give your data to anyone.'**
  String get walkthroughWelcomeBody1;

  /// Walkthrough slide 1: second paragraph
  ///
  /// In en, this message translates to:
  /// **'It\'s built on Nostr, which makes it censorship-resistant. No one can stop you from trading.'**
  String get walkthroughWelcomeBody2;

  /// Walkthrough slide 2: title
  ///
  /// In en, this message translates to:
  /// **'Privacy by default'**
  String get walkthroughPrivacyTitle;

  /// Walkthrough slide 2: first paragraph
  ///
  /// In en, this message translates to:
  /// **'Mostro generates a new identity for every trade, so your trades can\'t be linked.'**
  String get walkthroughPrivacyBody1;

  /// Walkthrough slide 2: second paragraph
  ///
  /// In en, this message translates to:
  /// **'You can also decide how private you want to be:'**
  String get walkthroughPrivacyBody2;

  /// Walkthrough slide 2: mode card name
  ///
  /// In en, this message translates to:
  /// **'Reputation mode'**
  String get walkthroughReputationModeName;

  /// Walkthrough slide 2: mode card description
  ///
  /// In en, this message translates to:
  /// **'Lets others see your successful trades and trust level.'**
  String get walkthroughReputationModeBody;

  /// Walkthrough slide 2: mode card name
  ///
  /// In en, this message translates to:
  /// **'Full privacy mode'**
  String get walkthroughFullPrivacyModeName;

  /// Walkthrough slide 2: mode card description
  ///
  /// In en, this message translates to:
  /// **'No reputation is built, but your activity is completely anonymous.'**
  String get walkthroughFullPrivacyModeBody;

  /// Walkthrough slide 2: paragraph after the mode cards
  ///
  /// In en, this message translates to:
  /// **'Switch modes anytime from the Account screen. That\'s also where you should save your secret words. They\'re the only way to recover your account.'**
  String get walkthroughPrivacyFooter;

  /// Walkthrough slide 3: title
  ///
  /// In en, this message translates to:
  /// **'Security at every step'**
  String get walkthroughHeldTitle;

  /// Walkthrough slide 3: first paragraph
  ///
  /// In en, this message translates to:
  /// **'The seller\'s sats stay locked until the trade ends. This protects both sides.'**
  String get walkthroughHeldBody1;

  /// Walkthrough slide 3: second paragraph
  ///
  /// In en, this message translates to:
  /// **'The app is also designed to be intuitive and easy for all kinds of users.'**
  String get walkthroughHeldBody2;

  /// Walkthrough slide 4: title
  ///
  /// In en, this message translates to:
  /// **'Fully encrypted chat'**
  String get walkthroughChatTitle;

  /// Walkthrough slide 4: first paragraph
  ///
  /// In en, this message translates to:
  /// **'Each trade has its own private chat, end-to-end encrypted. Only you and your counterpart can read it, unless one of you shares its key.'**
  String get walkthroughChatBody1;

  /// Walkthrough slide 4: second paragraph
  ///
  /// In en, this message translates to:
  /// **'In a dispute, sharing that key with a dispute resolver lets them read the chat and help settle it.'**
  String get walkthroughChatBody2;

  /// Walkthrough slide 5: title
  ///
  /// In en, this message translates to:
  /// **'Take an order'**
  String get walkthroughTakeTitle;

  /// Walkthrough slide 5: first paragraph
  ///
  /// In en, this message translates to:
  /// **'Browse the order book, choose an order that works for you, and follow the trade step by step.'**
  String get walkthroughTakeBody1;

  /// Walkthrough slide 5: second paragraph
  ///
  /// In en, this message translates to:
  /// **'You\'ll be able to check your counterpart\'s profile, chat securely, and complete the trade with ease.'**
  String get walkthroughTakeBody2;

  /// Walkthrough slide 6: title
  ///
  /// In en, this message translates to:
  /// **'Can\'t find what you need?'**
  String get walkthroughMakeTitle;

  /// Walkthrough slide 6: first paragraph
  ///
  /// In en, this message translates to:
  /// **'You can also create your own order and wait for someone to take it.'**
  String get walkthroughMakeBody1;

  /// Walkthrough slide 6: second paragraph
  ///
  /// In en, this message translates to:
  /// **'Set the amount and your preferred payment method. Mostro handles the rest.'**
  String get walkthroughMakeBody2;

  /// Walkthrough: primary button that moves to the next slide
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get walkthroughNext;

  /// Walkthrough: visible slide counter, current slide of total
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String walkthroughStepCounter(int current, int total);

  /// Walkthrough: screen-reader form of the slide counter
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String walkthroughStepSemantics(int current, int total);

  /// Tab label for the buy Bitcoin order book
  ///
  /// In en, this message translates to:
  /// **'Buy BTC'**
  String get tabBuyBtc;

  /// Tab label for the sell Bitcoin order book
  ///
  /// In en, this message translates to:
  /// **'Sell BTC'**
  String get tabSellBtc;

  /// Button label to open order book filter options
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterButtonLabel;

  /// Screen-reader addition to the order-book filter chip when filters narrow the book; the chip itself shows only the number in a badge. Read after the chip label, e.g. 'Filter, 2 filters on'
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 filter on} other{{count} filters on}}'**
  String filtersActiveCount(int count);

  /// Empty state message when the order book has no orders
  ///
  /// In en, this message translates to:
  /// **'No orders available'**
  String get noOrdersAvailable;

  /// Timestamp label for a very recent event
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// Relative timestamp in minutes
  ///
  /// In en, this message translates to:
  /// **'{m}m ago'**
  String minutesAgo(int m);

  /// Relative timestamp in hours
  ///
  /// In en, this message translates to:
  /// **'{h}h ago'**
  String hoursAgo(int h);

  /// Relative timestamp in days
  ///
  /// In en, this message translates to:
  /// **'{d}d ago'**
  String daysAgo(int d);

  /// Inline error on the add-invoice screen after the Mostro daemon refused the submitted invoice (CantDo InvalidInvoice)
  ///
  /// In en, this message translates to:
  /// **'The node rejected this invoice. Check its amount and expiry and add a new one.'**
  String get invoiceRejected;

  /// Snackbar shown after copying a Lightning invoice to clipboard
  ///
  /// In en, this message translates to:
  /// **'Invoice copied'**
  String get invoiceCopied;

  /// Generic submit button label
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitButtonLabel;

  /// Error message when attempting to take an already-taken order
  ///
  /// In en, this message translates to:
  /// **'Order has already been taken'**
  String get orderAlreadyTaken;

  /// Error shown when the selected Mostro node advertises a protocol version this v2-native client does not speak, so it would never read the request
  ///
  /// In en, this message translates to:
  /// **'This Mostro node uses a protocol version this app does not support. Pick another node in Settings, or check for an app update'**
  String get nodeProtocolUnsupported;

  /// Error shown when a send fails closed because the selected node's capability fetch (PoW, protocol version) has not completed yet — retrying shortly usually succeeds
  ///
  /// In en, this message translates to:
  /// **'Still checking what the selected Mostro node supports. Try again in a moment'**
  String get nodeCapabilitiesUnknown;

  /// Error shown when a trade action (cancel, dispute, release, rating, invoice...) is refused before sending because the trade belongs to a Mostro node other than the selected one, or its node is unknown
  ///
  /// In en, this message translates to:
  /// **'This trade belongs to another Mostro node. Switch to that node to act on it'**
  String get tradeOnOtherNode;

  /// Error shown when the selected Mostro node answers CantDo(MaintenanceMode): it is draining (for example before a Lightning node migration) and refuses new orders and takes until it is back
  ///
  /// In en, this message translates to:
  /// **'The Mostro node you are connected to is under maintenance. Try again later, or connect to a different Mostro node in Settings'**
  String get mostroMaintenanceMode;

  /// Error shown when a trade key cannot be derived because the local database is unavailable, so orders cannot be created or taken
  ///
  /// In en, this message translates to:
  /// **'The app cannot create or take orders while its local database is unavailable. Restart the app and try again'**
  String get storageUnavailable;

  /// Create-order error (RangeOrderWithSats marker): a range order was sent with a fixed sats amount, which the daemon refuses
  ///
  /// In en, this message translates to:
  /// **'A range order can\'t have a fixed sats amount: it is priced at market when taken.'**
  String get rangeOrderWithSats;

  /// Snackbar shown after copying an order ID to clipboard
  ///
  /// In en, this message translates to:
  /// **'Order ID copied'**
  String get orderIdCopied;

  /// Generic coming-soon placeholder message
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoonMessage;

  /// Trade status chip label: completed
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get tradeStatusCompleted;

  /// Trade status chip label: cancelled
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get tradeStatusCancelled;

  /// Trade status chip label: disputed
  ///
  /// In en, this message translates to:
  /// **'Disputed'**
  String get tradeStatusDisputed;

  /// Screen title for the Account screen
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountScreenTitle;

  /// Section title for the mnemonic backup card
  ///
  /// In en, this message translates to:
  /// **'Secret Words'**
  String get secretWordsTitle;

  /// Section title for the privacy settings card
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyCardTitle;

  /// Label for reputation privacy mode option
  ///
  /// In en, this message translates to:
  /// **'Reputation Mode'**
  String get reputationMode;

  /// Subtitle for reputation mode option
  ///
  /// In en, this message translates to:
  /// **'Your trades count toward your public reputation'**
  String get reputationModeSubtitle;

  /// Label for full privacy mode option
  ///
  /// In en, this message translates to:
  /// **'Full Privacy Mode'**
  String get fullPrivacyMode;

  /// Subtitle for full privacy mode option
  ///
  /// In en, this message translates to:
  /// **'Each trade uses a new identity, no reputation'**
  String get fullPrivacyModeSubtitle;

  /// Button label to generate a new Mostro identity
  ///
  /// In en, this message translates to:
  /// **'Generate New User'**
  String get generateNewUserButton;

  /// Button label to import an existing Mostro identity via mnemonic
  ///
  /// In en, this message translates to:
  /// **'Import Mostro User'**
  String get importMostroUserButton;

  /// Confirmation dialog title for generating a new user
  ///
  /// In en, this message translates to:
  /// **'Generate New User?'**
  String get generateNewUserDialogTitle;

  /// Confirmation dialog body for generating a new user
  ///
  /// In en, this message translates to:
  /// **'This will create a brand-new identity. Your current secret words will no longer work — make sure they are backed up before continuing.'**
  String get generateNewUserDialogContent;

  /// Continue button label
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButtonLabel;

  /// Dialog title for importing a mnemonic phrase
  ///
  /// In en, this message translates to:
  /// **'Import secret words'**
  String get importMnemonicDialogTitle;

  /// Hint text in the mnemonic import text field
  ///
  /// In en, this message translates to:
  /// **'Enter your 12 secret words'**
  String get importMnemonicHintText;

  /// Button label to confirm mnemonic import
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importButtonLabel;

  /// Dialog title for refreshing user data
  ///
  /// In en, this message translates to:
  /// **'Refresh User?'**
  String get refreshUserDialogTitle;

  /// Dialog body for refreshing user data
  ///
  /// In en, this message translates to:
  /// **'This will re-fetch your trades and orders from the Mostro node. Use this if you think your data is out of sync or orders are missing.'**
  String get refreshUserDialogContent;

  /// Button label to hide sensitive information
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hideButtonLabel;

  /// Account: reveals the 12 masked secret words
  ///
  /// In en, this message translates to:
  /// **'Show words'**
  String get showWordsButton;

  /// Screen title for the Settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsScreenTitle;

  /// Settings list item title for language selection
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSettingTitle;

  /// Settings list item title for appearance/theme
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSettingTitle;

  /// Dialog title for the appearance/theme picker
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceDialogTitle;

  /// Settings value when no default fiat currency is chosen
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get fiatCurrencyUnset;

  /// Settings list item title for the user's Lightning address
  ///
  /// In en, this message translates to:
  /// **'Lightning Address'**
  String get lightningAddressSettingTitle;

  /// Settings list item title for NWC wallet connection
  ///
  /// In en, this message translates to:
  /// **'NWC Wallet'**
  String get nwcWalletSettingTitle;

  /// Settings list item title for Nostr relay management
  ///
  /// In en, this message translates to:
  /// **'Relays'**
  String get relaysSettingTitle;

  /// Settings list item title for push notification preferences
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotificationsSettingTitle;

  /// Settings list item title for viewing diagnostic logs
  ///
  /// In en, this message translates to:
  /// **'Log Report'**
  String get logReportSettingTitle;

  /// Settings list item title for the Mostro node configuration
  ///
  /// In en, this message translates to:
  /// **'Mostro Node'**
  String get mostroNodeSettingTitle;

  /// Theme option: dark mode
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Theme option: light mode
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Theme option: follow system setting
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeSystemDefault;

  /// Dialog title for editing the Lightning address
  ///
  /// In en, this message translates to:
  /// **'Lightning Address'**
  String get lightningAddressDialogTitle;

  /// Placeholder text in the Lightning address input field
  ///
  /// In en, this message translates to:
  /// **'user@domain.com'**
  String get lightningAddressHintText;

  /// Validation error for an invalid Lightning address format
  ///
  /// In en, this message translates to:
  /// **'Must be in user@domain format'**
  String get invalidLightningAddressFormat;

  /// Button label to clear a field or value
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearButtonLabel;

  /// Button label to save a settings value
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButtonLabel;

  /// Screen title for the QR code scanner
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQrCodeTitle;

  /// Dialog or screen title for the language picker
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguageTitle;

  /// Dialog title for the currency picker
  ///
  /// In en, this message translates to:
  /// **'Select Currency'**
  String get selectCurrencyDialogTitle;

  /// Dialog title for adding a new Nostr relay
  ///
  /// In en, this message translates to:
  /// **'Add Relay'**
  String get addRelayDialogTitle;

  /// Generic add action button label
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addButtonLabel;

  /// Placeholder hint in the add-relay URL field
  ///
  /// In en, this message translates to:
  /// **'wss://relay.example.com'**
  String get relayHintText;

  /// Validation error when relay URL does not start with wss://
  ///
  /// In en, this message translates to:
  /// **'Must start with wss://'**
  String get relayErrorMustStartWithWss;

  /// Validation error when relay URL is too short
  ///
  /// In en, this message translates to:
  /// **'URL is too short'**
  String get relayErrorUrlTooShort;

  /// Validation error when relay URL is already added
  ///
  /// In en, this message translates to:
  /// **'Relay already in list'**
  String get relayErrorDuplicate;

  /// Heading text on the web QR code paste fallback screen
  ///
  /// In en, this message translates to:
  /// **'Paste QR Code Content'**
  String get pasteQrCodeHeading;

  /// Button label for paste-from-clipboard action
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get pasteButtonLabel;

  /// Error shown when clipboard has no text to paste
  ///
  /// In en, this message translates to:
  /// **'Clipboard is empty'**
  String get clipboardEmptyError;

  /// Validation error when QR input field is empty
  ///
  /// In en, this message translates to:
  /// **'Please enter a value'**
  String get enterValueError;

  /// Badge shown on a verified/trusted Mostro node
  ///
  /// In en, this message translates to:
  /// **'Trusted'**
  String get trustedBadgeLabel;

  /// Button label to confirm a selection or action
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmButtonLabel;

  /// Title of the Mostro node selector bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Choose a node'**
  String get selectMostroNode;

  /// Button and dialog title for adding a custom node
  ///
  /// In en, this message translates to:
  /// **'Add your own node'**
  String get addCustomNode;

  /// Label of the pubkey input in the add-custom-node dialog
  ///
  /// In en, this message translates to:
  /// **'Public key'**
  String get nodePubkeyFieldLabel;

  /// Hint of the pubkey input in the add-custom-node dialog
  ///
  /// In en, this message translates to:
  /// **'64-char hex or npub…'**
  String get nodePubkeyFieldHint;

  /// Label of the optional display-name input in the add-custom-node dialog
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get nodeNameOptionalLabel;

  /// Validation error for a malformed node pubkey
  ///
  /// In en, this message translates to:
  /// **'Enter a valid public key (64-char hex or npub)'**
  String get invalidPubkeyFormat;

  /// Validation error when the user pastes an nsec private key
  ///
  /// In en, this message translates to:
  /// **'That is a private key — never share it. Enter the node\'s public key instead'**
  String get privateKeyNotAllowed;

  /// Error when adding a node that is already trusted or already added
  ///
  /// In en, this message translates to:
  /// **'This node is already in the list'**
  String get nodeAlreadyExists;

  /// Snackbar after a custom node was added
  ///
  /// In en, this message translates to:
  /// **'Node added'**
  String get nodeAddedSuccess;

  /// Snackbar after switching the active Mostro node
  ///
  /// In en, this message translates to:
  /// **'Now using {nodeName}'**
  String nodeSwitchedSuccess(String nodeName);

  /// Snackbar when activating a node fails
  ///
  /// In en, this message translates to:
  /// **'Failed to switch node'**
  String get errorSwitchingNode;

  /// Error when trying to delete the currently active node
  ///
  /// In en, this message translates to:
  /// **'The active node can\'t be removed — switch to another node first'**
  String get cannotRemoveActiveNode;

  /// Title of the remove-custom-node confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Remove node'**
  String get deleteCustomNodeTitle;

  /// Body of the remove-custom-node confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Remove this custom node from your list?'**
  String get deleteCustomNodeMessage;

  /// Confirm button of the remove-custom-node dialog
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get deleteCustomNodeConfirm;

  /// Snackbar after a custom node was removed
  ///
  /// In en, this message translates to:
  /// **'Node removed'**
  String get nodeRemovedSuccess;

  /// Error when a node registry action fails because local storage is not initialized
  ///
  /// In en, this message translates to:
  /// **'The local database isn\'t ready. Restart the app and try again'**
  String get nodeStorageUnavailable;

  /// Subtitle of the node selector; {code} is the user's fiat currency and is highlighted in the UI, so it must appear verbatim exactly once
  ///
  /// In en, this message translates to:
  /// **'Orders and currencies for {code}, your currency'**
  String nodeSelectorSubtitle(String code);

  /// Subtitle of the node selector when the user has no preferred fiat currency
  ///
  /// In en, this message translates to:
  /// **'Open orders on each node'**
  String get nodeSelectorSubtitleNoCurrency;

  /// Amber chip on a node card when the node does not accept the user's currency
  ///
  /// In en, this message translates to:
  /// **'NO {code}'**
  String nodeMissingCurrencyChip(String code);

  /// Label under the open-orders figure on a node card
  ///
  /// In en, this message translates to:
  /// **'orders now'**
  String get nodeOrdersNowLabel;

  /// Label under the open-orders figure when the node has none
  ///
  /// In en, this message translates to:
  /// **'no orders'**
  String get nodeNoOrdersLabel;

  /// Unit next to the open-orders figure: how many are in the user's currency
  ///
  /// In en, this message translates to:
  /// **'· {count} in {code}'**
  String nodeOrdersInCurrency(int count, String code);

  /// Label under the fee figure on a node card
  ///
  /// In en, this message translates to:
  /// **'fee'**
  String get nodeFeeLabel;

  /// Tooltip on the fee column of a node card
  ///
  /// In en, this message translates to:
  /// **'Mostro splits the fee between both parties.'**
  String get nodeFeeTooltip;

  /// Label under the sats range figure on a node card
  ///
  /// In en, this message translates to:
  /// **'per trade'**
  String get nodePerTradeLabel;

  /// Trust row of a node card: the node holds sats in a Lightning hold invoice
  ///
  /// In en, this message translates to:
  /// **'Lightning custody'**
  String get nodeCustodyLightning;

  /// Trust row of a node card: Cashu escrow at the given mint
  ///
  /// In en, this message translates to:
  /// **'Cashu custody · {mint}'**
  String nodeCustodyCashu(String mint);

  /// Trust row of a node card when the node publishes no escrow backend
  ///
  /// In en, this message translates to:
  /// **'Custody —'**
  String get nodeCustodyUnknown;

  /// Trust row of a node card: the anti-abuse bond the node requires
  ///
  /// In en, this message translates to:
  /// **'Deposit {pct}%'**
  String nodeBondPct(String pct);

  /// Trust row of a node card: the node requires no bond
  ///
  /// In en, this message translates to:
  /// **'No deposit'**
  String get nodeBondNone;

  /// Availability line of a node card
  ///
  /// In en, this message translates to:
  /// **'Online · {count, plural, =1{1 order} other{{count} orders}}'**
  String nodeStatusOnline(int count);

  /// Availability line of a node card: reachable but nothing in the user's currencies
  ///
  /// In en, this message translates to:
  /// **'No orders in your currencies'**
  String get nodeStatusNoUsefulOrders;

  /// Availability line of a node card; {ago} is a compact relative time such as '2h ago'
  ///
  /// In en, this message translates to:
  /// **'Not responding · last seen {ago}'**
  String nodeStatusUnreachable(String ago);

  /// Availability line of a node card that never answered
  ///
  /// In en, this message translates to:
  /// **'Not responding'**
  String get nodeStatusUnreachableNoSignal;

  /// First-run node choice, under the title: what the screen asks (v1 mostroNodeDescription)
  ///
  /// In en, this message translates to:
  /// **'Select the Mostro node you want to trade on'**
  String get nodeChoiceSubtitle;

  /// First-run node choice: the full operator disclaimer of v1 (communityDisclaimerBody), in a warning note
  ///
  /// In en, this message translates to:
  /// **'The Mostro development team is not responsible for how node operators use the platform. Each operator controls their own Mostro node and is solely responsible for their actions. By using Mostro, you accept full responsibility for your trades and acknowledge that the development team has no control over individual node operators.'**
  String get nodeOperatorDisclaimer;

  /// First-run node choice: primary button, enabled once a node card is picked
  ///
  /// In en, this message translates to:
  /// **'Use this node'**
  String get nodeChoiceConfirm;

  /// First-run node choice: snackbar when the choice could not be saved on the device; both actions stay available
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your choice. Try again.'**
  String get nodeChoiceSaveFailed;

  /// Warning box in the add-own-node dialog
  ///
  /// In en, this message translates to:
  /// **'Verify the key with the operator. A fake node can see your orders.'**
  String get nodeVerifyKeyWarning;

  /// Inline error under the public-key field of the add-own-node dialog
  ///
  /// In en, this message translates to:
  /// **'This is not a valid public key.'**
  String get nodeInvalidPubkeyShort;

  /// Placeholder of the optional name field of the add-own-node dialog
  ///
  /// In en, this message translates to:
  /// **'Local Mostro'**
  String get nodeNameFieldHint;

  /// Snackbar after tapping a node's public key
  ///
  /// In en, this message translates to:
  /// **'Key copied'**
  String get nodePubkeyCopied;

  /// Snackbar when tapping a node card that is not responding
  ///
  /// In en, this message translates to:
  /// **'This node is not responding'**
  String get nodeNotSelectableOffline;

  /// Accessibility label of the shimmer skeleton while a node's figures load
  ///
  /// In en, this message translates to:
  /// **'Loading node data'**
  String get nodeStatsLoading;

  /// Title of the sheet asking to confirm a node switch while a trade is in progress
  ///
  /// In en, this message translates to:
  /// **'Change node?'**
  String get nodeSwitchConfirmTitle;

  /// Body of the node-switch confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'You have a trade in progress on {currentNode}. It stays there; the order book will now show {newNode}.'**
  String nodeSwitchConfirmBody(String currentNode, String newNode);

  /// Confirm button of the node-switch confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'Change node'**
  String get nodeSwitchConfirmAction;

  /// Snackbar when the node selector could not read the local trades to decide whether a switch needs confirmation
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check your trades. Try again.'**
  String get nodeTradesCheckFailed;

  /// Screen title for the Notifications screen
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsScreenTitle;

  /// Menu item to mark all notifications as read
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsReadMenuItem;

  /// Menu item to delete all notifications
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAllMenuItem;

  /// Notification title prompting the user to back up their account
  ///
  /// In en, this message translates to:
  /// **'You must back up your account'**
  String get youMustBackUpYourAccount;

  /// Notification body prompting the user to view and save secret words
  ///
  /// In en, this message translates to:
  /// **'Tap to view and save your secret words.'**
  String get tapToViewAndSaveSecretWords;

  /// Empty state message on the notifications screen
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// Contextual action to mark a single notification as read
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get markAsRead;

  /// Contextual action to delete a single notification
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteNotificationLabel;

  /// Header label on the post-trade rating screen
  ///
  /// In en, this message translates to:
  /// **'RATE'**
  String get rateScreenHeader;

  /// Label shown for a completed order on the rating screen
  ///
  /// In en, this message translates to:
  /// **'Successful order'**
  String get successfulOrder;

  /// Button label to close the rating screen without rating
  ///
  /// In en, this message translates to:
  /// **'CLOSE'**
  String get closeRatingButton;

  /// Screen title for the About screen
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutScreenTitle;

  /// Snackbar shown after copying a link to clipboard
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard'**
  String get linkCopiedToClipboard;

  /// Label for a Nostr public key
  ///
  /// In en, this message translates to:
  /// **'Pubkey'**
  String get pubkeyLabel;

  /// Label for the list of Nostr relays
  ///
  /// In en, this message translates to:
  /// **'Relays'**
  String get relaysLabel;

  /// Footer tagline on the About screen
  ///
  /// In en, this message translates to:
  /// **'Open-source. Non-custodial. Private.'**
  String get footerTagline;

  /// Title shown at the top of the navigation drawer
  ///
  /// In en, this message translates to:
  /// **'Mostro'**
  String get drawerTitle;

  /// Subtitle under the Mostro wordmark in the drawer header (rendered uppercase)
  ///
  /// In en, this message translates to:
  /// **'P2P exchange'**
  String get drawerTagline;

  /// Release-stage chip in the drawer header (rendered uppercase). Single source for the stage label — change it here when the app leaves beta
  ///
  /// In en, this message translates to:
  /// **'Beta'**
  String get drawerStageBadge;

  /// App version line in the drawer footer
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String drawerVersion(String version);

  /// Drawer menu item navigating to the Account screen
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get drawerAccountMenuItem;

  /// Drawer menu item navigating to the Settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get drawerSettingsMenuItem;

  /// Drawer menu item navigating to the About screen
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get drawerAboutMenuItem;

  /// Bottom navigation label for the Order Book tab
  ///
  /// In en, this message translates to:
  /// **'Order Book'**
  String get navOrderBook;

  /// Bottom navigation label for the My Trades tab
  ///
  /// In en, this message translates to:
  /// **'My Trades'**
  String get navMyTrades;

  /// Bottom navigation label for the Chat tab
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get navChat;

  /// Accessibility label for the order book shimmer skeleton (DESIGN_SYSTEM §9.1)
  ///
  /// In en, this message translates to:
  /// **'Loading orders…'**
  String get loadingOrders;

  /// Error message shown when the order book fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load orders. Please check your connection.'**
  String get errorLoadingOrders;

  /// Retry button label
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Accessibility label for the toggle that disables a relay
  ///
  /// In en, this message translates to:
  /// **'Disable relay {url}'**
  String disableRelayLabel(String url);

  /// Accessibility label for the toggle that enables a relay
  ///
  /// In en, this message translates to:
  /// **'Enable relay {url}'**
  String enableRelayLabel(String url);

  /// Tooltip for the remove-relay icon button
  ///
  /// In en, this message translates to:
  /// **'Remove relay'**
  String get removeRelayTooltip;

  /// SnackBar message shown when adding a relay fails
  ///
  /// In en, this message translates to:
  /// **'Failed to add relay'**
  String get relayAddFailed;

  /// SnackBar message shown when removing a relay fails
  ///
  /// In en, this message translates to:
  /// **'Failed to remove relay'**
  String get relayRemoveFailed;

  /// Shown when the user picks a wrong word a second time during backup verification; sends them back to review the words and restart verification
  ///
  /// In en, this message translates to:
  /// **'That was incorrect again. Please review and back up your secret words, then verify from the start.'**
  String get backupRitualSecondFailureMessage;

  /// Title for the cancel-trade confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel trade?'**
  String get cancelTradeDialogTitle;

  /// Body text for the cancel-trade confirmation dialog once the trade is active: the cancel is a cooperative request
  ///
  /// In en, this message translates to:
  /// **'Requesting a cooperative cancel. Your counterpart must also agree for the trade to be fully cancelled.'**
  String get cancelTradeDialogContent;

  /// Body text for the cancel-trade confirmation dialog before the trade is active (pending, waiting for the invoice or the hold-invoice payment): the daemon cancels at once
  ///
  /// In en, this message translates to:
  /// **'The trade has not started yet, so it is cancelled right away. Your counterpart does not need to agree.'**
  String get cancelTradeDialogContentNotStarted;

  /// Body text for the cancel-trade confirmation dialog while the order is only known to be taken (in progress): the trade may or may not be active yet
  ///
  /// In en, this message translates to:
  /// **'If the trade has not started yet, it is cancelled right away. If it has, your counterpart must also agree.'**
  String get cancelTradeDialogContentMaybeStarted;

  /// Negative button label in a confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noButtonLabel;

  /// Generic Yes button label
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesButtonLabel;

  /// Affirmative cancel button label in the cancel-trade dialog
  ///
  /// In en, this message translates to:
  /// **'Yes, cancel'**
  String get yesCancelButtonLabel;

  /// Snackbar shown after a cooperative cancel request is sent
  ///
  /// In en, this message translates to:
  /// **'Cancel request sent'**
  String get cancelRequestSent;

  /// Snackbar shown when the cancel request fails
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel. Please try again.'**
  String get cancelRequestFailed;

  /// Notifications card title on the daemon confirming this user's cooperative-cancel request (protocol cancel.md); the trade stays open until the other party also cancels
  ///
  /// In en, this message translates to:
  /// **'Cancel requested'**
  String get tradeCardCancelRequestedByMeTitle;

  /// Notifications card body on the daemon confirming this user's cooperative-cancel request
  ///
  /// In en, this message translates to:
  /// **'You asked to cancel this trade. It stays open until your counterpart also cancels. If they do not respond, you can open a dispute.'**
  String get tradeCardCancelRequestedByMeMessage;

  /// Notifications card title when the counterparty asked to cancel an active trade (protocol cancel.md); this user decides whether to accept
  ///
  /// In en, this message translates to:
  /// **'Your counterpart wants to cancel'**
  String get tradeCardCancelRequestedByPeerTitle;

  /// Notifications card body when the counterparty asked to cancel an active trade
  ///
  /// In en, this message translates to:
  /// **'They asked to cancel this trade. Accept to end it with no funds moved, or keep trading.'**
  String get tradeCardCancelRequestedByPeerMessage;

  /// Notice on the trade screen while this user's cooperative-cancel request waits for the other party
  ///
  /// In en, this message translates to:
  /// **'You asked to cancel this trade. It stays open until your counterpart also cancels. If they do not respond, you can open a dispute.'**
  String get tradeCancelRequestedByMeNotice;

  /// Notice on the trade screen while the counterparty's cooperative-cancel request waits for this user
  ///
  /// In en, this message translates to:
  /// **'Your counterpart asked to cancel this trade. Accept to end it with no funds moved, or keep trading.'**
  String get tradeCancelRequestedByPeerNotice;

  /// Label of the cancel button once the counterparty asked to cancel: this user's cancel accepts theirs and ends the trade
  ///
  /// In en, this message translates to:
  /// **'Accept cancel'**
  String get acceptCancelButton;

  /// Body text for the cancel-trade confirmation dialog when the counterparty already asked to cancel: this cancel accepts theirs
  ///
  /// In en, this message translates to:
  /// **'Your counterpart asked to cancel. Cancelling now ends the trade for both of you and no funds are moved.'**
  String get cancelTradeDialogContentAccept;

  /// Snackbar shown when the fiat-sent action fails
  ///
  /// In en, this message translates to:
  /// **'Failed to mark the payment as sent. Please try again.'**
  String get fiatSentFailed;

  /// Snackbar shown when the release-sats action fails
  ///
  /// In en, this message translates to:
  /// **'Failed to release. Please try again.'**
  String get releaseFailed;

  /// Trade screen, seller: the disabled Release button while a published release waits for the node's confirmation (hold invoice settlement)
  ///
  /// In en, this message translates to:
  /// **'Releasing… waiting for the node'**
  String get releasePendingLabel;

  /// Snackbar after the seller confirmed the release: it was published, and the node confirms it only once the hold invoice settled
  ///
  /// In en, this message translates to:
  /// **'Release sent. The node can take up to a minute to confirm it.'**
  String get releaseSentNotice;

  /// Snackbar when a published release got no confirmation within 90 s: Release is offered again; a retry is safe
  ///
  /// In en, this message translates to:
  /// **'The node has not confirmed the release yet. If the order doesn\'t update, you can release again.'**
  String get releaseUnconfirmedNotice;

  /// Button label to cancel an in-progress trade (secondary action row)
  ///
  /// In en, this message translates to:
  /// **'Cancel trade'**
  String get cancelTradeButton;

  /// Primary CTA for the seller to open the pay hold invoice screen
  ///
  /// In en, this message translates to:
  /// **'Pay invoice'**
  String get payHoldInvoiceButton;

  /// Button label to open a dispute on an in-progress trade
  ///
  /// In en, this message translates to:
  /// **'Open dispute'**
  String get openDisputeButton;

  /// Button label for the seller to release sats during an active dispute (secondary action row)
  ///
  /// In en, this message translates to:
  /// **'Release sats'**
  String get releaseSatsButton;

  /// Primary CTA button label for the seller to confirm and release sats
  ///
  /// In en, this message translates to:
  /// **'Confirm & release sats'**
  String get confirmReleaseSatsButton;

  /// Menu item label to share the current order (not yet implemented — shows a coming-soon message)
  ///
  /// In en, this message translates to:
  /// **'Share order'**
  String get shareOrderButton;

  /// Order card pill label when the current user is the maker of a sell order
  ///
  /// In en, this message translates to:
  /// **'YOU ARE SELLING'**
  String get orderPillYouAreSelling;

  /// Order card pill label when the current user is the maker of a buy order
  ///
  /// In en, this message translates to:
  /// **'YOU ARE BUYING'**
  String get orderPillYouAreBuying;

  /// Screen title when viewing the maker's own sell order
  ///
  /// In en, this message translates to:
  /// **'Your sell order'**
  String get myOrderSellTitle;

  /// Screen title when viewing the maker's own buy order
  ///
  /// In en, this message translates to:
  /// **'Your buy order'**
  String get myOrderBuyTitle;

  /// Snackbar shown when the cancel-order action fails
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel order. Please try again.'**
  String get cancelOrderFailed;

  /// Generic close button label
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeButtonLabel;

  /// Generic copy action button label (e.g. in SnackBar actions)
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyButtonLabel;

  /// Status label shown on a pending maker order
  ///
  /// In en, this message translates to:
  /// **'Waiting for a taker'**
  String get orderStatusWaitingForTaker;

  /// Status label when a trade is active
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get orderStatusInProgress;

  /// Status label when an order has expired
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get orderStatusExpired;

  /// Tooltip for the copy-order-ID icon button
  ///
  /// In en, this message translates to:
  /// **'Copy order ID'**
  String get copyOrderIdTooltip;

  /// AppBar title when the requested order no longer exists
  ///
  /// In en, this message translates to:
  /// **'Order Not Found'**
  String get orderNotFoundTitle;

  /// Body text shown when the requested order no longer exists
  ///
  /// In en, this message translates to:
  /// **'This order is no longer available.'**
  String get orderNotFoundMessage;

  /// Snackbar shown after a maker successfully cancels their own pending order
  ///
  /// In en, this message translates to:
  /// **'Order cancelled successfully.'**
  String get orderCancelledSuccess;

  /// About screen — Documentation card title
  ///
  /// In en, this message translates to:
  /// **'Documentation'**
  String get aboutDocumentationTitle;

  /// About screen — Mostro Node card title
  ///
  /// In en, this message translates to:
  /// **'Mostro Node'**
  String get aboutMostroNodeTitle;

  /// About screen — Version row label
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersionLabel;

  /// About screen — Commit Hash row label
  ///
  /// In en, this message translates to:
  /// **'Commit Hash'**
  String get aboutCommitHashLabel;

  /// About screen — License row label
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get aboutLicenseLabel;

  /// About screen — License name value
  ///
  /// In en, this message translates to:
  /// **'AGPLv3+'**
  String get aboutLicenseName;

  /// About screen — GitHub repository display name
  ///
  /// In en, this message translates to:
  /// **'MostroP2P/app'**
  String get aboutGithubRepoName;

  /// Snackbar shown after copying a value to clipboard on the About screen
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get aboutCopiedToClipboard;

  /// Title for the AGPLv3 license dialog on the About screen
  ///
  /// In en, this message translates to:
  /// **'GNU Affero General Public License v3'**
  String get aboutLicenseDialogTitle;

  /// Text shown while the Mostro node info is being fetched
  ///
  /// In en, this message translates to:
  /// **'Loading node information…'**
  String get aboutNodeLoadingText;

  /// Text shown when the Mostro node info cannot be fetched
  ///
  /// In en, this message translates to:
  /// **'Node information unavailable'**
  String get aboutNodeUnavailable;

  /// Button to retry fetching the Mostro node info
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get aboutNodeRetry;

  /// About screen — Mostro Node Lightning Network section header
  ///
  /// In en, this message translates to:
  /// **'Lightning Network'**
  String get aboutLightningNetworkSection;

  /// About screen — Fiat Currencies row label
  ///
  /// In en, this message translates to:
  /// **'Fiat Currencies'**
  String get aboutFiatCurrenciesLabel;

  /// Technical data row, in the Price group: a price provider behind the exchange rates the Mostro node publishes now (Yadio, CoinGecko, El Toque…), as its rates event names them
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get aboutPriceSourceLabel;

  /// Technical data group title: the node's exchange rates, holding the price source row
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get aboutPriceSection;

  /// Technical data footnote, added when the Price group is shown: the sources are the providers of the rates published now, not every provider the node is configured with
  ///
  /// In en, this message translates to:
  /// **'Price sources are the providers behind the rates the node publishes now; one that failed or was set aside is not listed.'**
  String get aboutPriceSourcesFootnote;

  /// About screen — Mostro Version row label
  ///
  /// In en, this message translates to:
  /// **'Mostro Version'**
  String get aboutMostroVersionLabel;

  /// About screen — Mostro Commit row label
  ///
  /// In en, this message translates to:
  /// **'Mostro Commit'**
  String get aboutMostroCommitLabel;

  /// About screen — Hold Invoice Expiration row label
  ///
  /// In en, this message translates to:
  /// **'Hold Invoice Expiration'**
  String get aboutHoldInvoiceExpLabel;

  /// About screen — Hold Invoice CLTV Delta row label
  ///
  /// In en, this message translates to:
  /// **'Hold Invoice CLTV'**
  String get aboutHoldInvoiceCltvLabel;

  /// About screen — Invoice Expiration Window row label
  ///
  /// In en, this message translates to:
  /// **'Invoice Expiration Window'**
  String get aboutInvoiceExpWindowLabel;

  /// About screen — Proof of Work row label
  ///
  /// In en, this message translates to:
  /// **'Proof of Work'**
  String get aboutProofOfWorkLabel;

  /// About screen — Max Orders Per Response row label
  ///
  /// In en, this message translates to:
  /// **'Max Orders/Response'**
  String get aboutMaxOrdersPerResponseLabel;

  /// About screen — LND Version row label
  ///
  /// In en, this message translates to:
  /// **'LND Version'**
  String get aboutLndVersionLabel;

  /// About screen — Supported Chains row label
  ///
  /// In en, this message translates to:
  /// **'Supported Chains'**
  String get aboutSupportedChainsLabel;

  /// About screen — Supported Networks row label
  ///
  /// In en, this message translates to:
  /// **'Supported Networks'**
  String get aboutSupportedNetworksLabel;

  /// Unit written after a sats amount: the minimum deposit row of the node technical data screen, the Cashu wallet balance and the amount rows of the lock-escrow screen
  ///
  /// In en, this message translates to:
  /// **'Satoshis'**
  String get aboutSatoshisSuffix;

  /// Suffix appended to block counts on the About screen
  ///
  /// In en, this message translates to:
  /// **'blocks'**
  String get aboutBlocksSuffix;

  /// Value shown when the node accepts all fiat currencies
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get aboutFiatCurrenciesAll;

  /// About screen — anti-abuse bond section header
  ///
  /// In en, this message translates to:
  /// **'Anti-abuse Deposit'**
  String get aboutAntiAbuseBondSection;

  /// About screen — value shown when a bond setting is on
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get aboutBondEnabledValue;

  /// About screen — value shown when a bond setting is off
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get aboutBondDisabledValue;

  /// About screen — value shown when the daemon predates the anti-abuse bond feature
  ///
  /// In en, this message translates to:
  /// **'Not supported'**
  String get aboutBondUnsupportedValue;

  /// About screen — bond status row label
  ///
  /// In en, this message translates to:
  /// **'Deposit status'**
  String get aboutBondStatusLabel;

  /// About screen — bond applies-to row label
  ///
  /// In en, this message translates to:
  /// **'Applies to'**
  String get aboutBondAppliesToLabel;

  /// About screen — bond applies to takers only
  ///
  /// In en, this message translates to:
  /// **'Takers'**
  String get aboutBondAppliesToTakers;

  /// About screen — bond applies to makers only
  ///
  /// In en, this message translates to:
  /// **'Makers'**
  String get aboutBondAppliesToMakers;

  /// About screen — bond applies to both sides of a trade
  ///
  /// In en, this message translates to:
  /// **'Makers and takers'**
  String get aboutBondAppliesToBoth;

  /// About screen — bond amount percentage row label
  ///
  /// In en, this message translates to:
  /// **'Deposit amount'**
  String get aboutBondAmountLabel;

  /// About screen — minimum bond row label
  ///
  /// In en, this message translates to:
  /// **'Minimum deposit'**
  String get aboutBondBaseAmountLabel;

  /// About screen — node share of a slashed bond row label
  ///
  /// In en, this message translates to:
  /// **'Node\'s share of a forfeited deposit'**
  String get aboutBondNodeShareLabel;

  /// About screen — slash on waiting timeout row label
  ///
  /// In en, this message translates to:
  /// **'Forfeited when a step times out'**
  String get aboutBondSlashOnTimeoutLabel;

  /// About screen — bond payout claim window row label
  ///
  /// In en, this message translates to:
  /// **'Payout claim window'**
  String get aboutBondClaimWindowLabel;

  /// About screen — bond payout claim window value with a pluralized day count
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} day} other{{count} days}}'**
  String aboutBondClaimWindowValue(int count);

  /// Snackbar shown when opening a dispute fails
  ///
  /// In en, this message translates to:
  /// **'Could not open dispute. Please try again.'**
  String get openDisputeFailed;

  /// Title of the open-dispute confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Open dispute'**
  String get openDisputeTitle;

  /// Body of the open-dispute confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to open a dispute? This escalates the trade to a dispute resolver and cannot be undone.'**
  String get openDisputeConfirmation;

  /// Snackbar shown when a dispute is opened for a trade that already has one, or while a previous attempt is still in flight
  ///
  /// In en, this message translates to:
  /// **'A dispute for this trade is already open.'**
  String get disputeAlreadyOpen;

  /// Snackbar shown when a dispute is attempted before the trade reaches a disputable state
  ///
  /// In en, this message translates to:
  /// **'A dispute can only be opened once the funds are locked for this trade.'**
  String get tradeNotDisputable;

  /// Instruction shown to the buyer while waiting to submit their Lightning invoice
  ///
  /// In en, this message translates to:
  /// **'Submit your Lightning invoice so the seller can lock the funds.'**
  String get tradeWaitingInvoiceBuyerInstruction;

  /// Instruction shown to the seller while waiting for the buyer's Lightning invoice
  ///
  /// In en, this message translates to:
  /// **'Waiting for the buyer to submit their Lightning invoice.'**
  String get tradeWaitingInvoiceSellerInstruction;

  /// Instruction shown to the seller prompting them to pay the hold invoice
  ///
  /// In en, this message translates to:
  /// **'Pay the invoice to lock the sats and start the trade.'**
  String get tradeWaitingPaymentSellerInstruction;

  /// Error message shown when a trade fails to load
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading the trade.'**
  String get tradeLoadError;

  /// Loading message shown while the Mostro daemon has not yet sent the hold invoice
  ///
  /// In en, this message translates to:
  /// **'Waiting for the invoice…'**
  String get tradeWaitingForHoldInvoice;

  /// Share action button label on the pay invoice screen
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareButtonLabel;

  /// Snackbar shown when the system share sheet fails
  ///
  /// In en, this message translates to:
  /// **'Could not share the invoice'**
  String get shareFailed;

  /// Text shown while waiting for the Lightning payment to be confirmed after paying the hold invoice
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment confirmation…'**
  String get waitingForPaymentConfirmation;

  /// Neutral notice shown when the order reaches a terminal state (canceled, cooperatively canceled, canceled by admin, or expired) while the user is on the add-invoice or pay-invoice screen
  ///
  /// In en, this message translates to:
  /// **'This order is no longer active'**
  String get orderNoLongerActive;

  /// Notice when the trade screen closes because the user no longer has a trade on this order: a take lost before it went active (their own cancel, a waiting timeout, the maker cancelling), or a later visit to such a trade from a notification. Neutral on purpose: the order may be back in the book or gone for good
  ///
  /// In en, this message translates to:
  /// **'You\'re no longer part of this trade'**
  String get tradeNoLongerYours;

  /// Snackbar shown when the Mostro node does not respond to a new order within the timeout — the order was not created
  ///
  /// In en, this message translates to:
  /// **'No response received. Check your connection and try again later.'**
  String get sessionTimeoutMessage;

  /// Snackbar shown when no relay accepted an outgoing message: every relay refused it, timed out or was unreachable, so it may not have reached the Mostro node (a relay that timed out may still have forwarded it) — unlike sessionTimeoutMessage, where a relay took the message and no reply came back
  ///
  /// In en, this message translates to:
  /// **'No relay accepted your message. Check your relays in Settings and try again'**
  String get noRelayAcceptedMessage;

  /// Snackbar shown on the Account screen when no stored identity can be loaded
  ///
  /// In en, this message translates to:
  /// **'No user is loaded. Open Account to see what to do.'**
  String get noIdentityFoundMessage;

  /// Snackbar shown when loading the secret words fails on the Account screen
  ///
  /// In en, this message translates to:
  /// **'Your secret words could not be read from this device. Close the app and open it again.'**
  String get failedToLoadSecretWordsMessage;

  /// Title of the privacy modes info dialog on the Account screen
  ///
  /// In en, this message translates to:
  /// **'Privacy Modes'**
  String get privacyModesInfoTitle;

  /// Body of the privacy modes info dialog on the Account screen
  ///
  /// In en, this message translates to:
  /// **'Reputation mode lets others see your successful trades.\n\nFull privacy mode keeps your activity completely anonymous — no reputation is built.'**
  String get privacyModesInfoContent;

  /// Snackbar shown when generating a new identity fails on the Account screen
  ///
  /// In en, this message translates to:
  /// **'The user could not be generated. Check the logs in Settings for the cause.'**
  String get failedToGenerateIdentityMessage;

  /// Title of the Account screen warning shown while a deleted identity's data wipe is pending retry (issue #555)
  ///
  /// In en, this message translates to:
  /// **'Previous user\'s data is still on this device'**
  String get pendingWipeBannerTitle;

  /// Body of the pending-wipe warning on the Account screen
  ///
  /// In en, this message translates to:
  /// **'Deleting the previous identity could not remove its trades and chats from this device. The app will retry the next time a new user is generated or imported.'**
  String get pendingWipeBannerBody;

  /// Snackbar shown when generating or importing a user is refused because the previous identity's pending data wipe failed again, and the current user was loaded back (issue #555)
  ///
  /// In en, this message translates to:
  /// **'The previous user\'s data could not be removed from this device, so the new user was not set up and your current user was kept. Please try again.'**
  String get pendingWipeBlockedMessage;

  /// Snackbar shown when generating or importing a user is refused before the current identity is deleted, because the device could not record that its data wipe is pending (issue #555)
  ///
  /// In en, this message translates to:
  /// **'The current user could not be removed safely, so nothing was changed. Please try again.'**
  String get wipeNotRecordedMessage;

  /// Snackbar shown when generating or importing a user is refused because this session has no database, so the current identity cannot be deleted safely until the app restarts (review of #573)
  ///
  /// In en, this message translates to:
  /// **'This device\'s storage is not available right now, so the current user was kept and nothing was changed. Restart the app and try again.'**
  String get identitySwapStorageUnavailableMessage;

  /// Snackbar shown when generating or importing a user is refused after the current identity was deleted, and that identity could not be loaded again — or was loaded but its session could not be rebuilt — in this session (review of #573)
  ///
  /// In en, this message translates to:
  /// **'The new user was not set up, and the current user could not be fully restored. Restart the app to load it again.'**
  String get identitySwapPreviousNotReloadedMessage;

  /// Snackbar shown when an imported mnemonic is invalid on the Account screen
  ///
  /// In en, this message translates to:
  /// **'Invalid secret words. Please check your words and try again.'**
  String get invalidMnemonicMessage;

  /// Validation error shown in the import mnemonic dialog when the phrase is not 12 or 24 words
  ///
  /// In en, this message translates to:
  /// **'Enter your 12 secret words.'**
  String get enterValidMnemonicError;

  /// Snackbar confirming the order book was refreshed from the Account screen
  ///
  /// In en, this message translates to:
  /// **'Order book refreshed'**
  String get orderBookRefreshedMessage;

  /// Snackbar shown when refreshing the order book fails on the Account screen
  ///
  /// In en, this message translates to:
  /// **'Refresh failed'**
  String get refreshFailedMessage;

  /// Label for the refresh action in the Refresh User dialog
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refreshButtonLabel;

  /// Generic OK button label for info dialogs
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okButtonLabel;

  /// Tooltip for the info icon buttons on the Account screen
  ///
  /// In en, this message translates to:
  /// **'More information'**
  String get moreInformationTooltip;

  /// Badge shown in the Secret Words card header once the backup is complete
  ///
  /// In en, this message translates to:
  /// **'Backed up'**
  String get backedUpBadgeLabel;

  /// Title of the backup reminder banner on the Account screen
  ///
  /// In en, this message translates to:
  /// **'Secure your reputation'**
  String get backupBannerTitle;

  /// Subtitle of the backup reminder banner on the Account screen
  ///
  /// In en, this message translates to:
  /// **'Back up your 12 words — it takes 60 seconds.'**
  String get backupBannerSubtitle;

  /// Snackbar shown when persisting the backup-complete status fails in the backup ritual
  ///
  /// In en, this message translates to:
  /// **'Failed to save backup status. Please try again.'**
  String get failedToSaveBackupStatusMessage;

  /// App bar title for step 1 of the backup ritual
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 3 · Write down your words'**
  String get backupRitualStep1Title;

  /// App bar title for step 2 of the backup ritual
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 3 · Verify'**
  String get backupRitualStep2Title;

  /// App bar title for step 3 of the backup ritual
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 3 · Done'**
  String get backupRitualStep3Title;

  /// Bold lead-in of the warning card on the show-words step
  ///
  /// In en, this message translates to:
  /// **'Write them on paper. '**
  String get backupRitualWarningTitle;

  /// Body of the warning card on the show-words step
  ///
  /// In en, this message translates to:
  /// **'Don\'t store them in photos, screenshots or the cloud — anyone with these 12 words can steal your reputation.'**
  String get backupRitualWarningBody;

  /// Note reminding the user the words are hidden when leaving the ritual
  ///
  /// In en, this message translates to:
  /// **'They will be hidden when you leave this screen'**
  String get wordsHiddenOnLeaveNote;

  /// Primary button on the show-words step that starts verification
  ///
  /// In en, this message translates to:
  /// **'I wrote them down — verify'**
  String get wroteThemDownVerifyButton;

  /// Title of the verification step
  ///
  /// In en, this message translates to:
  /// **'Tap the correct words'**
  String get tapCorrectWordsTitle;

  /// Instructions shown on the verification step
  ///
  /// In en, this message translates to:
  /// **'We ask for 3 at random. If you get them right, we know they\'re safely written down.'**
  String get verifyInstructionsBody;

  /// Label above the option grid for the challenged word
  ///
  /// In en, this message translates to:
  /// **'OPTIONS FOR WORD #{number}'**
  String optionsForWordLabel(int number);

  /// Error shown when the user taps a wrong verification option
  ///
  /// In en, this message translates to:
  /// **'Not quite — check your paper and try again.'**
  String get wrongPickMessage;

  /// Success message shown when all challenged words are verified
  ///
  /// In en, this message translates to:
  /// **'All 3 words correct'**
  String get allWordsCorrectMessage;

  /// Backup verification: back to the 12 words without losing solved slots
  ///
  /// In en, this message translates to:
  /// **'View words'**
  String get reviewWordsButton;

  /// Title of the final done step of the backup ritual
  ///
  /// In en, this message translates to:
  /// **'Your account is backed up'**
  String get accountBackedUpTitle;

  /// Body of the final done step of the backup ritual
  ///
  /// In en, this message translates to:
  /// **'Your reputation is safe. If you ever lose your phone, restore your account with your 12 words.'**
  String get accountBackedUpBody;

  /// Label for a challenged word slot, showing its position in the mnemonic
  ///
  /// In en, this message translates to:
  /// **'Word #{number}'**
  String wordNumberLabel(int number);

  /// Lead-in body text of the backup trigger bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Your reputation lives in a key only you hold. If you lose your phone, you lose that reputation — '**
  String get backupTriggerBody;

  /// Highlighted trailing phrase of the backup trigger body
  ///
  /// In en, this message translates to:
  /// **'back it up in 60 seconds.'**
  String get backupTriggerBodyHighlight;

  /// Step 1 label in the backup trigger sheet preview
  ///
  /// In en, this message translates to:
  /// **'Write your 12 words down on paper'**
  String get backupStepWriteDown;

  /// Step 2 label in the backup trigger sheet preview
  ///
  /// In en, this message translates to:
  /// **'We ask for 3 at random to confirm'**
  String get backupStepVerifyRandom;

  /// Step 3 label in the backup trigger sheet preview
  ///
  /// In en, this message translates to:
  /// **'Done — your account is secured'**
  String get backupStepSecured;

  /// Primary button in the backup trigger sheet
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get backupNowButton;

  /// Link in the backup sheet that closes it; the banner stays on Account
  ///
  /// In en, this message translates to:
  /// **'I\'ll do it later'**
  String get backupLaterButton;

  /// Snackbar shown when connecting a wallet via NWC fails
  ///
  /// In en, this message translates to:
  /// **'Connection failed. Please check your NWC URI and try again.'**
  String get nwcConnectionFailedMessage;

  /// Snackbar shown when the clipboard has no valid NWC URI to paste
  ///
  /// In en, this message translates to:
  /// **'Clipboard does not contain a valid NWC URI.'**
  String get clipboardInvalidNwcUriMessage;

  /// Button that opens the QR scanner on the Connect Wallet screen
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get scanQrButtonLabel;

  /// Primary button on the Connect Wallet screen
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connectButtonLabel;

  /// Snackbar shown after disconnecting the wallet
  ///
  /// In en, this message translates to:
  /// **'Wallet disconnected'**
  String get walletDisconnectedMessage;

  /// Label for a single relay row on the Wallet Settings screen
  ///
  /// In en, this message translates to:
  /// **'Relay'**
  String get relayLabel;

  /// Button that disconnects the wallet
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnectButtonLabel;

  /// Suffix showing how many additional relays exist beyond the first
  ///
  /// In en, this message translates to:
  /// **'(+{count} more)'**
  String relaysMoreSuffix(int count);

  /// Subtitle on the notification settings screen
  ///
  /// In en, this message translates to:
  /// **'Choose which events show a notification in the app.'**
  String get chooseNotificationEventsSubtitle;

  /// Title of the trade updates notification toggle
  ///
  /// In en, this message translates to:
  /// **'Trade updates'**
  String get notifTradeUpdatesTitle;

  /// Subtitle of the trade updates notification toggle
  ///
  /// In en, this message translates to:
  /// **'Status changes in your active trades'**
  String get notifTradeUpdatesSubtitle;

  /// Title of the new messages notification toggle
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get notifNewMessagesTitle;

  /// Subtitle of the new messages notification toggle
  ///
  /// In en, this message translates to:
  /// **'Messages from your trade counterpart'**
  String get notifNewMessagesSubtitle;

  /// Title of the payment alerts notification toggle
  ///
  /// In en, this message translates to:
  /// **'Payment alerts'**
  String get notifPaymentAlertsTitle;

  /// Subtitle of the payment alerts notification toggle
  ///
  /// In en, this message translates to:
  /// **'Lightning payment confirmations and failures'**
  String get notifPaymentAlertsSubtitle;

  /// Title of the dispute updates notification toggle
  ///
  /// In en, this message translates to:
  /// **'Dispute updates'**
  String get notifDisputeUpdatesTitle;

  /// Subtitle of the dispute updates notification toggle
  ///
  /// In en, this message translates to:
  /// **'Resolver actions and dispute resolutions'**
  String get notifDisputeUpdatesSubtitle;

  /// Title of the Announcements toggle in notification settings (specs/006)
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get notifAnnouncementsTitle;

  /// Subtitle of the Announcements toggle
  ///
  /// In en, this message translates to:
  /// **'Releases, outages and relay changes, signed by the Mostro project'**
  String get notifAnnouncementsSubtitle;

  /// Line above the Announcements toggle: the channel is one-way, nothing is reported back
  ///
  /// In en, this message translates to:
  /// **'Announcements are read from the relays and never answered: nothing about you is sent.'**
  String get announcementsGroupSubtitle;

  /// Label on an info-level announcement card (specs/006 §3.4)
  ///
  /// In en, this message translates to:
  /// **'Announcement'**
  String get announcementLevelInfo;

  /// Label on a warning-level announcement card
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get announcementLevelWarning;

  /// Label on a critical (security) announcement card
  ///
  /// In en, this message translates to:
  /// **'Security update'**
  String get announcementLevelCritical;

  /// Button on an announcement card that opens its link externally
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get announcementOpenLink;

  /// Semantic label of the bell while a critical announcement is unread
  ///
  /// In en, this message translates to:
  /// **'Notifications, a security update is unread'**
  String get notificationsBellCritical;

  /// Semantic label of the bell while a newer release of the app is out
  ///
  /// In en, this message translates to:
  /// **'Notifications, a new version of the app is available'**
  String get notificationsBellUpdateAvailable;

  /// Title of the fixed banner in Notifications when a newer release is out; version is like 2.2.0
  ///
  /// In en, this message translates to:
  /// **'New app version available: {version}'**
  String updateBannerTitle(String version);

  /// Second line of the update banner
  ///
  /// In en, this message translates to:
  /// **'Tap to update.'**
  String get updateBannerSubtitle;

  /// Title of the dialog the update banner opens; version is like 2.2.0
  ///
  /// In en, this message translates to:
  /// **'Update the app to version {version}'**
  String updateDialogTitle(String version);

  /// Body of the update dialog: the version installed now
  ///
  /// In en, this message translates to:
  /// **'You have version {installed} installed.'**
  String updateDialogBody(String installed);

  /// Update dialog action that opens the app's page in Zapstore, an app store (proper noun)
  ///
  /// In en, this message translates to:
  /// **'Open in Zapstore'**
  String get updateOpenZapstore;

  /// Update dialog action that downloads the Android APK of the new version
  ///
  /// In en, this message translates to:
  /// **'Download the APK'**
  String get updateDownloadApk;

  /// Update dialog link to the release page on GitHub
  ///
  /// In en, this message translates to:
  /// **'See the release on GitHub'**
  String get updateOpenReleasePage;

  /// Way out of the update dialog: closes it without opening a link; the banner stays
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get updateNotNow;

  /// Snack bar when an update link could not be opened
  ///
  /// In en, this message translates to:
  /// **'Could not open the link.'**
  String get updateLinkFailed;

  /// Hint text of the currency search field
  ///
  /// In en, this message translates to:
  /// **'Search currencies…'**
  String get searchCurrenciesHint;

  /// Message shown when no currencies match the search
  ///
  /// In en, this message translates to:
  /// **'No currencies found'**
  String get noCurrenciesFoundMessage;

  /// Tooltip for the share logs action
  ///
  /// In en, this message translates to:
  /// **'Share logs'**
  String get shareLogsTooltip;

  /// Tooltip for the share action when there are no logs
  ///
  /// In en, this message translates to:
  /// **'No logs to share'**
  String get noLogsToShareTooltip;

  /// Message shown when there are no log entries
  ///
  /// In en, this message translates to:
  /// **'No log entries'**
  String get noLogEntriesMessage;

  /// Snackbar shown when sharing logs fails
  ///
  /// In en, this message translates to:
  /// **'Failed to share logs'**
  String get failedToShareLogsMessage;

  /// First line of the log report text handed to the share sheet
  ///
  /// In en, this message translates to:
  /// **'Mostro log report'**
  String get logReportShareHeading;

  /// My Trades status filter: all
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get tradeFilterAll;

  /// My Trades status filter: pending
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get tradeFilterPending;

  /// My Trades status filter: waiting invoice
  ///
  /// In en, this message translates to:
  /// **'Waiting Invoice'**
  String get tradeFilterWaitingInvoice;

  /// My Trades status filter: waiting payment
  ///
  /// In en, this message translates to:
  /// **'Waiting Payment'**
  String get tradeFilterWaitingPayment;

  /// My Trades status filter: active
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get tradeFilterActive;

  /// My Trades status filter: fiat sent
  ///
  /// In en, this message translates to:
  /// **'Fiat Sent'**
  String get tradeFilterFiatSent;

  /// My Trades status filter: success
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get tradeFilterSuccess;

  /// My Trades status filter: canceled
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get tradeFilterCanceled;

  /// My Trades status filter: dispute
  ///
  /// In en, this message translates to:
  /// **'Dispute'**
  String get tradeFilterDispute;

  /// Tooltip for the drawer menu button
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuTooltip;

  /// Title of the empty My Trades state
  ///
  /// In en, this message translates to:
  /// **'No trades'**
  String get noTradesTitle;

  /// Subtitle of the empty My Trades state
  ///
  /// In en, this message translates to:
  /// **'Your active and completed trades will appear here.'**
  String get noTradesSubtitle;

  /// Error shown when the trades list fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load trades'**
  String get couldNotLoadTradesMessage;

  /// Trade card title when the user is selling Bitcoin
  ///
  /// In en, this message translates to:
  /// **'Selling Bitcoin'**
  String get sellingBitcoin;

  /// Trade card title when the user is buying Bitcoin
  ///
  /// In en, this message translates to:
  /// **'Buying Bitcoin'**
  String get buyingBitcoin;

  /// Instruction for buyer while trade is active
  ///
  /// In en, this message translates to:
  /// **'Once you have sent the money, mark it below. Only open a dispute if the seller stops responding.'**
  String get tradeInstructionActiveBuyer;

  /// Instruction for buyer after marking fiat sent
  ///
  /// In en, this message translates to:
  /// **'Payment marked as sent. Waiting for the seller to confirm receipt and release your sats.'**
  String get tradeInstructionFiatSentBuyer;

  /// Instruction for seller while trade is active
  ///
  /// In en, this message translates to:
  /// **'Contact the buyer with payment instructions via the chat above.'**
  String get tradeInstructionActiveSeller;

  /// Instruction for seller after buyer marks fiat sent
  ///
  /// In en, this message translates to:
  /// **'The buyer has confirmed they sent the payment. Once you verify receipt, release the sats.'**
  String get tradeInstructionFiatSentSeller;

  /// Instruction while a dispute is in progress
  ///
  /// In en, this message translates to:
  /// **'A dispute resolver has been assigned. They will contact you through the app.'**
  String get tradeInstructionDisputed;

  /// Instruction while the order is pending a taker
  ///
  /// In en, this message translates to:
  /// **'Your order is published and waiting for a counterpart to take it. You can cancel it at any time.'**
  String get tradeInstructionPending;

  /// Instruction when the trade was cancelled
  ///
  /// In en, this message translates to:
  /// **'This trade was cancelled. No funds were exchanged.'**
  String get tradeInstructionCancelled;

  /// Generic in-progress instruction fallback
  ///
  /// In en, this message translates to:
  /// **'Trade in progress.'**
  String get tradeInstructionInProgress;

  /// Fallback for the trade amount when the order is unknown
  ///
  /// In en, this message translates to:
  /// **'the agreed amount'**
  String get theAgreedAmount;

  /// Headline while the order is pending
  ///
  /// In en, this message translates to:
  /// **'Waiting for someone to take your order'**
  String get tradeHeadlinePending;

  /// Headline while the order is taken but the trade state is not known in detail
  ///
  /// In en, this message translates to:
  /// **'The trade is being set up'**
  String get tradeHeadlineInProgress;

  /// Headline for buyer while waiting for invoice
  ///
  /// In en, this message translates to:
  /// **'Share a Lightning invoice to receive your sats'**
  String get tradeHeadlineWaitingInvoiceBuyer;

  /// Headline for seller while waiting for invoice
  ///
  /// In en, this message translates to:
  /// **'Waiting for the buyer to share an invoice'**
  String get tradeHeadlineWaitingInvoiceSeller;

  /// Headline for buyer while waiting for payment
  ///
  /// In en, this message translates to:
  /// **'Waiting for the seller to lock the sats'**
  String get tradeHeadlineWaitingPaymentBuyer;

  /// Headline for seller while waiting for payment
  ///
  /// In en, this message translates to:
  /// **'Pay the invoice to lock the sats'**
  String get tradeHeadlineWaitingPaymentSeller;

  /// Headline for buyer to send fiat
  ///
  /// In en, this message translates to:
  /// **'Send {amount} to the seller'**
  String tradeHeadlineActiveBuyer(String amount);

  /// Headline for seller waiting for fiat
  ///
  /// In en, this message translates to:
  /// **'Waiting for the buyer to send {amount}'**
  String tradeHeadlineActiveSeller(String amount);

  /// Headline for buyer waiting for release
  ///
  /// In en, this message translates to:
  /// **'Waiting for the seller to release your sats'**
  String get tradeHeadlineFiatSentBuyer;

  /// Headline for seller to confirm receipt
  ///
  /// In en, this message translates to:
  /// **'Confirm you received {amount}'**
  String tradeHeadlineFiatSentSeller(String amount);

  /// Headline while a dispute is in progress
  ///
  /// In en, this message translates to:
  /// **'Dispute in progress'**
  String get tradeHeadlineDisputed;

  /// Headline when the order was cancelled
  ///
  /// In en, this message translates to:
  /// **'Order cancelled'**
  String get tradeHeadlineCancelled;

  /// Headline while the trade is loading
  ///
  /// In en, this message translates to:
  /// **'Loading trade…'**
  String get tradeHeadlineLoading;

  /// Timer consequence while the order is pending
  ///
  /// In en, this message translates to:
  /// **'If it expires, the order is removed from the book. It won\'t affect your reputation.'**
  String get tradeTimerPendingConsequence;

  /// Trade screen countdown note on a waiting step the taker owes: mostrod puts the order back in the book when it runs out
  ///
  /// In en, this message translates to:
  /// **'If it expires, the order goes back to the book.'**
  String get tradeTimerExpiryBackToBook;

  /// Trade screen countdown note on a waiting step the maker owes: mostrod cancels the order when it runs out
  ///
  /// In en, this message translates to:
  /// **'If it expires, the order is cancelled.'**
  String get tradeTimerExpiryCancelled;

  /// Note under the countdown of an active trade: the time is estimated in Bitcoin blocks, and mostrod's escrow deadline guardian cancels the trade when it runs out
  ///
  /// In en, this message translates to:
  /// **'Approximate time. If it runs out, Mostro cancels the trade.'**
  String get tradeTimerEscrowCancels;

  /// Note under the countdown of a fiat-sent trade: the time is estimated in Bitcoin blocks, and mostrod's escrow deadline guardian opens a dispute when it runs out
  ///
  /// In en, this message translates to:
  /// **'Approximate time. If it runs out, Mostro opens a dispute.'**
  String get tradeTimerEscrowDisputes;

  /// Note under the buyer's countdown of an active trade once it reaches zero: mostrod is about to cancel the trade and refund the seller's sats
  ///
  /// In en, this message translates to:
  /// **'Mostro is about to cancel the trade and return the sats to the seller.'**
  String get tradeTimerEscrowCancellingBuyer;

  /// Note under the seller's countdown of an active trade once it reaches zero: mostrod is about to cancel the trade, and the sats the hold invoice keeps stay in the seller's wallet
  ///
  /// In en, this message translates to:
  /// **'Mostro is about to cancel the trade. Your sats stay in your wallet.'**
  String get tradeTimerEscrowCancellingSeller;

  /// Note under the countdown of a fiat-sent trade once it reaches zero: mostrod is about to open a dispute
  ///
  /// In en, this message translates to:
  /// **'A dispute is about to be opened.'**
  String get tradeTimerEscrowDisputing;

  /// Timeline step: order taken
  ///
  /// In en, this message translates to:
  /// **'Order taken'**
  String get tradeStepOrderTaken;

  /// Timeline step 1 while the user's own order is still in the book and nobody has taken it; once taken the same step reads tradeStepOrderTaken
  ///
  /// In en, this message translates to:
  /// **'Waiting for a taker'**
  String get tradeStepWaitingTaker;

  /// Trade screen timeline, step 2 for the buyer: the seller locks the sats (the seller's version is tradeStepInvoiceSeller)
  ///
  /// In en, this message translates to:
  /// **'The seller locks the sats'**
  String get tradeStepInvoiceBuyer;

  /// Timeline step for seller: lock sats
  ///
  /// In en, this message translates to:
  /// **'You lock the sats'**
  String get tradeStepInvoiceSeller;

  /// Timeline step for buyer: send fiat
  ///
  /// In en, this message translates to:
  /// **'You send the payment'**
  String get tradeStepFiatBuyer;

  /// Timeline step for seller: buyer sends fiat
  ///
  /// In en, this message translates to:
  /// **'The buyer sends the payment'**
  String get tradeStepFiatSeller;

  /// Timeline step for buyer: seller releases sats
  ///
  /// In en, this message translates to:
  /// **'The seller releases your sats'**
  String get tradeStepReleaseBuyer;

  /// Timeline step for seller: confirm and release
  ///
  /// In en, this message translates to:
  /// **'You confirm and release the sats'**
  String get tradeStepReleaseSeller;

  /// Timeline step for buyer, after the release: Mostro pays the buyer's invoice; done once the payout succeeds
  ///
  /// In en, this message translates to:
  /// **'Mostro sends you your sats'**
  String get tradeStepPayoutBuyer;

  /// Timeline step and CTA: rate your counterpart
  ///
  /// In en, this message translates to:
  /// **'Rate the trade'**
  String get tradeStepRate;

  /// Created-at label in the meta footer
  ///
  /// In en, this message translates to:
  /// **'created {date}'**
  String tradeCreatedAtLabel(String date);

  /// Step pill showing progress
  ///
  /// In en, this message translates to:
  /// **'STEP {current} OF {total}'**
  String stepIndicator(int current, int total);

  /// Primary CTA: add Lightning invoice
  ///
  /// In en, this message translates to:
  /// **'Add Lightning invoice'**
  String get addLightningInvoiceButton;

  /// Primary CTA: view dispute
  ///
  /// In en, this message translates to:
  /// **'View dispute'**
  String get viewDisputeButton;

  /// Header of the trade step timeline
  ///
  /// In en, this message translates to:
  /// **'YOUR TRADE'**
  String get yourTradeTimelineTitle;

  /// Snackbar shown when sending a chat message fails
  ///
  /// In en, this message translates to:
  /// **'Failed to send message. Please try again.'**
  String get messageSendFailed;

  /// Shown when the chat room has no valid trade ID
  ///
  /// In en, this message translates to:
  /// **'Invalid trade ID'**
  String get invalidTradeId;

  /// Side panel hint on tablet/desktop chat when no panel is selected
  ///
  /// In en, this message translates to:
  /// **'Select ℹ or 👤\nfor details'**
  String get selectForDetailsHint;

  /// Empty state inside a chat room
  ///
  /// In en, this message translates to:
  /// **'No messages yet.\nSay hello to {handle}!'**
  String noMessagesYet(String handle);

  /// Tooltip for the trade info toggle in the chat room
  ///
  /// In en, this message translates to:
  /// **'Trade Info'**
  String get exchangeInfoTooltip;

  /// Tooltip for the user info toggle in the chat room
  ///
  /// In en, this message translates to:
  /// **'User Info'**
  String get userInfoTooltip;

  /// App bar subtitle in a chat room
  ///
  /// In en, this message translates to:
  /// **'You are chatting with {handle}'**
  String chattingWith(String handle);

  /// Fallback handle when the peer is unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownPeerHandle;

  /// Chat screen tab: messages
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messagesTab;

  /// Chat screen tab: disputes
  ///
  /// In en, this message translates to:
  /// **'Disputes'**
  String get disputesTab;

  /// Title of the trade information panel
  ///
  /// In en, this message translates to:
  /// **'Trade Information'**
  String get tradeInformationTitle;

  /// Dispute info card: label over the order ID
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get orderIdLabel;

  /// Label for the fiat amount field
  ///
  /// In en, this message translates to:
  /// **'Fiat Amount'**
  String get fiatAmountLabel;

  /// Label for the sats amount field
  ///
  /// In en, this message translates to:
  /// **'Sats Amount'**
  String get satsAmountLabel;

  /// User information panel: the counterparty shared no reputation for this order (full privacy) or it has not arrived yet
  ///
  /// In en, this message translates to:
  /// **'This user\'s reputation is not available'**
  String get peerReputationUnavailable;

  /// Label for the status field
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// Label for the payment method field
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethodLabel;

  /// Label for the created date field
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get createdLabel;

  /// Title of the user information panel
  ///
  /// In en, this message translates to:
  /// **'User Information'**
  String get userInformationTitle;

  /// File type chip: video
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get fileTypeVideo;

  /// File type chip: image
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get fileTypeImage;

  /// File type chip: archive
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get fileTypeArchive;

  /// File type chip: generic file
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get fileTypeFile;

  /// Trade state header amount when buying
  ///
  /// In en, this message translates to:
  /// **'Buying {sats} sats'**
  String buyingSatsAmount(String sats);

  /// Trade state header amount when selling
  ///
  /// In en, this message translates to:
  /// **'Selling {sats} sats'**
  String sellingSatsAmount(String sats);

  /// Link in the trade state header to view the order
  ///
  /// In en, this message translates to:
  /// **'View order'**
  String get viewOrderLink;

  /// Countdown label showing remaining time
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String timeLeftLabel(String time);

  /// Add-invoice screen: the daemon answered NotAllowedByStatus — the order moved on (usually an earlier submission was accepted) and the app is re-reading its state
  ///
  /// In en, this message translates to:
  /// **'This order is no longer waiting for an invoice. Updating its status…'**
  String get invoiceNoLongerExpected;

  /// Add-invoice screen, on a replacement payout (order settled-hold-invoice): the node refused the new invoice because it is still paying the previous one (NotAllowedByStatus while a payout is in flight). Shown whether the refusal came within the wait or after it (#941)
  ///
  /// In en, this message translates to:
  /// **'The node is still paying your previous invoice. If that payment fails, it will ask you for a new one.'**
  String get invoicePayoutInFlight;

  /// Add-invoice screen: the invoice or lightning address was sent but the node has not answered within the wait (Rust marker InvoiceAwaitingDaemon). Not an error: a late answer still moves the trade on (#615)
  ///
  /// In en, this message translates to:
  /// **'Sent. The node hasn\'t answered yet — you\'ll be taken to the trade as soon as it does.'**
  String get invoiceAwaitingNode;

  /// Add-invoice screen: invoiceAwaitingNode once a further minute passes with no answer. A late rejection is only logged, so the buyer is invited to send the invoice again (#615)
  ///
  /// In en, this message translates to:
  /// **'Still no answer from the node. If the trade doesn\'t move on, send it again.'**
  String get invoiceAwaitingNodeLong;

  /// Add-invoice screen: a second submission was refused because an earlier one for the same trade is still waiting for the daemon's reply (Rust marker InvoiceSubmitInFlight)
  ///
  /// In en, this message translates to:
  /// **'An invoice for this order is already being sent. Wait for the reply.'**
  String get invoiceSubmitInFlight;

  /// Snackbar when submitting an LN address before the sats amount is known
  ///
  /// In en, this message translates to:
  /// **'Waiting for trade amount — please try again shortly.'**
  String get waitingForTradeAmount;

  /// Loading text while resolving the trade amount
  ///
  /// In en, this message translates to:
  /// **'Fetching trade amount…'**
  String get fetchingTradeAmount;

  /// Button to switch to manual invoice entry
  ///
  /// In en, this message translates to:
  /// **'Enter invoice manually'**
  String get enterInvoiceManually;

  /// Answer of the range amount dialog, opened from the take-order button. Same wording as takeOrderButton (DS-CMP-26).
  ///
  /// In en, this message translates to:
  /// **'Take order'**
  String get rangeAmountTakeAction;

  /// Shown when a fixed-sats order amount is outside the node min/max order amount
  ///
  /// In en, this message translates to:
  /// **'Amount must be between {min} and {max} sats for this Mostro node'**
  String orderAmountOutOfRange(int min, int max);

  /// Shown in place of the order preview, with Publish disabled, when the active Mostro node does not list the selected currency in fiat_currencies_accepted and the user already picked that currency or entered an amount or payment methods
  ///
  /// In en, this message translates to:
  /// **'This Mostro node does not accept {currency}. Pick another currency'**
  String orderCurrencyNotAccepted(String currency);

  /// Shown when a market-price order amount converts outside the node min/max order amount, with the range expressed in the user's fiat currency
  ///
  /// In en, this message translates to:
  /// **'Amount must be between {min} and {max} {currency} for this Mostro node'**
  String orderAmountOutOfRangeFiat(int min, int max, String currency);

  /// Price type value: market
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get priceTypeMarket;

  /// Price type value: fixed
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get priceTypeFixed;

  /// Tooltip for the price type info button
  ///
  /// In en, this message translates to:
  /// **'Price type info'**
  String get priceTypeInfoTooltip;

  /// Label of the premium slider section
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumSectionLabel;

  /// Explains why the fixed-price toggle is disabled while a range order is being created
  ///
  /// In en, this message translates to:
  /// **'Fixed price isn\'t available for range orders. Turn off the range to use a fixed price.'**
  String get fixedPriceRangeNotAvailable;

  /// Title of the price types info dialog
  ///
  /// In en, this message translates to:
  /// **'Price Types'**
  String get priceTypesDialogTitle;

  /// Body of the price types info dialog
  ///
  /// In en, this message translates to:
  /// **'Market Price: Your order follows the market rate, with the premium or discount you set.\n\nFixed Price: You set the exact sats amount; it does not follow the market.'**
  String get priceTypesDialogContent;

  /// Create-order screen title (sentence case, not caps)
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get newOrderTitle;

  /// Amount card title when selling: its field is the currency amount the seller receives
  ///
  /// In en, this message translates to:
  /// **'How much you receive'**
  String get amountSectionSell;

  /// Amount card title when buying: its field is the currency amount the buyer pays
  ///
  /// In en, this message translates to:
  /// **'How much you pay'**
  String get amountSectionBuy;

  /// Segment: one fiat amount
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get amountModeSingle;

  /// Segment: min/max fiat range
  ///
  /// In en, this message translates to:
  /// **'Range'**
  String get amountModeRange;

  /// Label of the range minimum field (rendered uppercase)
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get amountMinLabel;

  /// Label of the range maximum field (rendered uppercase)
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get amountMaxLabel;

  /// Counter in the payment-methods card header. Says "selected" (glossary, DS-L10N-4); the key name predates the glossary
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{none selected} =1{1 selected} other{{count} selected}}'**
  String paymentMethodsChosenCount(int count);

  /// Chip that opens the payment-method picker; also the button that turns the custom text into a chip
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get paymentMethodAdd;

  /// Search field hint on the payment-method picker screen
  ///
  /// In en, this message translates to:
  /// **'Search methods'**
  String get paymentMethodSearchHint;

  /// Heading of the free-text method field on the picker screen
  ///
  /// In en, this message translates to:
  /// **'Custom payment method'**
  String get customPaymentMethodLabel;

  /// Price card title
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceSectionTitle;

  /// Slider caption: selling with a positive premium
  ///
  /// In en, this message translates to:
  /// **'You sell {premium}% above market price'**
  String premiumSellAbove(String premium);

  /// Slider caption: selling with a negative premium
  ///
  /// In en, this message translates to:
  /// **'You sell {premium}% below market'**
  String premiumSellBelow(String premium);

  /// Slider caption: buying with a negative premium
  ///
  /// In en, this message translates to:
  /// **'You pay {premium}% less than market'**
  String premiumBuyBelow(String premium);

  /// Slider caption: buying with a positive premium
  ///
  /// In en, this message translates to:
  /// **'You pay {premium}% more'**
  String premiumBuyAbove(String premium);

  /// Slider caption at 0% premium
  ///
  /// In en, this message translates to:
  /// **'Exact market price'**
  String get premiumExactMarket;

  /// Note under the fixed sats field
  ///
  /// In en, this message translates to:
  /// **'At a fixed price the order does not follow the market: the sats amount stays exactly as you write it.'**
  String get fixedPriceNote;

  /// Label of the fixed sats field when selling: the sats the order sells
  ///
  /// In en, this message translates to:
  /// **'Sats you sell'**
  String get fixedSatsLabelSell;

  /// Label of the fixed sats field when buying: the sats the order buys
  ///
  /// In en, this message translates to:
  /// **'Sats you buy'**
  String get fixedSatsLabelBuy;

  /// Preview line while no amount has been entered
  ///
  /// In en, this message translates to:
  /// **'Write an amount and you\'ll see here how the order looks.'**
  String get previewHintNoAmount;

  /// Preview: market sell with premium. active is the optional expiry suffix
  ///
  /// In en, this message translates to:
  /// **'You sell BTC for {amount} at market price {premium}{active}'**
  String previewSellMarket(String amount, String premium, String active);

  /// Preview: market sell at 0% premium
  ///
  /// In en, this message translates to:
  /// **'You sell BTC for {amount} at market price{active}'**
  String previewSellMarketExact(String amount, String active);

  /// Preview: market buy with premium
  ///
  /// In en, this message translates to:
  /// **'You buy BTC for {amount} at market price {premium}{active}'**
  String previewBuyMarket(String amount, String premium, String active);

  /// Preview: market buy at 0% premium
  ///
  /// In en, this message translates to:
  /// **'You buy BTC for {amount} at market price{active}'**
  String previewBuyMarketExact(String amount, String active);

  /// Preview: fixed-price sell. sats already carries the unit
  ///
  /// In en, this message translates to:
  /// **'You sell {sats} for {amount} at a fixed price{active}'**
  String previewSellFixed(String sats, String amount, String active);

  /// Preview: fixed-price buy
  ///
  /// In en, this message translates to:
  /// **'You buy {sats} for {amount} at a fixed price{active}'**
  String previewBuyFixed(String sats, String amount, String active);

  /// Expiry suffix appended to the preview; hours already carries the unit (24 h)
  ///
  /// In en, this message translates to:
  /// **' · active {hours}'**
  String previewActiveSuffix(String hours);

  /// Primary action of the create-order screen
  ///
  /// In en, this message translates to:
  /// **'Publish order'**
  String get publishOrder;

  /// Accessibility label of the × on a selected payment-method chip
  ///
  /// In en, this message translates to:
  /// **'Remove {method}'**
  String removePaymentMethod(String method);

  /// Unit suffix of the fixed sats field
  ///
  /// In en, this message translates to:
  /// **'sats'**
  String get satsUnitLabel;

  /// A sats figure; amount is already grouped for the locale
  ///
  /// In en, this message translates to:
  /// **'{amount} sats'**
  String satsAmount(String amount);

  /// Order expiry in hours, as shown in the preview
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String durationHours(int hours);

  /// Label of the payment methods section
  ///
  /// In en, this message translates to:
  /// **'Payment methods'**
  String get paymentMethodsLabel;

  /// Hint for the custom payment method input
  ///
  /// In en, this message translates to:
  /// **'Custom payment method…'**
  String get customPaymentMethodHint;

  /// Validation error when the amount is out of range
  ///
  /// In en, this message translates to:
  /// **'Amount must be between {min} and {max}'**
  String amountRangeError(String min, String max);

  /// Title of the range amount dialog
  ///
  /// In en, this message translates to:
  /// **'Enter Amount'**
  String get enterAmountTitle;

  /// Range bounds label in the amount dialog
  ///
  /// In en, this message translates to:
  /// **'Min: {min} – Max: {max} {currency}'**
  String minMaxRangeLabel(String min, String max, String currency);

  /// Snackbar shown when submitting a rating fails
  ///
  /// In en, this message translates to:
  /// **'Rating failed. Please try again.'**
  String get ratingFailed;

  /// Uppercase submit button on the rate screen
  ///
  /// In en, this message translates to:
  /// **'SUBMIT'**
  String get submitUppercaseButton;

  /// Tooltip for a star in the rating selector
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Select 1 star} other{Select {count} stars}}'**
  String selectStarTooltip(int count);

  /// App bar title of the dispute chat screen once the dispute is found (v1's title)
  ///
  /// In en, this message translates to:
  /// **'Dispute Details'**
  String get disputeDetailsTitle;

  /// Dispute info card: label over the dispute ID
  ///
  /// In en, this message translates to:
  /// **'Dispute ID'**
  String get disputeIdLabel;

  /// Label showing the dispute reason
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String disputeReasonLabel(String reason);

  /// Sender label for a person solving the dispute (not the Serbero assistant)
  ///
  /// In en, this message translates to:
  /// **'Resolver'**
  String get solverLabel;

  /// Sender label for Serbero, the node's automated dispute assistant; a product name, not translated
  ///
  /// In en, this message translates to:
  /// **'Serbero'**
  String get serberoLabel;

  /// Banner shown when Serbero, the automated assistant, took the dispute but no messages exist yet
  ///
  /// In en, this message translates to:
  /// **'Serbero, an automated assistant, is helping with your dispute. It will ask you a few questions here and hand the case to a person if needed.'**
  String get disputeSerberoAssigned;

  /// System line in the dispute chat where a person took the dispute over from Serbero
  ///
  /// In en, this message translates to:
  /// **'A dispute resolver has taken over your dispute.'**
  String get disputeSolverTookOver;

  /// App bar title of the dispute chat screen
  ///
  /// In en, this message translates to:
  /// **'Dispute'**
  String get disputeScreenTitle;

  /// Title of the order filter dialog
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersDialogTitle;

  /// Button that resets all filters
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetButton;

  /// Section label for the currency filter
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyLabel;

  /// Section label for the rating filter
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get ratingLabel;

  /// Button that applies the filters and closes the dialog
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyButton;

  /// Accessibility label for a reactive button in the success state
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get successLabel;

  /// Button that copies the Lightning invoice
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyButton;

  /// Button that shares the Lightning invoice
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareButton;

  /// Prompt above a Lightning address confirmation
  ///
  /// In en, this message translates to:
  /// **'Send {sats} sats to:'**
  String sendSatsToAddress(String sats);

  /// Button that returns to edit the Lightning address
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeButton;

  /// Snackbar shown when a notification has no linked detail to open
  ///
  /// In en, this message translates to:
  /// **'Unable to open notification details.'**
  String get unableToOpenNotification;

  /// Order-book reason badge: best premium
  ///
  /// In en, this message translates to:
  /// **'Best premium'**
  String get reasonBestPremium;

  /// Order-book reason badge: most reputable
  ///
  /// In en, this message translates to:
  /// **'Most reputable'**
  String get reasonMostReputable;

  /// Caption under an order-book card amount
  ///
  /// In en, this message translates to:
  /// **'Market price'**
  String get marketPriceCaption;

  /// Sort caption on the order-book filter row; must describe the ordering actually applied (newest first)
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortNewest;

  /// Number of orders listed on the order-book filter row
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order} other{{count} orders}}'**
  String ordersCount(int count);

  /// Order-book sort option: the premium that favours the taker most first (lowest when buying BTC, highest when selling)
  ///
  /// In en, this message translates to:
  /// **'Best premium'**
  String get sortBestPremium;

  /// Order-book sort option: highest maker rating first, then most trades
  ///
  /// In en, this message translates to:
  /// **'Best reputation'**
  String get sortBestReputation;

  /// Title of the order-book sort picker
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortSheetTitle;

  /// Small caption under the premium percentage on an order-book card
  ///
  /// In en, this message translates to:
  /// **'premium'**
  String get orderCardPremiumCaption;

  /// Small caption under the price per BTC of a fixed-sats order on an order-book card, where a market-price order shows its premium
  ///
  /// In en, this message translates to:
  /// **'price'**
  String get orderCardPriceCaption;

  /// Caption under a fixed-sats order amount. {sats} is the already formatted figure with its unit (satsAmount); place it wherever the language needs it
  ///
  /// In en, this message translates to:
  /// **'Fixed amount · for {sats}'**
  String orderFixedAmount(String sats);

  /// Replaces the rating on an order-book card when the maker has no trades yet
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get reputationNew;

  /// Bottom navigation label for the order book tab (short)
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get bottomNavBook;

  /// Bottom navigation label for the my-trades tab (short)
  ///
  /// In en, this message translates to:
  /// **'Trades'**
  String get bottomNavTrades;

  /// Hint under the Buy/Sell buttons of the open create-order button
  ///
  /// In en, this message translates to:
  /// **'Tap outside to close'**
  String get fabDismissHint;

  /// Accessibility label of the round create-order button
  ///
  /// In en, this message translates to:
  /// **'Create order'**
  String get addOrderFabLabel;

  /// Order-book empty state line when no filter is active
  ///
  /// In en, this message translates to:
  /// **'New orders appear here as soon as they are published.'**
  String get ordersEmptyHint;

  /// Order-book empty state line when filters hide every order
  ///
  /// In en, this message translates to:
  /// **'No orders match your filters.'**
  String get ordersEmptyFilteredHint;

  /// Order-book empty state action that resets every filter
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFiltersButton;

  /// Notification group action to collapse earlier events
  ///
  /// In en, this message translates to:
  /// **'Hide earlier events'**
  String get hideEarlierEvents;

  /// Notification group action to expand earlier events
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{View 1 earlier event} other{View {count} earlier events}}'**
  String viewEarlierEvents(int count);

  /// Notification group footer link to the trade
  ///
  /// In en, this message translates to:
  /// **'Go to trade'**
  String get goToTrade;

  /// Word 'Dispute' used in a notification group title
  ///
  /// In en, this message translates to:
  /// **'Dispute'**
  String get disputeWord;

  /// Word 'Trade' used in a notification group title
  ///
  /// In en, this message translates to:
  /// **'Trade'**
  String get tradeWord;

  /// Notifications screen: header of the notices below the pinned needs-your-action section (issue #610)
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get notifSectionRecent;

  /// Snack bar after swiping a notification card away; count is how many notices the card held (issue #610)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Notification deleted} other{{count} notifications deleted}}'**
  String notificationDeletedSnack(int count);

  /// Snack bar action that brings back the notification card just swiped away
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get notificationDeletedUndo;

  /// NWC pay button label while paying
  ///
  /// In en, this message translates to:
  /// **'Paying…'**
  String get payingStatus;

  /// NWC pay button label
  ///
  /// In en, this message translates to:
  /// **'Pay with Wallet'**
  String get payWithWalletButton;

  /// Notice above the manual QR after the connected wallet answered INSUFFICIENT_BALANCE (#955)
  ///
  /// In en, this message translates to:
  /// **'Your wallet could not pay: not enough balance. Pay this invoice from another wallet or cancel the trade.'**
  String get nwcPayFailedInsufficientBalance;

  /// Notice above the manual QR after the connected wallet answered QUOTA_EXCEEDED (#955)
  ///
  /// In en, this message translates to:
  /// **'Your wallet could not pay: its spending limit for this connection is used up. Pay this invoice from another wallet or cancel the trade.'**
  String get nwcPayFailedQuotaExceeded;

  /// Notice above the manual QR after the connected wallet answered RESTRICTED (#955)
  ///
  /// In en, this message translates to:
  /// **'Your wallet refused this payment: the connection is not allowed to make it. Pay this invoice from another wallet or cancel the trade.'**
  String get nwcPayFailedRestricted;

  /// Notice above the manual QR after the connected wallet answered PAYMENT_FAILED (#955)
  ///
  /// In en, this message translates to:
  /// **'Your wallet tried to pay but the payment failed. Pay this invoice from another wallet or cancel the trade.'**
  String get nwcPayFailedPaymentFailed;

  /// Notice above the manual QR after the connected wallet did not answer in time (#955). It may still pay, so the seller is told to check it first.
  ///
  /// In en, this message translates to:
  /// **'Your wallet did not answer in time. Check the payment there before paying this invoice from another wallet, or cancel the trade.'**
  String get nwcPayFailedTimeout;

  /// Notice above the manual QR after the connected wallet failed for any other reason, including an answer that does not say whether it paid; it must not claim the payment did not happen (#955)
  ///
  /// In en, this message translates to:
  /// **'Your wallet did not confirm this payment. Check it there before paying this invoice from another wallet, or cancel the trade.'**
  String get nwcPayFailedOther;

  /// Status while auto-generating a Lightning invoice via NWC
  ///
  /// In en, this message translates to:
  /// **'Generating invoice via NWC…'**
  String get generatingInvoiceNwc;

  /// Error when NWC invoice auto-generation fails
  ///
  /// In en, this message translates to:
  /// **'Unable to generate invoice automatically'**
  String get unableToGenerateInvoice;

  /// Accessibility label for the peer avatar icon
  ///
  /// In en, this message translates to:
  /// **'Avatar icon'**
  String get avatarIconLabel;

  /// Dispute list-item summary: resolved in the buyer's favour
  ///
  /// In en, this message translates to:
  /// **'Dispute resolved in the buyer\'s favour'**
  String get disputeDescResolvedBuyerFavour;

  /// Dispute list-item summary: resolved in the viewing user's favour
  ///
  /// In en, this message translates to:
  /// **'Dispute resolved in your favour'**
  String get disputeDescResolvedYourFavour;

  /// Dispute list-item summary: resolved in the seller's favour
  ///
  /// In en, this message translates to:
  /// **'Dispute resolved in the seller\'s favour'**
  String get disputeDescResolvedSellerFavour;

  /// Dispute list-item summary: order cancelled cooperatively
  ///
  /// In en, this message translates to:
  /// **'Order cancelled cooperatively'**
  String get disputeDescCooperativeCancel;

  /// Dispute list-item summary: generic resolved outcome
  ///
  /// In en, this message translates to:
  /// **'Dispute resolved'**
  String get disputeDescResolved;

  /// Dispute list-item summary: the viewing user opened the dispute
  ///
  /// In en, this message translates to:
  /// **'You opened this dispute'**
  String get disputeDescYouOpened;

  /// Dispute list-item summary: the counterpart opened the dispute
  ///
  /// In en, this message translates to:
  /// **'Your counterpart opened this dispute'**
  String get disputeDescCounterpartOpened;

  /// Notification bell accessibility label when there are no unread notifications
  ///
  /// In en, this message translates to:
  /// **'Notifications, no unread notifications'**
  String get notificationsBellNoUnread;

  /// Notification bell accessibility label when the backup reminder is active
  ///
  /// In en, this message translates to:
  /// **'Notifications, backup reminder active'**
  String get notificationsBellBackupActive;

  /// Notification bell accessibility label with the unread count
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Notifications, 1 unread} other{Notifications, {count} unread}}'**
  String notificationsBellUnread(int count);

  /// Drawer menu item badge accessibility hint with the number of new items
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new} other{{count} new}}'**
  String drawerBadgeNewCount(int count);

  /// Bond-slashed dialog button: opens the About screen with the node's bond policy
  ///
  /// In en, this message translates to:
  /// **'View policy'**
  String get bondSlashedViewPolicy;

  /// Bond-slashed dialog button: opens the trade
  ///
  /// In en, this message translates to:
  /// **'View trade'**
  String get bondSlashedViewTrade;

  /// Trade detail durable notice after a dispute-cause slash; sats formatted
  ///
  /// In en, this message translates to:
  /// **'Your {sats}-sat deposit was forfeited in this dispute.'**
  String bondSlashedTradeNoticeDispute(String sats);

  /// Trade detail durable notice after a timeout slash; sats formatted
  ///
  /// In en, this message translates to:
  /// **'Your {sats}-sat deposit was forfeited after a step timed out.'**
  String bondSlashedTradeNoticeTimeout(String sats);

  /// Title of the notification shown when the user's anti-abuse bond is slashed
  ///
  /// In en, this message translates to:
  /// **'Deposit forfeited'**
  String get bondSlashedTitle;

  /// Bond-slashed notification body when the slash was caused by a waiting-state timeout
  ///
  /// In en, this message translates to:
  /// **'Your {amount}-sat deposit for order {orderId} was forfeited after a step timed out. Your order status is unchanged.'**
  String bondSlashedMessageTimeout(String amount, String orderId);

  /// Bond-slashed notification body when the slash was caused by a dispute resolution
  ///
  /// In en, this message translates to:
  /// **'Your {amount}-sat deposit for order {orderId} was forfeited when the dispute was resolved. Your order status is unchanged.'**
  String bondSlashedMessageDispute(String amount, String orderId);

  /// Bond-slashed detail value: the slash cause was a waiting-state timeout
  ///
  /// In en, this message translates to:
  /// **'A step timed out'**
  String get bondSlashedCauseTimeout;

  /// Bond-slashed detail value: the slash cause was a dispute resolution
  ///
  /// In en, this message translates to:
  /// **'Dispute resolution'**
  String get bondSlashedCauseDispute;

  /// Bond-slashed detail label for the order id
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get bondSlashedDetailOrder;

  /// Bond-slashed detail label for the slashed bond amount
  ///
  /// In en, this message translates to:
  /// **'Deposit amount'**
  String get bondSlashedDetailAmount;

  /// Bond-slashed detail label for the slash cause
  ///
  /// In en, this message translates to:
  /// **'Cause'**
  String get bondSlashedDetailCause;

  /// Bond-slashed detail label for the fiat amount and currency
  ///
  /// In en, this message translates to:
  /// **'Fiat'**
  String get bondSlashedDetailFiat;

  /// Bond-slashed detail label for the payment method
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get bondSlashedDetailPaymentMethod;

  /// About screen — a pluralized day count
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} day} other{{count} days}}'**
  String aboutDaysValue(int count);

  /// About screen — section header shown when the node settles trades with Cashu ecash instead of Lightning
  ///
  /// In en, this message translates to:
  /// **'Cashu escrow'**
  String get aboutCashuEscrowSection;

  /// About screen — Cashu mint URL row label
  ///
  /// In en, this message translates to:
  /// **'Mint'**
  String get aboutCashuMintUrlLabel;

  /// About screen — Cashu escrow locktime row label
  ///
  /// In en, this message translates to:
  /// **'Escrow locktime'**
  String get aboutCashuLocktimeLabel;

  /// About screen — Cashu settlement margin row label
  ///
  /// In en, this message translates to:
  /// **'Settlement margin'**
  String get aboutCashuSettlementMarginLabel;

  /// Name of the Lightning settlement backend
  ///
  /// In en, this message translates to:
  /// **'Lightning'**
  String get escrowModeLightning;

  /// Name of the Cashu ecash settlement backend
  ///
  /// In en, this message translates to:
  /// **'Cashu'**
  String get escrowModeCashu;

  /// Shown when the node publishes no settlement backend, which is not the same as knowing it uses Lightning
  ///
  /// In en, this message translates to:
  /// **'Not advertised'**
  String get escrowModeUnknown;

  /// Settings — title of the debug-only card that forces the escrow backend
  ///
  /// In en, this message translates to:
  /// **'Escrow backend (developer)'**
  String get settingsEscrowOverrideTitle;

  /// Settings — subtitle of the debug-only escrow backend override card
  ///
  /// In en, this message translates to:
  /// **'Test Cashu against a node that does not advertise it yet. Debug builds only.'**
  String get settingsEscrowOverrideSubtitle;

  /// Settings — switch that makes the app treat the node as running Cashu regardless of what it advertises
  ///
  /// In en, this message translates to:
  /// **'Force Cashu escrow'**
  String get settingsForceCashuLabel;

  /// Settings — text field for a mint URL to use instead of the node's
  ///
  /// In en, this message translates to:
  /// **'Mint URL override'**
  String get settingsCashuMintOverrideLabel;

  /// Settings — button that saves the mint URL override
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get settingsCashuMintOverrideApply;

  /// Settings — error shown when the entered mint URL is rejected
  ///
  /// In en, this message translates to:
  /// **'That is not a valid mint URL. Use http or https with a host.'**
  String get settingsCashuMintOverrideInvalid;

  /// Settings — the backend the app is actually acting on, overrides included
  ///
  /// In en, this message translates to:
  /// **'Effective backend: {mode}'**
  String settingsEscrowEffectiveMode(String mode);

  /// Settings — the mint the app is actually acting on, overrides included
  ///
  /// In en, this message translates to:
  /// **'Effective mint: {mint}'**
  String settingsEscrowEffectiveMint(String mint);

  /// Settings — warning shown when Cashu mode is on but no mint is available, so no Cashu path can run
  ///
  /// In en, this message translates to:
  /// **'Cashu cannot run without a mint — set one below.'**
  String get settingsEscrowCashuUnavailable;

  /// Status label while the seller has released the sats and the Lightning payment to the buyer is still on its way: on the user's own order and as an option of the My Trades status filter
  ///
  /// In en, this message translates to:
  /// **'Payout pending'**
  String get tradeStatusPayoutPending;

  /// Buyer's trade screen headline once the seller has released the sats and the payout is pending, in the second person. True whether Mostro is paying or, after a restore, waiting for a new invoice for a payout it gave up on (the seller never sees this state)
  ///
  /// In en, this message translates to:
  /// **'Waiting for your sats'**
  String get tradeHeadlinePayoutPending;

  /// Buyer's trade screen text under the headline in the same state: the seller released the sats, Mostro sends them, and a failed payment can be replaced through the screen's Add Lightning invoice action. Promises no rating: privacy mode has none
  ///
  /// In en, this message translates to:
  /// **'The seller released your sats and Mostro sends them to you. If the payment fails, you can add a new Lightning invoice.'**
  String get tradeInstructionPayoutPending;

  /// App bar title of the trade screen
  ///
  /// In en, this message translates to:
  /// **'Your trade'**
  String get tradeScreenTitle;

  /// Status chip while the user waits on the counterpart (uppercase)
  ///
  /// In en, this message translates to:
  /// **'WAITING'**
  String get tradeChipWaiting;

  /// Status chip of an active trade while the counterpart acts (uppercase)
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get tradeChipActive;

  /// Status chip when the user has something to do (uppercase)
  ///
  /// In en, this message translates to:
  /// **'YOUR TURN'**
  String get tradeChipYourTurn;

  /// Status chip of a disputed trade (uppercase)
  ///
  /// In en, this message translates to:
  /// **'DISPUTE'**
  String get tradeChipDispute;

  /// Line shown in place of the chat card until the trade is active
  ///
  /// In en, this message translates to:
  /// **'No chat yet: until the trade is active, neither party knows who the other is.'**
  String get tradeChatLockedNote;

  /// Second line of the trade screen's chat card under the role title
  ///
  /// In en, this message translates to:
  /// **'End-to-end encrypted'**
  String get tradeChatEncrypted;

  /// Subtitle of the trade screen's chat card once the conversation has ended (trade cancelled, or completed more than an hour ago); tapping opens the conversation read-only
  ///
  /// In en, this message translates to:
  /// **'Conversation closed · view messages'**
  String get tradeChatClosed;

  /// Title of the trade screen's chat card when the counterpart is the buyer (the user sells)
  ///
  /// In en, this message translates to:
  /// **'Chat with the buyer'**
  String get tradeChatWithBuyer;

  /// Title of the trade screen's chat card when the counterpart is the seller (the user buys)
  ///
  /// In en, this message translates to:
  /// **'Chat with the seller'**
  String get tradeChatWithSeller;

  /// Title of the trade screen's chat card while the counterpart's role is not known yet
  ///
  /// In en, this message translates to:
  /// **'Chat with your counterpart'**
  String get tradeChatWithCounterpart;

  /// Second line of the trade screen's chat card while it has unread messages; count is the number of unread messages
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new message} other{{count} new messages}}'**
  String tradeChatNewMessages(int count);

  /// Trailing action label of the trade screen's chat card; tapping the card opens the conversation
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get tradeChatOpen;

  /// Screen-reader announcement when the trade screen's chat card turns closed while the user is on it (the completed trade's hour ran out); the messages stay readable
  ///
  /// In en, this message translates to:
  /// **'The conversation is closed. You can still read its messages'**
  String get tradeChatClosedAnnouncement;

  /// Step body for the buyer while the seller pays the hold invoice
  ///
  /// In en, this message translates to:
  /// **'The seller is locking the sats. Once they are locked, it\'s your turn to pay.'**
  String get tradeBodyWaitingPaymentBuyer;

  /// Step body for the seller of an active trade; {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'Share your {method} details in the chat above.'**
  String tradeBodyActiveSeller(String method);

  /// Step body for the buyer of an active trade; {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'Via {method}, with the details they shared in the chat. Once you\'ve sent it, mark it below.'**
  String tradeBodyActiveBuyer(String method);

  /// Step body for the seller once the buyer marked the fiat as sent; {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'The buyer marked the payment as sent. Check your {method} account before releasing.'**
  String tradeBodyFiatSentSeller(String method);

  /// Step body for the buyer of an active stablecoin trade: send on the network the payment method names, then paste the transaction ID in the chat (app#884); {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'Send it on {method}, to the address they shared in the chat: on another network it can be lost. Then paste the transaction ID in the chat (it is your proof in a dispute) and mark it below.'**
  String tradeBodyActiveBuyerStablecoin(String method);

  /// Step body for the seller of an active stablecoin trade: share the receiving address (app#884); {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'Share your {method} address in the chat above.'**
  String tradeBodyActiveSellerStablecoin(String method);

  /// Step body for the seller of a stablecoin trade once the buyer marked the payment as sent: check the transfer by its transaction ID (app#884); {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'The buyer marked the payment as sent. Before releasing, check that it reached your {method} address, with the transaction ID from the chat.'**
  String tradeBodyFiatSentSellerStablecoin(String method);

  /// Step body for the buyer of an active trade in bitcoin on another network (BTC on-chain or RBTC): pay a fee high enough to confirm well before the escrow deadline, worded for any chain, then paste the transaction ID (app#907); {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'Send it on {method}, to the address they shared in the chat, with a fee high enough to confirm soon: the seller releases only once it has confirmed. Then paste the transaction ID in the chat (it is your proof in a dispute) and mark it below.'**
  String tradeBodyActiveBuyerBtcPegged(String method);

  /// Step body for the buyer of an active L-BTC trade: Liquid transactions are confidential, so share the unblinded link that shows the amount (app#907); {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'Send it on {method}, to the address they shared in the chat. Then paste the unblinded transaction link in the chat: Liquid hides the amount, and the link shows it to the seller and, in a dispute, to the solver. Mark it below.'**
  String tradeBodyActiveBuyerLiquid(String method);

  /// Step body for the seller of a trade in bitcoin on another network once the buyer marked it sent: release only after the transfer confirms (app#907); {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'The buyer marked the payment as sent. Release only once it has confirmed on {method}: check it with the transaction ID from the chat.'**
  String tradeBodyFiatSentSellerBtcPegged(String method);

  /// Step body for the seller of an L-BTC trade once the buyer marked it sent: release only after it confirms, checking the amount with the unblinded link (app#907); {method} is the payment method
  ///
  /// In en, this message translates to:
  /// **'The buyer marked the payment as sent. Release only once it has confirmed on {method}: check the amount with the unblinded link from the chat.'**
  String tradeBodyFiatSentSellerLiquid(String method);

  /// Warning inside the step block before releasing
  ///
  /// In en, this message translates to:
  /// **'Releasing the sats cannot be undone.'**
  String get tradeReleaseIrreversible;

  /// Countdown label when the user must act
  ///
  /// In en, this message translates to:
  /// **'You have'**
  String get tradeTimerYouHave;

  /// Countdown label when the counterpart must act
  ///
  /// In en, this message translates to:
  /// **'They have'**
  String get tradeTimerTheyHave;

  /// Countdown label of a pending order's time in the book
  ///
  /// In en, this message translates to:
  /// **'Time left'**
  String get tradeTimerOrderHas;

  /// Counterpart role on the reputation row
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get tradeRoleBuyer;

  /// Counterpart role on the reputation row
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get tradeRoleSeller;

  /// Primary action of the buyer once the fiat is sent
  ///
  /// In en, this message translates to:
  /// **'I\'ve sent the payment'**
  String get tradeFiatSentAction;

  /// Closes the trade screen
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get tradeCloseAction;

  /// Submits the counterpart rating from the completed card
  ///
  /// In en, this message translates to:
  /// **'Send rating'**
  String get tradeSendRatingAction;

  /// Title of the completed card
  ///
  /// In en, this message translates to:
  /// **'Trade completed'**
  String get tradeCompletedTitle;

  /// Rating row of the completed card; {alias} is the counterpart, {score} 1–5
  ///
  /// In en, this message translates to:
  /// **'You rated {alias} with {score}'**
  String tradeRatedCounterpart(String alias, String score);

  /// Label before the shortened order id
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get tradeIdLabel;

  /// Creation time of an order created today; {time} is HH:mm
  ///
  /// In en, this message translates to:
  /// **'created today {time}'**
  String tradeCreatedTodayLabel(String time);

  /// Title of the release confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'Release the sats?'**
  String get releaseSheetTitle;

  /// Body of the release confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Only release once the money is in your account.'**
  String get releaseSheetBody;

  /// Confirms the release from the sheet
  ///
  /// In en, this message translates to:
  /// **'Yes, release'**
  String get releaseSheetConfirm;

  /// Dismisses the release sheet
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get releaseSheetBack;

  /// Uppercase side chip on the maker's own sell order (order detail 6a)
  ///
  /// In en, this message translates to:
  /// **'Selling BTC'**
  String get orderSideChipSell;

  /// Uppercase side chip on the maker's own buy order (order detail 6a)
  ///
  /// In en, this message translates to:
  /// **'Buying BTC'**
  String get orderSideChipBuy;

  /// Price line under the amount on the maker's own order; {premium} is the signed percent, e.g. +2.0%
  ///
  /// In en, this message translates to:
  /// **'Market price · {premium} premium'**
  String orderDetailMarketPremium(String premium);

  /// Note under the waiting-for-taker status; {ago} is a relative time such as '3m ago'
  ///
  /// In en, this message translates to:
  /// **'Published {ago}. We\'ll let you know as soon as someone takes it: you can close this screen.'**
  String myOrderWaitingNote(String ago);

  /// Status of the maker's own order once taken, while the buyer's invoice is pending
  ///
  /// In en, this message translates to:
  /// **'Taken · waiting for invoice'**
  String get orderStatusTakenWaitingInvoice;

  /// Status of the maker's own order once taken, while the seller's hold invoice is pending
  ///
  /// In en, this message translates to:
  /// **'Taken · waiting for payment'**
  String get orderStatusTakenWaitingPayment;

  /// Label of the creation date row on the order detail
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get orderDetailCreatedLabel;

  /// Label of the order id row on the order detail
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get orderDetailIdLabel;

  /// Payment methods row when the order accepts more than two: the first method and how many more
  ///
  /// In en, this message translates to:
  /// **'{first} +{count}'**
  String paymentMethodsMore(String first, int count);

  /// Title of the sheet listing every payment method of an order
  ///
  /// In en, this message translates to:
  /// **'Payment methods'**
  String get paymentMethodsSheetTitle;

  /// Title of the cancel-order confirmation sheet on the maker's own order
  ///
  /// In en, this message translates to:
  /// **'Cancel the order?'**
  String get cancelOrderSheetTitle;

  /// Body of the cancel-order confirmation sheet
  ///
  /// In en, this message translates to:
  /// **'It is removed from the order book and this cannot be undone.'**
  String get cancelOrderSheetBody;

  /// Text action that dismisses the cancel-order sheet without cancelling
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBackButtonLabel;

  /// Label over the fiat amount when the taker buys BTC (take order 7a)
  ///
  /// In en, this message translates to:
  /// **'You pay'**
  String get takeOrderYouPay;

  /// Label of what the taker receives: the fiat amount when selling BTC, the sats when buying
  ///
  /// In en, this message translates to:
  /// **'You receive'**
  String get takeOrderYouReceive;

  /// Label over the sats the taker hands over when selling BTC
  ///
  /// In en, this message translates to:
  /// **'You send'**
  String get takeOrderYouSend;

  /// Sats row of a range order: the estimate for the minimum amount, e.g. 'from ≈ 8,420 sats'
  ///
  /// In en, this message translates to:
  /// **'from {sats}'**
  String takeOrderSatsFrom(String sats);

  /// Footer of the amount card on a market-price order seen by the taker; {premium} is the signed percent
  ///
  /// In en, this message translates to:
  /// **'Market price · {premium} premium. The final figure is set when you take it.'**
  String takeOrderMarketFooter(String premium);

  /// Footer of the amount card on a fixed-sats sell order seen by the taker; {sats} like '8,420 sats'
  ///
  /// In en, this message translates to:
  /// **'Fixed amount · the seller asks for {sats}'**
  String takeOrderFixedFooterSeller(String sats);

  /// Footer of the amount card on a fixed-sats buy order seen by the taker; {sats} like '8,420 sats'
  ///
  /// In en, this message translates to:
  /// **'Fixed amount · the buyer offers {sats}'**
  String takeOrderFixedFooterBuyer(String sats);

  /// Role of the maker on the counterparty card when they sell BTC
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get counterpartySeller;

  /// Role of the maker on the counterparty card when they buy BTC
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get counterpartyBuyer;

  /// Payment-method row label when the taker buys BTC
  ///
  /// In en, this message translates to:
  /// **'You pay with'**
  String get takeOrderPayWithLabel;

  /// Payment-method row label when the taker sells BTC
  ///
  /// In en, this message translates to:
  /// **'You get paid with'**
  String get takeOrderPaidWithLabel;

  /// Label of the relative publication time row on the take-order screen
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get takeOrderPublishedLabel;

  /// Note above 'Take order' when the taker buys BTC
  ///
  /// In en, this message translates to:
  /// **'When you take it, the seller locks the sats in Mostro. You only pay once they are locked.'**
  String get takeOrderNoteBuyer;

  /// Note above 'Take order' when the taker sells BTC
  ///
  /// In en, this message translates to:
  /// **'When you take it, you lock the sats in Mostro. The buyer pays afterwards.'**
  String get takeOrderNoteSeller;

  /// Primary button of the take-order screen
  ///
  /// In en, this message translates to:
  /// **'Take order'**
  String get takeOrderButton;

  /// 'Take order' while the relay answers
  ///
  /// In en, this message translates to:
  /// **'Taking…'**
  String get takeOrderTaking;

  /// 'Take order' once the order was taken by someone else or expired
  ///
  /// In en, this message translates to:
  /// **'No longer available'**
  String get takeOrderUnavailable;

  /// Snackbar when a take fails for a reason the app has no specific message for
  ///
  /// In en, this message translates to:
  /// **'Could not take the order. Please try again.'**
  String get takeOrderFailed;

  /// Value of the take order's countdown row once the order is gone
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get takeOrderClosed;

  /// Easter egg shown when the mascot is tapped on 31 October, the whitepaper's anniversary — and Halloween, which Mostro being a monster makes its own joke
  ///
  /// In en, this message translates to:
  /// **'31 October 2008: nine pages, nobody\'s permission. Happy Halloween.'**
  String get easterEggWhitepaper;

  /// Easter egg shown when the mascot is tapped on 3 January: the headline Satoshi embedded in the genesis block. A quotation from The Times — keep it in English, unchanged, in every locale
  ///
  /// In en, this message translates to:
  /// **'The Times 03/Jan/2009 Chancellor on brink of second bailout for banks'**
  String get easterEggGenesis;

  /// Easter egg shown when the mascot is tapped on 22 May, Bitcoin Pizza Day
  ///
  /// In en, this message translates to:
  /// **'22 May 2010: 10,000 BTC for two pizzas. Hope they were good.'**
  String get easterEggPizzaDay;

  /// Easter egg shown when the mascot is tapped from 15 to 24 December, the run-up to Christmas, when it wears an evergreen tree
  ///
  /// In en, this message translates to:
  /// **'The tree is up and the order book stays open. Christmas is on its way!'**
  String get easterEggAdvent;

  /// Easter egg shown when the mascot is tapped on 25 December, Christmas, when it wears Santa
  ///
  /// In en, this message translates to:
  /// **'Merry Christmas! Peer to peer, from Mostro to you.'**
  String get easterEggChristmas;

  /// Easter egg shown when the mascot is tapped from 26 to 31 December, between Christmas and New Year, when it wears a decorated Christmas tree
  ///
  /// In en, this message translates to:
  /// **'Happy holidays! Between Christmas and New Year, the order book stays open.'**
  String get easterEggChristmastide;

  /// Easter egg shown when the mascot is tapped on 1 January, New Year's Day, when it raises a glass
  ///
  /// In en, this message translates to:
  /// **'Happy New Year! A new year of trading with nobody\'s permission.'**
  String get easterEggNewYear;

  /// Uppercase header of the Application group on settings
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get settingsGroupApp;

  /// Uppercase header of the Payments group on settings
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get settingsGroupPayments;

  /// Uppercase header of the Network group on settings
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get settingsGroupNetwork;

  /// Uppercase header of the Help group on settings
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get settingsGroupHelp;

  /// Settings row label for the default fiat currency
  ///
  /// In en, this message translates to:
  /// **'Fiat currency'**
  String get fiatCurrencySettingTitle;

  /// How many push events are on, on the settings row
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String notificationsEnabledOfTotal(int count, int total);

  /// Settings value when every push event is off
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get notificationsAllOff;

  /// Settings value when no Lightning address is set
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get lightningAddressUnset;

  /// Settings value when no NWC wallet is connected
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get nwcWalletNotConnected;

  /// Settings value: how many enabled relays are connected
  ///
  /// In en, this message translates to:
  /// **'{connected} of {total} connected'**
  String relaysConnectedOfTotal(int connected, int total);

  /// Relay summary card subtitle when enough relays are connected
  ///
  /// In en, this message translates to:
  /// **'You receive orders and messages normally'**
  String get relaysSummaryHealthy;

  /// Relay summary card subtitle with fewer than two relays connected
  ///
  /// In en, this message translates to:
  /// **'You may stop seeing new orders'**
  String get relaysSummaryAtRisk;

  /// Per-relay status label, connected
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get relayStatusConnected;

  /// Per-relay status label, not connected
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get relayStatusOffline;

  /// Dashed full-width button that opens the add-relay dialog
  ///
  /// In en, this message translates to:
  /// **'Add relay'**
  String get addRelayButtonLabel;

  /// Footnote below the relay list
  ///
  /// In en, this message translates to:
  /// **'Relays carry your orders and messages. With fewer than two connected you may stop seeing new orders.'**
  String get relaysFootnote;

  /// Shown instead of disabling or removing the last active relay, which the core refuses
  ///
  /// In en, this message translates to:
  /// **'Keep at least one relay active: without relays you cannot see or publish orders.'**
  String get lastRelayBlockedMessage;

  /// Title of the NWC explanation card
  ///
  /// In en, this message translates to:
  /// **'Connect your wallet'**
  String get nwcExplainerTitle;

  /// Subtitle of the NWC explanation card
  ///
  /// In en, this message translates to:
  /// **'With Nostr Wallet Connect'**
  String get nwcExplainerSubtitle;

  /// Body of the NWC explanation card: what the wallet is used for
  ///
  /// In en, this message translates to:
  /// **'Mostro will collect and pay your trade invoices from this wallet, so you never have to copy an invoice by hand.'**
  String get nwcExplainerBody;

  /// Uppercase label above the NWC URI field
  ///
  /// In en, this message translates to:
  /// **'Connection URI'**
  String get nwcUriFieldLabel;

  /// Placeholder of the NWC URI field, showing the real scheme
  ///
  /// In en, this message translates to:
  /// **'nostr+walletconnect://…'**
  String get nwcUriPlaceholder;

  /// Footnote answering where the NWC URI is stored
  ///
  /// In en, this message translates to:
  /// **'The URI is stored only on this device and is never published to Nostr.'**
  String get nwcStorageFootnote;

  /// Snackbar after the wallet connects
  ///
  /// In en, this message translates to:
  /// **'Wallet connected'**
  String get walletConnectedMessage;

  /// Status line of a connected wallet
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get nwcConnectedStatus;

  /// Wallet balance in sats
  ///
  /// In en, this message translates to:
  /// **'{sats} sats'**
  String nwcBalanceSats(String sats);

  /// Banner when the OS notification permission is denied
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off in your system settings.'**
  String get notificationsSystemDenied;

  /// Action of the denied-permission banner
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSystemSettingsAction;

  /// Web only: banner above the push settings while the browser has not been asked for the notification permission
  ///
  /// In en, this message translates to:
  /// **'This browser has not been allowed to show notifications yet.'**
  String get notificationsPermissionNotAsked;

  /// Web only: link in that banner that shows the browser's permission prompt
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get allowNotificationsAction;

  /// Footnote: what a push notification does not carry, and the one true sentence about how it travels. Must not claim the token is encrypted.
  ///
  /// In en, this message translates to:
  /// **'Notifications carry no amounts and no counterparties. A push travels through Google\'s or Apple\'s servers and says only that there is something to see.'**
  String get notificationsPrivacyFootnote;

  /// Title of the master push toggle on the notification settings screen
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushMasterToggleTitle;

  /// Description under the master push toggle: a push is a content-free wake-up
  ///
  /// In en, this message translates to:
  /// **'Wakes the app when a trade or chat message arrives. The notification itself carries nothing.'**
  String get pushMasterToggleSubtitle;

  /// Extra line under the master push toggle on the web only: with the tab closed nothing renews the registration, and the push server forgets it 48 hours after the last renewal. A running tab renews a registration once it is 12 to 18 hours old, so push stops 30 to 48 hours after the tab last ran
  ///
  /// In en, this message translates to:
  /// **'Stops 30 to 48 h after this tab last ran Mostro'**
  String get pushWebStopsWithTab;

  /// Status line under the master push toggle when push is turned off
  ///
  /// In en, this message translates to:
  /// **'Off — nothing is registered with the push server'**
  String get pushStatusOff;

  /// Push is off locally, but the server has not confirmed removing these registrations
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Off — removal of 1 push registration is pending} other{Off — removal of {count} push registrations is pending}}'**
  String pushStatusCleanupPending(int count);

  /// Status line when push is on but the device has not produced a push token yet
  ///
  /// In en, this message translates to:
  /// **'Waiting for this device\'s push token'**
  String get pushStatusNoToken;

  /// Status line when push is on, nothing failed, and there is no open trade to register
  ///
  /// In en, this message translates to:
  /// **'On — no open trades to register'**
  String get pushStatusIdle;

  /// Status line: how many open trades the push server holds this device's token for
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Registered for 1 trade} other{Registered for {count} trades}}'**
  String pushStatusRegistered(int count);

  /// Appended to pushStatusRegistered after ' · '; {ago} is a relative time such as '3 h ago' or 'yesterday'
  ///
  /// In en, this message translates to:
  /// **'last registered {ago}'**
  String pushStatusLastRegistered(String ago);

  /// Status line when the last registration attempt failed and will be retried
  ///
  /// In en, this message translates to:
  /// **'Push server unreachable — retrying'**
  String get pushStatusUnreachable;

  /// Status line when the push server operator refuses trades from the active Mostro node
  ///
  /// In en, this message translates to:
  /// **'This Mostro node is not accepted by the push server'**
  String get pushStatusNodeRefused;

  /// Status line when the push server asked the app to slow down
  ///
  /// In en, this message translates to:
  /// **'Push request limit reached — retrying shortly'**
  String get pushStatusRateLimited;

  /// Info row replacing the master push toggle on platforms that cannot receive a push (desktop, web for now)
  ///
  /// In en, this message translates to:
  /// **'Push notifications are not available on this platform'**
  String get pushUnsupportedPlatform;

  /// Snackbar when the master push toggle could not be saved
  ///
  /// In en, this message translates to:
  /// **'Could not change push notifications'**
  String get pushToggleSaveFailed;

  /// Body of the system notification shown when a peer's chat message wakes the app in the background. Content-free on purpose: it never names the trade, the peer or the message.
  ///
  /// In en, this message translates to:
  /// **'You have a new message'**
  String get pushNewMessageBody;

  /// Snackbar when a notification preference could not be saved
  ///
  /// In en, this message translates to:
  /// **'Could not save that preference'**
  String get notificationPrefSaveFailed;

  /// App bar title of the log report screen
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get logsScreenTitle;

  /// Log filter chip: every subsystem
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get logFilterAll;

  /// Log filter chip: relay records
  ///
  /// In en, this message translates to:
  /// **'Relays'**
  String get logFilterRelays;

  /// Log filter chip: order and trade records
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get logFilterOrders;

  /// Log filter chip: payment and wallet records
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get logFilterPayments;

  /// Label of the verbose-logging toggle at the foot of the logs screen
  ///
  /// In en, this message translates to:
  /// **'Verbose logging'**
  String get verboseLoggingTitle;

  /// Consequence of turning verbose logging on
  ///
  /// In en, this message translates to:
  /// **'More detail, more battery'**
  String get verboseLoggingSubtitle;

  /// Floating chip that scrolls the log list back to the newest entry
  ///
  /// In en, this message translates to:
  /// **'New logs'**
  String get newLogsChipLabel;

  /// Empty state when the active filter matches no entry
  ///
  /// In en, this message translates to:
  /// **'No entries for this filter'**
  String get noLogsForFilter;

  /// Group header for the app's own rows: on the About screen (license, source code) and as the first group of the node technical data screen and of its copied text (version, commit)
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get aboutAppSection;

  /// About screen, Application group: row label of the link to the app's source code on GitHub; the row value is the repository name
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get aboutSourceCodeLabel;

  /// About screen, Documentation group: row label of a link to the user guide; shown twice, with the guide's language as the row value (aboutLanguageSpanish, aboutLanguageEnglish)
  ///
  /// In en, this message translates to:
  /// **'User guide'**
  String get aboutUserGuideLabel;

  /// About screen, Documentation group: row label of the link to the technical documentation; the row value is its language (aboutLanguageEnglish)
  ///
  /// In en, this message translates to:
  /// **'Technical documentation'**
  String get aboutTechnicalDocsLabel;

  /// About screen, Documentation group: row value naming the language of the linked user guide (Spanish)
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get aboutLanguageSpanish;

  /// About screen, Documentation group: row value naming the language of the linked user guide or technical documentation (English)
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get aboutLanguageEnglish;

  /// About screen: group header above the card of the Mostro node the app is connected to; also the heading of the node's limits in the copied technical data
  ///
  /// In en, this message translates to:
  /// **'Connected node'**
  String get aboutConnectedNodeTitle;

  /// About screen, connected-node card: label of the node's minimum order amount, in sats; also a line label in the copied technical data
  ///
  /// In en, this message translates to:
  /// **'Min order'**
  String get aboutMinOrderCell;

  /// About screen, connected-node card: label of the node's maximum order amount, in sats; also a line label in the copied technical data
  ///
  /// In en, this message translates to:
  /// **'Max order'**
  String get aboutMaxOrderCell;

  /// About screen, connected-node card: label of the node's trading fee, a percentage; also a line label in the copied technical data
  ///
  /// In en, this message translates to:
  /// **'Fee'**
  String get aboutFeeCell;

  /// About screen — node fee figure; value is the locale-formatted percentage number. Keep the non-breaking space (U+00A0) wherever the locale puts a space before the unit, so a line never splits the figure from it
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String aboutFeeValue(String value);

  /// Value of the deposit row on the About screen's connected node card when the node asks for no anti-abuse deposit (disabled, or a node that predates deposits)
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get aboutNodeDepositNone;

  /// Under the deposit share on the About screen's connected node card: the least the node locks whatever the order's amount (bond_base_amount_sats). amount is the locale-formatted number of sats
  ///
  /// In en, this message translates to:
  /// **'min. {amount} sats'**
  String aboutNodeDepositFloor(String amount);

  /// Cell label on the About screen's connected node card: the anti-abuse deposit the node asks for (glossary term)
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get aboutDepositCell;

  /// Cell label on the About screen's connected node card: the fiat currencies the node accepts
  ///
  /// In en, this message translates to:
  /// **'Currencies'**
  String get aboutCurrenciesCell;

  /// Cell label on the About screen's connected node card: how long an order stays published before it expires
  ///
  /// In en, this message translates to:
  /// **'Expiration'**
  String get aboutOrderExpiryCell;

  /// About screen, last row of the connected-node card: opens the node technical data screen; the row value is the number of fields (aboutFieldCount)
  ///
  /// In en, this message translates to:
  /// **'Node technical data'**
  String get aboutNodeTechnicalDataRow;

  /// About screen — number of node fields listed on the technical data screen
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} field} other{{count} fields}}'**
  String aboutFieldCount(int count);

  /// App bar title of the node technical data screen, opened from the About screen
  ///
  /// In en, this message translates to:
  /// **'Technical data'**
  String get aboutTechnicalDataTitle;

  /// Node technical data screen (opened from About), Mostro group: row label of the Mostro node's public key (its Nostr identity)
  ///
  /// In en, this message translates to:
  /// **'Public key'**
  String get aboutPublicKeyLabel;

  /// Node technical data screen (opened from About), Mostro group: row label of how long, in hours, a pending order stays in the book before it expires
  ///
  /// In en, this message translates to:
  /// **'Order expiration'**
  String get aboutOrderExpiryLabel;

  /// Node technical data screen (opened from About), Mostro group: row label of how long, in seconds, the node waits for the next step of a taken order (the buyer's invoice or the seller's payment)
  ///
  /// In en, this message translates to:
  /// **'Waiting timeout'**
  String get aboutWaitingTimeoutLabel;

  /// About screen — a duration in hours, abbreviated. Keep the non-breaking space (U+00A0) between the number and the unit, so a line never splits them
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String aboutHoursShort(int count);

  /// About screen — a duration in seconds, abbreviated
  ///
  /// In en, this message translates to:
  /// **'{count} s'**
  String aboutSecondsShort(int count);

  /// Node technical data screen (opened from About), Lightning Network group: row label of the alias (display name) of the node's Lightning node
  ///
  /// In en, this message translates to:
  /// **'Alias'**
  String get aboutAliasLabel;

  /// Node technical data screen (opened from About), Lightning Network group: row label of the public key of the node's Lightning node (not the Mostro Nostr key)
  ///
  /// In en, this message translates to:
  /// **'Node public key'**
  String get aboutNodePublicKeyLabel;

  /// Node technical data screen (opened from About), Lightning Network group: row label of the connection URI of the node's Lightning node
  ///
  /// In en, this message translates to:
  /// **'Node URI'**
  String get aboutNodeUriLabel;

  /// Node technical data screen (opened from About), Lightning Network group: row label of the commit hash of the LND build the node runs
  ///
  /// In en, this message translates to:
  /// **'Commit'**
  String get aboutCommitLabel;

  /// Node technical data screen (opened from About), Lightning Network group: row label used when the node names one chain and one network; the value reads like 'bitcoin · mainnet'
  ///
  /// In en, this message translates to:
  /// **'Chain and network'**
  String get aboutChainNetworkLabel;

  /// Footnote at the bottom of the node technical data screen
  ///
  /// In en, this message translates to:
  /// **'These details identify the node you trade with. Useful for support, or to verify it before sending funds.'**
  String get aboutTechnicalFootnote;

  /// Node technical data screen: label of the bottom button and tooltip of the app bar icon that copy every field to the clipboard as text
  ///
  /// In en, this message translates to:
  /// **'Copy all data'**
  String get aboutCopyAllData;

  /// Group header of trades whose next step is the user's
  ///
  /// In en, this message translates to:
  /// **'Needs your action'**
  String get tradesGroupNeedsAction;

  /// Group header of trades waiting on the counterpart or the relay
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get tradesGroupInProgress;

  /// Group header of completed, cancelled and expired trades
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get tradesGroupClosed;

  /// First words of a trade card: the user sells bitcoin
  ///
  /// In en, this message translates to:
  /// **'You sell'**
  String get tradesDirectionSell;

  /// My Trades row heading for a payout claim whose trade row is gone: the side of the trade is unknown, so no buy/sell direction is shown
  ///
  /// In en, this message translates to:
  /// **'Deposit claim'**
  String get tradesDirectionBondClaim;

  /// First words of a trade card: the user buys bitcoin
  ///
  /// In en, this message translates to:
  /// **'You buy'**
  String get tradesDirectionBuy;

  /// Counterparty after 'You sell'
  ///
  /// In en, this message translates to:
  /// **'to {handle}'**
  String tradesCounterpartyTo(String handle);

  /// Counterparty after 'You buy'
  ///
  /// In en, this message translates to:
  /// **'from {handle}'**
  String tradesCounterpartyFrom(String handle);

  /// Status chip on a trade card: the next step is the user's
  ///
  /// In en, this message translates to:
  /// **'Your turn'**
  String get tradeListChipYourTurn;

  /// Status chip: the user's order is in the book, not taken yet
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get tradeListChipPublished;

  /// Status chip: taken, exact state not known yet
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get tradeListChipInProgress;

  /// Status chip: the seller waits for the buyer's Lightning invoice
  ///
  /// In en, this message translates to:
  /// **'Awaiting invoice'**
  String get tradeListChipWaitingInvoice;

  /// Status chip: waiting for the counterpart to pay (hold invoice or fiat)
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get tradeListChipWaitingPayment;

  /// Status chip: the buyer waits for the sats to arrive
  ///
  /// In en, this message translates to:
  /// **'Awaiting sats'**
  String get tradeListChipWaitingSats;

  /// Status chip: a dispute is open
  ///
  /// In en, this message translates to:
  /// **'In dispute'**
  String get tradeListChipDispute;

  /// Status chip: the trade finished successfully
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get tradeListChipCompleted;

  /// Status chip: the trade was cancelled
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get tradeListChipCancelled;

  /// Status chip: the order expired
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get tradeListChipExpired;

  /// Action on a trade card; opens the add-invoice step
  ///
  /// In en, this message translates to:
  /// **'Add invoice'**
  String get tradeVerbAddInvoice;

  /// Trade list verb / trade detail primary action: pay the anti-abuse deposit that parks the take
  ///
  /// In en, this message translates to:
  /// **'Pay deposit'**
  String get tradeVerbPayBond;

  /// Trade detail headline while the user's anti-abuse deposit is unpaid, taker's or maker's
  ///
  /// In en, this message translates to:
  /// **'Lock your deposit to continue'**
  String get tradeHeadlineWaitingBond;

  /// Trade detail body while the taker's anti-abuse deposit is unpaid: the order stays takeable and the first deposit to lock wins; what locks and releases the deposit
  ///
  /// In en, this message translates to:
  /// **'Pay the deposit to secure this order. Until then it stays open, and whoever pays their deposit first gets it. The deposit is locked, not spent: it is released when the trade ends or is canceled, and you can only lose it if you miss a step\'s deadline or lose a dispute.'**
  String get tradeInstructionWaitingBond;

  /// Trade detail body while the maker's anti-abuse deposit is unpaid: the order is not published until it locks; what locks and releases the deposit
  ///
  /// In en, this message translates to:
  /// **'Pay the deposit to publish your order. Until then nobody can see it. The deposit is locked, not spent: it is released when the order ends or is canceled, and you can only lose it if you miss a step\'s deadline or lose a dispute.'**
  String get tradeInstructionWaitingMakerBond;

  /// Take screen note on a bond-enabled node when no estimate is available
  ///
  /// In en, this message translates to:
  /// **'This node asks takers to lock a refundable deposit first; it comes back when the trade ends honestly.'**
  String get takeOrderBondNotice;

  /// Take screen note on a bond-enabled node with the core's estimate; sats is a formatted figure
  ///
  /// In en, this message translates to:
  /// **'This node asks takers to lock a refundable deposit of ≈ {sats} sats first; it comes back when the trade ends honestly.'**
  String takeOrderBondNoticeEstimate(String sats);

  /// Action on a trade card; opens the hold-invoice payment step
  ///
  /// In en, this message translates to:
  /// **'Pay invoice'**
  String get tradeVerbPayInvoice;

  /// Action on a trade card; opens the trade screen to confirm the fiat payment
  ///
  /// In en, this message translates to:
  /// **'Send payment'**
  String get tradeVerbSendPayment;

  /// Action on a trade card; opens the trade screen to release the sats
  ///
  /// In en, this message translates to:
  /// **'Release sats'**
  String get tradeVerbReleaseSats;

  /// Action on a trade card; opens the rating of the counterpart
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get tradeVerbRate;

  /// Trades filter value: no filter
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get tradeListFilterAll;

  /// Trades filter value: trades not closed
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get tradeListFilterActive;

  /// Trades filter value: completed trades
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get tradeListFilterCompleted;

  /// Trades filter value: cancelled and expired trades
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get tradeListFilterCancelled;

  /// Title of the sheet that picks the trades filter
  ///
  /// In en, this message translates to:
  /// **'Show trades'**
  String get tradeListFilterTitle;

  /// Relative time under a minute
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get relativeTimeNow;

  /// Relative time in minutes, always in the past
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String relativeTimeMinutes(int count);

  /// Relative time in hours, always in the past
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String relativeTimeHours(int count);

  /// Relative time: the previous calendar day
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get relativeTimeYesterday;

  /// Estimated sats of a trade whose amount is not fixed yet; sats is already formatted
  ///
  /// In en, this message translates to:
  /// **'≈ {sats} sats'**
  String satsFigureEstimate(String sats);

  /// Fixed sats of a trade; sats is already formatted
  ///
  /// In en, this message translates to:
  /// **'{sats} sats'**
  String satsFigureExact(String sats);

  /// Chat list group of conversations whose trade is still open
  ///
  /// In en, this message translates to:
  /// **'Active trades'**
  String get chatGroupActive;

  /// Which trade a conversation belongs to, while it is open; amount is formatted
  ///
  /// In en, this message translates to:
  /// **'You sell {amount} {currency}'**
  String chatContextSellActive(String amount, String currency);

  /// Which trade a conversation belongs to, while it is open; amount is formatted
  ///
  /// In en, this message translates to:
  /// **'You buy {amount} {currency}'**
  String chatContextBuyActive(String amount, String currency);

  /// Which trade a conversation belongs to, once it has closed; amount is formatted
  ///
  /// In en, this message translates to:
  /// **'You sold {amount} {currency}'**
  String chatContextSellClosed(String amount, String currency);

  /// Which trade a conversation belongs to, once it has closed; amount is formatted
  ///
  /// In en, this message translates to:
  /// **'You bought {amount} {currency}'**
  String chatContextBuyClosed(String amount, String currency);

  /// After the trade context in a conversation row: the user must add their invoice
  ///
  /// In en, this message translates to:
  /// **'your turn to add the invoice'**
  String get chatTurnAddInvoice;

  /// After the trade context: the user must pay the anti-abuse deposit
  ///
  /// In en, this message translates to:
  /// **'your turn to pay the deposit'**
  String get chatTurnPayBond;

  /// After the trade context: the user must pay the hold invoice
  ///
  /// In en, this message translates to:
  /// **'your turn to pay the invoice'**
  String get chatTurnPayInvoice;

  /// After the trade context: the user must send the fiat
  ///
  /// In en, this message translates to:
  /// **'your turn to pay'**
  String get chatTurnSendPayment;

  /// After the trade context: the user must release the sats
  ///
  /// In en, this message translates to:
  /// **'your turn to release'**
  String get chatTurnRelease;

  /// After the trade context: the user can rate the counterpart
  ///
  /// In en, this message translates to:
  /// **'your turn to rate'**
  String get chatTurnRate;

  /// Prefix of a last-message preview the user sent
  ///
  /// In en, this message translates to:
  /// **'You:'**
  String get chatYouLabel;

  /// Footnote under the chat list: each conversation is tied to one trade, is end-to-end encrypted, and stays readable after the trade ends
  ///
  /// In en, this message translates to:
  /// **'Each conversation belongs to one trade and is end-to-end encrypted. Once the trade ends, it stays here to read.'**
  String get chatListFootnote;

  /// Empty chat list title
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chatListEmptyTitle;

  /// Empty chat list body
  ///
  /// In en, this message translates to:
  /// **'A chat opens when a trade becomes active.'**
  String get chatListEmptyBody;

  /// Replaces the composer of a conversation whose trade has closed
  ///
  /// In en, this message translates to:
  /// **'This trade has ended. The conversation stays here to read.'**
  String get chatClosedNotice;

  /// Dispute row context: the user opened the dispute; time is a relative time like '2 h ago'
  ///
  /// In en, this message translates to:
  /// **'You opened it {time}'**
  String disputeOpenedByYou(String time);

  /// Dispute row context: the counterpart opened the dispute; time is a relative time
  ///
  /// In en, this message translates to:
  /// **'The counterpart opened it {time}'**
  String disputeOpenedByPeer(String time);

  /// 13a app bar title: the buyer gives where to receive the sats
  ///
  /// In en, this message translates to:
  /// **'Receive your sats'**
  String get invoiceReceiveTitle;

  /// 13b app bar title: the seller pays the hold invoice that locks the sats
  ///
  /// In en, this message translates to:
  /// **'Lock your sats'**
  String get invoiceLockTitle;

  /// 14 app bar title: the anti-abuse bond the taker locks before the trade starts
  ///
  /// In en, this message translates to:
  /// **'Anti-abuse deposit'**
  String get bondTitle;

  /// 14a hero label above the bond amount
  ///
  /// In en, this message translates to:
  /// **'Refundable deposit'**
  String get bondRefundableLabel;

  /// 14a hero context line without a fiat rate
  ///
  /// In en, this message translates to:
  /// **'comes back to you when the trade completes'**
  String get bondComesBack;

  /// 14a hero context line; fiat is the bond's equivalent with its currency code
  ///
  /// In en, this message translates to:
  /// **'≈ {fiat} · comes back to you when the trade completes'**
  String bondFiatComesBack(String fiat);

  /// 14 screen reader label of the hero amount
  ///
  /// In en, this message translates to:
  /// **'Refundable deposit of {sats} sats'**
  String bondPaySemantics(String sats);

  /// 14a time band: says the consequence, not only the number; time is mm:ss
  ///
  /// In en, this message translates to:
  /// **'The order is released if you don\'t pay in {time}'**
  String bondReleasesIn(String time);

  /// 14a consequence row 1; bold is bondRowHeldBold
  ///
  /// In en, this message translates to:
  /// **'The sats stay {bold}; they are not spent'**
  String bondRowHeld(String bold);

  /// 14a bold part of row 1
  ///
  /// In en, this message translates to:
  /// **'held in your wallet'**
  String get bondRowHeldBold;

  /// 14a consequence row 2; bold is bondRowReleasedBold
  ///
  /// In en, this message translates to:
  /// **'If the trade ends well, {bold}'**
  String bondRowReleased(String bold);

  /// 14a bold part of row 2
  ///
  /// In en, this message translates to:
  /// **'it is released on its own'**
  String get bondRowReleasedBold;

  /// 14a consequence row 3 on a node that does not slash on timeout; bold is bondRowLostBold
  ///
  /// In en, this message translates to:
  /// **'You only lose it if there is a dispute and {bold}'**
  String bondRowLost(String bold);

  /// 14a consequence row 3 on a node whose policy slashes on a waiting-step timeout; bold is bondRowLostBold
  ///
  /// In en, this message translates to:
  /// **'You lose it if you let a step time out, or if there is a dispute and {bold}'**
  String bondRowLostTimeout(String bold);

  /// 14a bold part of row 3
  ///
  /// In en, this message translates to:
  /// **'you lose it'**
  String get bondRowLostBold;

  /// 14 explainer accordion header
  ///
  /// In en, this message translates to:
  /// **'Why Mostro asks for a deposit'**
  String get bondWhyTitle;

  /// 14b explainer paragraph 1
  ///
  /// In en, this message translates to:
  /// **'Mostro does not hold funds, so it cannot penalise whoever abandons a trade; the deposit does that job, and protects every user against scammers.'**
  String get bondWhyCustody;

  /// 14b explainer paragraph 2: the wallet holds the deposit's sats without sending them. Plain words, no "hold" term (DS-L10N-4)
  ///
  /// In en, this message translates to:
  /// **'Your wallet holds the sats without sending them; when the trade completes, they are released on their own.'**
  String get bondWhyHold;

  /// 14b explainer paragraph 3 on a node that does not slash on timeout
  ///
  /// In en, this message translates to:
  /// **'If you open a dispute and win, you get it back too. It is only charged when you lose a dispute.'**
  String get bondWhyDispute;

  /// 14b explainer paragraph 3 on a node whose policy slashes on a waiting-step timeout
  ///
  /// In en, this message translates to:
  /// **'If you open a dispute and win, you get it back too. It is only charged when you lose a dispute or let a waiting step time out.'**
  String get bondWhyDisputeTimeout;

  /// 14b link at the foot of the explainer
  ///
  /// In en, this message translates to:
  /// **'Read the documentation'**
  String get bondReadDocs;

  /// 14b context card row label
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get bondContextOrder;

  /// 14b context card: the taker buys sats for this fiat amount
  ///
  /// In en, this message translates to:
  /// **'You buy {fiat}'**
  String bondContextBuy(String fiat);

  /// 14b context card: the taker sells sats for this fiat amount
  ///
  /// In en, this message translates to:
  /// **'You sell {fiat}'**
  String bondContextSell(String fiat);

  /// 14b context card row label
  ///
  /// In en, this message translates to:
  /// **'Deposit equals'**
  String get bondContextEquals;

  /// 14b context card: the node's bond percentage of the order amount
  ///
  /// In en, this message translates to:
  /// **'{pct}% of the amount'**
  String bondContextPercent(String pct);

  /// Pay-bond screen, maker variant: cancel the unpublished order and its deposit invoice
  ///
  /// In en, this message translates to:
  /// **'Don\'t publish the order'**
  String get bondDontPublish;

  /// Snackbar after a maker cancels the order during its bond window
  ///
  /// In en, this message translates to:
  /// **'Order dropped. Nothing was published and nothing was charged.'**
  String get bondAbandoned;

  /// Pay-bond time band, maker variant; time is the formatted countdown
  ///
  /// In en, this message translates to:
  /// **'Not published yet: the order is dropped if you don\'t pay in {time}'**
  String bondPublishesIn(String time);

  /// Pay-bond screen, maker row restored without its bolt11 (no re-request upstream)
  ///
  /// In en, this message translates to:
  /// **'This device has no copy of the deposit invoice and the node does not resend it for an order you created. Drop the order and create it again.'**
  String get bondInvoiceMissingMaker;

  /// Pay-bond expired view body, maker variant
  ///
  /// In en, this message translates to:
  /// **'It was not paid in time: the order was never published and no sats left your wallet.'**
  String get bondExpiredBodyMaker;

  /// Snackbar when a maker's bond window expires while the screen is open
  ///
  /// In en, this message translates to:
  /// **'The deposit invoice expired; the order was not published'**
  String get bondExpiredNoticeMaker;

  /// My Order status while the maker's anti-abuse deposit is outstanding
  ///
  /// In en, this message translates to:
  /// **'Waiting for your deposit — not published yet'**
  String get orderStatusWaitingBond;

  /// Pay-bond screen, maker: the cancel lost to a bond that locked first (BondAlreadyLocked marker); the order is published
  ///
  /// In en, this message translates to:
  /// **'Your deposit was already paid, so the order is published. Cancel it from the order screen.'**
  String get bondAlreadyLocked;

  /// Pay-bond screen, maker: dialog title when the node refused the cancel and no lock was seen (MakerCancelRefused)
  ///
  /// In en, this message translates to:
  /// **'The node didn\'t cancel the deposit'**
  String get bondCancelRefusedTitle;

  /// Body of that dialog: an older node, or a deposit just paid; removing only affects this device
  ///
  /// In en, this message translates to:
  /// **'This Mostro node may not support cancelling an unpaid deposit yet, or your deposit was just paid. If you haven\'t paid it, you can remove the order from this device. If the invoice is paid later, the order will still be published.'**
  String get bondCancelRefusedBody;

  /// Dialog action: drop the order locally (explicit user choice)
  ///
  /// In en, this message translates to:
  /// **'Remove from this device'**
  String get bondRemoveFromDevice;

  /// Confirm dialog title before a maker drops an order still waiting for its deposit (DS-CMP-20)
  ///
  /// In en, this message translates to:
  /// **'Don\'t publish this order?'**
  String get bondLeaveMakerTitle;

  /// Body of that dialog: what dropping the unpublished order does
  ///
  /// In en, this message translates to:
  /// **'The order won\'t be published and its deposit invoice is cancelled.'**
  String get bondLeaveMakerBody;

  /// Confirm dialog title before a taker leaves an order whose deposit is not paid yet (DS-CMP-20)
  ///
  /// In en, this message translates to:
  /// **'Don\'t take this order?'**
  String get bondLeaveTakerTitle;

  /// Body of that dialog: the order stays available to others
  ///
  /// In en, this message translates to:
  /// **'The order stays in the book for others and the deposit invoice is cancelled.'**
  String get bondLeaveTakerBody;

  /// Dialog action: keep the order and stay on the deposit screen
  ///
  /// In en, this message translates to:
  /// **'Keep waiting'**
  String get bondKeepWaiting;

  /// Create-order preview notice on a maker-bond node with the core estimate; sats is a formatted figure
  ///
  /// In en, this message translates to:
  /// **'This node asks you to lock a refundable deposit of ≈ {sats} sats before the order is published; it comes back when the trade ends honestly.'**
  String createOrderBondNoticeEstimate(String sats);

  /// Create-order preview notice on a node whose bond applies to makers
  ///
  /// In en, this message translates to:
  /// **'This node asks you to lock a refundable deposit before the order is published; it comes back when the trade ends honestly.'**
  String get createOrderBondNotice;

  /// Claim screen title (payout of a slashed bond's counterparty share)
  ///
  /// In en, this message translates to:
  /// **'Claim your share'**
  String get bondClaimTitle;

  /// Claim screen hero label, upper case
  ///
  /// In en, this message translates to:
  /// **'Your share'**
  String get bondClaimShareLabel;

  /// Semantics of the claim hero
  ///
  /// In en, this message translates to:
  /// **'Share of {sats} sats to claim'**
  String bondClaimShareSemantics(String sats);

  /// Claim hero context line; context is fiat amount · payment method
  ///
  /// In en, this message translates to:
  /// **'From the trade of {context}'**
  String bondClaimContext(String context);

  /// Claim deadline line; date is formatted
  ///
  /// In en, this message translates to:
  /// **'Claim before {date}'**
  String bondClaimDeadline(String date);

  /// Claim screen explainer while pending
  ///
  /// In en, this message translates to:
  /// **'Your counterpart\'s deposit was forfeited in your favour. Add an invoice for exactly this amount and the node pays it to you.'**
  String get bondClaimExplainer;

  /// Claim invoice field label
  ///
  /// In en, this message translates to:
  /// **'Lightning invoice'**
  String get bondClaimFieldLabel;

  /// Claim invoice field hint
  ///
  /// In en, this message translates to:
  /// **'lnbc… for exactly the share'**
  String get bondClaimFieldHint;

  /// Claim submit button
  ///
  /// In en, this message translates to:
  /// **'Send invoice'**
  String get bondClaimSubmit;

  /// Snackbar after a claim submission was acknowledged
  ///
  /// In en, this message translates to:
  /// **'Invoice sent to the node'**
  String get bondClaimSent;

  /// Claim state title while submitted
  ///
  /// In en, this message translates to:
  /// **'Invoice sent'**
  String get bondClaimSubmittedTitle;

  /// Claim state body while submitted
  ///
  /// In en, this message translates to:
  /// **'Waiting for the node to confirm it.'**
  String get bondClaimSubmittedBody;

  /// Claim state title once acknowledged
  ///
  /// In en, this message translates to:
  /// **'Payout in progress'**
  String get bondClaimAcknowledgedTitle;

  /// Claim state body once acknowledged
  ///
  /// In en, this message translates to:
  /// **'The node accepted your invoice and is paying it. If it cannot be routed, you will be asked for a new one.'**
  String get bondClaimAcknowledgedBody;

  /// Claim state title once completed
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get bondClaimCompletedTitle;

  /// Claim state body once completed; sats is formatted
  ///
  /// In en, this message translates to:
  /// **'{sats} sats reached your wallet.'**
  String bondClaimCompletedBody(String sats);

  /// Claim expired title
  ///
  /// In en, this message translates to:
  /// **'The claim window ended'**
  String get bondClaimExpiredTitle;

  /// Claim expired body; date is formatted
  ///
  /// In en, this message translates to:
  /// **'It closed on {date}. The share can no longer be claimed.'**
  String bondClaimExpiredBody(String date);

  /// Claim screen without a claim
  ///
  /// In en, this message translates to:
  /// **'No claim found for this order.'**
  String get bondClaimMissing;

  /// InvoiceAmountMismatch marker
  ///
  /// In en, this message translates to:
  /// **'The invoice must be for exactly the share shown.'**
  String get bondClaimErrorAmount;

  /// BondClaimExpired marker
  ///
  /// In en, this message translates to:
  /// **'The claim window ended; the share can no longer be claimed.'**
  String get bondClaimErrorExpired;

  /// BondClaimRejected marker
  ///
  /// In en, this message translates to:
  /// **'The node did not accept the invoice. Try another one.'**
  String get bondClaimErrorRejected;

  /// ClaimNotClaimable / ClaimNotFound markers
  ///
  /// In en, this message translates to:
  /// **'This claim is not open for an invoice right now.'**
  String get bondClaimErrorNotClaimable;

  /// TradeKeyMissing marker
  ///
  /// In en, this message translates to:
  /// **'This device has no key for that trade, so it cannot claim the share.'**
  String get bondClaimErrorNoKey;

  /// My Trades verb: open the payout claim screen
  ///
  /// In en, this message translates to:
  /// **'Claim payout'**
  String get tradeVerbClaimPayout;

  /// Chat list turn line for a pending payout claim
  ///
  /// In en, this message translates to:
  /// **'your turn to claim the payout'**
  String get chatTurnClaimPayout;

  /// My Trades badge: a slashed bond's share waits for the user's invoice
  ///
  /// In en, this message translates to:
  /// **'Payout pending'**
  String get tradeBadgePayoutPending;

  /// My Trades badge: the payout invoice was sent or accepted
  ///
  /// In en, this message translates to:
  /// **'Payout in progress'**
  String get tradeBadgePayoutInProgress;

  /// My Trades badge: the share was paid
  ///
  /// In en, this message translates to:
  /// **'Payout paid'**
  String get tradeBadgePayoutPaid;

  /// Trade detail banner title while a claim is pending; sats is formatted
  ///
  /// In en, this message translates to:
  /// **'{sats} sats are ready to come back to you'**
  String bondBannerPendingTitle(String sats);

  /// Trade detail banner body while a claim is pending; sats is formatted
  ///
  /// In en, this message translates to:
  /// **'Your counterpart\'s deposit was forfeited in your favour. Add any Lightning invoice for {sats} sats to claim it.'**
  String bondBannerPendingBody(String sats);

  /// Trade detail banner button while pending
  ///
  /// In en, this message translates to:
  /// **'Add payout invoice'**
  String get bondBannerAddInvoice;

  /// Trade detail banner button while in progress
  ///
  /// In en, this message translates to:
  /// **'View claim'**
  String get bondBannerView;

  /// Trade detail banner title once the invoice was sent or accepted
  ///
  /// In en, this message translates to:
  /// **'Payout in progress'**
  String get bondBannerInProgressTitle;

  /// Trade detail banner body once the invoice was sent or accepted; sats is formatted
  ///
  /// In en, this message translates to:
  /// **'The node is paying your {sats}-sat share.'**
  String bondBannerInProgressBody(String sats);

  /// Trade detail banner title once paid
  ///
  /// In en, this message translates to:
  /// **'Payout received'**
  String get bondBannerPaidTitle;

  /// Trade detail banner body once paid; sats formatted, date formatted
  ///
  /// In en, this message translates to:
  /// **'{sats} sats were paid to you on {date}.'**
  String bondBannerPaidBody(String sats, String date);

  /// Trade detail muted line once the claim window closed; date formatted
  ///
  /// In en, this message translates to:
  /// **'The claim on your counterpart\'s deposit closed on {date}.'**
  String bondBannerExpired(String date);

  /// Notification title for a new or re-prompted payout claim
  ///
  /// In en, this message translates to:
  /// **'Deposit payout to claim'**
  String get bondClaimNewTitle;

  /// Notification message for a new payout claim; sats is a plain number
  ///
  /// In en, this message translates to:
  /// **'You can claim {sats} sats from a forfeited deposit. Add a Lightning invoice to receive them.'**
  String bondClaimNewMessage(String sats);

  /// Notification title once a payout was paid
  ///
  /// In en, this message translates to:
  /// **'Deposit payout received'**
  String get bondClaimPaidTitle;

  /// Notification message once a payout was paid; sats is a plain number
  ///
  /// In en, this message translates to:
  /// **'Deposit payout of {sats} sats received.'**
  String bondClaimPaidMessage(String sats);

  /// 14 footer link: cancels the take; nothing is committed yet, so it is not styled as destructive
  ///
  /// In en, this message translates to:
  /// **'Don\'t take the order'**
  String get bondDontTake;

  /// Snackbar when a seller-as-taker's bond locks and the trade hold invoice follows
  ///
  /// In en, this message translates to:
  /// **'Deposit locked. Now lock the trade amount.'**
  String get bondLockedNowEscrow;

  /// Snackbar when the bond window ends because another taker locked first
  ///
  /// In en, this message translates to:
  /// **'Another user took this order before your deposit was paid'**
  String get bondLostRace;

  /// Snackbar when the bond window ends because the maker cancelled
  ///
  /// In en, this message translates to:
  /// **'The maker cancelled this order'**
  String get bondMakerCanceled;

  /// Snackbar when the bond bolt11 expired unpaid while the screen was not open
  ///
  /// In en, this message translates to:
  /// **'The deposit invoice expired; the order went back to the book'**
  String get bondExpiredNotice;

  /// 14 terminal state title when the bond bolt11 ran out
  ///
  /// In en, this message translates to:
  /// **'The deposit invoice expired'**
  String get bondExpiredTitle;

  /// 14 terminal state explanation
  ///
  /// In en, this message translates to:
  /// **'It was not paid in time: the order went back to the book and no sats left your wallet.'**
  String get bondExpiredBody;

  /// 14 state after a fresh-device restore: the row has no bolt11
  ///
  /// In en, this message translates to:
  /// **'This device has no copy of the deposit invoice. Ask the node for it again to keep taking the order.'**
  String get bondInvoiceMissing;

  /// 14 action: same-take re-request of the bond bolt11
  ///
  /// In en, this message translates to:
  /// **'Request the invoice again'**
  String get bondRequestAgain;

  /// Snackbar when the re-request fails
  ///
  /// In en, this message translates to:
  /// **'The node did not resend the deposit invoice'**
  String get bondRequestFailed;

  /// 13a hero card label above the amount (rendered uppercase)
  ///
  /// In en, this message translates to:
  /// **'You will receive'**
  String get invoiceYouReceiveLabel;

  /// 13b hero card label above the amount (rendered uppercase)
  ///
  /// In en, this message translates to:
  /// **'To pay'**
  String get invoiceToPayLabel;

  /// 13a screen reader label of the hero amount
  ///
  /// In en, this message translates to:
  /// **'{sats} satoshis to receive'**
  String invoiceReceiveSemantics(String sats);

  /// 13b screen reader label of the hero amount
  ///
  /// In en, this message translates to:
  /// **'{sats} satoshis to pay'**
  String invoicePaySemantics(String sats);

  /// 13b hero context line: the Mostro fee contained in the hold invoice amount
  ///
  /// In en, this message translates to:
  /// **'Includes {sats} sats of Mostro fee'**
  String invoiceFeeIncluded(String sats);

  /// 13a time band; time is a countdown like 14:38
  ///
  /// In en, this message translates to:
  /// **'You have {time} to send it'**
  String invoiceTimeToSend(String time);

  /// 13b time band; time is a countdown like 09:12
  ///
  /// In en, this message translates to:
  /// **'The invoice expires in {time}'**
  String invoiceExpiresIn(String time);

  /// 13a invoice field placeholder: says it accepts both an invoice and an address
  ///
  /// In en, this message translates to:
  /// **'lnbc… or user@domain'**
  String get invoiceFieldHint;

  /// 17a label of the empty invoice field, in the imperative, so the buyer sees where to write
  ///
  /// In en, this message translates to:
  /// **'Paste your invoice here'**
  String get invoiceFieldPromptLabel;

  /// 17b label of the invoice field once it holds something; also the title of the full-invoice sheet
  ///
  /// In en, this message translates to:
  /// **'Lightning invoice'**
  String get invoiceFieldFilledLabel;

  /// 17b label of the invoice field when it holds a valid Lightning address; also its screen reader label and the full-value sheet title
  ///
  /// In en, this message translates to:
  /// **'Lightning address'**
  String get invoiceFieldAddressLabel;

  /// 17a/17b button under the invoice field that scans a QR code
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get invoiceScanButton;

  /// 17b button that replaces the invoice with the clipboard content
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get invoiceReplaceButton;

  /// Screen reader label of the invoice text field
  ///
  /// In en, this message translates to:
  /// **'Lightning invoice or address, required'**
  String get invoiceFieldSemantics;

  /// Screen reader label of the filled invoice field: the decoded amount, not the whole string
  ///
  /// In en, this message translates to:
  /// **'Lightning invoice for {sats} sats'**
  String invoiceFilledSemantics(String sats);

  /// 13a validation row for a Lightning address or LNURL
  ///
  /// In en, this message translates to:
  /// **'Valid address · the invoice will be requested on sending'**
  String get invoiceValidAddress;

  /// 13a validation row for a BOLT11 invoice with the right amount
  ///
  /// In en, this message translates to:
  /// **'Valid invoice · {sats} sats'**
  String invoiceValidInvoice(String sats);

  /// 13a validation error: the invoice amount differs from the trade's
  ///
  /// In en, this message translates to:
  /// **'The invoice is for {actual} sats; it must be for {expected} sats.'**
  String invoiceErrorWrongAmount(String actual, String expected);

  /// 13a validation error: the invoice expiry has passed
  ///
  /// In en, this message translates to:
  /// **'The invoice has already expired'**
  String get invoiceErrorExpired;

  /// 13a validation error: the invoice is unexpired but has less lifetime left than the node's invoice_expiration_window
  ///
  /// In en, this message translates to:
  /// **'The invoice expires in less than {minutes} minutes; the node needs more time to pay it.'**
  String invoiceErrorExpiresTooSoon(String minutes);

  /// 13a validation error: starts like an invoice but does not decode
  ///
  /// In en, this message translates to:
  /// **'This invoice is incomplete or mistyped'**
  String get invoiceErrorMalformed;

  /// 13a validation error: neither an invoice nor a Lightning address
  ///
  /// In en, this message translates to:
  /// **'Not an invoice (lnbc…) or a Lightning address (user@domain)'**
  String get invoiceErrorUnrecognized;

  /// 13a counterpart card row label
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get invoiceSellerLabel;

  /// 13b counterpart card row label
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get invoiceBuyerLabel;

  /// 13a counterpart card row label for the fiat the buyer pays
  ///
  /// In en, this message translates to:
  /// **'You pay'**
  String get invoiceYouPayLabel;

  /// 13b counterpart card row label for the fiat the seller receives
  ///
  /// In en, this message translates to:
  /// **'You receive'**
  String get invoiceYouGetLabel;

  /// 13a primary action
  ///
  /// In en, this message translates to:
  /// **'Send invoice'**
  String get invoiceSendButton;

  /// 13a/13b cancel link below the actions
  ///
  /// In en, this message translates to:
  /// **'Cancel trade'**
  String get invoiceCancelTrade;

  /// 13b primary action: opens the hold invoice as a lightning: deep link
  ///
  /// In en, this message translates to:
  /// **'Open in my wallet'**
  String get invoiceOpenWallet;

  /// 13b note: paying the invoice keeps the sats held in the seller's wallet until they confirm the buyer's payment. Plain words, no "hold" term (DS-L10N-4)
  ///
  /// In en, this message translates to:
  /// **'The sats are held: they don\'t leave your wallet until you confirm the buyer\'s payment.'**
  String get invoiceHoldNote;

  /// 13b screen reader label of the QR: the whole invoice
  ///
  /// In en, this message translates to:
  /// **'Lightning invoice QR code: {invoice}'**
  String invoiceQrSemantics(String invoice);

  /// Terminal state action of the bond invoice screens
  ///
  /// In en, this message translates to:
  /// **'Back to the order book'**
  String get invoiceBackToBook;

  /// Countdown at 00:00 on the invoice screens while the order side is not known yet: the local window ended, the daemon has not acted yet.
  ///
  /// In en, this message translates to:
  /// **'Time is up. Mostro will close this step shortly unless it is completed.'**
  String get invoiceStepElapsed;

  /// Countdown at 00:00 on a waiting step the taker owes (trade and invoice screens): the daemon has not acted yet
  ///
  /// In en, this message translates to:
  /// **'Time is up. If it is not completed, Mostro will return the order to the book shortly.'**
  String get stepElapsedBackToBook;

  /// Countdown at 00:00 on a waiting step the maker owes (trade and invoice screens): the daemon has not acted yet
  ///
  /// In en, this message translates to:
  /// **'Time is up. If it is not completed, Mostro will cancel the order shortly.'**
  String get stepElapsedCancelled;

  /// 13a validation error: the invoice is for another chain than the node's; both are LND network names like mainnet or testnet
  ///
  /// In en, this message translates to:
  /// **'The invoice is for {invoice}; the node uses {node}.'**
  String invoiceErrorWrongNetwork(String invoice, String node);

  /// Every countdown above one hour (DS-CMP-21: invoice band, trade step, take order, my order, chat); hours is a whole number, minutes is always two digits (e.g. 1 h 05). Keep it short: it sits inside a sentence or a row
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes}'**
  String invoiceCountdownHours(String hours, String minutes);

  /// Label of an order's countdown (take order data row, own order status); the figure follows it, e.g. Expires in 23 h 12
  ///
  /// In en, this message translates to:
  /// **'Expires in'**
  String get countdownExpiresInLabel;

  /// Label above the bond time pill in the compact amount row: the time left to pay the bond invoice
  ///
  /// In en, this message translates to:
  /// **'Pay within'**
  String get bondPayWithinLabel;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Waiting for the buyer\'s invoice'**
  String get tradeCardWaitingBuyerInvoiceTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The trade continues once the buyer adds a Lightning invoice.'**
  String get tradeCardWaitingBuyerInvoiceMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Waiting for the seller\'s payment'**
  String get tradeCardWaitingPaymentTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The trade continues once the seller locks the sats.'**
  String get tradeCardWaitingPaymentMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Deposit payment pending'**
  String get tradeCardWaitingTakerBondTitle;

  /// Notifications card body while a taker's deposit is unpaid (issue #474); role-neutral, it names neither side (#845)
  ///
  /// In en, this message translates to:
  /// **'The trade continues once the deposit is paid.'**
  String get tradeCardWaitingTakerBondMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Trade active'**
  String get tradeCardActiveTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The sats are locked. The buyer can now send the payment.'**
  String get tradeCardActiveMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Payment marked as sent'**
  String get tradeCardFiatSentTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The buyer marked the payment as sent.'**
  String get tradeCardFiatSentMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Sats released'**
  String get tradeCardSettledHoldInvoiceTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The seller released the sats. The buyer\'s payout is on its way.'**
  String get tradeCardSettledHoldInvoiceMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Trade completed'**
  String get tradeCardSuccessTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The trade finished successfully.'**
  String get tradeCardSuccessMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Trade cancelled'**
  String get tradeCardCanceledTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The trade was cancelled.'**
  String get tradeCardCanceledMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Order expired'**
  String get tradeCardExpiredTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The order expired before the trade could continue.'**
  String get tradeCardExpiredMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Trade cancelled by agreement'**
  String get tradeCardCooperativelyCanceledTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Both parties agreed to cancel the trade.'**
  String get tradeCardCooperativelyCanceledMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Dispute opened'**
  String get tradeCardDisputeTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'A dispute was opened on this trade.'**
  String get tradeCardDisputeMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Cancelled by the resolver'**
  String get tradeCardCanceledByAdminTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The dispute resolver cancelled the trade.'**
  String get tradeCardCanceledByAdminMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Settled by the resolver'**
  String get tradeCardSettledByAdminTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The dispute resolver released the sats to the buyer.'**
  String get tradeCardSettledByAdminMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Completed by the resolver'**
  String get tradeCardCompletedByAdminTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The dispute resolver completed the trade.'**
  String get tradeCardCompletedByAdminMessage;

  /// Notifications card title for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'Trade updated'**
  String get tradeCardUpdatedTitle;

  /// Notifications card body for a trade status change (issue #474); role-neutral, both sides see it
  ///
  /// In en, this message translates to:
  /// **'The status of this trade changed.'**
  String get tradeCardUpdatedMessage;

  /// Notifications card copy for trades and chat (issue #474)
  ///
  /// In en, this message translates to:
  /// **'The maker cancelled the order.'**
  String get tradeCardCanceledByMakerMessage;

  /// Notifications card copy for trades and chat (issue #474)
  ///
  /// In en, this message translates to:
  /// **'Another user took this order before the deposit was paid.'**
  String get tradeCardCanceledBondLostRaceMessage;

  /// Notifications card copy for trades and chat (issue #474)
  ///
  /// In en, this message translates to:
  /// **'The deposit invoice expired unpaid.'**
  String get tradeCardCanceledBondExpiredMessage;

  /// Notifications card title for the buyer when the order waits for their invoice (#845)
  ///
  /// In en, this message translates to:
  /// **'Add your invoice'**
  String get tradeCardWaitingBuyerInvoiceBuyerTitle;

  /// Notifications card body for the buyer when the order waits for their invoice (#845)
  ///
  /// In en, this message translates to:
  /// **'Add a Lightning invoice to receive the sats. The trade continues once you do.'**
  String get tradeCardWaitingBuyerInvoiceBuyerMessage;

  /// Notifications card title for the seller when the order waits for them to pay the hold invoice (#845)
  ///
  /// In en, this message translates to:
  /// **'Lock the sats'**
  String get tradeCardWaitingPaymentSellerTitle;

  /// Notifications card body for the seller when the order waits for them to pay the hold invoice (#845)
  ///
  /// In en, this message translates to:
  /// **'The trade continues once they\'re in escrow.'**
  String get tradeCardWaitingPaymentSellerMessage;

  /// Notifications card body for the buyer once the trade is active (#845)
  ///
  /// In en, this message translates to:
  /// **'The sats are locked. You can now send the payment.'**
  String get tradeCardActiveBuyerMessage;

  /// Notifications card body for the seller once the trade is active (#845)
  ///
  /// In en, this message translates to:
  /// **'Your sats are locked. The buyer can now send the payment.'**
  String get tradeCardActiveSellerMessage;

  /// Notifications card body for the buyer after they marked the fiat payment as sent (#845)
  ///
  /// In en, this message translates to:
  /// **'You marked the payment as sent. The seller checks it and releases the sats.'**
  String get tradeCardFiatSentBuyerMessage;

  /// Notifications card body for the seller after the buyer marked the fiat payment as sent (#845)
  ///
  /// In en, this message translates to:
  /// **'The buyer marked the payment as sent. Check that it arrived before you release the sats.'**
  String get tradeCardFiatSentSellerMessage;

  /// Notifications card body for the buyer after the seller released the sats (#845)
  ///
  /// In en, this message translates to:
  /// **'The seller released the sats. Your payout is on its way.'**
  String get tradeCardSettledHoldInvoiceBuyerMessage;

  /// Notifications card body for the seller after they released the sats (#845)
  ///
  /// In en, this message translates to:
  /// **'You released the sats. The buyer\'s payout is on its way.'**
  String get tradeCardSettledHoldInvoiceSellerMessage;

  /// Notifications card body for the buyer when the dispute resolver released the sats to them (#845)
  ///
  /// In en, this message translates to:
  /// **'The dispute resolver released the sats to you.'**
  String get tradeCardSettledByAdminBuyerMessage;

  /// Notifications card copy for trades and chat (issue #474)
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get chatCardTitle;

  /// Notifications card copy for trades and chat (issue #474)
  ///
  /// In en, this message translates to:
  /// **'Messages from the resolver'**
  String get chatCardSolverTitle;

  /// Notifications chat card body; count is the number of unread messages
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new message from your counterpart} other{{count} new messages from your counterpart}}'**
  String chatCardMessage(int count);

  /// Notifications chat card body; count is the number of unread messages
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new message from the dispute resolver} other{{count} new messages from the dispute resolver}}'**
  String chatCardSolverMessage(int count);

  /// Error shown when the Mostro node refuses a new order or take with CantDo(InvalidTradeIndex) even after the app resynced its trade-key counter and retried once
  ///
  /// In en, this message translates to:
  /// **'Your account is out of sync with this Mostro node, so it refused the order. Try again in a moment'**
  String get invalidTradeIndexError;

  /// Error shown when the Mostro node refuses a new order with CantDo(InvalidFiatCurrency): its fiat_currencies_accepted list does not include the order's currency
  ///
  /// In en, this message translates to:
  /// **'This Mostro node does not accept that currency, so it refused the order. Pick another currency'**
  String get invalidFiatCurrencyError;

  /// Snackbar shown on the Account screen right after a mnemonic import, while the app asks Mostro for the identity's trades in progress
  ///
  /// In en, this message translates to:
  /// **'Account imported. Recovering your trades from Mostro…'**
  String get recoveringTradesMessage;

  /// Snackbar shown after a mnemonic import once Mostro returned the identity's trades in progress; count is how many orders and disputes came back
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Account imported. You had no trades in progress} =1{Account imported. 1 trade recovered} other{Account imported. {count} trades recovered}}'**
  String recoveredTradesMessage(int count);

  /// Snackbar shown after a mnemonic import when Mostro did not answer the recovery request; the import itself succeeded
  ///
  /// In en, this message translates to:
  /// **'Account imported, but Mostro did not answer, so your trades in progress were not recovered'**
  String get recoverTradesFailedMessage;

  /// Label in front of the chips summarising the methods selected so far on the payment-method picker screen (glossary: selected, DS-L10N-4)
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get paymentMethodsChosenLabel;

  /// Count line above the confirm button of the payment-method picker screen
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Select at least one method} =1{1 method selected} other{{count} methods selected}}'**
  String paymentMethodsSelectedCount(int count);

  /// Button that saves the payment-method selection and closes the picker screen
  ///
  /// In en, this message translates to:
  /// **'Confirm methods'**
  String get paymentMethodsConfirm;

  /// Dashed row at the end of the payment-method list that opens the custom-method sheet
  ///
  /// In en, this message translates to:
  /// **'Add custom payment method'**
  String get paymentMethodAddCustom;

  /// Title of the dialog shown when leaving the payment-method picker with unconfirmed changes
  ///
  /// In en, this message translates to:
  /// **'Discard the changes?'**
  String get paymentMethodsDiscardTitle;

  /// Dialog action that leaves the payment-method picker without saving
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get paymentMethodsDiscardConfirm;

  /// Dialog action that stays on the payment-method picker screen
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get paymentMethodsKeepEditing;

  /// Title of the warning shown before generating a new user or importing a seed while the current identity has escrow, bonds, payout claims or trades in flight
  ///
  /// In en, this message translates to:
  /// **'This user still has sats in play'**
  String get fundsAtRiskTitle;

  /// Body of the funds-at-risk warning, above the list of what is still in flight
  ///
  /// In en, this message translates to:
  /// **'If you continue, this user\'s keys are replaced and nothing listed here can be finished or recovered from this device. This is not recommended: you can lose these sats.'**
  String get fundsAtRiskBody;

  /// Funds-at-risk list entry: the user is the seller and the hold invoice is paid and held
  ///
  /// In en, this message translates to:
  /// **'Sats locked in escrow for a sale'**
  String get fundsAtRiskSellerEscrow;

  /// Funds-at-risk list entry: an anti-abuse bond is locked until its trade ends
  ///
  /// In en, this message translates to:
  /// **'Deposit locked'**
  String get fundsAtRiskBondLocked;

  /// Funds-at-risk list entry: the user won a share of a slashed bond and has not been paid yet
  ///
  /// In en, this message translates to:
  /// **'Deposit payout not collected yet'**
  String get fundsAtRiskPayoutClaim;

  /// Funds-at-risk list entry: a live trade with none of the user's sats locked
  ///
  /// In en, this message translates to:
  /// **'Trade in progress'**
  String get fundsAtRiskTradeInProgress;

  /// Funds-at-risk list entry: a bond invoice that has not been paid and has not expired
  ///
  /// In en, this message translates to:
  /// **'Deposit invoice still payable'**
  String get fundsAtRiskBondInvoicePending;

  /// Funds-at-risk list entry: ecash in the current user's Cashu wallet, stranded if the user is replaced
  ///
  /// In en, this message translates to:
  /// **'Ecash in the Cashu wallet'**
  String get fundsAtRiskCashuBalance;

  /// Funds-at-risk list entry, second line under the Cashu balance: only the current user's recovery words restore it
  ///
  /// In en, this message translates to:
  /// **'Only this user\'s words bring it back'**
  String get fundsAtRiskCashuHint;

  /// Safe, primary action of the funds-at-risk warning: abandon the generation or import
  ///
  /// In en, this message translates to:
  /// **'Keep this user'**
  String get fundsAtRiskKeep;

  /// Destructive action of the funds-at-risk warning: go on with the generation or import
  ///
  /// In en, this message translates to:
  /// **'Continue anyway'**
  String get fundsAtRiskContinue;

  /// Restore sheet (design 20a/20b) title while an imported account asks its node for its orders
  ///
  /// In en, this message translates to:
  /// **'Restoring your account'**
  String get restoreSheetTitle;

  /// Restore sheet subtitle before the node answered (20a)
  ///
  /// In en, this message translates to:
  /// **'This may take a few seconds'**
  String get restoreSheetWaiting;

  /// Restore sheet subtitle while order details load (20b); done and total are order counts
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} orders recovered'**
  String restoreSheetLoading(int done, int total);

  /// Restore stage 1 while the request has not reached a relay yet
  ///
  /// In en, this message translates to:
  /// **'Connecting to the Mostro node'**
  String get restoreStageConnecting;

  /// Restore stage 1 once the request reached a relay
  ///
  /// In en, this message translates to:
  /// **'Connected to the Mostro node'**
  String get restoreStageConnected;

  /// Restore stage 2 while waiting for the node to answer
  ///
  /// In en, this message translates to:
  /// **'Requesting your orders'**
  String get restoreStageRequesting;

  /// Restore stage 2 once the node answered; count is every order and dispute it returned
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order found} other{{count} orders found}}'**
  String restoreStageFound(int count);

  /// Restore stage 3: loading each order's details
  ///
  /// In en, this message translates to:
  /// **'Loading details'**
  String get restoreStageLoading;

  /// Tag on the restore stage that failed (20c)
  ///
  /// In en, this message translates to:
  /// **'No response'**
  String get restoreStageNoResponse;

  /// Screen-reader form of the n/N counter of restore stage 3
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} orders'**
  String restoreLoadingCountSemantics(int done, int total);

  /// Restore sheet title when the restore failed (20c)
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t restore your orders'**
  String get restoreFailedTitle;

  /// Restore sheet subtitle when it failed: the account import itself is kept
  ///
  /// In en, this message translates to:
  /// **'Your account was imported'**
  String get restoreFailedSubtitle;

  /// Restore failure paragraph; place is the Account screen name, shown in bold
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again. You can retry any time from {place}.'**
  String restoreFailedBody(String place);

  /// Secondary action of the failed restore: close and keep the imported account without orders
  ///
  /// In en, this message translates to:
  /// **'Continue without restoring'**
  String get restoreContinueWithout;

  /// Restore sheet title once it finished (20d)
  ///
  /// In en, this message translates to:
  /// **'Account restored'**
  String get restoreDoneTitle;

  /// Restore sheet subtitle once it finished with orders
  ///
  /// In en, this message translates to:
  /// **'We recovered everything the node had'**
  String get restoreDoneSubtitle;

  /// Restore sheet subtitle once it finished and the node had no orders for the account
  ///
  /// In en, this message translates to:
  /// **'This account had no orders on the node'**
  String get restoreDoneEmptySubtitle;

  /// Label of the restored-orders count in the restore summary
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get restoreSummaryOrders;

  /// Label of the trades-in-progress count in the restore summary
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get restoreSummaryInProgress;

  /// Restore summary notice: trades waiting for the user's next step
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You have 1 active order waiting for you} other{You have {count} active orders waiting for you}}'**
  String restoreActionNotice(int count);

  /// Restore summary warning when some orders' details did not load; missing and total are counts
  ///
  /// In en, this message translates to:
  /// **'{missing} of {total} orders couldn\'t be loaded'**
  String restorePartialNotice(int missing, int total);

  /// Title of the sheet that picks a file to send in the trade chat
  ///
  /// In en, this message translates to:
  /// **'Send a file'**
  String get attachSheetTitle;

  /// Body of the attach sheet: what happens to the file
  ///
  /// In en, this message translates to:
  /// **'It is encrypted on your device. Only your counterpart can open it.'**
  String get attachSheetBody;

  /// Body of the attach sheet in the dispute chat, where only the solver can open the file
  ///
  /// In en, this message translates to:
  /// **'It is encrypted on your device. Only the resolver can open it.'**
  String get attachSheetBodySolver;

  /// Attach sheet row: pick a photo from the gallery
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get attachSourcePhoto;

  /// Attach sheet row: take a photo with the camera
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get attachSourceCamera;

  /// Attach sheet row: pick a PDF document
  ///
  /// In en, this message translates to:
  /// **'PDF document'**
  String get attachSourcePdf;

  /// Title of the dialog confirming a file before it is sent
  ///
  /// In en, this message translates to:
  /// **'Send this file?'**
  String get attachConfirmTitle;

  /// Body of the send confirmation: the file name and its size
  ///
  /// In en, this message translates to:
  /// **'{fileName} ({size})'**
  String attachConfirmBody(String fileName, String size);

  /// Error: the picked file is over the 25 MB limit
  ///
  /// In en, this message translates to:
  /// **'Files can be up to 25 MB.'**
  String get attachmentTooLarge;

  /// Error: the file is not a type the chat sends
  ///
  /// In en, this message translates to:
  /// **'Only JPEG, PNG and PDF files can be sent.'**
  String get attachmentUnsupported;

  /// Error: the image could not be decoded
  ///
  /// In en, this message translates to:
  /// **'This image could not be read.'**
  String get attachmentInvalidImage;

  /// Error: the picked file could not be read from the device
  ///
  /// In en, this message translates to:
  /// **'The file could not be read.'**
  String get attachmentReadFailed;

  /// Error: no counterpart yet, so there is no one to encrypt the file for
  ///
  /// In en, this message translates to:
  /// **'You can send files once someone takes the order.'**
  String get attachmentPeerUnknown;

  /// Error: no file server accepted the upload
  ///
  /// In en, this message translates to:
  /// **'The upload failed. Check your connection and try again.'**
  String get attachmentUploadFailed;

  /// Error: the file could not be sent, for any other reason
  ///
  /// In en, this message translates to:
  /// **'The file could not be sent.'**
  String get attachmentSendFailed;

  /// Error: the attachment could not be downloaded
  ///
  /// In en, this message translates to:
  /// **'The file could not be downloaded.'**
  String get attachmentDownloadFailed;

  /// Error: the attachment was downloaded but does not decrypt
  ///
  /// In en, this message translates to:
  /// **'This file could not be decrypted.'**
  String get attachmentDecryptFailed;

  /// Status of a file bubble while it is being encrypted and uploaded
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get attachmentUploading;

  /// Button that drops a failed upload from the chat
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get attachmentDiscard;

  /// Button or tooltip that saves a received file
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get attachmentSave;

  /// Snackbar after a file was saved
  ///
  /// In en, this message translates to:
  /// **'File saved'**
  String get attachmentSaved;

  /// Snackbar when saving a file failed
  ///
  /// In en, this message translates to:
  /// **'The file could not be saved.'**
  String get attachmentSaveFailed;

  /// Screen-reader label of an image in the chat
  ///
  /// In en, this message translates to:
  /// **'Image: {fileName}'**
  String attachmentImageSemantics(String fileName);

  /// Screen-reader hint: tapping opens the image full screen
  ///
  /// In en, this message translates to:
  /// **'Open image'**
  String get attachmentOpenImage;

  /// Action that hands a received file to another app on the device
  ///
  /// In en, this message translates to:
  /// **'Open with…'**
  String get attachmentOpenWith;

  /// Action that opens the system share sheet for a received file
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get attachmentShare;

  /// Tooltip of the menu on a file card in the chat
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get attachmentMoreActions;

  /// Snackbar: no installed app can open the file
  ///
  /// In en, this message translates to:
  /// **'No app on this device can open this file.'**
  String get attachmentNoAppToOpen;

  /// Snackbar: opening the file in another app failed
  ///
  /// In en, this message translates to:
  /// **'The file could not be opened.'**
  String get attachmentOpenFailed;

  /// Snackbar: sharing the file failed
  ///
  /// In en, this message translates to:
  /// **'The file could not be shared.'**
  String get attachmentShareFailed;

  /// Snackbar: the file is of a type the app will not hand to another app
  ///
  /// In en, this message translates to:
  /// **'This type of file can only be saved.'**
  String get attachmentSaveOnly;

  /// Title of the embedded Cashu ecash wallet screen
  ///
  /// In en, this message translates to:
  /// **'Cashu wallet'**
  String get cashuWalletTitle;

  /// Cashu wallet — balance label
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get cashuBalanceLabel;

  /// Cashu wallet — the mint the wallet is connected to
  ///
  /// In en, this message translates to:
  /// **'Mint: {mint}'**
  String cashuMintLabel(String mint);

  /// Cashu wallet — shown when the wallet could not bind to a mint
  ///
  /// In en, this message translates to:
  /// **'Not connected to a mint'**
  String get cashuNotConnected;

  /// Cashu wallet — no mint was ever set; how to get one
  ///
  /// In en, this message translates to:
  /// **'No mint set. Set one, or receive a token to use its mint.'**
  String get cashuNoMintSet;

  /// Cashu wallet — button that sets the wallet's mint when none is set
  ///
  /// In en, this message translates to:
  /// **'Set mint'**
  String get cashuSetMintButton;

  /// Cashu wallet — button that changes the wallet's mint
  ///
  /// In en, this message translates to:
  /// **'Change mint'**
  String get cashuChangeMintButton;

  /// Cashu wallet — title of the dialog where the user enters a mint URL
  ///
  /// In en, this message translates to:
  /// **'Cashu mint'**
  String get cashuMintDialogTitle;

  /// Cashu wallet — label of the mint URL field
  ///
  /// In en, this message translates to:
  /// **'Mint URL'**
  String get cashuMintFieldLabel;

  /// Cashu wallet — example mint URL shown in the empty field; not translated
  ///
  /// In en, this message translates to:
  /// **'https://mint.example.com'**
  String get cashuMintFieldHint;

  /// Cashu wallet — title of the warning before changing the mint with a balance
  ///
  /// In en, this message translates to:
  /// **'Change mint?'**
  String get cashuChangeMintTitle;

  /// Cashu wallet — the balance stays at the old mint when the wallet changes mint
  ///
  /// In en, this message translates to:
  /// **'Your {sats} sats stay at {mint}. They come back when you connect to that mint again.'**
  String cashuChangeMintWarning(String sats, String mint);

  /// Cashu — an action needs the wallet's mint and none is set
  ///
  /// In en, this message translates to:
  /// **'Set a mint in the Cashu wallet first.'**
  String get cashuErrorNoMint;

  /// Cashu wallet — the mint URL is not an https URL with a host (http only for a mint on this device)
  ///
  /// In en, this message translates to:
  /// **'That is not a mint URL you can use. It must start with https://.'**
  String get cashuErrorInvalidMintUrl;

  /// Lock escrow — the wallet is bound to another mint than the node's
  ///
  /// In en, this message translates to:
  /// **'Your Cashu wallet uses another mint. Switch it to this node\'s mint in Settings → Cashu wallet, then try again.'**
  String get cashuErrorWalletOnOtherMint;

  /// Cashu wallet — button that scans or pastes a token to redeem
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get cashuReceiveButton;

  /// Cashu wallet — button that exports ecash as a token
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get cashuSendButton;

  /// Cashu wallet — placeholder in the token scanner
  ///
  /// In en, this message translates to:
  /// **'Paste or scan a Cashu token'**
  String get cashuReceiveHint;

  /// Cashu wallet — title of the Receive dialog, which takes the token by pasting or scanning
  ///
  /// In en, this message translates to:
  /// **'Receive a token'**
  String get cashuReceiveTitle;

  /// Cashu wallet — label above the token field in the Receive dialog; shown in capitals
  ///
  /// In en, this message translates to:
  /// **'Cashu token'**
  String get cashuTokenFieldLabel;

  /// Cashu wallet — dimmed placeholder of the token field; disappears once something is pasted or typed
  ///
  /// In en, this message translates to:
  /// **'Paste a Cashu token'**
  String get cashuPasteTokenHint;

  /// Tooltip of a disabled Scan QR action (NWC wallet, Cashu wallet) where the device has no usable camera (desktop, web)
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get qrScanUnavailable;

  /// Cashu wallet — amount field when exporting a token
  ///
  /// In en, this message translates to:
  /// **'Amount in sats'**
  String get cashuAmountLabel;

  /// Cashu wallet — confirmation after redeeming a token
  ///
  /// In en, this message translates to:
  /// **'Received {sats} sats'**
  String cashuReceived(int sats);

  /// Cashu wallet — button that drops proofs the mint reports as spent and refreshes the balance; it does not recover unredeemed tokens
  ///
  /// In en, this message translates to:
  /// **'Sync with mint'**
  String get cashuSyncButton;

  /// Cashu wallet — confirmation after the sync completed
  ///
  /// In en, this message translates to:
  /// **'Synced with mint'**
  String get cashuSynced;

  /// Cashu wallet — title of the dialog showing an exported token
  ///
  /// In en, this message translates to:
  /// **'Your token'**
  String get cashuTokenTitle;

  /// Cashu wallet — warning that an exported token is bearer money
  ///
  /// In en, this message translates to:
  /// **'Anyone who redeems this token keeps the funds. Treat it like cash: send it once, to one person.'**
  String get cashuTokenWarning;

  /// Cashu wallet — copies the exported token to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get cashuCopyToken;

  /// Cashu wallet — confirmation after copying a token
  ///
  /// In en, this message translates to:
  /// **'Token copied'**
  String get cashuTokenCopied;

  /// Cashu wallet — explanation of what the wallet is for
  ///
  /// In en, this message translates to:
  /// **'This wallet holds ecash from the mint you choose. It exists to fund and receive Cashu trades — it is not a general-purpose wallet.'**
  String get cashuWalletExplanation;

  /// Cashu error — the active node is not a Cashu node
  ///
  /// In en, this message translates to:
  /// **'This Mostro node does not settle trades with Cashu.'**
  String get cashuErrorNotEnabled;

  /// Cashu error — an operation was attempted before connecting
  ///
  /// In en, this message translates to:
  /// **'The wallet is not connected to a mint yet.'**
  String get cashuErrorNotConnected;

  /// Cashu error — the mint did not answer
  ///
  /// In en, this message translates to:
  /// **'Could not reach the mint. Check your connection and try again.'**
  String get cashuErrorMintUnreachable;

  /// Cashu error — the mint answered but lacks a required NUT or keyset
  ///
  /// In en, this message translates to:
  /// **'This mint is missing features the wallet needs. Choose another mint.'**
  String get cashuErrorMintUnusable;

  /// Cashu error — the web build has no proof storage
  ///
  /// In en, this message translates to:
  /// **'The Cashu wallet is not available on the web version yet.'**
  String get cashuErrorUnsupportedOnWeb;

  /// Cashu error — a zero or missing amount
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than zero.'**
  String get cashuErrorAmountZero;

  /// Cashu error — the requested amount exceeds the balance
  ///
  /// In en, this message translates to:
  /// **'You only have {sats} sats.'**
  String cashuErrorAmountTooLarge(int sats);

  /// Cashu error — redeeming a token failed
  ///
  /// In en, this message translates to:
  /// **'That token could not be redeemed. It may be from another mint, or already spent.'**
  String get cashuErrorReceiveFailed;

  /// Cashu error — exporting a token failed
  ///
  /// In en, this message translates to:
  /// **'Could not create the token. You may not have enough funds.'**
  String get cashuErrorSendFailed;

  /// Cashu error — no identity is loaded, so no wallet seed exists
  ///
  /// In en, this message translates to:
  /// **'Create or import an account before using the wallet.'**
  String get cashuErrorNoIdentity;

  /// Cashu error — fallback for an unrecognised failure
  ///
  /// In en, this message translates to:
  /// **'Something went wrong with the wallet. Please try again.'**
  String get cashuErrorGeneric;

  /// Cashu wallet — reminder shown while an exported token has not been marked as handed over
  ///
  /// In en, this message translates to:
  /// **'You exported a token. It is money until someone redeems it — keep it until you are sure it arrived.'**
  String get cashuLastTokenPending;

  /// Cashu wallet — re-opens the last exported token
  ///
  /// In en, this message translates to:
  /// **'Show it again'**
  String get cashuShowLastToken;

  /// Cashu wallet — clears the exported-token reminder
  ///
  /// In en, this message translates to:
  /// **'I\'ve sent it'**
  String get cashuLastTokenDone;

  /// Cashu wallet — shown in place of the QR when the exported token exceeds QR capacity
  ///
  /// In en, this message translates to:
  /// **'This token is too large for a QR code. Copy it instead.'**
  String get cashuTokenTooLargeForQr;

  /// Cashu wallet — permanent: an nsec-imported identity has no seed
  ///
  /// In en, this message translates to:
  /// **'This account was imported from a private key, so there are no secret words to derive the wallet from. The Cashu wallet needs an account created from secret words.'**
  String get cashuErrorNoMnemonic;

  /// Cashu wallet — a received token has no usable DLEQ proof
  ///
  /// In en, this message translates to:
  /// **'This token could not be verified: it carries no proof of the mint\'s signature, so it was not accepted.'**
  String get cashuErrorTokenUnverified;

  /// Cashu wallet — a received token is in a unit other than sats (msat, usd, …); refused before any mint was asked
  ///
  /// In en, this message translates to:
  /// **'This wallet only holds sats, and this token is in another unit (such as millisats or dollars). It was left untouched: you can redeem it in a wallet that supports its unit.'**
  String get cashuErrorUnsupportedUnit;

  /// Cashu wallet — a received token is in a unit the app can name; {unit} is one of cashuUnitMsat/Usd/Eur or an upper-case currency code
  ///
  /// In en, this message translates to:
  /// **'This wallet only holds sats, and this token is in {unit}. It was left untouched: you can redeem it in a wallet that supports that unit.'**
  String cashuErrorUnsupportedUnitNamed(String unit);

  /// Cashu unit name inside cashuErrorUnsupportedUnitNamed — millisatoshis
  ///
  /// In en, this message translates to:
  /// **'millisats'**
  String get cashuUnitMsat;

  /// Cashu unit name inside cashuErrorUnsupportedUnitNamed — US dollars
  ///
  /// In en, this message translates to:
  /// **'dollars (USD)'**
  String get cashuUnitUsd;

  /// Cashu unit name inside cashuErrorUnsupportedUnitNamed — euros
  ///
  /// In en, this message translates to:
  /// **'euros (EUR)'**
  String get cashuUnitEur;

  /// Cashu wallet — a failed send whose proofs could not be confirmed back
  ///
  /// In en, this message translates to:
  /// **'The send failed and the wallet could not confirm the funds are back. Sync with the mint before trying again.'**
  String get cashuErrorSendUnresolved;

  /// Cashu wallet — Send dialog: export ecash as a token
  ///
  /// In en, this message translates to:
  /// **'Ecash'**
  String get cashuSendEcashOption;

  /// Cashu wallet — Send dialog: pay a Lightning invoice from the wallet
  ///
  /// In en, this message translates to:
  /// **'Lightning'**
  String get cashuSendLightningOption;

  /// Cashu wallet — title of the dialog that takes a bolt11 invoice to pay
  ///
  /// In en, this message translates to:
  /// **'Pay a Lightning invoice'**
  String get cashuInvoiceDialogTitle;

  /// Cashu wallet — label above the invoice field; shown in capitals
  ///
  /// In en, this message translates to:
  /// **'Lightning invoice'**
  String get cashuInvoiceFieldLabel;

  /// Cashu wallet — dimmed placeholder of the invoice field
  ///
  /// In en, this message translates to:
  /// **'Paste a Lightning invoice'**
  String get cashuPasteInvoiceHint;

  /// Cashu wallet — placeholder in the invoice scanner when the camera cannot start
  ///
  /// In en, this message translates to:
  /// **'Paste or scan a Lightning invoice'**
  String get cashuInvoiceScanHint;

  /// Cashu wallet — title of the confirmation before paying a Lightning invoice
  ///
  /// In en, this message translates to:
  /// **'Confirm payment'**
  String get cashuMeltConfirmTitle;

  /// Cashu wallet — payment confirmation: what the invoice asks for
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get cashuMeltAmount;

  /// Cashu wallet — payment confirmation: the most the payment can cost in routing and mint fees
  ///
  /// In en, this message translates to:
  /// **'Fees, up to'**
  String get cashuMeltFees;

  /// Cashu wallet — payment confirmation: the most the payment can take from the balance
  ///
  /// In en, this message translates to:
  /// **'Total, up to'**
  String get cashuMeltTotal;

  /// Cashu wallet — payment confirmation: the routing fee reserve is returned when unspent
  ///
  /// In en, this message translates to:
  /// **'Fees the mint does not use come back to your wallet.'**
  String get cashuMeltFeesNote;

  /// Cashu wallet — payment confirmation shown again because the quote expired or its fees went up
  ///
  /// In en, this message translates to:
  /// **'The price changed. Check the new total before paying.'**
  String get cashuMeltQuoteRefreshed;

  /// Cashu wallet — confirms paying the Lightning invoice
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get cashuPayButton;

  /// Cashu wallet — payment dialog result: the Lightning invoice was paid
  ///
  /// In en, this message translates to:
  /// **'Paid {sats} sats'**
  String cashuMeltPaidTitle(String sats);

  /// Cashu wallet — payment dialog result: what the payment actually cost beyond the invoice
  ///
  /// In en, this message translates to:
  /// **'Fee: {fee} sats'**
  String cashuMeltPaidFee(String fee);

  /// Cashu wallet — payment dialog result: the mint is still routing the Lightning payment
  ///
  /// In en, this message translates to:
  /// **'Payment in progress'**
  String get cashuMeltPendingTitle;

  /// Cashu wallet — payment dialog result when the outcome is unknown (still routing, or the mint did not answer); names the “Sync with mint” button (cashuSyncButton), which must match it in every locale
  ///
  /// In en, this message translates to:
  /// **'The outcome isn\'t confirmed yet. Those sats stay on hold; tap “Sync with mint” later to settle them.'**
  String get cashuMeltPendingBody;

  /// Cashu wallet — payment dialog result: the payment did not go through; the reason follows
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get cashuMeltFailedTitle;

  /// Cashu error — the text is not a bolt11 invoice, or asks for a fraction of a sat
  ///
  /// In en, this message translates to:
  /// **'That is not a Lightning invoice this wallet can pay.'**
  String get cashuErrorInvalidInvoice;

  /// Cashu error — amountless invoices are not supported
  ///
  /// In en, this message translates to:
  /// **'This invoice has no amount. Ask for one that states how much to pay.'**
  String get cashuErrorInvoiceNoAmount;

  /// Cashu error — the invoice to pay has expired
  ///
  /// In en, this message translates to:
  /// **'This invoice has expired. Ask for a new one.'**
  String get cashuErrorInvoiceExpired;

  /// Cashu error — the mint does not support melting to bolt11 (NUT-05)
  ///
  /// In en, this message translates to:
  /// **'This mint cannot pay Lightning invoices.'**
  String get cashuErrorMeltUnsupported;

  /// Cashu error — the invoice amount is outside the mint's melt limits
  ///
  /// In en, this message translates to:
  /// **'This mint does not pay invoices of that amount.'**
  String get cashuErrorMeltAmountOutOfRange;

  /// Cashu error — the mint refused or failed to quote the melt
  ///
  /// In en, this message translates to:
  /// **'The mint could not quote this payment. Try again later.'**
  String get cashuErrorMeltQuoteFailed;

  /// Cashu error — the melt quote expired before paying; nothing was spent
  ///
  /// In en, this message translates to:
  /// **'The payment quote expired. Nothing was paid; start again.'**
  String get cashuErrorMeltQuoteExpired;

  /// Cashu error — the melt now costs more than the confirmed total; nothing was spent
  ///
  /// In en, this message translates to:
  /// **'The fees went up since you confirmed. Nothing was paid; start again.'**
  String get cashuErrorMeltFeeChanged;

  /// Cashu error — another Lightning payment from the wallet is still waiting for the mint; nothing was started
  ///
  /// In en, this message translates to:
  /// **'A Lightning payment from this wallet is still in progress. Wait for it to finish, then try again.'**
  String get cashuErrorMeltInFlight;

  /// Cashu error — the balance does not cover the invoice plus fees
  ///
  /// In en, this message translates to:
  /// **'You do not have enough in the wallet to pay this invoice and its fees.'**
  String get cashuErrorMeltInsufficientFunds;

  /// Cashu error — the melt was rolled back: nothing was paid and the proofs are already back in the balance
  ///
  /// In en, this message translates to:
  /// **'The payment did not go through. Nothing was paid; the sats are back in your balance.'**
  String get cashuErrorMeltFailed;

  /// Title of the seller's Cashu escrow funding screen
  ///
  /// In en, this message translates to:
  /// **'Lock the escrow'**
  String get lockEscrowTitle;

  /// Explanation shown on the escrow funding screen
  ///
  /// In en, this message translates to:
  /// **'Lock your ecash in a 2-of-3 escrow at this node\'s mint. Neither you nor the buyer can move it alone — and if the node disappears, you can reclaim it yourself once the locktime passes.'**
  String get lockEscrowExplanation;

  /// Escrow screen — the order amount to be locked
  ///
  /// In en, this message translates to:
  /// **'Escrow'**
  String get lockEscrowAmount;

  /// Escrow screen — the separate fee token amount
  ///
  /// In en, this message translates to:
  /// **'Mostro fee'**
  String get lockEscrowFee;

  /// Escrow screen — escrow plus fee
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get lockEscrowTotal;

  /// Escrow screen — the Cashu wallet balance
  ///
  /// In en, this message translates to:
  /// **'Your balance'**
  String get lockEscrowBalance;

  /// Escrow screen — button that funds and submits the escrow
  ///
  /// In en, this message translates to:
  /// **'Lock escrow'**
  String get lockEscrowConfirm;

  /// Escrow screen — button shown when the balance is short, opening the wallet
  ///
  /// In en, this message translates to:
  /// **'Fund your wallet'**
  String get lockEscrowFundWallet;

  /// Escrow screen — confirmation after a successful lock
  ///
  /// In en, this message translates to:
  /// **'Escrow locked and sent'**
  String get lockEscrowSubmitted;

  /// Escrow error — balance below amount plus fee
  ///
  /// In en, this message translates to:
  /// **'Your wallet does not hold enough for the escrow and the fee.'**
  String get lockEscrowInsufficientFunds;

  /// Escrow error — the lock was attempted from the buyer side
  ///
  /// In en, this message translates to:
  /// **'Only the seller funds the escrow.'**
  String get lockEscrowNotTheSeller;

  /// Escrow error — the locally built token failed its own verification
  ///
  /// In en, this message translates to:
  /// **'The escrow could not be built correctly. Nothing was sent.'**
  String get lockEscrowInvalidToken;

  /// Escrow error — the mint refused the swap
  ///
  /// In en, this message translates to:
  /// **'The mint could not lock the escrow. Your funds have not moved.'**
  String get lockEscrowFailed;

  /// Escrow screen — the mint the escrow is locked at
  ///
  /// In en, this message translates to:
  /// **'Mint: {mint}'**
  String lockEscrowMint(String mint);

  /// Escrow screen — when the seller can unilaterally reclaim
  ///
  /// In en, this message translates to:
  /// **'Reclaimable by you after {days} days'**
  String lockEscrowLocktime(int days);

  /// Escrow error — the daemon has not sent the escrow request, so the buyer trade key is unknown
  ///
  /// In en, this message translates to:
  /// **'This trade has no escrow request yet. Wait for the buyer\'s take to arrive, then try again.'**
  String get lockEscrowRequestMissing;

  /// Escrow error — the stored seller trade key does not match this device
  ///
  /// In en, this message translates to:
  /// **'This device does not hold the key this order was taken with. Restore your account on the device you started the trade on.'**
  String get lockEscrowWrongTradeKey;

  /// Escrow error — a refund was attempted before the locktime expired
  ///
  /// In en, this message translates to:
  /// **'The escrow is still locked. You can reclaim it yourself once the locktime passes.'**
  String get lockEscrowLocktimeNotReached;

  /// Escrow error — the system clock is before 1970
  ///
  /// In en, this message translates to:
  /// **'Your device\'s clock is wrong, so the escrow cannot be timed correctly. Fix the date and try again.'**
  String get lockEscrowClockInvalid;

  /// Escrow screen — resubmits an escrow that was locked but whose message did not reach the node
  ///
  /// In en, this message translates to:
  /// **'Retry sending'**
  String get lockEscrowRetry;

  /// Escrow screen — shown when a token exists locally but the submission may not have arrived
  ///
  /// In en, this message translates to:
  /// **'Your escrow is locked but the node has not confirmed it. Retrying is safe — it will not lock a second time.'**
  String get lockEscrowPendingSubmission;

  /// Escrow error — the node accepts several mints, or any, so each order names its own, and this build can only lock on a node with a single mint (CashuMintNotSupported, MostroP2P/mostro#1047)
  ///
  /// In en, this message translates to:
  /// **'This node lets each order choose its mint, and this version of the app can only lock an escrow on a node with a single mint.'**
  String get lockEscrowMintNotSupported;

  /// Escrow error — submitted, but the device could not save the token (CashuEscrowNotPersisted)
  ///
  /// In en, this message translates to:
  /// **'The escrow reached the node, but this device could not save a copy of it. The trade can go on, but this device cannot reclaim the escrow.'**
  String get lockEscrowNotRecorded;

  /// Escrow error — the daemon answered invalid_cashu_token; the token is retired and kept
  ///
  /// In en, this message translates to:
  /// **'The node did not accept this escrow. It was set aside — it comes back to you when its lock expires — and the next attempt locks a new one.'**
  String get lockEscrowRejectedToken;

  /// Escrow error — the daemon answered invalid_mint_url; the token is retired and kept
  ///
  /// In en, this message translates to:
  /// **'The node uses a different mint. This escrow was set aside — it comes back to you when its lock expires. Check the node\'s mint before trying again.'**
  String get lockEscrowRejectedMint;

  /// Escrow error — the daemon could not reach the mint (cashu_mint_unavailable); a retry re-sends the same token
  ///
  /// In en, this message translates to:
  /// **'The node could not reach the mint to check your escrow. Try again: the same escrow is re-sent, nothing is locked twice.'**
  String get lockEscrowMintUnavailableAtNode;

  /// Escrow error — any other daemon refusal; the token stays recorded
  ///
  /// In en, this message translates to:
  /// **'The node refused the escrow. It stays recorded on this device; try again in a moment.'**
  String get lockEscrowRejectedGeneric;

  /// Escrow error — no daemon answer within the wait; the token is recorded and re-sent on retry
  ///
  /// In en, this message translates to:
  /// **'The node has not answered yet. Your escrow is recorded; retrying re-sends the same one.'**
  String get lockEscrowNoAnswer;

  /// Escrow error — a re-sent escrow was refused because the order no longer waits for it (CashuEscrowOrderMovedOn); not reported as locked
  ///
  /// In en, this message translates to:
  /// **'The node says this order is no longer waiting for the escrow. Your escrow stays recorded on this device; the trade\'s status will update when the node reports it.'**
  String get lockEscrowOrderMovedOn;

  /// Trade screen headline for the seller while it must lock the Cashu escrow (the hold-invoice step on a Cashu node)
  ///
  /// In en, this message translates to:
  /// **'Lock the escrow to start the trade'**
  String get tradeHeadlineWaitingPaymentSellerCashu;

  /// Trade screen instruction for the seller on a Cashu node: lock the escrow
  ///
  /// In en, this message translates to:
  /// **'Lock your ecash in the escrow at the node\'s mint. That starts the trade, and it comes back to you if the node disappears.'**
  String get tradeWaitingPaymentSellerInstructionCashu;

  /// Trade screen body for the buyer while the seller locks the Cashu escrow
  ///
  /// In en, this message translates to:
  /// **'They\'re locking the sats in escrow. Once it\'s locked, it\'s your turn to pay.'**
  String get tradeBodyWaitingPaymentBuyerCashu;

  /// Dispute chat app bar: tooltip of the action that sends the solver the peer chat key (#415)
  ///
  /// In en, this message translates to:
  /// **'Share the chat key with the resolver'**
  String get shareChatKeyAction;

  /// Title of the dialog confirming that the peer chat key goes to the dispute solver
  ///
  /// In en, this message translates to:
  /// **'Share the chat key with the resolver?'**
  String get shareChatKeyTitle;

  /// Body of the dialog confirming that the peer chat key goes to the dispute solver: what the solver can read, and only that
  ///
  /// In en, this message translates to:
  /// **'If you confirm, the resolver of this dispute will be able to read the whole chat between you and your counterpart in this trade, and only that chat: not the chats of your earlier or later trades. This cannot be undone. Sharing is optional, but it helps the resolver settle the dispute faster.'**
  String get shareChatKeyBody;

  /// Confirm button of the dialog that shares the peer chat key with the solver
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareChatKeyConfirm;

  /// Dispute chat app bar: tooltip of the share-chat-key action once the chat key went to the current solver (it can still be sent again)
  ///
  /// In en, this message translates to:
  /// **'Chat key shared with the resolver'**
  String get chatKeySharedIndicator;

  /// Error in the share-chat-key dialog: the counterparty or trade key of this order is not known on this device
  ///
  /// In en, this message translates to:
  /// **'The chat key of this trade is not available on this device.'**
  String get shareChatKeyUnavailable;

  /// «…» in a chat message's menu, and the title of the sheet with every emoji
  ///
  /// In en, this message translates to:
  /// **'More reactions'**
  String get moreReactions;

  /// Chat composers: tooltip of the emoji button, and the title of the sheet with every emoji it opens
  ///
  /// In en, this message translates to:
  /// **'Insert emoji'**
  String get insertEmoji;

  /// Screen-reader label of the reaction shown under a chat message
  ///
  /// In en, this message translates to:
  /// **'Reaction: {emoji}'**
  String messageReactionLabel(String emoji);

  /// Snackbar shown when a reaction to a chat message could not be sent
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the reaction. Please try again.'**
  String get reactionSendFailed;

  /// Screen-reader hint of a chat message: what tapping it (or holding an attachment) opens
  ///
  /// In en, this message translates to:
  /// **'Open the message menu'**
  String get messageMenuHint;

  /// Mint of a Cashu node that lists no mint and so accepts any the order's maker picks (MostroP2P/mostro#1047): value in Settings, About and the node selector
  ///
  /// In en, this message translates to:
  /// **'Any mint'**
  String get cashuAnyMint;

  /// Settings, Payments group — label of a row naming a Cashu mint the active node accepts (one row per mint); shown only when the node runs Cashu
  ///
  /// In en, this message translates to:
  /// **'Mint'**
  String get settingsMintLabel;

  /// Snackbar after tapping a mint row in Settings, which copies the mint's full URL
  ///
  /// In en, this message translates to:
  /// **'Mint URL copied'**
  String get settingsMintCopied;

  /// Title of the card on the order book (web, mobile) that offers to install the app to the home screen
  ///
  /// In en, this message translates to:
  /// **'Install Mostro'**
  String get pwaInstallTitle;

  /// Body of the install card: what installing gives the user
  ///
  /// In en, this message translates to:
  /// **'Open it from your home screen, full screen, like any other app.'**
  String get pwaInstallBody;

  /// Install card action: installs the app (Android) or shows how to (iOS)
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get pwaInstallAction;

  /// Install card way out: hides the card for good on this device
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get pwaInstallNotNow;

  /// Settings row (web only) that installs the app, for whoever dismissed the card
  ///
  /// In en, this message translates to:
  /// **'Install app'**
  String get pwaInstallSettingTitle;

  /// Title of the sheet that explains how to add the app to the iOS home screen
  ///
  /// In en, this message translates to:
  /// **'Add Mostro to your home screen'**
  String get pwaInstallStepsTitle;

  /// Step 1 on iOS: the Share button of Safari or of the browser
  ///
  /// In en, this message translates to:
  /// **'Tap the Share button in your browser\'s toolbar.'**
  String get pwaInstallStepShare;

  /// Step 2 on iOS: the Share menu entry, named as iOS names it in this language
  ///
  /// In en, this message translates to:
  /// **'Choose “Add to Home Screen”.'**
  String get pwaInstallStepAdd;

  /// Closes the iOS install steps sheet
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get pwaInstallStepsDone;

  /// Title of the Account card showing the user's own reputation on the active node
  ///
  /// In en, this message translates to:
  /// **'Your reputation'**
  String get myReputationTitle;

  /// How many ratings a user has received, wherever their reputation shows (DS-L10N-5); zero reads as none
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no ratings} =1{1 rating} other{{count} ratings}}'**
  String reputationRatingsCount(int count);

  /// Month of a user's first trade, wherever their reputation shows (DS-L10N-5); date is a localized month and year
  ///
  /// In en, this message translates to:
  /// **'since {date}'**
  String reputationSince(String date);

  /// Own reputation card when the node has no ratings for the user
  ///
  /// In en, this message translates to:
  /// **'No ratings yet. Your reputation starts with your first rated trade.'**
  String get myReputationNoReviews;

  /// Own reputation card in full privacy mode, where no reputation exists
  ///
  /// In en, this message translates to:
  /// **'Full privacy mode keeps no reputation. Choose reputation mode below to build one.'**
  String get myReputationPrivacyMode;

  /// Own reputation card while the node is asked and nothing is cached
  ///
  /// In en, this message translates to:
  /// **'Asking your node…'**
  String get myReputationLoading;

  /// Own reputation card when the node has never answered
  ///
  /// In en, this message translates to:
  /// **'Your node has not answered yet.'**
  String get myReputationUnavailable;

  /// Names the node the reputation belongs to
  ///
  /// In en, this message translates to:
  /// **'On {node}'**
  String myReputationOnNode(String node);

  /// App bar title of the screen that opens a mostro: order link
  ///
  /// In en, this message translates to:
  /// **'Order link'**
  String get orderLinkTitle;

  /// Order link screen: shown while the relays are asked for the linked order
  ///
  /// In en, this message translates to:
  /// **'Looking for the order…'**
  String get orderLinkLooking;

  /// Order link screen: shown while the app changes to the node that published the linked order
  ///
  /// In en, this message translates to:
  /// **'Changing to {nodeName}…'**
  String orderLinkSwitching(String nodeName);

  /// Order link screen: title when the link is not a valid Mostro order link
  ///
  /// In en, this message translates to:
  /// **'This link can\'t be opened'**
  String get orderLinkInvalidTitle;

  /// Order link screen: explanation when the link is not a valid Mostro order link
  ///
  /// In en, this message translates to:
  /// **'It isn\'t a link to a Mostro order, or part of it is missing.'**
  String get orderLinkInvalidBody;

  /// Order link screen: explanation when no relay returned the linked order (the title is orderNotFoundTitle)
  ///
  /// In en, this message translates to:
  /// **'No relay answered with this order. Check your connection and try again.'**
  String get orderLinkNotFoundBody;

  /// Order link screen: title when the linked order exists but can no longer be taken
  ///
  /// In en, this message translates to:
  /// **'Order no longer available'**
  String get orderLinkUnavailableTitle;

  /// Order link screen: explanation when the linked order was taken, canceled or expired
  ///
  /// In en, this message translates to:
  /// **'Someone already took it, or it was cancelled or expired.'**
  String get orderLinkUnavailableBody;

  /// Order link screen: title when changing node or reading the trades failed (the body says which)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the order'**
  String get orderLinkFailedTitle;

  /// Title of the dialog asking to change to the node that published a linked order
  ///
  /// In en, this message translates to:
  /// **'Order on another node'**
  String get orderLinkOtherNodeTitle;

  /// Body of the dialog asking to change to the node that published a linked order
  ///
  /// In en, this message translates to:
  /// **'This order was published on {nodeName}. To see it and take it, change to that node.'**
  String orderLinkOtherNodeBody(String nodeName);

  /// Warning in the change-node dialog when the linked order's node is neither trusted nor added by the user
  ///
  /// In en, this message translates to:
  /// **'This node isn\'t in your list. Change to it only if you trust whoever sent you the link: the node you trade on settles your trades and resolves their disputes.'**
  String get orderLinkUnknownNodeWarning;

  /// App bar title of the screen a node link (#/node?mostro=…) opens
  ///
  /// In en, this message translates to:
  /// **'Node link'**
  String get nodeLinkTitle;

  /// Shown while the app reads the node a node link names
  ///
  /// In en, this message translates to:
  /// **'Checking the node…'**
  String get nodeLinkChecking;

  /// Body when a node link names no node or an invalid key
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t name a Mostro node, or the node\'s key isn\'t valid.'**
  String get nodeLinkInvalidBody;

  /// Title when changing to a trusted node from a node link failed
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change node'**
  String get nodeLinkFailedTitle;

  /// Title when a node link names a node outside the trusted registry
  ///
  /// In en, this message translates to:
  /// **'Unknown node'**
  String get nodeLinkUntrustedTitle;

  /// Explains that the app never changes to an untrusted node from a link
  ///
  /// In en, this message translates to:
  /// **'This link leads to a Mostro node that isn\'t one of the trusted nodes, so the app won\'t change to it from this link.'**
  String get nodeLinkUntrustedBody;

  /// Warning that a node's name and picture can be copied by an impersonator
  ///
  /// In en, this message translates to:
  /// **'Anyone can run a node and give it the name and picture of a trusted one. Don\'t trust a node because of how it looks: the node you trade on holds your sats in escrow and resolves your disputes.'**
  String get nodeLinkImpersonationWarning;

  /// Tells the user that an untrusted node can only be added by hand in Settings
  ///
  /// In en, this message translates to:
  /// **'If you still want to use an untrusted node, add it yourself in Settings, under Mostro Node, or select it there if you already added it.'**
  String get nodeLinkAddManually;

  /// Label above the npub of the node a link names
  ///
  /// In en, this message translates to:
  /// **'The link\'s node key'**
  String get nodeLinkKeyLabel;

  /// Primary button on the untrusted-node screen: leave to the order book
  ///
  /// In en, this message translates to:
  /// **'Back to the order book'**
  String get nodeLinkBackToBook;

  /// Link on the untrusted-node screen to the Settings screen
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get nodeLinkOpenSettings;

  /// Reputation portability (#674): the active node does not advertise reputation_issuer, so it cannot export
  ///
  /// In en, this message translates to:
  /// **'This Mostro does not export reputation.'**
  String get reputationNodeDoesNotExport;

  /// Import reputation screen, shown up front: the active node does not advertise reputation_import_issuers
  ///
  /// In en, this message translates to:
  /// **'This Mostro does not import reputation.'**
  String get reputationNodeDoesNotImport;

  /// Reputation export/import refused in full privacy mode: both act on the identity key
  ///
  /// In en, this message translates to:
  /// **'Reputation can only be moved from an account that keeps its reputation. Turn off full privacy mode and try again.'**
  String get reputationIdentityRequired;

  /// The node refused an export: the account is below its minimum of trades and ratings
  ///
  /// In en, this message translates to:
  /// **'Your account cannot export its reputation yet: it needs at least 10 completed trades and 5 ratings received.'**
  String get reputationNotEligible;

  /// The node refused an export: the source account is already bound to another identity
  ///
  /// In en, this message translates to:
  /// **'Your reputation there is already bound to another identity. Authorize the move from the identity it is bound to.'**
  String get reputationBoundToOtherIdentity;

  /// The authorization to move a reputation to a new identity is invalid or expired
  ///
  /// In en, this message translates to:
  /// **'The authorization to move your reputation is invalid or has expired. Create a new one.'**
  String get reputationInvalidRebind;

  /// A reputation attestation past its expiration
  ///
  /// In en, this message translates to:
  /// **'This reputation has expired. Request it again from its source.'**
  String get reputationExpiredAttestation;

  /// The active node does not trust the issuer that signed the attestation
  ///
  /// In en, this message translates to:
  /// **'This Mostro does not accept reputation from that source.'**
  String get reputationUntrustedIssuer;

  /// The attestation names an identity other than the user's
  ///
  /// In en, this message translates to:
  /// **'This reputation was issued for another identity than the one you are using.'**
  String get reputationIdentityMismatch;

  /// The node refused an import: this attestation was imported before
  ///
  /// In en, this message translates to:
  /// **'This reputation was already imported on this Mostro.'**
  String get reputationAlreadyImported;

  /// Pasted text that is not a valid reputation attestation
  ///
  /// In en, this message translates to:
  /// **'This is not a valid reputation. Request it again from its source.'**
  String get reputationInvalidAttestation;

  /// App bar title of the Import reputation screen
  ///
  /// In en, this message translates to:
  /// **'Import reputation'**
  String get reputationImportTitle;

  /// Import reputation screen: what importing does, including that it links the two accounts
  ///
  /// In en, this message translates to:
  /// **'Bring the reputation you earned on lnp2pBot or on another Mostro to this one. Importing links the two accounts: the source and this Mostro learn they belong to the same person.'**
  String get reputationImportIntro;

  /// Import reputation screen: button that opens lnp2pBot in Telegram to get the reputation earned there
  ///
  /// In en, this message translates to:
  /// **'Get it from lnp2pBot'**
  String get reputationOpenLnp2pbot;

  /// Hint of the field where the user pastes the attestation
  ///
  /// In en, this message translates to:
  /// **'Paste the reputation you received'**
  String get reputationPasteHint;

  /// Button that verifies the pasted attestation before importing it
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get reputationCheck;

  /// Shown once the node accepted the import
  ///
  /// In en, this message translates to:
  /// **'Your reputation was imported.'**
  String get reputationImported;

  /// Button that sends the checked attestation to the active node; the import is irreversible
  ///
  /// In en, this message translates to:
  /// **'Import into this Mostro'**
  String get reputationImportConfirm;

  /// Under the figures: imported reputation is merged with the one on this node
  ///
  /// In en, this message translates to:
  /// **'Imported reputation is added to the one you have here; your counterparts see them merged.'**
  String get reputationFiguresNote;

  /// Reputation screen: an export failed for a reason without a message of its own (#882)
  ///
  /// In en, this message translates to:
  /// **'This Mostro could not export your reputation. Try again later.'**
  String get reputationExportFailed;

  /// Reputation screen: the export answer is signed by another key than the reputation_issuer the app read for the node, usually a stale info event (#882)
  ///
  /// In en, this message translates to:
  /// **'This Mostro signed the answer with a key other than the one it announced. Switch to another Mostro and back to refresh its info, then try again.'**
  String get reputationExportUnexpectedIssuer;

  /// Shown when the Telegram link could not be opened: the user can still do it by hand
  ///
  /// In en, this message translates to:
  /// **'Telegram could not be opened. Open lnp2pBot in Telegram yourself and paste here what it sends you.'**
  String get reputationOpenLnp2pbotFailed;

  /// Import reputation screen, above the figures of a checked attestation: it was signed with lnp2pBot's issuer key (#881)
  ///
  /// In en, this message translates to:
  /// **'Issued by lnp2pBot'**
  String get reputationIssuedByLnp2pbot;

  /// Import reputation screen, above the figures: a known Mostro announces the issuer key; name is its cached profile name, or its npub (#881)
  ///
  /// In en, this message translates to:
  /// **'Issued by the Mostro {name}'**
  String reputationIssuedByMostro(String name);

  /// Import reputation screen, above the figures: neither lnp2pBot nor a known Mostro signs with the issuer key; its npub follows on the next line (#881)
  ///
  /// In en, this message translates to:
  /// **'Issued by a key this app does not know:'**
  String get reputationIssuedByUnknownKey;

  /// Explain why the complete npub is shown beside the Telegram action
  ///
  /// In en, this message translates to:
  /// **'Before confirming in lnp2pBot, check that it shows this same public key:'**
  String get reputationIdentityHint;

  /// Failure to read the privacy/identity state; actions stay disabled until Retry succeeds
  ///
  /// In en, this message translates to:
  /// **'Unable to check whether reputation can be imported. Try again.'**
  String get reputationUnavailable;

  /// The bot action found a different identity than the one shown; review it before retrying
  ///
  /// In en, this message translates to:
  /// **'Your identity changed. Check the public key shown here before trying again.'**
  String get reputationIdentityChanged;

  /// Settings row that opens the Reputation screen, and that screen's app bar title
  ///
  /// In en, this message translates to:
  /// **'Reputation'**
  String get reputationSettingTitle;

  /// Reputation screen, import card: explanation above the button that opens the import screen
  ///
  /// In en, this message translates to:
  /// **'Bring the reputation you earned on lnp2pBot or on another Mostro to this one.'**
  String get reputationImportCardBody;

  /// Reputation screen: title of the export card and label of its export button
  ///
  /// In en, this message translates to:
  /// **'Export my reputation'**
  String get reputationExportTitle;

  /// Reputation screen, export card: explanation above the authorization field and the export button
  ///
  /// In en, this message translates to:
  /// **'Get a signed copy of the reputation you earned on this Mostro, to import it on another one.'**
  String get reputationExportCardBody;

  /// Title of the dialog that confirms which identity an export is made for
  ///
  /// In en, this message translates to:
  /// **'Export to this identity?'**
  String get reputationExportConfirmTitle;

  /// Body of the export confirmation dialog; npub is the identity (public key) the exported reputation will be bound to
  ///
  /// In en, this message translates to:
  /// **'Your reputation on this Mostro will be exported for this identity:\n\n{npub}\n\nOnce exported, it is bound to it: exporting it for another identity later needs an authorization signed with this one.'**
  String reputationExportConfirmBody(String npub);

  /// Primary button of the export confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get reputationExportConfirmButton;

  /// Reputation screen, export card: shown above the exported reputation, which the user copies to import it on another Mostro node
  ///
  /// In en, this message translates to:
  /// **'Your reputation is ready. Switch to the Mostro where you want it and import it; it is valid for 7 days.'**
  String get reputationExported;

  /// Reputation screen: title of the card that signs an authorization to move an exported reputation to a new identity
  ///
  /// In en, this message translates to:
  /// **'Move to a new identity'**
  String get reputationRebindTitle;

  /// Reputation screen, move card: how to move the reputation to a new identity; above the new-identity field and the two sign buttons
  ///
  /// In en, this message translates to:
  /// **'Sign an authorization for the new identity with the identity your reputation is bound to now: for this Mostro, or for lnp2pBot if you got it from there.'**
  String get reputationRebindBody;

  /// Reputation screen, move card: hint of the field for the public key (npub or hex) of the new identity to authorize
  ///
  /// In en, this message translates to:
  /// **'New identity (npub or hex)'**
  String get reputationNewIdentityHint;

  /// Reputation screen, move card: button that signs the authorization for the active node's issuer key; shown only while the node exports
  ///
  /// In en, this message translates to:
  /// **'Sign for this Mostro'**
  String get reputationRebindSignNode;

  /// Reputation screen, move card: button that signs the authorization for lnp2pBot's issuer key
  ///
  /// In en, this message translates to:
  /// **'Sign for lnp2pBot'**
  String get reputationRebindSignBot;

  /// Confirm button of the dialog shown before signing a rebind authorization
  ///
  /// In en, this message translates to:
  /// **'Sign authorization'**
  String get reputationRebindSign;

  /// Reputation screen, move card: shown above an authorization signed for the active node, which the new identity pastes into the export card
  ///
  /// In en, this message translates to:
  /// **'From the new identity, paste it in the authorization field of the export card and export.'**
  String get reputationRebindSignedForNode;

  /// Reputation screen, move card: shown above an authorization signed for lnp2pBot. The bot takes it only after the new identity opened the link from the import screen (lnp2pBot/bot#934). The quoted label is reputationOpenLnp2pbot
  ///
  /// In en, this message translates to:
  /// **'lnp2pBot takes this only after the new identity asked it for your reputation: if you have not yet, open lnp2pBot from the new identity with \"Get it from lnp2pBot\" on the import screen, and open no other link to it afterwards. Then paste this in that chat and confirm. It is valid for one hour.'**
  String get reputationRebindSignedForBot;

  /// Reputation screen error: the new-identity field does not hold a valid npub or hex public key; also the fallback when signing the authorization fails
  ///
  /// In en, this message translates to:
  /// **'That is not a valid npub or hex key.'**
  String get reputationInvalidIdentity;

  /// Reputation screen: optional field on export for the authorization signed by the identity the reputation is bound to now
  ///
  /// In en, this message translates to:
  /// **'Authorization from your previous identity (optional)'**
  String get reputationRebindInputHint;

  /// Title of the dialog confirming the identity a rebind authorization is signed for
  ///
  /// In en, this message translates to:
  /// **'Authorize this identity?'**
  String get reputationRebindConfirmTitle;

  /// Dialog body before signing a rebind authorization for the active node: the key that will take the reputation over
  ///
  /// In en, this message translates to:
  /// **'Whoever holds this identity will be able to export your reputation from this Mostro, and your current identity no longer will:\n\n{npub}\n\nSign only for an identity that is yours.'**
  String reputationRebindConfirmBody(String npub);

  /// Dialog body before signing a rebind authorization for lnp2pBot: the key that will take the reputation over
  ///
  /// In en, this message translates to:
  /// **'Whoever holds this identity will be able to export your reputation from lnp2pBot, and your current identity no longer will:\n\n{npub}\n\nSign only for an identity that is yours.'**
  String reputationRebindConfirmBodyBot(String npub);

  /// Trade detail payout card (#823): row label before the destination the buyer's sats were paid to
  ///
  /// In en, this message translates to:
  /// **'Paid to'**
  String get payoutPaidToLabel;

  /// Trade detail payout card (#823): row label before the destination the sats are being sent to, not paid yet
  ///
  /// In en, this message translates to:
  /// **'Sending to'**
  String get payoutSendingToLabel;

  /// Trade detail payout card (#823): row label before a destination the node could not pay or refused
  ///
  /// In en, this message translates to:
  /// **'Not paid to'**
  String get payoutNotPaidLabel;

  /// Trade detail payout card (#823): row label before how the destination was chosen (the default address, the NWC wallet, entered by the user, or not on this device)
  ///
  /// In en, this message translates to:
  /// **'How it was chosen'**
  String get payoutChosenByLabel;

  /// Trade detail payout card (#823): row label before the sats the destination receives
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get payoutAmountLabel;

  /// Trade detail payout card (#823): row label before the invoice's payment hash; the whole row copies it
  ///
  /// In en, this message translates to:
  /// **'Payment hash'**
  String get payoutHashLabel;

  /// Trade detail payout card (#823): row label before an earlier destination of the same trade
  ///
  /// In en, this message translates to:
  /// **'Tried before'**
  String get payoutTriedBeforeLabel;

  /// Trade detail payout card (#823): value of an earlier destination row: where, then what became of it
  ///
  /// In en, this message translates to:
  /// **'{destination} · {outcome}'**
  String payoutTriedBeforeValue(String destination, String outcome);

  /// Payout destination (#823): an invoice the user's NWC wallet generated, when the wallet gives no name
  ///
  /// In en, this message translates to:
  /// **'Your NWC wallet'**
  String get payoutNwcWallet;

  /// Payout destination (#823): an invoice the user's NWC wallet generated, with the wallet's own name
  ///
  /// In en, this message translates to:
  /// **'{name} (NWC)'**
  String payoutNwcWalletNamed(String name);

  /// Payout destination (#823): a Lightning invoice the user entered, shortened
  ///
  /// In en, this message translates to:
  /// **'Invoice {invoice}'**
  String payoutInvoice(String invoice);

  /// Trade detail payout card (#823): the destination is the default Lightning address saved in Settings
  ///
  /// In en, this message translates to:
  /// **'Your default address'**
  String get payoutSourceDefaultAddress;

  /// Trade detail payout card (#823): the connected NWC wallet generated the invoice and the app sent it on its own
  ///
  /// In en, this message translates to:
  /// **'Generated by your NWC wallet'**
  String get payoutSourceNwcWallet;

  /// Trade detail payout card (#823): the user entered this invoice or address for this trade
  ///
  /// In en, this message translates to:
  /// **'You entered it'**
  String get payoutSourceEntered;

  /// Trade detail payout card (#978): the node's payout proof names an invoice this device has no record of sending: made by a Lightning address's wallet, sent from another device, or not saved here
  ///
  /// In en, this message translates to:
  /// **'Not recorded on this device'**
  String get payoutSourceNotRecordedHere;

  /// Trade detail payout card (#978): status of a destination this device sent, which the node's payout proof shows was paid (its proof of payment matches the invoice)
  ///
  /// In en, this message translates to:
  /// **'Paid (verified)'**
  String get payoutOutcomePaidVerified;

  /// Trade detail payout card (#978): row label of the proof of payment (the payment preimage) from the node's payout proof; tapping the row copies it
  ///
  /// In en, this message translates to:
  /// **'Proof of payment'**
  String get payoutPreimageLabel;

  /// Trade detail payout card (#978): confirmation after copying the proof of payment
  ///
  /// In en, this message translates to:
  /// **'Proof of payment copied'**
  String get payoutPreimageCopied;

  /// Trade detail payout card (#978): dialog opened from 'Not recorded on this device'. Explains, without alarming, why an invoice the node paid may not be recorded on this device, and that its payment is then the node's word
  ///
  /// In en, this message translates to:
  /// **'This device has no record of sending this invoice. That is not necessarily a problem: when you gave a Lightning address, its wallet made this invoice; it also happens when you sent the invoice from another device, or when something failed while saving it here. As it is not recorded here, that the node paid it is the node\'s word.\n\nIf you don\'t recognise it, make sure no one else has your secret words.'**
  String get payoutNotRecordedHereBody;

  /// Trade detail payout card (#978): row label before the destination the node says it paid, when no payout proof confirms it (the node's word, not a fact)
  ///
  /// In en, this message translates to:
  /// **'Reported paid to'**
  String get payoutReportedPaidToLabel;

  /// Trade detail payout card (#978): row label before an invoice the node's payout proof names that this device has no record of sending; tapping it opens its details
  ///
  /// In en, this message translates to:
  /// **'The node says it paid'**
  String get payoutNodeSaysPaidLabel;

  /// Trade detail payout card (#978): status of a destination sent after the one the node's payout proof shows it paid
  ///
  /// In en, this message translates to:
  /// **'Not paid: the node paid another one'**
  String get payoutOutcomeUnpaid;

  /// Trade detail payout card (#978): status when the node said it paid but the payout proof it sent did not check out; nothing confirms a payment
  ///
  /// In en, this message translates to:
  /// **'Not confirmed: the node\'s proof did not check out'**
  String get payoutOutcomeProofRefused;

  /// Trade detail payout card (#823): status of a destination sent to the node, not paid yet
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get payoutOutcomeSubmitted;

  /// Trade detail payout card (#823): the node's first payment failed and it is trying again
  ///
  /// In en, this message translates to:
  /// **'Failed, retrying'**
  String get payoutOutcomeRetrying;

  /// Trade detail payout card (#823): the node gave up paying this destination and asked for another
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get payoutOutcomeFailed;

  /// Trade detail payout card (#823): the node gave up after trying count times
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Failed after 1 attempt} other{Failed after {count} attempts}}'**
  String payoutOutcomeFailedAttempts(int count);

  /// Trade detail payout card (#823): the node refused this invoice or address when it was sent
  ///
  /// In en, this message translates to:
  /// **'Refused by the node'**
  String get payoutOutcomeRejected;

  /// Trade detail payout card (#823): status of a destination the node says it paid, without a payout proof that confirms it
  ///
  /// In en, this message translates to:
  /// **'Paid, as the node says'**
  String get payoutOutcomePaid;

  /// Snackbar after copying the payout's payment hash (#823)
  ///
  /// In en, this message translates to:
  /// **'Payment hash copied'**
  String get payoutHashCopied;

  /// Take order screen (#823): row label before where the buyer's sats will be sent
  ///
  /// In en, this message translates to:
  /// **'Your sats go to'**
  String get takeOrderPayoutLabel;

  /// Take order screen (#823): the buyer will add an invoice after taking instead of using an address
  ///
  /// In en, this message translates to:
  /// **'An invoice you add'**
  String get takeOrderPayoutInvoice;

  /// Take order screen (#823): accessibility hint of the row that opens the payout choice
  ///
  /// In en, this message translates to:
  /// **'Change where your sats go'**
  String get takeOrderPayoutChangeHint;

  /// Take order screen (#823): explanatory note when the default Lightning address will receive the sats
  ///
  /// In en, this message translates to:
  /// **'Your sats will be sent to {address}, your default Lightning address.'**
  String takeOrderPayoutNoteDefault(String address);

  /// Take order screen (#823): explanatory note when another Lightning address, for this trade only, will receive the sats
  ///
  /// In en, this message translates to:
  /// **'Your sats will be sent to {address}, for this trade only.'**
  String takeOrderPayoutNoteAddress(String address);

  /// Take order screen (#823): explanatory note when the buyer chose to add an invoice after taking
  ///
  /// In en, this message translates to:
  /// **'After you take the order, you will add the invoice your sats are paid to.'**
  String get takeOrderPayoutNoteInvoice;

  /// Take order screen (#823): title of the sheet that chooses where the sats go
  ///
  /// In en, this message translates to:
  /// **'Where your sats go'**
  String get takeOrderPayoutSheetTitle;

  /// Take order payout sheet (#823): option for the default Lightning address from Settings
  ///
  /// In en, this message translates to:
  /// **'My default Lightning address'**
  String get takeOrderPayoutSheetDefault;

  /// Take order payout sheet (#823): option for another Lightning address, for this trade only
  ///
  /// In en, this message translates to:
  /// **'Another Lightning address'**
  String get takeOrderPayoutSheetOther;

  /// Take order payout sheet (#823): option to add an invoice after taking instead of an address
  ///
  /// In en, this message translates to:
  /// **'An invoice I add after taking'**
  String get takeOrderPayoutSheetInvoice;

  /// Take order payout sheet (#823): the sheet's answer, applies the choice to this trade
  ///
  /// In en, this message translates to:
  /// **'Use for this trade'**
  String get takeOrderPayoutSheetApply;

  /// Add-invoice screen (#823): the node could not pay the destination the buyer gave earlier
  ///
  /// In en, this message translates to:
  /// **'The payment to {destination} failed.'**
  String invoicePayoutFailed(String destination);

  /// Add-invoice screen (#823): the node gave up paying the earlier destination after count attempts
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The payment to {destination} failed after 1 attempt.} other{The payment to {destination} failed after {count} attempts.}}'**
  String invoicePayoutFailedAttempts(String destination, int count);

  /// Add-invoice screen (#823): after a failed payout, the connected NWC wallet (no name) makes the new invoice on its own
  ///
  /// In en, this message translates to:
  /// **'Your NWC wallet is making a new invoice for these sats.'**
  String get invoicePayoutFailedNwc;

  /// Add-invoice screen (#823): after a failed payout, the connected NWC wallet, by its name, makes the new invoice on its own
  ///
  /// In en, this message translates to:
  /// **'{name} is making a new invoice for these sats.'**
  String invoicePayoutFailedNwcNamed(String name);

  /// Add-invoice screen (#823): after a failed payout, the buyer must add a new invoice
  ///
  /// In en, this message translates to:
  /// **'Add a new invoice to receive your sats.'**
  String get invoicePayoutFailedManual;

  /// Notifications card title (#823): the node could not send the buyer's sats to the address or invoice they gave, and asks for a new invoice. About the sats the buyer receives, never the fiat they pay
  ///
  /// In en, this message translates to:
  /// **'Mostro could not send your sats'**
  String get tradeCardPayoutFailedTitle;

  /// Notifications card body (#823): the node could not send the buyer's sats to the destination they gave; the trade shows which one failed, and a new invoice may be needed (an NWC wallet may already have sent it)
  ///
  /// In en, this message translates to:
  /// **'Mostro could not send your sats to the address or invoice you gave. Open the trade to see which one failed, and add a new invoice if it is still needed.'**
  String get tradeCardPayoutFailedMessage;

  /// Notifications card title: the node published the user's own order, once their deposit (bond) locked or after creating it timed out. Only the maker sees it
  ///
  /// In en, this message translates to:
  /// **'Order published'**
  String get tradeCardOrderPublishedTitle;

  /// Notifications card body: the user's own order is now public in the order book and can be taken. Only the maker sees it
  ///
  /// In en, this message translates to:
  /// **'Your order is in the order book now, and other users can take it.'**
  String get tradeCardOrderPublishedMessage;

  /// Notifications card title (#917): the taker of the user's own order walked away (cancelled or let the waiting window lapse) and the node put the order back in the order book. Only the maker sees it
  ///
  /// In en, this message translates to:
  /// **'Order back in the book'**
  String get tradeCardTakerLeftTitle;

  /// Notifications card body (#917): the counterparty did not continue the trade; the user's own order is in the order book again and can be taken. Only the maker sees it
  ///
  /// In en, this message translates to:
  /// **'The other party did not continue the trade. Your order is back in the order book, and other users can take it.'**
  String get tradeCardTakerLeftMessage;

  /// Trade detail payout card (#823): row label before the invoice an NWC wallet generated, shortened; the whole row copies it
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get payoutInvoiceLabel;

  /// Snackbar after copying a payout invoice (#823)
  ///
  /// In en, this message translates to:
  /// **'Invoice copied'**
  String get payoutInvoiceCopied;

  /// Trade detail payout card (#823): row label before where the buyer's sats will be sent, before the seller releases them
  ///
  /// In en, this message translates to:
  /// **'Sats will go to'**
  String get payoutWillGoToLabel;

  /// Trade detail payout card (#823): row label when the node paid but more than one destination was open and its message does not say which
  ///
  /// In en, this message translates to:
  /// **'Maybe paid to'**
  String get payoutMaybePaidToLabel;

  /// Trade detail payout card (#823): the node took a later destination in place of this one before paying
  ///
  /// In en, this message translates to:
  /// **'Replaced by a later one'**
  String get payoutOutcomeReplaced;

  /// Trade detail payout card (#823): the node paid this destination or another one listed on the card; its message does not say which
  ///
  /// In en, this message translates to:
  /// **'Paid to this one or another listed here'**
  String get payoutOutcomeMaybePaid;

  /// Notifications (#811): amber line on a card whose trade is on a node other than the active one
  ///
  /// In en, this message translates to:
  /// **'Trade on node: {nodeName}'**
  String otherNodeCardLine(String nodeName);

  /// Notifications (#811): title of the dialog shown when the user taps a card whose trade is on another node
  ///
  /// In en, this message translates to:
  /// **'Trade on another node'**
  String get otherNodeCardDialogTitle;

  /// Notifications (#811): body of the dialog shown when the user taps a card whose trade is on another node; its primary action switches to that node and then opens what was tapped
  ///
  /// In en, this message translates to:
  /// **'Do you want to switch to node {nodeName}?'**
  String otherNodeCardSwitchPrompt(String nodeName);

  /// Group header above the stablecoins in the currency pickers (create order, default currency, order book filter)
  ///
  /// In en, this message translates to:
  /// **'Stablecoins'**
  String get stablecoinsGroupHeader;

  /// Group header above bitcoin on other networks (BTC, LBTC, RBTC: order currencies pegged 1:1 to bitcoin, amounts in sats) in the currency pickers, after the stablecoins (app#907)
  ///
  /// In en, this message translates to:
  /// **'Bitcoin on other networks'**
  String get bitcoinNetworksGroupHeader;

  /// Under the Market | Fixed control when the node's rates event does not quote the selected stablecoin, so Market is locked
  ///
  /// In en, this message translates to:
  /// **'This node doesn\'t quote {code} at market price. Set a fixed amount in sats.'**
  String marketPriceNotQuotedByNode(String code);

  /// Order book card on the old web address (#958).
  ///
  /// In en, this message translates to:
  /// **'Mostro has a new address'**
  String get moveBannerTitle;

  /// Why to move; keep "app.mostro.network" verbatim.
  ///
  /// In en, this message translates to:
  /// **'The web app now lives at app.mostro.network, an address of its own that keeps your words safer. Move your account there.'**
  String get moveBannerBody;

  /// Hides the move card for a day.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get moveBannerNotNow;

  /// Opens the guided move screen.
  ///
  /// In en, this message translates to:
  /// **'Move my account'**
  String get moveBannerAction;

  /// App bar title of the guided move screen; also the Settings row.
  ///
  /// In en, this message translates to:
  /// **'Move to the new address'**
  String get moveScreenTitle;

  /// Explains that the new address starts empty and the account moves with the 12 words.
  ///
  /// In en, this message translates to:
  /// **'The web app is moving to app.mostro.network. This browser keeps your account here, and the new address starts empty: your 12 words bring your account there.'**
  String get moveScreenIntro;

  /// Checklist step: unfinished trades.
  ///
  /// In en, this message translates to:
  /// **'Trades in progress'**
  String get moveStepTradesTitle;

  /// No unfinished trade.
  ///
  /// In en, this message translates to:
  /// **'No trade in progress.'**
  String get moveStepTradesNone;

  /// Unfinished trades: a warning, they come back after the import.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trade is not finished.} other{{count} trades are not finished.}} Finish them here if you can. If not, they come back on the new address when you import your words and choose the node they were made on.'**
  String moveStepTradesSome(int count);

  /// The trade check failed.
  ///
  /// In en, this message translates to:
  /// **'Could not check your trades. Trades in progress come back on the new address when you import your words and choose the node they were made on.'**
  String get moveStepTradesUnknown;

  /// Unfinished trades in full privacy mode: they do not come back after the import, so they block until acknowledged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trade is not finished.} other{{count} trades are not finished.}} Trades made in full privacy mode do not come back with your words: finish them here first, or they are lost.'**
  String moveStepTradesSomePrivate(int count);

  /// The trade check failed in full privacy mode, where trades do not come back after the import.
  ///
  /// In en, this message translates to:
  /// **'Could not check your trades. Trades made in full privacy mode do not come back with your words: finish any you have here first, or they are lost.'**
  String get moveStepTradesUnknownPrivate;

  /// Checklist step: bond payouts and Cashu ecash, which do not move.
  ///
  /// In en, this message translates to:
  /// **'Payouts and ecash'**
  String get moveStepFundsTitle;

  /// Nothing that stays behind.
  ///
  /// In en, this message translates to:
  /// **'Nothing stays behind.'**
  String get moveStepFundsNone;

  /// Payouts or ecash that are lost by moving.
  ///
  /// In en, this message translates to:
  /// **'You have a deposit payout to claim or ecash in this browser\'s wallet. They do not move with your words: collect or spend them here first, or they are lost.'**
  String get moveStepFundsSome;

  /// The check failed: they may exist.
  ///
  /// In en, this message translates to:
  /// **'Could not check for deposit payouts or ecash in this browser. Collect any you have here first, or they are lost.'**
  String get moveStepFundsUnknown;

  /// Checkbox that unblocks the move despite the loss.
  ///
  /// In en, this message translates to:
  /// **'I understand they will be lost'**
  String get moveStepFundsAcknowledge;

  /// Checklist step: the 12 words.
  ///
  /// In en, this message translates to:
  /// **'Your 12 words'**
  String get moveStepBackupTitle;

  /// Words are backed up.
  ///
  /// In en, this message translates to:
  /// **'Backed up. Keep them at hand: you will type them on the new address.'**
  String get moveStepBackupDone;

  /// Words not backed up yet.
  ///
  /// In en, this message translates to:
  /// **'Back them up first: they are what moves your account.'**
  String get moveStepBackupNeeded;

  /// Opens the backup flow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get moveStepBackupAction;

  /// Primary button: opens the new address in a new tab; keep the host verbatim.
  ///
  /// In en, this message translates to:
  /// **'Open app.mostro.network'**
  String get moveOpenNewAddress;

  /// Snackbar when the browser did not open the tab.
  ///
  /// In en, this message translates to:
  /// **'Could not open the new address. Go to app.mostro.network/#/migrate yourself.'**
  String get moveOpenFailed;

  /// Link under the move screen's button: removes the account from this browser (#958).
  ///
  /// In en, this message translates to:
  /// **'Forget my account in this browser'**
  String get moveForgetLink;

  /// Confirmation dialog title.
  ///
  /// In en, this message translates to:
  /// **'Forget your account here?'**
  String get moveForgetDialogTitle;

  /// Confirmation dialog body; keep app.mostro.network verbatim.
  ///
  /// In en, this message translates to:
  /// **'Only do this once your account works on app.mostro.network: you imported your words there and your trades came back. This browser then deletes your words, trades and chats at this address, and starts an empty account in their place.'**
  String get moveForgetDialogBody;

  /// Destructive confirm button. Same wording as moveForgetLink, the action that opens the dialog (DS-CMP-26).
  ///
  /// In en, this message translates to:
  /// **'Forget my account in this browser'**
  String get moveForgetConfirm;

  /// Snackbar after the account was forgotten.
  ///
  /// In en, this message translates to:
  /// **'Your account is forgotten in this browser.'**
  String get moveForgetDone;

  /// Snackbar when forgetting was refused; nothing changed.
  ///
  /// In en, this message translates to:
  /// **'Could not forget your account here. Nothing was changed.'**
  String get moveForgetFailed;

  /// Snackbar when the account was replaced in this session but the browser did not save it; retrying writes it again.
  ///
  /// In en, this message translates to:
  /// **'Your account was taken off this session, but this browser could not save the change. Try again.'**
  String get moveForgetNotSaved;

  /// Walkthrough link under Skip (#958): leads to importing an existing account instead of starting fresh.
  ///
  /// In en, this message translates to:
  /// **'I already use Mostro: import my words'**
  String get walkthroughImportLink;

  /// App bar title of the import screen (/migrate, #958).
  ///
  /// In en, this message translates to:
  /// **'Import your account'**
  String get migrateTitle;

  /// Heading of the import screen, for someone who already has an account.
  ///
  /// In en, this message translates to:
  /// **'Already using Mostro?'**
  String get migrateHeading;

  /// Explains that importing the 12 words brings the account, reputation and trades.
  ///
  /// In en, this message translates to:
  /// **'Bring your account here with the 12 secret words you backed up. Your reputation comes with them, and the node sends back your trades.'**
  String get migrateBody;

  /// For users moving from the old web address; keep "mostro.network/app" verbatim.
  ///
  /// In en, this message translates to:
  /// **'Moving from the old web address, mostro.network/app? Back up your words there first, then import them here.'**
  String get migrateOldAddressNote;

  /// Primary button: opens the 12-word import dialog.
  ///
  /// In en, this message translates to:
  /// **'Import my words'**
  String get migrateImportButton;

  /// Link back to the first-run walkthrough for a new user.
  ///
  /// In en, this message translates to:
  /// **'I\'m new to Mostro'**
  String get migrateStartFresh;

  /// Shown while the import runs.
  ///
  /// In en, this message translates to:
  /// **'Importing your account…'**
  String get migrateImporting;

  /// Snackbar: the import worked but the first-run flag was not saved.
  ///
  /// In en, this message translates to:
  /// **'Your account is imported, but the app could not save that setup is done. You may see the introduction again next time.'**
  String get migrateFirstRunNotSaved;

  /// Order book card when the device clock runs ahead; amount is an already localized duration such as '3 min' or '6 h'.
  ///
  /// In en, this message translates to:
  /// **'Your device clock is {amount} ahead'**
  String deviceClockAheadTitle(String amount);

  /// Order book card when the device clock runs behind; amount as in deviceClockAheadTitle.
  ///
  /// In en, this message translates to:
  /// **'Your device clock is {amount} behind'**
  String deviceClockBehindTitle(String amount);

  /// What a wrong clock breaks and how to fix it; 'automatic date and time' is the Android setting.
  ///
  /// In en, this message translates to:
  /// **'Orders, chat and your wallet may not work. Turn on automatic date and time.'**
  String get deviceClockWrongBody;

  /// Order book card when no relay gave the time. Must not say that the clock is wrong.
  ///
  /// In en, this message translates to:
  /// **'Could not check your device clock'**
  String get deviceClockUnverifiedTitle;

  /// Why the clock matters, when it could not be checked.
  ///
  /// In en, this message translates to:
  /// **'Could not get a reliable time from the relays. If your clock is wrong, orders, chat and your wallet may not work. Make sure automatic date and time is on.'**
  String get deviceClockUnverifiedBody;

  /// Opens the system's date and time settings (Android).
  ///
  /// In en, this message translates to:
  /// **'Date settings'**
  String get deviceClockOpenSettings;

  /// Minutes a device clock is off by, inside the card's title.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String deviceClockMinutes(int count);

  /// Side menu entry that opens the Support screen.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get drawerSupportMenuItem;

  /// Title of the Support screen.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportScreenTitle;

  /// Header above Mostro's own support links (Telegram, X), shown whatever node is active: they give general support and the default node's.
  ///
  /// In en, this message translates to:
  /// **'Mostro support'**
  String get supportGeneralSection;

  /// Note when the active node was added by hand: the app knows no support channels of its own.
  ///
  /// In en, this message translates to:
  /// **'The app knows no support channels for this node. Ask Mostro support above.'**
  String get supportNoNodeChannels;

  /// Spoken name of a community's website link on the Support screen (screen readers).
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get supportWebsiteLabel;

  /// Small note under Mostro's support channels: they cover general support and Mostro's own node; each community gives support on its own channels.
  ///
  /// In en, this message translates to:
  /// **'Mostro\'s general support channels, which also cover its own node. Each community is independent and gives support on its own channels.'**
  String get supportGeneralNote;

  /// Line under the active community's name, above its support channels.
  ///
  /// In en, this message translates to:
  /// **'Support from your node\'s community'**
  String get supportCommunitySubtitle;

  /// Order book and Account notice title: an identity is stored on this device but secure storage does not give it back
  ///
  /// In en, this message translates to:
  /// **'Your secret words could not be read'**
  String get identityUnreadableTitle;

  /// Order book notice body under identityUnreadableTitle
  ///
  /// In en, this message translates to:
  /// **'Close the app completely and open it again. Until then you can browse orders, but not create or take any.'**
  String get identityUnreadableBody;

  /// Account notice body under identityUnreadableTitle
  ///
  /// In en, this message translates to:
  /// **'Close the app completely and open it again. If this keeps happening, import your secret words or generate a new user.'**
  String get identityUnreadableAccountBody;

  /// Order book and Account notice title: secure storage did not take a new identity, so there is none
  ///
  /// In en, this message translates to:
  /// **'Your user could not be saved'**
  String get identityNotSavedTitle;

  /// Order book and Account notice body under identityNotSavedTitle
  ///
  /// In en, this message translates to:
  /// **'This device did not let the app save your secret words. Close the app and open it again. Until then you can browse orders, but not create or take any.'**
  String get identityNotSavedBody;

  /// Link on the order book notice that opens Account
  ///
  /// In en, this message translates to:
  /// **'Go to Account'**
  String get identityProblemOpenAccount;

  /// Snackbar after generating or importing a user that secure storage then did not keep
  ///
  /// In en, this message translates to:
  /// **'Your user could not be saved on this device. Close the app and open it again.'**
  String get identityNotSavedMessage;

  /// Snackbar when generating or importing a user is refused before anything changes, because secure storage does not keep data
  ///
  /// In en, this message translates to:
  /// **'This device cannot save a user right now, so nothing was changed. Close the app and open it again.'**
  String get identityStorageRefusedMessage;

  /// Snackbar when an import fails for a reason other than the phrase
  ///
  /// In en, this message translates to:
  /// **'The user could not be imported. Check the logs in Settings for the cause.'**
  String get importFailedMessage;

  /// Dialog title before replacing a stored user that could not be read
  ///
  /// In en, this message translates to:
  /// **'Replace the user on this device?'**
  String get replaceUnreadableIdentityTitle;

  /// Dialog body before replacing a stored user that could not be read
  ///
  /// In en, this message translates to:
  /// **'Your current user could not be read, but closing the app and opening it again may bring it back. If you continue without its secret words, you may lose it for good, along with its open trades.'**
  String get replaceUnreadableIdentityBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ca',
    'de',
    'en',
    'es',
    'fr',
    'it',
    'nl',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
