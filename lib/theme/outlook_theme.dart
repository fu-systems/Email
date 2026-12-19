import 'package:flutter/material.dart';

/// The colors of one Office theme: [OutlookPalette.light] (Outlook 2013's
/// white) or [OutlookPalette.dark].
class OutlookPalette {
  final Brightness brightness;

  // Brand
  final Color primaryBlue;
  final Color darkBlue;
  final Color lightBlue;
  final Color accentBlue;

  // Surfaces
  /// Title bars, the FILE tab and File's pane.
  final Color titleBarBackground;
  final Color surface;
  final Color ribbonBackground;
  final Color ribbonTabActive;
  final Color ribbonTabInactive;
  final Color folderPaneBackground;
  final Color messageListBackground;
  final Color readingPaneBackground;
  final Color statusBarBackground;
  final Color dividerColor;
  final Color hoverColor;
  final Color tooltipBackground;
  final Color scrollbarThumb;

  /// Gray boxes on a surface (attachment chips, "pictures blocked").
  final Color panelBackground;
  final Color listDivider;

  /// Yellow and red message bars.
  final Color infoBarBackground;
  final Color infoBarBorder;

  /// The softer border of bars inside forms (the appointment editor).
  final Color infoBarOutline;
  final Color infoBarIcon;
  final Color errorBarBackground;

  // Selection
  final Color selectedItemBackground;
  final Color selectedItemBorder;
  final Color unreadIndicator;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textOnPrimary;
  final Color textLink;

  // Navigation bar
  final Color navBarBackground;
  final Color navBarActiveBackground;
  final Color navBarActiveText;
  final Color navBarInactiveText;

  // Messages
  final Color unreadMessageBackground;
  final Color readMessageBackground;
  final Color flaggedColor;
  final Color draftColor;
  final Color errorText;

  // Calendar
  final Color calendarToday;
  final Color calendarSelected;
  final Color calendarEventDefault;
  final Color calendarEventGreen;
  final Color calendarEventRed;
  final Color calendarEventOrange;
  final Color calendarEventPurple;
  final Color calendarGridLine;
  final Color calendarHalfHourLine;
  final Color calendarOffHours;
  final Color calendarOtherMonth;
  final Color calendarSelectionOutline;

  const OutlookPalette({
    required this.brightness,
    required this.primaryBlue,
    required this.darkBlue,
    required this.lightBlue,
    required this.accentBlue,
    required this.titleBarBackground,
    required this.surface,
    required this.ribbonBackground,
    required this.ribbonTabActive,
    required this.ribbonTabInactive,
    required this.folderPaneBackground,
    required this.messageListBackground,
    required this.readingPaneBackground,
    required this.statusBarBackground,
    required this.dividerColor,
    required this.hoverColor,
    required this.tooltipBackground,
    required this.scrollbarThumb,
    required this.panelBackground,
    required this.listDivider,
    required this.infoBarBackground,
    required this.infoBarBorder,
    required this.infoBarOutline,
    required this.infoBarIcon,
    required this.errorBarBackground,
    required this.selectedItemBackground,
    required this.selectedItemBorder,
    required this.unreadIndicator,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textOnPrimary,
    required this.textLink,
    required this.navBarBackground,
    required this.navBarActiveBackground,
    required this.navBarActiveText,
    required this.navBarInactiveText,
    required this.unreadMessageBackground,
    required this.readMessageBackground,
    required this.flaggedColor,
    required this.draftColor,
    required this.errorText,
    required this.calendarToday,
    required this.calendarSelected,
    required this.calendarEventDefault,
    required this.calendarEventGreen,
    required this.calendarEventRed,
    required this.calendarEventOrange,
    required this.calendarEventPurple,
    required this.calendarGridLine,
    required this.calendarHalfHourLine,
    required this.calendarOffHours,
    required this.calendarOtherMonth,
    required this.calendarSelectionOutline,
  });

  /// Outlook 2013: a white window with a light gray folder pane.
  static const light = OutlookPalette(
    brightness: Brightness.light,
    primaryBlue: Color(0xFF2B579A),
    darkBlue: Color(0xFF1E3F73),
    lightBlue: Color(0xFF0072C6),
    accentBlue: Color(0xFF2A8DD4),
    titleBarBackground: Color(0xFF2B579A),
    surface: Colors.white,
    ribbonBackground: Color(0xFFF3F3F3),
    ribbonTabActive: Colors.white,
    ribbonTabInactive: Color(0xFFE8E8E8),
    folderPaneBackground: Color(0xFFF6F6F6),
    messageListBackground: Colors.white,
    readingPaneBackground: Colors.white,
    statusBarBackground: Color(0xFF2B579A),
    dividerColor: Color(0xFFD4D4D4),
    hoverColor: Color(0xFFE5F1FB),
    tooltipBackground: Color(0xFFF1F1F1),
    scrollbarThumb: Color(0xFFBBBBBB),
    panelBackground: Color(0xFFF2F2F2),
    listDivider: Color(0xFFEAEAEA),
    infoBarBackground: Color(0xFFFFF4CE),
    infoBarBorder: Color(0xFFE8D48A),
    infoBarOutline: Color(0xFFF2DE9B),
    infoBarIcon: Color(0xFF8A6D00),
    errorBarBackground: Color(0xFFFDE7E9),
    selectedItemBackground: Color(0xFFCDE1F9),
    selectedItemBorder: Color(0xFF7ABAED),
    unreadIndicator: Color(0xFF2B579A),
    textPrimary: Color(0xFF333333),
    textSecondary: Color(0xFF666666),
    textMuted: Color(0xFF999999),
    textOnPrimary: Colors.white,
    textLink: Color(0xFF0072C6),
    navBarBackground: Color(0xFFEDEDED),
    navBarActiveBackground: Color(0xFF2B579A),
    navBarActiveText: Colors.white,
    navBarInactiveText: Color(0xFF444444),
    unreadMessageBackground: Colors.white,
    readMessageBackground: Color(0xFFF9F9F9),
    flaggedColor: Color(0xFFE81123),
    draftColor: Color(0xFFD83B01),
    errorText: Color(0xFFD32F2F),
    calendarToday: Color(0xFF2B579A),
    calendarSelected: Color(0xFFCDE1F9),
    calendarEventDefault: Color(0xFF2B579A),
    calendarEventGreen: Color(0xFF107C10),
    calendarEventRed: Color(0xFFE81123),
    calendarEventOrange: Color(0xFFD83B01),
    calendarEventPurple: Color(0xFF5C2D91),
    calendarGridLine: Color(0xFFE1E1E1),
    calendarHalfHourLine: Color(0xFFECECEC),
    calendarOffHours: Color(0xFFF4F7FB),
    calendarOtherMonth: Color(0xFFF7F7F7),
    calendarSelectionOutline: Color(0xFF1B1B1B),
  );

  /// Office's dark gray: dark panes with the same blue accents, a little
  /// lighter so they stand out.
  static const dark = OutlookPalette(
    brightness: Brightness.dark,
    primaryBlue: Color(0xFF4A90E2),
    darkBlue: Color(0xFF1E3F73),
    lightBlue: Color(0xFF4FA3E8),
    accentBlue: Color(0xFF4FA3E8),
    titleBarBackground: Color(0xFF2B579A),
    surface: Color(0xFF1F1F1F),
    ribbonBackground: Color(0xFF2B2B2B),
    ribbonTabActive: Color(0xFF2B2B2B),
    ribbonTabInactive: Color(0xFF333333),
    folderPaneBackground: Color(0xFF262626),
    messageListBackground: Color(0xFF1F1F1F),
    readingPaneBackground: Color(0xFF1F1F1F),
    statusBarBackground: Color(0xFF2B579A),
    dividerColor: Color(0xFF404040),
    hoverColor: Color(0xFF2D3A48),
    tooltipBackground: Color(0xFF3A3A3A),
    scrollbarThumb: Color(0xFF5A5A5A),
    panelBackground: Color(0xFF2C2C2C),
    listDivider: Color(0xFF2E2E2E),
    infoBarBackground: Color(0xFF3B3420),
    infoBarBorder: Color(0xFF6B5A1E),
    infoBarOutline: Color(0xFF6B5A1E),
    infoBarIcon: Color(0xFFE0B94A),
    errorBarBackground: Color(0xFF45262A),
    selectedItemBackground: Color(0xFF264F78),
    selectedItemBorder: Color(0xFF3F74AD),
    unreadIndicator: Color(0xFF4FA3E8),
    textPrimary: Color(0xFFE6E6E6),
    textSecondary: Color(0xFFB4B4B4),
    textMuted: Color(0xFF8C8C8C),
    textOnPrimary: Colors.white,
    textLink: Color(0xFF6CB4F0),
    navBarBackground: Color(0xFF2B2B2B),
    navBarActiveBackground: Color(0xFF2B579A),
    navBarActiveText: Colors.white,
    navBarInactiveText: Color(0xFFCCCCCC),
    unreadMessageBackground: Color(0xFF1F1F1F),
    readMessageBackground: Color(0xFF232323),
    flaggedColor: Color(0xFFFF5A5F),
    draftColor: Color(0xFFFF7A45),
    errorText: Color(0xFFFF8A80),
    calendarToday: Color(0xFF3A78C4),
    calendarSelected: Color(0xFF264F78),
    calendarEventDefault: Color(0xFF3A78C4),
    calendarEventGreen: Color(0xFF2E8B2E),
    calendarEventRed: Color(0xFFD13438),
    calendarEventOrange: Color(0xFFCA5010),
    calendarEventPurple: Color(0xFF7A4CB5),
    calendarGridLine: Color(0xFF3A3A3A),
    calendarHalfHourLine: Color(0xFF303030),
    calendarOffHours: Color(0xFF242A31),
    calendarOtherMonth: Color(0xFF262626),
    calendarSelectionOutline: Color(0xFFF0F0F0),
  );
}

/// Outlook 2013-inspired theme for Look In.
///
/// Outlook 2013 used a flat, Metro-influenced design with a blue accent,
/// white ribbon area, light gray navigation pane, and clean typography.
///
/// The colors come from [palette], light or dark (File > Options > Office
/// Theme). Switching it rebuilds the whole window (see `ThemeSwitcher`), so
/// widgets read them here instead of keeping them.
class OutlookTheme {
  OutlookTheme._();

  static OutlookPalette palette = OutlookPalette.light;

  static bool get isDark => palette.brightness == Brightness.dark;

  // ─── Brand Colors ──────────────────────────────────────────────────
  static Color get primaryBlue => palette.primaryBlue;
  static Color get darkBlue => palette.darkBlue;
  static Color get lightBlue => palette.lightBlue;
  static Color get accentBlue => palette.accentBlue;

  // ─── Surface Colors ────────────────────────────────────────────────
  /// Dialogs, lists and other plain backgrounds.
  static Color get surface => palette.surface;
  static Color get titleBarBackground => palette.titleBarBackground;
  static Color get ribbonBackground => palette.ribbonBackground;
  static Color get ribbonTabActive => palette.ribbonTabActive;
  static Color get ribbonTabInactive => palette.ribbonTabInactive;
  static Color get folderPaneBackground => palette.folderPaneBackground;
  static Color get messageListBackground => palette.messageListBackground;
  static Color get readingPaneBackground => palette.readingPaneBackground;
  static Color get statusBarBackground => palette.statusBarBackground;
  static Color get dividerColor => palette.dividerColor;
  static Color get hoverColor => palette.hoverColor;
  static Color get panelBackground => palette.panelBackground;
  static Color get listDivider => palette.listDivider;
  static Color get infoBarBackground => palette.infoBarBackground;
  static Color get infoBarBorder => palette.infoBarBorder;
  static Color get infoBarOutline => palette.infoBarOutline;
  static Color get infoBarIcon => palette.infoBarIcon;
  static Color get errorBarBackground => palette.errorBarBackground;

  /// Message bodies stay black on white in both themes, as they are sent
  /// (see [Paper]).
  static const Color paper = Colors.white;

  // ─── Selection Colors ──────────────────────────────────────────────
  static Color get selectedItemBackground => palette.selectedItemBackground;
  static Color get selectedItemBorder => palette.selectedItemBorder;
  static Color get unreadIndicator => palette.unreadIndicator;

  // ─── Text Colors ───────────────────────────────────────────────────
  static Color get textPrimary => palette.textPrimary;
  static Color get textSecondary => palette.textSecondary;
  static Color get textMuted => palette.textMuted;
  static Color get textOnPrimary => palette.textOnPrimary;
  static Color get textLink => palette.textLink;
  static Color get errorText => palette.errorText;

  // ─── Navigation Bar Colors ─────────────────────────────────────────
  static Color get navBarBackground => palette.navBarBackground;
  static Color get navBarActiveBackground => palette.navBarActiveBackground;
  static Color get navBarActiveText => palette.navBarActiveText;
  static Color get navBarInactiveText => palette.navBarInactiveText;

  // ─── Message Colors ────────────────────────────────────────────────
  static Color get unreadMessageBackground => palette.unreadMessageBackground;
  static Color get readMessageBackground => palette.readMessageBackground;
  static Color get flaggedColor => palette.flaggedColor;
  static Color get draftColor => palette.draftColor;

  // ─── Calendar Colors ───────────────────────────────────────────────
  static Color get calendarToday => palette.calendarToday;
  static Color get calendarSelected => palette.calendarSelected;
  static Color get calendarEventDefault => palette.calendarEventDefault;
  static Color get calendarEventGreen => palette.calendarEventGreen;
  static Color get calendarEventRed => palette.calendarEventRed;
  static Color get calendarEventOrange => palette.calendarEventOrange;
  static Color get calendarEventPurple => palette.calendarEventPurple;
  static Color get calendarGridLine => palette.calendarGridLine;
  static Color get calendarHalfHourLine => palette.calendarHalfHourLine;
  static Color get calendarOffHours => palette.calendarOffHours;
  static Color get calendarOtherMonth => palette.calendarOtherMonth;
  static Color get calendarSelectionOutline => palette.calendarSelectionOutline;

  // ─── Sizes ─────────────────────────────────────────────────────────
  static const double ribbonHeight = 110.0;
  static const double ribbonTabHeight = 28.0;
  static const double statusBarHeight = 24.0;
  static const double folderPaneWidth = 220.0;
  static const double messageListWidth = 320.0;
  static const double navigationBarHeight = 36.0;
  static const double sidebarIconSize = 18.0;

  // ─── Text Styles ───────────────────────────────────────────────────
  static const String fontFamily = 'Segoe UI';
  // Fallback fonts for Linux where Segoe UI isn't available
  static const List<String> fontFamilyFallback = [
    'Noto Sans',
    'Ubuntu',
    'Cantarell',
    'Liberation Sans',
    'Arial',
    'sans-serif',
  ];

  static TextStyle get titleBarStyle => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: textOnPrimary,
    letterSpacing: 0.5,
  );

  static TextStyle get ribbonTabStyle => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textPrimary,
  );

  static TextStyle get ribbonTabActiveStyle => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: primaryBlue,
  );

  static TextStyle get ribbonButtonLabel => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: textPrimary,
  );

  static TextStyle get ribbonGroupLabel => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: textMuted,
  );

  static TextStyle get folderLabelStyle => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: textPrimary,
  );

  static TextStyle get folderLabelBoldStyle => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );

  static TextStyle get messageSubjectUnread => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );

  static TextStyle get messageSubjectRead => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: textSecondary,
  );

  static TextStyle get messageSenderUnread => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );

  static TextStyle get messageSenderRead => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: textPrimary,
  );

  static TextStyle get messagePreview => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textMuted,
  );

  static TextStyle get messageDate => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: textMuted,
  );

  static TextStyle get readingPaneSubject => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 20,
    fontWeight: FontWeight.w300,
    color: textPrimary,
  );

  static TextStyle get readingPaneSender => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );

  static TextStyle get readingPaneRecipient => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textSecondary,
  );

  static TextStyle get statusBarStyle => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: textOnPrimary,
  );

  // ─── Flutter ThemeData ─────────────────────────────────────────────
  static ThemeData get themeData {
    final dark = isDark;
    return ThemeData(
      useMaterial3: false,
      brightness: palette.brightness,
      fontFamily: fontFamily,
      primaryColor: primaryBlue,
      scaffoldBackgroundColor: surface,
      // Light keeps Material's own canvas (#FAFAFA) for menus.
      canvasColor: dark ? surface : null,
      cardColor: surface,
      colorScheme: dark
          ? ColorScheme.dark(
              primary: primaryBlue,
              secondary: lightBlue,
              secondaryContainer: selectedItemBackground,
              onSecondaryContainer: textPrimary,
              surface: surface,
              onPrimary: textOnPrimary,
              onSecondary: textOnPrimary,
              onSurface: textPrimary,
              error: errorText,
            )
          : ColorScheme.light(
              primary: primaryBlue,
              secondary: lightBlue,
              surface: surface,
              onPrimary: textOnPrimary,
              onSecondary: textOnPrimary,
              onSurface: textPrimary,
            ),
      // Material 2 uses titleMedium for text fields, dropdowns and list
      // tiles; its 16px default is too large next to the 13px desktop UI.
      textTheme:
          (dark
                  ? ThemeData(
                      useMaterial3: false,
                      brightness: Brightness.dark,
                    ).textTheme.apply(
                      fontFamily: fontFamily,
                      bodyColor: textPrimary,
                      displayColor: textPrimary,
                    )
                  : const TextTheme())
              .copyWith(
                titleMedium: TextStyle(fontSize: 13, color: textPrimary),
              ),
      appBarTheme: AppBarTheme(
        backgroundColor: titleBarBackground,
        foregroundColor: textOnPrimary,
        elevation: 0,
        titleTextStyle: titleBarStyle,
      ),
      dividerTheme: DividerThemeData(
        color: dividerColor,
        thickness: 1,
        space: 1,
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(palette.scrollbarThumb),
        thickness: WidgetStateProperty.all(6.0),
        radius: const Radius.circular(3),
      ),
      tooltipTheme: TooltipThemeData(
        textStyle: TextStyle(
          fontFamily: fontFamily,
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 12,
          color: textPrimary,
        ),
        decoration: BoxDecoration(
          color: palette.tooltipBackground,
          border: Border.fromBorderSide(BorderSide(color: dividerColor)),
        ),
        waitDuration: const Duration(milliseconds: 500),
      ),
      // The snack bar is dark in the light theme and light in the dark; its
      // action (Undo after Send) is read when the bar is built.
      snackBarTheme: SnackBarThemeData(
        actionTextColor: dark ? titleBarBackground : const Color(0xFF9FD0FF),
      ),
      popupMenuTheme: dark
          ? PopupMenuThemeData(color: palette.ribbonBackground)
          : null,
      checkboxTheme: dark
          ? CheckboxThemeData(
              fillColor: WidgetStateProperty.resolveWith(
                (states) =>
                    states.contains(WidgetState.selected) ? lightBlue : null,
              ),
              checkColor: WidgetStateProperty.all(surface),
            )
          : null,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: dark ? palette.titleBarBackground : primaryBlue,
          foregroundColor: textOnPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontFamilyFallback: fontFamilyFallback,
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          side: BorderSide(color: dividerColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontFamilyFallback: fontFamilyFallback,
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      textButtonTheme: dark
          ? TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: lightBlue),
            )
          : null,
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: dividerColor),
          borderRadius: const BorderRadius.all(Radius.circular(2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: lightBlue, width: 2),
          borderRadius: const BorderRadius.all(Radius.circular(2)),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        isDense: true,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(2)),
        ),
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontFamilyFallback: fontFamilyFallback,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
      ),
    );
  }

  /// The light theme, for message bodies in a dark window.
  static ThemeData get paperThemeData {
    final current = palette;
    palette = OutlookPalette.light;
    try {
      return themeData;
    } finally {
      palette = current;
    }
  }

  // ─── Decoration Helpers ────────────────────────────────────────────
  static BoxDecoration get ribbonDecoration => BoxDecoration(
    color: ribbonBackground,
    border: Border(bottom: BorderSide(color: dividerColor)),
  );

  static BoxDecoration get folderPaneDecoration => BoxDecoration(
    color: folderPaneBackground,
    border: Border(right: BorderSide(color: dividerColor)),
  );

  static BoxDecoration get messageListDecoration => BoxDecoration(
    color: messageListBackground,
    border: Border(right: BorderSide(color: dividerColor)),
  );

  static BoxDecoration selectedItemDecoration({bool hasBorder = true}) =>
      BoxDecoration(
        color: selectedItemBackground,
        border: hasBorder
            ? Border.all(color: selectedItemBorder, width: 1)
            : null,
      );

  static BoxDecoration get statusBarDecoration =>
      BoxDecoration(color: statusBarBackground);
}

/// White "paper" for message bodies (read and written): in the dark theme
/// the body keeps the light look, as the message is sent and printed.
/// Widgets inside use [OutlookPalette.light] for their own colors.
class Paper extends StatelessWidget {
  final Widget child;

  const Paper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // The same widgets in both themes, so switching keeps the body's state
    // (its scroll position, the editor's selection).
    final dark = OutlookTheme.isDark;
    return Theme(
      data: dark ? OutlookTheme.paperThemeData : Theme.of(context),
      child: DefaultTextStyle.merge(
        style: dark
            ? TextStyle(color: OutlookPalette.light.textPrimary)
            : const TextStyle(),
        child: ColoredBox(color: OutlookTheme.paper, child: child),
      ),
    );
  }
}
