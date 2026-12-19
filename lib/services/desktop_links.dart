import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Links the desktop hands Look In: `look_in mailto:…` from a web browser
/// or another program. When Look In is already running, the new start hands
/// its links to the running window and ends (see linux/runner).
///
/// Links wait here until the main window takes them ([take]), so a link
/// that arrives during first-run setup opens once an account exists.
class DesktopLinks extends ChangeNotifier {
  static const channelName = 'look_in/app';

  final MethodChannel _channel;
  final _pending = <String>[];

  DesktopLinks({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(channelName);

  bool get hasPending => _pending.isNotEmpty;

  /// Listens for links, and asks for those given at start-up.
  Future<void> start() async {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'open') _add((call.arguments as List).cast<String>());
    });
    try {
      _add(await _channel.invokeListMethod<String>('takeUris') ?? const []);
    } on MissingPluginException {
      // Not in the Look In runner (tests, other platforms).
    }
  }

  /// The links received since the last call.
  List<String> take() {
    final links = List.of(_pending);
    _pending.clear();
    return links;
  }

  void _add(List<String> links) {
    if (links.isEmpty) return;
    _pending.addAll(links);
    notifyListeners();
  }

  @override
  void dispose() {
    _channel.setMethodCallHandler(null);
    super.dispose();
  }
}
