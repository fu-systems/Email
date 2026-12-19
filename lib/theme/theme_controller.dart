import 'package:flutter/widgets.dart';

import '../services/data_store.dart';
import 'outlook_theme.dart';

/// File > Options > Office Theme.
enum OfficeTheme {
  /// Light or dark as the desktop is set.
  system('Use system setting'),
  white('White'),
  darkGray('Dark Gray');

  final String label;
  const OfficeTheme(this.label);
}

/// Chooses the light or dark [OutlookPalette]: as set in Options, or as the
/// desktop prefers (the Linux embedder reports the portal's or GNOME's
/// color scheme as the platform brightness).
class ThemeController extends ChangeNotifier with WidgetsBindingObserver {
  static const settingKey = 'officeTheme';

  final DataStore _store;
  late OfficeTheme _choice;

  ThemeController({DataStore? store}) : _store = store ?? DataStore.instance {
    _choice =
        OfficeTheme.values.asNameMap()[_store.getString(settingKey)] ??
        OfficeTheme.system;
    apply();
    WidgetsBinding.instance.addObserver(this);
  }

  OfficeTheme get choice => _choice;

  set choice(OfficeTheme value) {
    if (value == _choice) return;
    _choice = value;
    _store.setString(settingKey, value.name);
    apply();
    // Also when the palette stays (system light -> White): the choice
    // shown in Options changed.
    notifyListeners();
  }

  Brightness get brightness => switch (_choice) {
    OfficeTheme.white => Brightness.light,
    OfficeTheme.darkGray => Brightness.dark,
    OfficeTheme.system =>
      WidgetsBinding.instance.platformDispatcher.platformBrightness,
  };

  /// Sets [OutlookTheme.palette]; true when it changed.
  bool apply() {
    final palette = brightness == Brightness.dark
        ? OutlookPalette.dark
        : OutlookPalette.light;
    if (identical(palette, OutlookTheme.palette)) return false;
    OutlookTheme.palette = palette;
    return true;
  }

  @override
  void didChangePlatformBrightness() {
    if (_choice == OfficeTheme.system && apply()) notifyListeners();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}

/// Rebuilds the whole window when the palette changes. Widgets read their
/// colors from [OutlookTheme] as they build, so everything is marked for
/// building again; state (such as an open message) is kept.
class ThemeSwitcher extends StatefulWidget {
  final ThemeController controller;
  final WidgetBuilder builder;

  const ThemeSwitcher({
    super.key,
    required this.controller,
    required this.builder,
  });

  @override
  State<ThemeSwitcher> createState() => _ThemeSwitcherState();
}

class _ThemeSwitcherState extends State<ThemeSwitcher> {
  /// The palette the window was last built with.
  late OutlookPalette _built;

  @override
  void initState() {
    super.initState();
    _built = OutlookTheme.palette;
    widget.controller.addListener(_changed);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    // Only a new palette needs the whole window built again.
    if (identical(OutlookTheme.palette, _built)) return;
    _built = OutlookTheme.palette;
    void rebuild(Element element) {
      element.markNeedsBuild();
      element.visitChildren(rebuild);
    }

    (context as Element).visitChildren(rebuild);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}
