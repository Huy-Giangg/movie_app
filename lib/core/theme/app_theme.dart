import 'package:flutter/material.dart';
import 'package:movie_app/core/constants/app_colors.dart';

/// Cấu hình Font và Size chữ chuẩn cho Movie App
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      
      // Cấu hình Font mặc định toàn app
      fontFamily: 'Roboto',

      // Cấu hình Chi tiết Size & Weight cho từng loại Text
      textTheme: const TextTheme(
        // 1. Tên phim lớn ở trang Details ("Under Paris")
        headlineLarge: TextStyle(
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          height: 1.2,
        ),

        // 2. Tiêu đề các Section ("My List", "Recommanded", "Actors")
        headlineMedium: TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),

        // 3. Tên phim trên Banner Carousel hoặc Poster Card
        titleLarge: TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),

        // 4. Subtitle / Tên người dùng ("Aymen Missaoui"), Tên diễn viên
        titleMedium: TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),

        // 5. Nội dung mô tả phim (Overview / Synopsis)
        bodyMedium: TextStyle(
          fontSize: 13.0,
          fontWeight: FontWeight.normal,
          color: AppColors.textSecondary,
          height: 1.4,
        ),

        // 6. Nhãn thông tin nhỏ (Thời lượng phim "1h 44min", Thể loại, Rating)
        bodySmall: TextStyle(
          fontSize: 12.0,
          fontWeight: FontWeight.w500,
          color: AppColors.textSecondary,
        ),

        // 7. Text trên nút bấm (Ví dụ: "Open IMDb")
        labelLarge: TextStyle(
          fontSize: 15.0,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),

        // 8. Text trên Filter Chips (Action, Drama, Comedy...)
        labelMedium: TextStyle(
          fontSize: 13.0,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}