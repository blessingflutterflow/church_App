import 'package:flutter/material.dart';

/// Spacing scale (4px base) from the Webflow design system.
class Insets {
  Insets._();
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

/// Border-radius scale. Brand canon: 4px buttons, 8px cards. Never pills for CTAs.
class Corners {
  Corners._();
  static const double xs = 2;
  static const double sm = 4; // buttons + badges
  static const double md = 8; // cards
  static const double full = 9999; // circular icon containers only

  static BorderRadius get rSm => BorderRadius.circular(sm);
  static BorderRadius get rMd => BorderRadius.circular(md);
}

/// Layered multi-stop drop shadows — the brand's only elevation cue.
class Shadows {
  Shadows._();

  /// Level 2 — Layered Drop. Featured cards needing visible lift.
  static const List<BoxShadow> layered = [
    BoxShadow(color: Color(0x0A000000), offset: Offset(0, 30), blurRadius: 18),
    BoxShadow(color: Color(0x14000000), offset: Offset(0, 13), blurRadius: 13),
    BoxShadow(color: Color(0x17000000), offset: Offset(0, 3), blurRadius: 7),
  ];

  /// Level 3 — Layered Drop Strong. Pricing / modal-level emphasis.
  static const List<BoxShadow> layeredStrong = [
    BoxShadow(color: Color(0x0F000000), offset: Offset(0, 30), blurRadius: 22),
    BoxShadow(color: Color(0x1F000000), offset: Offset(0, 13), blurRadius: 15),
    BoxShadow(color: Color(0x1F000000), offset: Offset(0, 3), blurRadius: 8),
  ];
}
