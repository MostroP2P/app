import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:mostro/core/about_palette.dart';
import 'package:mostro/core/app_routes.dart';
import 'package:mostro/core/app_theme.dart';
import 'package:mostro/core/automation/automation_id.dart';
import 'package:mostro/core/automation/automation_ids.dart';
import 'package:mostro/features/about/providers/mostro_node_provider.dart';
import 'package:mostro/features/about/widgets/about_widgets.dart';
import 'package:mostro/features/order/widgets/order_detail_cards.dart'
    show orderDetailAppBar;
import 'package:mostro/features/settings/models/node_display.dart';
import 'package:mostro/features/settings/providers/mostro_nodes_provider.dart';
import 'package:mostro/features/settings/widgets/node_avatar.dart';
import 'package:mostro/features/support/providers/support_provider.dart';
import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/utils/open_external_link.dart';
import 'package:mostro/shared/widgets/redesign_app_bar.dart'
    show redesignSidePadding;
import 'package:mostro/src/rust/api/types.dart' show MostroNodeEntry;
import 'package:mostro/src/rust/api/support.dart';

/// Support (#993): Mostro's own channels, always — they give general support
/// and the default node's — and the channels of the community node the user
/// is on. The channels are compiled into the app (copied from
/// mostro.community) and chosen by Rust; a node added by hand gets a note
/// that the app knows none of its own.
class SupportScreen extends ConsumerWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final book = OrderBookPalette.of(context);
    final info = ref.watch(supportInfoProvider).valueOrNull;
    final pubkey = ref.watch(activeMostroPubkeyProvider);
    final nodes = ref.watch(mostroNodesProvider).valueOrNull ?? const [];

    return Scaffold(
      backgroundColor: book.bg,
      appBar: orderDetailAppBar(
        context,
        title: l10n.supportScreenTitle,
        onBack:
            () => context.canPop() ? context.pop() : context.go(AppRoute.home),
      ),
      body: SafeArea(
        top: false,
        child:
            info == null
                ? const SizedBox.shrink()
                : _PinWhenItFits(
                  head: _MostroSupport(links: info.general),
                  body: Column(
                    children: [
                      if (info.nodeIsUnlisted)
                        AboutNote(
                          l10n.supportNoNodeChannels,
                        ).withAutomationId(AutomationIds.supportNoNodeChannels),
                      if (info.nodeLinks.isNotEmpty)
                        _CommunitySupport(
                          entry: nodeEntryOf(pubkey, nodes),
                          name: nodeNameOf(pubkey, nodes),
                          links: info.nodeLinks,
                        ),
                    ],
                  ),
                ),
      ),
    );
  }
}

/// Keeps [head] pinned above the scrolling [body] while it takes at most
/// [_pinnedShare] of the height. Taller — large text, a small screen — it
/// scrolls with the body, or the body would have no room left.
///
/// The head is measured after a frame laid out unpinned, which looks the
/// same at the top of the scroll, and again whenever the size or the text
/// scale changes.
class _PinWhenItFits extends StatefulWidget {
  const _PinWhenItFits({required this.head, required this.body});

  final Widget head;
  final Widget body;

  @override
  State<_PinWhenItFits> createState() => _PinWhenItFitsState();
}

const double _pinnedShare = 0.5;

class _PinWhenItFitsState extends State<_PinWhenItFits> {
  final _headKey = GlobalKey();
  bool _pinned = false;
  (Size, double)? _measuredFor;

  void _measure(double height) {
    if (!mounted) return;
    final head = _headKey.currentContext?.size?.height;
    if (head == null) return;
    final pinned = head <= height * _pinnedShare;
    if (pinned != _pinned) setState(() => _pinned = pinned);
  }

  @override
  Widget build(BuildContext context) {
    final pal = AboutPalette.of(context);
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(
      builder: (context, constraints) {
        final key = (constraints.biggest, scale);
        if (key != _measuredFor) {
          _measuredFor = key;
          _pinned = false;
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => _measure(constraints.maxHeight),
          );
        }
        final head = DecoratedBox(
          key: _headKey,
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: pal.rowDivider)),
          ),
          child: widget.head,
        );
        final body = Padding(
          padding: const EdgeInsets.fromLTRB(
            redesignSidePadding,
            24,
            redesignSidePadding,
            24,
          ),
          child: widget.body,
        );
        if (!_pinned) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [head, body],
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [head, Expanded(child: SingleChildScrollView(child: body))],
        );
      },
    );
  }
}

/// The pinned head: Mostro's logo, the line on whose support it is, and
/// its channels as chips.
class _MostroSupport extends StatelessWidget {
  const _MostroSupport({required this.links});

  final List<SupportLink> links;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final book = OrderBookPalette.of(context);
    final pal = AboutPalette.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        redesignSidePadding,
        8,
        redesignSidePadding,
        18,
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: pal.logoFill,
              borderRadius: BorderRadius.circular(_logoRadius),
            ),
            child: Image.asset(
              _mostroLogo,
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
          ),
          const SizedBox(height: 8),
          Semantics(
            header: true,
            child: Text(
              l10n.supportGeneralSection,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: book.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 4),
          // Under the title, as a community's line is under its name.
          Text(
            l10n.supportGeneralNote,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              height: 1.45,
              color: book.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final link in links)
                _SupportChip(link: link).withAutomationId(
                  AutomationIds.supportGeneralLink(link.kind.name),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The active community: its picture and name, as the node selector shows
/// them, and its channels one per line.
class _CommunitySupport extends StatelessWidget {
  const _CommunitySupport({
    required this.entry,
    required this.name,
    required this.links,
  });

  final MostroNodeEntry entry;
  final String name;
  final List<SupportLink> links;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final book = OrderBookPalette.of(context);
    return Column(
      children: [
        NodeAvatar(entry: entry, size: 72, initialSize: 26),
        const SizedBox(height: 10),
        Semantics(
          header: true,
          child: Text(
            name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w600,
              color: book.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.supportCommunitySubtitle,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: book.textSecondary),
        ),
        const SizedBox(height: 8),
        for (final link in links)
          _SupportLine(
            link: link,
          ).withAutomationId(AutomationIds.supportNodeLink(link.kind.name)),
      ],
    );
  }
}

/// One of Mostro's channels: a pill with the logo and the link written out.
class _SupportChip extends StatelessWidget {
  const _SupportChip({required this.link});

  final SupportLink link;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final pal = AboutPalette.of(context);
    return _SupportLinkTap(
      link: link,
      borderRadius: BorderRadius.circular(_pillRadius),
      child: Container(
        constraints: const BoxConstraints(
          minWidth: _minTarget,
          minHeight: _minTarget,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: pal.pillFill,
          borderRadius: BorderRadius.circular(_pillRadius),
          border: Border.all(color: pal.pillBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SupportLogo(kind: link.kind, color: book.limeIcon, size: 16),
            const SizedBox(width: 8),
            // A link too long for the line wraps; it is never cut.
            Flexible(
              child: Text(
                displayedSupportLink(link),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: book.textStrong,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One of the community's channels: logo, the link written out, and the
/// external-link mark, centred on its line.
class _SupportLine extends StatelessWidget {
  const _SupportLine({required this.link});

  final SupportLink link;

  @override
  Widget build(BuildContext context) {
    final book = OrderBookPalette.of(context);
    final pal = AboutPalette.of(context);
    return _SupportLinkTap(
      link: link,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: _minTarget,
          minHeight: _minTarget,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SupportLogo(kind: link.kind, color: book.textMuted, size: 18),
            const SizedBox(width: 10),
            // A link too long for the line wraps; it is never cut.
            Flexible(
              child: Text(
                displayedSupportLink(link),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: book.textStrong,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Icon(Icons.open_in_new_rounded, size: 14, color: pal.chevron),
          ],
        ),
      ),
    );
  }
}

/// What every support link does: a link to a screen reader, naming the
/// service, and a tap that opens it outside the app.
class _SupportLinkTap extends StatelessWidget {
  const _SupportLinkTap({
    required this.link,
    required this.child,
    this.borderRadius,
  });

  final SupportLink link;
  final Widget child;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void open() => openExternalLink(context, link.url);
    // excludeSemantics drops the InkWell's tap too, so the link node
    // carries it: a screen reader can open the link, not only read it.
    return Semantics(
      link: true,
      label: '${serviceName(link.kind, l10n)}, ${displayedSupportLink(link)}',
      excludeSemantics: true,
      onTap: open,
      child: InkWell(borderRadius: borderRadius, onTap: open, child: child),
    );
  }
}

const _mostroLogo = 'assets/images/mostro_logo.webp';
const double _logoRadius = 18;
const double _pillRadius = 999;

/// Every link is at least this tall and wide (DS-CMP-6).
const double _minTarget = 48;

/// The service's logo in one tone; the website gets the globe.
class _SupportLogo extends StatelessWidget {
  const _SupportLogo({
    required this.kind,
    required this.color,
    required this.size,
  });

  final SupportLinkKind kind;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final asset = supportLogoAsset(kind);
    if (asset == null) {
      return Icon(Icons.language_rounded, size: size, color: color);
    }
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      excludeFromSemantics: true,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}

/// The bundled logo of [kind] (DS-ICO-1), or `null` for a website.
String? supportLogoAsset(SupportLinkKind kind) => switch (kind) {
  SupportLinkKind.telegram => 'assets/images/support/telegram.svg',
  SupportLinkKind.x => 'assets/images/support/x.svg',
  SupportLinkKind.instagram => 'assets/images/support/instagram.svg',
  SupportLinkKind.tikTok => 'assets/images/support/tiktok.svg',
  SupportLinkKind.discord => 'assets/images/support/discord.svg',
  SupportLinkKind.simpleX => 'assets/images/support/simplex.svg',
  SupportLinkKind.website => null,
};

/// What a screen reader says the link opens. Services are proper nouns.
String serviceName(SupportLinkKind kind, AppLocalizations l10n) =>
    switch (kind) {
      SupportLinkKind.telegram => 'Telegram',
      SupportLinkKind.x => 'X',
      SupportLinkKind.instagram => 'Instagram',
      SupportLinkKind.tikTok => 'TikTok',
      SupportLinkKind.discord => 'Discord',
      SupportLinkKind.simpleX => 'SimpleX',
      SupportLinkKind.website => l10n.supportWebsiteLabel,
    };

/// [link] as its row shows it. A SimpleX invitation is a long random key no one
/// can read, so only its server is shown (`smp4.simplex.im`); the tap still
/// opens the whole link. Every other link is written out.
String displayedSupportLink(SupportLink link) => switch (link.kind) {
  SupportLinkKind.simpleX => Uri.parse(link.url).host,
  _ => displayedSupportUrl(link.url),
};

/// [url] as the row shows it: without `https://`, `www.` or a trailing `/`
/// (`t.me/Cuba_Bitcoin`, `cubabitcoin.org/kmbalache`).
String displayedSupportUrl(String url) {
  var shown = url;
  for (final prefix in ['https://', 'www.']) {
    if (shown.startsWith(prefix)) shown = shown.substring(prefix.length);
  }
  while (shown.endsWith('/')) {
    shown = shown.substring(0, shown.length - 1);
  }
  return shown;
}
