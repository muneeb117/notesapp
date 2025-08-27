import 'package:flutter/material.dart';

class AppColors {
  /// App primary color
  static const Color primary = Color(0xFFC3DEDD);

  /// App Splash color
  static const Color splashColor = Color(0xFFC3DEDD);

    static const Color submitbutton = Color(0xFF82B2C0);

  /// App error color
  static const Color red = Color(0xFFFF003C);

  static const Color recordred = Color(0xFFFF7676);

    /// App Fonts color
  static const Color black = Color(0xFF000000);

  /// App background color
  static const Color backgroundLight = Color(0xFFFFFEFD);

  /// App background offlight color
  static const Color backgroundOffLight = Color(0xFFF9F9F9);

  /// App suface color
  static const Color sufaceLight = Color(0xFF212121);

  ///user details color
  static const Color userDetailsIconColor = Color(0xFF3E2772);

  /// App disable color
  static const Color disableLight = Color(0xFFE5F4FD);

  /// App hint color
  static const Color hintLight = Color(0xFF9E9E9E);

  ///profile card background color
  static Color cardBackground = const Color(0xFFF6FFFF);

  /// profile card border color
  static const Color cardBorderColor = Color(0xFFD3F1F0);


  /// Extra card border color
  static const Color backbutton = Color(0xFFF7F7F7);

  /// Extra card color
  static const Color textField = Color(0xFFFFFFFF);


  /// Details Card1
  static const Color card1 = Color(0xFFB0DCEC);
  static const Color card2 = Color(0xFFD8F4F2);
  static const Color card3 = Color(0xFFFFD5BE);
  static const Color card4 = Color(0xFFFAEECE);
  static const Color card5 = Color(0xFFF1EAE2);

  static const Color dottedBorderColor = Color(0xFFB5C1CE);



  /// App text field border colors for gradient
  static const Color textFieldBorderStart = Color(0xFFFAFAFA);
  static const Color textFieldBorderEnd = Color(0xFFEDF1F3);

  //App Google Button Boarder
  /// Google button border color
  static const Color googleButtonBorder = Color(0xFFEEEEEE);
  
  /// App text field border gradient
  static const LinearGradient textFieldBorderGradient = LinearGradient(
    colors: [textFieldBorderStart, textFieldBorderEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradient = LinearGradient(
    colors: [Color(0xFFAA8DFF), primary],
    end: Alignment.centerLeft,
    begin: Alignment.centerRight,
  );

  static const BoxShadow boxShadow = BoxShadow(
    color: Color(0x0F37620D),
    offset: Offset(0, 0),
    blurRadius: 15,
    spreadRadius: 0,
  );

  static MaterialColor primarySwatch = getColorFromHex(primary.value);

  static MaterialColor getColorFromHex(int hexValue) {
    Map<int, Color> colorMap = {
      50: Color(hexValue),
      100: Color(hexValue),
      200: Color(hexValue),
      300: Color(hexValue),
      400: Color(hexValue),
      500: Color(hexValue),
      600: Color(hexValue),
      700: Color(hexValue),
      800: Color(hexValue),
      900: Color(hexValue),
    };
    return MaterialColor(hexValue, colorMap);
  }
}
