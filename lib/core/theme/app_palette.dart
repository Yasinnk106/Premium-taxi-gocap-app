import 'package:flutter/material.dart';

class AppPalette {
  const AppPalette._();

  static const Color background = Color(0xFF020304);
  static const Color backgroundSoft = Color(0xFF06070A);
  static const Color backgroundElevated = Color(0xFF0D1014);
  static const Color surface = Color(0xFF101318);
  static const Color surfaceSoft = Color(0xFF171B21);
  static const Color panel = Color(0xFF0D1014);
  static const Color panelRaised = Color(0xFF141920);
  static const Color panelMuted = Color(0xFF202630);
  static const Color ink = Color(0xFFF6F1E8);
  static const Color muted = Color(0xFF94897B);
  static const Color line = Color(0xFF292E36);
  static const Color lineSoft = Color(0xFF343B45);
  static const Color primary = Color(0xFFD6B174);
  static const Color primarySoft = Color(0xFF3E301B);
  static const Color primaryDeep = Color(0xFF76552B);
  static const Color secondary = Color(0xFFE05959);
  static const Color secondarySoft = Color(0xFF3C1B1E);
  static const Color night = Color(0xFF050505);
  static const Color success = Color(0xFF34C17B);
  static const Color warning = Color(0xFFE2A43D);
  static const Color danger = Color(0xFFE05959);
  static const Color yellow = Color(0xFFF1CE86);
  static const Color blue = Color(0xFF7D91FF);
  static const Color orange = Color(0xFFF39A67);
  static const Color route = Color(0xFFE05E67);
  static const Color shadow = Color(0xD9000000);
  static const Color glass = Color(0xCC0E1116);
  static const Color shimmer = Color(0x0CF1D8A8);

  static const Color bg = background;
  static const Color bgAlt = backgroundSoft;
  static const LinearGradient shellGradient = appGradient;
  static const LinearGradient heroGradient = goldGradient;
  static const LinearGradient accentGradient = panelGradient;
  static const LinearGradient nightGradient = LinearGradient(
    colors: [Color(0xFF06080A), Color(0xFF10141A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient appGradient = LinearGradient(
    colors: [Color(0xFF010203), Color(0xFF06070A), Color(0xFF100F10)],
    stops: [0.0, 0.52, 1.0],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient panelGradient = LinearGradient(
    colors: [Color(0xFF0E1116), Color(0xFF141314)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF101319), Color(0xFF161A21), Color(0xFF111012)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient elevatedCardGradient = LinearGradient(
    colors: [Color(0xFF151A20), Color(0xFF0E1115)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFF0D19B), Color(0xFFD1A85D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [Color(0xFFF2E5CB), Color(0xFFE0BF83)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient buttonDarkGradient = LinearGradient(
    colors: [Color(0xFF151A20), Color(0xFF0C0F13)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient highlightGradient = LinearGradient(
    colors: [Color(0x16F2D9A7), Color(0x00F2D9A7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient fallbackMapGradient = LinearGradient(
    colors: [Color(0xFF11161D), Color(0xFF171E27), Color(0xFF0E141B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient mockMapOverlayGradient = LinearGradient(
    colors: [Color(0x12000000), Color(0x52050709), Color(0xB8020304)],
    stops: [0.0, 0.46, 1.0],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient mockMapHeroOverlayGradient = LinearGradient(
    colors: [
      Color(0xD0010204),
      Color(0xA305080B),
      Color(0x88090B10),
      Color(0xE1010204),
    ],
    stops: [0.0, 0.18, 0.58, 1.0],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient mapOverlayGradient = LinearGradient(
    colors: [Color(0x38000000), Color(0x8A04070B), Color(0xDE020304)],
    stops: [0.0, 0.42, 1.0],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
