import 'package:flutter/material.dart';

import 'package:mostro/l10n/app_localizations.dart';
import 'package:mostro/shared/mascot/mostro_mood.dart';

/// The badge Mostro wears on a date it dresses up for ([MostroSeason]).
///
/// Must be a child of a [Stack] sized to the mascot: it returns a
/// [Positioned] placed against that box. The offsets are tuned to the
/// artwork, whose head sits in the upper-left of the bolt, so the hat lands
/// on the head and the other badges sit clear of the silhouette.
class MascotSeasonBadge extends StatelessWidget {
  const MascotSeasonBadge({
    super.key,
    required this.season,
    required this.mascotHeight,
    this.scale = 1,
  });

  final MostroSeason season;

  /// Height of the mascot this badge rides on; everything scales off it.
  final double mascotHeight;

  /// Multiplies the badge's size; the placement stays anchored to the
  /// mascot. The header asks for [headerBadgeScale].
  final double scale;

  /// The artwork is 199 × 288, and the badge is placed against that box.
  static const double mascotAspect = 199 / 288;

  @override
  Widget build(BuildContext context) {
    final emoji = seasonEmoji(season);
    if (emoji == null) return const Positioned.fill(child: SizedBox.shrink());

    final height = mascotHeight;
    final width = height * mascotAspect;
    final size = height * 0.38 * scale;

    // The pumpkin is a hat, so it sits on the skull: in this artwork the head
    // fills the upper half and its crown is just right of centre. The rest
    // hang off the right, clear of the bolt's tip.
    final isHat = season == MostroSeason.whitepaper;

    return Positioned(
      top: isHat ? -size * 0.50 : height * 0.30,
      left: isHat ? width * 0.16 : null,
      right: isHat ? null : -width * 0.30,
      child: ExcludeSemantics(
        child: Text(emoji, style: TextStyle(fontSize: size, height: 1)),
      ),
    );
  }
}

/// How much bigger [season]'s badge is drawn on the header mascot. The
/// holiday badges are 20 % bigger there, where the mascot is small; the
/// Bitcoin dates and the drawer's big mascot keep the plain size.
double headerBadgeScale(MostroSeason season) => switch (season) {
  MostroSeason.advent ||
  MostroSeason.christmas ||
  MostroSeason.christmastide ||
  MostroSeason.newYear => 1.2,
  MostroSeason.whitepaper ||
  MostroSeason.genesis ||
  MostroSeason.pizzaDay ||
  MostroSeason.none => 1,
};

/// What Mostro has to say when tapped on [season], or null on an ordinary
/// day.
///
/// The genesis line is a quotation from The Times, and reads the same in
/// every locale by design.
String? seasonMessage(AppLocalizations l10n, MostroSeason season) =>
    switch (season) {
      MostroSeason.whitepaper => l10n.easterEggWhitepaper,
      MostroSeason.genesis => l10n.easterEggGenesis,
      MostroSeason.pizzaDay => l10n.easterEggPizzaDay,
      MostroSeason.advent => l10n.easterEggAdvent,
      MostroSeason.christmas => l10n.easterEggChristmas,
      MostroSeason.christmastide => l10n.easterEggChristmastide,
      MostroSeason.newYear => l10n.easterEggNewYear,
      MostroSeason.none => null,
    };
