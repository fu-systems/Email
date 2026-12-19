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
    final link = text.trim();
    if (!link.toLowerCase().startsWith('mailto:')) return null;
    final rest = link.substring('mailto:'.length);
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

  /// Percent-decodes [value]. Unlike form data, `+` is a plus sign here
  /// (as in `ann+news@example.com`); a malformed escape is kept as typed.
  static String _decode(String value) {
    try {
      return Uri.decodeComponent(value);
    } on ArgumentError {
      return value;
    } on FormatException {
      return value;
    }
  }
}
