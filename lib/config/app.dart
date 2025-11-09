import 'package:vania/service_provider.dart';
import 'package:vania/vania.dart' show env;
import 'package:auth_vania/app/providers/mongodb_service_provider.dart';
import 'package:auth_vania/app/providers/route_service_provider.dart';

import 'auth.dart';
import 'cors.dart';

Map<String, dynamic> config = {
  'name': env('APP_NAME'),
  'url': env('APP_URL'),
  'cors': cors,
  'auth': authConfig,
  'csrf_except': ['*'],
  'providers': <ServiceProvider>[
    RouteServiceProvider(),
    MongodbServiceProvider(),
  ],
};
