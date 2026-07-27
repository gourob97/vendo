import 'package:flutter/material.dart';

/// Corner radius tokens from DESIGN.md.
abstract final class AppRadii {
  static const double sm = 4; // 0.25rem
  static const double md = 8; // DEFAULT / cards
  static const double interactive = 12; // buttons, inputs (0.75rem)
  static const double lg = 16; // banners / promotional (1rem)
  static const double xl = 24; // 1.5rem
  static const double full = 9999;

  static const BorderRadius borderSm = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius borderMd = BorderRadius.all(Radius.circular(md));
  static const BorderRadius borderInteractive =
      BorderRadius.all(Radius.circular(interactive));
  static const BorderRadius borderLg = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius borderFull = BorderRadius.all(Radius.circular(full));
}
