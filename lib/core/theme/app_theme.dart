import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primaryDark = Color(0xFF252425);
  static const Color buttonText = Color(0xFFF8F7FA);
  static const Color white = Color(0xFFFFFFFF);
  static const Color inputBackground = Color(0xFFF7F8F9);
  static const Color inputBorder = Color(0xFFE8ECF4);
  static const Color hintText = Color(0xFF8391A1);
  static const Color headingDark = Color(0xFF1E232C);
  static const Color accentYellow = Color(0xFFF4CE6A);
  static const Color priceBarBackground = Color(0xFFFFE8B2);
  static const Color pageBackground = Color(0xFFF8F7FA);
  static const Color logoutBackground = Color(0xFFFFE8B2);
  static const Color cardBackground = Color(0x0D000000);
  static const Color ratingText = Color(0xFF303539);
  static const Color reviewsText = Color(0xFFA6A6AA);
  static const Color priceLabelText = Color(0xFF616161);
  static const Color priceValueText = Color(0xFF3A3A3A);
  static const Color borderLight = Color(0x1A000000);
  static const Color deleteRed = Color(0xFFFF3B30);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color greyLight = Color(0xFFEEEEEE);
  static const Color textBlack = Color(0xFF000000);
  static const Color textBlack50 = Color(0x80000000);
  static const Color textBlack75 = Color(0xBF000000);
}

class AppTextStyles {
  static TextStyle urbanist({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w600,
    Color color = AppColors.primaryDark,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.urbanist(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle heading() => urbanist(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        color: AppColors.headingDark,
        height: 1.3,
        letterSpacing: -0.3,
      );

  static TextStyle inputHint() => urbanist(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: AppColors.hintText,
        height: 1.25,
      );

  static TextStyle buttonLabel() => urbanist(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.buttonText,
        height: 20 / 16,
      );

  static TextStyle buttonLabelWhite() => urbanist(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
        height: 20 / 16,
      );

  static TextStyle welcomeTitle() => urbanist(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryDark,
        height: 1.25,
      );

  static TextStyle sectionTitle() => urbanist(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryDark,
        height: 1.25,
      );

  static TextStyle productTitle() => urbanist(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack,
        height: 1.25,
      );

  static TextStyle productCategory() => urbanist(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack50,
        height: 1.25,
      );

  static TextStyle productRating() => urbanist(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.ratingText,
        height: 16 / 12,
      );

  static TextStyle productPrice() => urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack75,
        height: 1.25,
      );

  // Wishlist styles
  static TextStyle wishlistTitle() => urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack,
        height: 1.25,
      );

  static TextStyle wishlistPrice() => urbanist(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack75,
        height: 1.25,
      );

  static TextStyle wishlistButton() => urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack,
        height: 20 / 14,
      );

  // Product detail styles
  static TextStyle detailTitle() => urbanist(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack75,
        height: 1.25,
      );

  static TextStyle detailCategory() => urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack50,
        height: 1.25,
      );

  static TextStyle detailRating() => urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.ratingText,
        height: 16 / 14,
      );

  static TextStyle detailReviews() => urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.reviewsText,
        height: 16 / 14,
      );

  // Cart styles
  static TextStyle cartItemPrice() => urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textBlack,
        height: 1.25,
      );

  static TextStyle cartTotalLabel() => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.priceLabelText,
        height: 1.0,
      );

  // Shared price styles
  static TextStyle priceLabel() => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.priceLabelText,
        height: 1.0,
      );

  static TextStyle priceValue() => GoogleFonts.lora(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.priceValueText,
        height: 24 / 20,
      );
}

class AppButtonStyles {
  static final ButtonStyle primary = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryDark,
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(6),
    ),
  );

  static final ButtonStyle secondaryWhite = ElevatedButton.styleFrom(
    backgroundColor: AppColors.white,
    elevation: 0,
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(6),
    ),
  );
}

class AppInputDecoration {
  static InputDecoration field({
    required String hintText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: AppTextStyles.inputHint(),
      filled: true,
      fillColor: AppColors.inputBackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      constraints: const BoxConstraints(minHeight: 56),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      suffixIcon: suffixIcon,
    );
  }
}

class AppTheme {
  static const Color primaryDark = AppColors.primaryDark;
  static const Color inputBackground = AppColors.inputBackground;
  static const Color accentYellow = AppColors.accentYellow;
  static const Color priceBarBackground = AppColors.priceBarBackground;

  static ThemeData get theme => ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
        ),
        colorScheme: const ColorScheme.light(
          primary: AppColors.primaryDark,
          secondary: AppColors.accentYellow,
        ),
        useMaterial3: true,
      );
}
