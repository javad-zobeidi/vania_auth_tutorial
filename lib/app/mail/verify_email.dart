import 'package:vania/mail.dart';

class VerifyEmail extends Mailable {
  final String to;
  final String otp;

  const VerifyEmail({required this.to, required this.otp});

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
      from: Address("youremail@gmail.com", 'Vania'),
      to: [Address(to)],
      subject: 'تایید ایمیل',
    );
  }

  @override
  MailView view() {
    return MailView(view: 'mail/verify_email', data: {
      'otp': otp,
    });
  }
}
