import 'package:chicken_fila_city_stars/chicken_fil_app.dart';
import 'package:flutter/material.dart';

import 'core/session/user_session.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserSession.instance.load();
  runApp(const ChickenFilaApp());
}
