import 'package:ticket_app/app/app.dart';
import 'package:ticket_app/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
