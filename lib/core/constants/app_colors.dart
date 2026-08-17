import 'package:flutter/material.dart';

/// Định nghĩa bảng màu chính xác theo thiết kế ứng dụng Movie UI
class AppColors {
  AppColors._();

  // Nền chính và Surface
  static const Color background = Color(0xFF1E1E2C);      // Dark navy background
  static const Color surface = Color(0xFF2B2B3D);         // Card/Container background
  static const Color searchBackground = Color(0xFF13131E); // Search input background

  // Màu Thương hiệu & Accent
  static const Color primary = Color(0xFF5B4DFF);         // Purple (Active Category, Primary Button)
  static const Color primaryLight = Color(0xFF7366FF);    // Lighter purple variant
  static const Color accentRed = Color(0xFFE50914);       // Red (Play button icon, Favorite Heart)
  static const Color accentYellow = Color(0xFFFBC02D);    // Yellow (Star rating)
  static const Color imdbButton = Color(0xFFEEC213);      // IMDb accent yellow button

  // Màu Text
  static const Color textPrimary = Color(0xFFFFFFFF);     // White text chính
  static const Color textSecondary = Color(0xFF9E9EAF);   // Grey subtext (Genres, Duration, Unselected)
  static const Color textMuted = Color(0xFF6C6C80);       // Muted info text
  static const Color textRedAccent = Color(0xFFE53935);   // Highlight text ("Show More")

  // Chip & Tag backgrounds
  static const Color chipSelected = Color(0xFF4C38FF);    // Active Category Chip
  static const Color chipUnselected = Color(0xFF2B2B3D);  // Inactive Category Chip
  static const Color tagBackground = Color(0xFF2A2A38);   // Tag background (+18, Action, Rating)

  // Carousel & Indicators
  static const Color indicatorActive = Color(0xFF5B4DFF);
  static const Color indicatorInactive = Color(0xFF38384D);

  // Borders & Dividers
  static const Color border = Color(0xFF2E2E40);
  static const Color transparent = Colors.transparent;
}