import 'package:flutter/material.dart';

class AppStyles {
  static TextStyle get appBarStyle =>
      TextStyle(fontSize: 24, fontWeight: FontWeight.bold);
  static TextStyle get videoTitle =>
      TextStyle(fontSize: 16, fontWeight: FontWeight.w500);
  static TextStyle get badgeStyle =>
      TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600);
  static TextStyle get textOverlayStyle => TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.bold,
        shadows: [
          Shadow(color: Colors.black, blurRadius: 6),
        ],
      );
}
