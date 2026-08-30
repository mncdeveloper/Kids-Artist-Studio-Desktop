import 'package:flutter/widgets.dart';
import 'app/bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // ignore: avoid_print
  print('MAIN_START_TRACING');
  await bootstrap();
}
