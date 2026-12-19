import 'dart:convert';

import '../models/email_message.dart';

/// A `mailto:` link (RFC 6068), as the message it asks for.
///
/// Only the recipients, subject and body are taken. Parameters some mail
/// programs accept for attaching local files (`attach`, `attachment`) are
/// ignored on purpose: a link on a web page must not be able to send your
/// files.
class MailtoLink {
  final List<EmailAddress> to;
  final List<EmailAddress> cc;
  final List<EmailAddress> bcc;
  final String subject;
  final String body;

  const MailtoLink({
    this.to = const [],
    this.cc = const [],
    this.bcc = const [],
    this.subject = '',
    this.body = '',
  });

  /// The link [text] (`mailto:ann@example.com?subject=Hi`), or null when it
  /// isn't a `mailto:` link.
  static MailtoLink? tryParse(String text) {
    var link = text.trim();
    if (!link.toLowerCase().startsWith('mailto:')) return null;
    // A fragment (#...) is not part of the message.
    final hash = link.indexOf('#');
    if (hash >= 0) link = link.substring(0, hash);
    // GIO (with gvfs) hands links over as "mailto:///ann@example.com";
    // an address never starts with a slash.
    final rest = link.substring('mailto:'.length).replaceFirst(_slashes, '');
    final question = rest.indexOf('?');
    final to = <EmailAddress>[
      ..._addresses(question < 0 ? rest : rest.substring(0, question)),
    ];
    final cc = <EmailAddress>[];
    final bcc = <EmailAddress>[];
    final subject = <String>[];
    final body = <String>[];
    if (question >= 0) {
      for (final field in rest.substring(question + 1).split('&')) {
        final equals = field.indexOf('=');
        if (equals <= 0) continue;
        final name = _decode(field.substring(0, equals)).toLowerCase();
        final value = _decode(field.substring(equals + 1));
        switch (name) {
          case 'to':
            to.addAll(EmailAddress.parseList(value));
          case 'cc':
            cc.addAll(EmailAddress.parseList(value));
          case 'bcc':
            bcc.addAll(EmailAddress.parseList(value));
          case 'subject':
            subject.add(value);
          case 'body':
            body.add(value);
        }
      }
    }
    return MailtoLink(
      to: to,
      cc: cc,
      bcc: bcc,
      subject: subject.join(' ').replaceAll(RegExp(r'[\r\n]+'), ' ').trim(),
      body: body.join('\n').replaceAll('\r\n', '\n').replaceAll('\r', '\n'),
    );
  }

  static List<EmailAddress> _addresses(String encoded) =>
      encoded.isEmpty ? const [] : EmailAddress.parseList(_decode(encoded));

  static final _slashes = RegExp(r'^/+');
  static final _escapes = RegExp(r'(?:%[0-9A-Fa-f]{2})+');

  /// Percent-decodes [value]. Unlike form data, `+` is a plus sign here
  /// (as in `ann+news@example.com`). Text a link carries as typed (`Größe`,
  /// a lone `%`) and escapes that aren't UTF-8 are kept as they are.
  static String _decode(String value) =>
      value.replaceAllMapped(_escapes, (match) {
        final escapes = match[0]!;
        final bytes = [
          for (var i = 0; i < escapes.length; i += 3)
            int.parse(escapes.substring(i + 1, i + 3), radix: 16),
        ];
        try {
          return utf8.decode(bytes);
        } on FormatException {
          return escapes;
        }
      });
}
