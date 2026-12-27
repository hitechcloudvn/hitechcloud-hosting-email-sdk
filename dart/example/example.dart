// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: dart run example/example.dart
import 'package:hitechcloud_hosting_email/hitechcloud_hosting_email.dart';

Future<void> main() async {
  final client = HostingEmail();
  try {
    final result = await client.sslCertificates.certificate();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
