import 'package:vania/mail.dart';

class WelcomeEmail extends Mailable {
  final String to;

  const WelcomeEmail({required this.to});

  @override
  List<Attachment>? attachments() {
    return null;
  }

  @override
  Content? content() {
    return null;
  }

  @override
  Envelope envelope() {
    return Envelope(
      from: Address("youremail@gmail.com", 'وانیا'),
      to: [Address(to)],
      subject: 'خوش آمدید',
    );
  }

  @override
  MailView? view() {
    return MailView(view: 'mail/welcome_email', data: {
      'email': to,
    });
  }
}
