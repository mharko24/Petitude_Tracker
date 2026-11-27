import 'package:flutter/material.dart';

/// Palette from the product brief (teal / blue / orange) with the attachment's
/// veterinary palette kept as supporting colors.
abstract final class AppColors {
  static const Color teal = Color(0xFF00897B);
  static const Color tealDark = Color(0xFF00695C);
  static const Color blue = Color(0xFF1565C0);
  static const Color orange = Color(0xFFFF7043);

  static const Color forest = Color(0xFF105332);
  static const Color sage = Color(0xFF5D8772);
  static const Color amber = Color(0xFFC88417);
  static const Color highlight = Color(0xFFF9B500);

  static const Color background = Color(0xFFF7FAF8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF111827);
  static const Color mutedText = Color(0xFF6B7280);
  static const Color outline = Color(0xFFDCE7E1);
  static const Color danger = Color(0xFFC62828);
  static const Color success = Color(0xFF2E7D32);

  static const Color darkCanvas = Color(0xFF07110F);
  static const Color darkCard = Color(0xFF111D20);
  static const Color darkCardAlt = Color(0xFF152328);
  static const Color mint = Color(0xFF25DCC2);
  static const Color mintSoft = Color(0xFF70E6D2);
  static const Color darkText = Color(0xFFF4F7F7);
  static const Color darkTextSecondary = Color(0xFFAAB7BF);
  static const Color darkTextMuted = Color(0xFF74838B);
  static const Color darkBorder = Color(0xFF29383C);
  static const Color vividSuccess = Color(0xFF42DCA0);
  static const Color warning = Color(0xFFFF9B62);
  static const Color notification = Color(0xFFFF647D);

  static const List<Color> petAvatars = <Color>[
    teal,
    blue,
    orange,
    sage,
    amber,
    forest,
  ];
}
