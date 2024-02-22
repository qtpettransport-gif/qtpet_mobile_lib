import 'package:url_launcher/url_launcher.dart';

Future<void> qtPetUrlLauncher(Uri uri) async {
  if (!await launchUrl(uri)) {
    throw Exception('Could not launch $uri');
  }
}
