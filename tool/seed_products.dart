// Seeds `products/{id}` in Firestore (client writes are denied by rules).
//
// dart run tool/seed_products.dart
//
// Auth: Firebase CLI (`firebase login`) or gcloud ADC.

import 'dart:convert';
import 'dart:io';

const projectId = 'vendo-48538';

Future<void> main() async {
  final seedFile = File('tool/seed/products.json');
  if (!seedFile.existsSync()) {
    stderr.writeln('Missing ${seedFile.path}');
    exit(1);
  }

  final products = jsonDecode(seedFile.readAsStringSync()) as List<dynamic>;
  final token = await _accessToken();
  if (token == null) {
    stderr.writeln(
      'Could not get an access token. Run:\n'
      '  firebase login\n'
      '  or: gcloud auth application-default login',
    );
    exit(1);
  }

  final client = HttpClient();
  var ok = 0;
  try {
    for (final raw in products) {
      final product = raw as Map<String, dynamic>;
      final id = product['id'] as String;
      final uri = Uri.parse(
        'https://firestore.googleapis.com/v1/projects/$projectId/'
        'databases/(default)/documents/products/$id',
      );
      final request = await client.patchUrl(uri);
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
      request.headers.contentType = ContentType.json;
      request.add(utf8.encode(jsonEncode({'fields': _toFields(product)})));
      final response = await request.close();
      final body = await utf8.decodeStream(response);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        stdout.writeln('Seeded products/$id');
        ok++;
      } else {
        stderr.writeln('Failed products/$id (${response.statusCode}): $body');
      }
    }
  } finally {
    client.close(force: true);
  }

  stdout.writeln('Done: $ok/${products.length}');
  if (ok != products.length) exit(1);
}

Future<String?> _accessToken() async {
  final fromFirebase = await _runTokenCommand('node', [
    'tool/seed/print_access_token.js',
  ]);
  if (fromFirebase != null) return fromFirebase;

  for (final args in [
    ['auth', 'application-default', 'print-access-token'],
    ['auth', 'print-access-token'],
  ]) {
    final token = await _runTokenCommand('gcloud', args);
    if (token != null) return token;
  }
  return null;
}

Future<String?> _runTokenCommand(String executable, List<String> args) async {
  try {
    final result = await Process.run(executable, args);
    if (result.exitCode != 0) return null;
    final token = (result.stdout as String).trim();
    if (token.isEmpty) return null;
    return token;
  } on ProcessException {
    return null;
  }
}

Map<String, dynamic> _toFields(Map<String, dynamic> product) {
  final imageUrls = (product['imageUrls'] as List<dynamic>)
      .map((url) => {'stringValue': url as String})
      .toList();
  return {
    'name': {'stringValue': product['name']},
    'priceCents': {'integerValue': '${product['priceCents']}'},
    'isFeatured': {'booleanValue': product['isFeatured'] == true},
    'categoryId': {'stringValue': product['categoryId']},
    'imageUrls': {
      'arrayValue': {'values': imageUrls},
    },
  };
}
