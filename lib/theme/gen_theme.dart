import 'package:material_ui/material_ui.dart';
import 'package:portfolio6/theme/_theme.dart';

extension ThemeBuildContextExtensions on BuildContext {
  ThemeData get theme {
    return Theme.of(this);
  }
}

extension ThemeDataExtensions on ThemeData {
  Duration get basicAnimationDuration {
    return const Duration(milliseconds: 300);
  }

  Curve get basicAnimationCurve {
    return Curves.ease;
  }

  Color get primary {
    return colorScheme.primary;
  }

  Color get secondary {
    return colorScheme.secondary;
  }

  double defaultPageHorizontalPadding(BuildContext context) {
    final double maxWidth = MediaQuery.sizeOf(context).width;
    if (maxWidth < 600) {
      return 16;
    }

    return 32.0;
  }

  double defaultPageVerticalPadding(BuildContext context) {
    final double maxHeight = MediaQuery.sizeOf(context).height;
    if (maxHeight < 800) {
      return 48;
    }

    return 64;
  }

  double defaultSpacing(BuildContext context) {
    return 72;
  }

  double get cardSpacing {
    return 24.0;
  }

  double get maxHorizontalCardWidth {
    return 580;
  }

  double get cornerCut {
    return 24;
  }
}

class GenTheme {
  const GenTheme();

  static const double _snackBarMaxWidth = 400;
  static const double _snackBarMargin = 24;

  /// Insets keeping the snackbar at most [_snackBarMaxWidth] wide, centered,
  /// with at least [_snackBarMargin] on the sides.
  static EdgeInsets snackBarInsets(double screenWidth) {
    final horizontal = ((screenWidth - _snackBarMaxWidth) / 2).clamp(_snackBarMargin, double.infinity);
    return EdgeInsets.symmetric(horizontal: horizontal, vertical: _snackBarMargin);
  }

  ThemeData build() {
    final ColorScheme colorScheme = const .dark(
      surface: Color(0xFF_18_18_18),
      primary: Colors.white,
      secondary: Colors.amberAccent,
      error: Colors.redAccent,
    );

    final hovered = _hoveredColor(colorScheme.secondary.withAlpha(200));

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      snackBarTheme: _snackBar(
        colorScheme: colorScheme,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          splashFactory: NoSplash.splashFactory,
          foregroundColor: hovered,
          overlayColor: _singleColor(Colors.transparent),
          iconColor: _singleColor(Colors.black),
        ),
      ),
      iconTheme: const IconThemeData(
        color: Colors.black,
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          overlayColor: _singleColor(Colors.transparent),
          foregroundColor: hovered,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: colorScheme.secondary),
          borderRadius: const BorderRadius.all(Radius.zero),
        ),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.zero),
        ),
      ),
      pageTransitionsTheme: PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          for (TargetPlatform platform in TargetPlatform.values) platform: _PageTransitionBuilder(),
        },
      ),
      chipTheme: const ChipThemeData(
        shape: RoundedRectangleBorder(),
      ),

      // Set to kontanter so that it's obvious that it needs to be more specific.
      fontFamily: FontFamily.kontanter.assetName,
      textTheme: _textTheme(),
    );
  }

  TextTheme _textTheme() {
    return TextTheme(
      headlineLarge: TextStyle(
        fontFamily: FontFamily.inter.assetName,
      ),
      headlineMedium: TextStyle(
        fontFamily: FontFamily.inter.assetName,
      ),
      headlineSmall: TextStyle(
        fontFamily: FontFamily.inter.assetName,
        fontWeight: FontWeight.w700,
      ),

      titleLarge: TextStyle(
        fontFamily: FontFamily.inter.assetName,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontFamily: FontFamily.inter.assetName,
      ),
      titleSmall: TextStyle(
        fontFamily: FontFamily.inter.assetName,
      ),

      bodyLarge: TextStyle(
        fontFamily: FontFamily.assistant.assetName,
      ),
      bodyMedium: TextStyle(
        fontFamily: FontFamily.assistant.assetName,
      ),
      bodySmall: TextStyle(
        fontFamily: FontFamily.assistant.assetName,
      ),
    );
  }

  SnackBarThemeData _snackBar({
    required ColorScheme colorScheme,
  }) {
    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Color.lerp(
        colorScheme.surface,
        Colors.black,
        0.5,
      ),
      insetPadding: const EdgeInsets.all(_snackBarMargin),
      contentTextStyle: TextStyle(
        color: colorScheme.primary,
      ),
      shape: const BeveledRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
    );
  }

  WidgetStateProperty<Color> _singleColor(Color color) {
    return WidgetStateProperty.all(color);
  }

  WidgetStateProperty<Color?> _hoveredColor(
    Color color, {
    Color? fallback,
  }) {
    return WidgetStateProperty.resolveWith<Color?>(
      (Set<WidgetState> states) {
        if (states.contains(WidgetState.hovered)) {
          return color;
        }

        return fallback;
      },
    );
  }
}

class _PageTransitionBuilder extends PageTransitionsBuilder {
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
      child: child,
    );
  }
}
