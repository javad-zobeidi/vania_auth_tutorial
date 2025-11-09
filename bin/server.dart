import 'package:vania/application.dart';
import 'package:auth_vania/config/app.dart';

void main(List<String> arguments) async {
  Application().initialize(config: config, args: arguments);
}
