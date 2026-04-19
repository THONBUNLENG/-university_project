import 'package:flutter/material.dart';

mixin AppColor {
  static const Color secondaryColor = Color(0xFFDAA520);
  static const Color backgroundColor = Color(0xFF2D8A90);
  static const Color darkMode = Colors.black;
  static const Color lightMode = Colors.white;
  static const Color lightChipTheme = Colors.grey;
  static const Color darkGrey = Color(0xFF939393);
  static const Color black = Colors.black;
  static const Color white = Colors.white;
  static const Color grey = Colors.grey;
  static const Color buttonColor = Color(0xff0A96A4);
  ///-------------------------------------------------------
  static const Color pink = Color(0xFFE91E63);
  static const Color lightPink = Color(0xFFF8BBD0);
  static const Color hotPink = Color(0xFFFF69B4);
  static const Color rosePink = Color(0xFFF48FB1);
  static const Color accentLightBlue = Color(0xFFF2F5FE);
  static const Color softBackground = Color(0xFFD9E4FF);
  static const Color errorRed = Color(0xFFD32F2F); // Material Red
  static const Color softRed = Color(0xFFFFEAEA);
  static const Color saleRed = Color(0xFFFF4848);
  static const Color successGreen = Color(0xFF08C514);
  static const Color gold = Color(0xFFECA61B);
  static const Color mutedRed = Color(0xFFD97474);
  static const Color blueStart = Color(0xFF004CFF);
  static const Color greenEnd = Color(0xFF17BE5A);
  static const Color mainColor = Color(0xFF004BFE);
  static const Color grey30Color = Color(0xFFF8F8F8);
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color textColor = Colors.black87;
  static const Color greyColor = Colors.grey;
  static const Color orageColor = Colors.deepOrangeAccent;
  static const Color pinkColor = Colors.pink;
  static const Color greenColor = Colors.green;
  static const Color pink100Color = Color(0xFFF81140);
  static const Color pink30Color = Color(0xFFFF5790);
  static const Color primaryColor = Color(0xFF4A2A73);
  static const Color accentGold = Color(0xFFD4AF37);
  static const Color lightGold = Color(0xFFF1D592);

  static const Color surfaceColor = Color(0xFF1C1B21);
  static const Color darkBg = Color(0xFF0F0F0F);

  static Color glassWhite = Colors.white.withValues(alpha: 0.08);
  static Color glassBorder = Colors.white.withValues(alpha: 0.15);

  static const Color brandOrange = Color(0xFFD85D22);
  static const Color primaryTeal = Color(0xFF008080);

  static const Color successSurface = Color(0xFF1E2D24);
  static const Color successText = Color(0xFF4CAF50);

  static const Color errorSurface = Color(0xFF2A1B1B);
  static const Color errorText = Color(0xFFE53935);

  static const Color warningSurface = Color(0xFF2A2415);
  static const Color warningText = Color(0xFFFFB300);

  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Colors.white;

  static const MaterialColor primarySwatch =
  MaterialColor(0xFF4A2A73, <int, Color>{
    50: Color(0xFFF1EBF7),
    100: Color(0xFFDCCCE8),
    200: Color(0xFFC5AAD7),
    300: Color(0xFFA982C2),
    400: Color(0xFF9163B2),
    500: Color(0xFF4A2A73),
    600: Color(0xFF43256B),
    700: Color(0xFF3A1F60),
    800: Color(0xFF321956),
    900: Color(0xFF230F43),
  });
}
class BrandGradient {
  static const LinearGradient luxury = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4A2A73), Color(0xFF6B3A93), Color(0xFF8B2682)],
  );

  static const LinearGradient goldMetallic = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFB8860B), Color(0xFFD4AF37), Color(0xFFF1D592)],
  );
}
class SizesIcon {
  // Icon Sizes
  static const double iconXs = 12.0;
  static const double iconSm = 16.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;

  // Button Sizes
  static const double buttonHeight = 18.0;
  static const double buttonRadius = 12.0;

  // --- ADD THESE LINES TO FIX THE ERROR ---
  static const double inputFieldRadius = 12.0;
  static const double inputFieldHeight = 56.0;
  static const double fontSizeSm = 14.0;
  static const double fontSizeMd = 16.0;
  // -----------------------------------------
}
