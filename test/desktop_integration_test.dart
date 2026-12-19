import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:look_in/services/default_mail_app.dart';
import 'package:look_in/services/desktop_links.dart';
import 'package:look_in/services/mailto.dart';

void main() {
  group('mailto links', () {
    test('recipients, subject and body (RFC 6068)', () {
      final link = MailtoLink.tryParse(
        'mailto:ann@example.com,bob%40example.com'
        '?cc=Carol%20Example%20%3Ccarol@example.com%3E'
        '&BCC=dave@example.com&to=eve@example.com'
        '&subject=Q3%20%26%20Q4&body=Hi%2C%0D%0A%0D%0Asee+you',
      )!;
      expect(link.to.map((a) => a.address), [
        'ann@example.com',
        'bob@example.com',
        'eve@example.com',
      ]);
      expect(link.cc.single.displayName, 'Carol Example');
      expect(link.cc.single.address, 'carol@example.com');
      expect(link.bcc.single.address, 'dave@example.com');
      expect(link.subject, 'Q3 & Q4');
      // Line breaks become newlines; "+" is a plus sign, not a space.
      expect(link.body, 'Hi,\n\nsee+you');
    });

    test('plus addresses, no recipient, and odd input', () {
      expect(
        MailtoLink.tryParse('MAILTO:ann+news@example.com')!.to.single.address,
        'ann+news@example.com',
      );
      final empty = MailtoLink.tryParse('mailto:?subject=Hello')!;
      expect(empty.to, isEmpty);
      expect(empty.subject, 'Hello');
      // A broken escape is kept as typed; a subject stays on one line.
      final odd = MailtoLink.tryParse(
        'mailto:x@example.com?subject=100%&subject=a%0Ab&=x&body',
      )!;
      expect(odd.subject, '100% a b');
      expect(MailtoLink.tryParse('https://example.com'), isNull);
    });

    test('files are never attached', () {
      final link = MailtoLink.tryParse(
        'mailto:x@example.com?attach=/etc/passwd&attachment=~/.ssh/id_rsa',
      )!;
      expect(link.to.single.address, 'x@example.com');
      expect(link.body, isEmpty);
    });
  });

  group('desktop links', () {
    const channel = MethodChannel('test/look_in_app');
    TestWidgetsFlutterBinding.ensureInitialized();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

    tearDown(() => messenger.setMockMethodCallHandler(channel, null));

    test('links from start-up and later ones wait to be taken', () async {
      messenger.setMockMethodCallHandler(channel, (call) async {
        expect(call.method, 'takeUris');
        return ['mailto:ann@example.com'];
      });
      final links = DesktopLinks(channel: channel);
      var notified = 0;
      links.addListener(() => notified++);
      await links.start();
      expect(links.hasPending, isTrue);
      expect(notified, 1);

      // The runner forwards a link from a second start.
      await messenger.handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('open', ['mailto:bob@example.com']),
        ),
        (_) {},
      );
      expect(notified, 2);
      expect(links.take(), [
        'mailto:ann@example.com',
        'mailto:bob@example.com',
      ]);
      expect(links.take(), isEmpty);
      links.dispose();
    });

    test('without the Look In runner nothing happens', () async {
      final links = DesktopLinks(channel: channel);
      await links.start();
      expect(links.hasPending, isFalse);
      links.dispose();
    });
  });

  group('default email app', () {
    final calls = <List<String>>[];
    var current = 'thunderbird.desktop';
    var installed = true;
    final originalRun = DefaultMailApp.run;
    final originalExists = DefaultMailApp.fileExists;
    final originalEnvironment = DefaultMailApp.environment;

    setUp(() {
      calls.clear();
      current = 'thunderbird.desktop';
      installed = true;
      DefaultMailApp.environment = {'HOME': '/home/ann'};
      DefaultMailApp.fileExists = (path) =>
          installed &&
          path ==
              '/home/ann/.local/share/applications/${DefaultMailApp.desktopId}';
      DefaultMailApp.run = (executable, args) async {
        calls.add([executable, ...args]);
        if (args.first == 'default') current = args[1];
        return ProcessResult(
          0,
          0,
          args.first == 'query' ? '$current\n' : '',
          '',
        );
      };
    });

    tearDown(() {
      DefaultMailApp.run = originalRun;
      DefaultMailApp.fileExists = originalExists;
      DefaultMailApp.environment = originalEnvironment;
    });

    test('tells which program opens email links and changes it', () async {
      expect(await DefaultMailApp.check(), (
        DefaultMailAppState.other,
        'thunderbird.desktop',
      ));
      expect(await DefaultMailApp.makeDefault(), isTrue);
      expect(calls.last, [
        'xdg-mime',
        'default',
        'systems.fu.look_in.desktop',
        'x-scheme-handler/mailto',
      ]);
      expect((await DefaultMailApp.check()).$1, DefaultMailAppState.lookIn);
    });

    test('not installed, and inside Flatpak', () async {
      installed = false;
      expect(
        (await DefaultMailApp.check()).$1,
        DefaultMailAppState.notInstalled,
      );
      DefaultMailApp.environment = {'FLATPAK_ID': 'systems.fu.look_in'};
      expect(
        (await DefaultMailApp.check()).$1,
        DefaultMailAppState.unavailable,
      );
      expect(calls, hasLength(1));
    });
  });
}
