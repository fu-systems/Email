import 'dart:io';

import 'package:path/path.dart' as p;

/// Where `mailto:` links go on this desktop.
enum DefaultMailAppState {
  /// Look In opens them.
  lookIn,

  /// Another program (or none) opens them.
  other,

  /// Look In has no desktop entry (it was run from a build folder), so it
  /// can't be chosen; packaging/install.sh adds one.
  notInstalled,

  /// It can't be told or changed from here (no xdg-mime, as in Flatpak):
  /// the desktop's Default Applications settings do it.
  unavailable,
}

/// Makes Look In the program that opens `mailto:` links, with xdg-mime.
class DefaultMailApp {
  DefaultMailApp._();

  static const desktopId = 'systems.fu.look_in.desktop';
  static const mimeType = 'x-scheme-handler/mailto';

  /// Runs a program; tests replace it.
  static Future<ProcessResult> Function(String executable, List<String> args)
  run = Process.run;

  /// Tells whether a desktop entry exists; tests replace it.
  static bool Function(String path) fileExists = (path) =>
      File(path).existsSync();

  static Map<String, String> environment = Platform.environment;

  /// The program opening `mailto:` links now, as its desktop entry
  /// (`thunderbird.desktop`), with [state].
  static Future<(DefaultMailAppState, String?)> check() async {
    if (environment.containsKey('FLATPAK_ID')) {
      return (DefaultMailAppState.unavailable, null);
    }
    final ProcessResult result;
    try {
      result = await run('xdg-mime', ['query', 'default', mimeType]);
    } on ProcessException {
      return (DefaultMailAppState.unavailable, null);
    }
    if (result.exitCode != 0) return (DefaultMailAppState.unavailable, null);
    final current = (result.stdout as String).trim();
    if (current == desktopId) return (DefaultMailAppState.lookIn, current);
    if (!isInstalled) return (DefaultMailAppState.notInstalled, current);
    return (DefaultMailAppState.other, current.isEmpty ? null : current);
  }

  /// Whether Look In's desktop entry is where the desktop looks for them.
  static bool get isInstalled {
    final home = environment['HOME'] ?? '';
    final dataHome =
        environment['XDG_DATA_HOME'] ?? p.join(home, '.local/share');
    final dataDirs = (environment['XDG_DATA_DIRS'] ?? '')
        .split(':')
        .where((d) => d.isNotEmpty);
    return [
      dataHome,
      ...(dataDirs.isEmpty ? ['/usr/local/share', '/usr/share'] : dataDirs),
    ].any((dir) => fileExists(p.join(dir, 'applications', desktopId)));
  }

  /// Makes Look In open `mailto:` links. Returns false when it couldn't.
  static Future<bool> makeDefault() async {
    try {
      final result = await run('xdg-mime', ['default', desktopId, mimeType]);
      return result.exitCode == 0;
    } on ProcessException {
      return false;
    }
  }

  /// "thunderbird.desktop" → "thunderbird".
  static String displayName(String desktopEntry) =>
      desktopEntry.replaceFirst(RegExp(r'\.desktop$'), '');
}
