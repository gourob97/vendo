// Seeds `products/{id}`, `categories/{id}`, and `config/checkout`
// (client writes are denied by rules).
//
// dart run tool/seed_products.dart
//
// Auth: Firebase CLI (`firebase login`) or gcloud ADC.

import 'dart:convert';
import 'dart:io';

const projectId = 'vendo-48538';

Future<void> main() async {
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
  try {
    final productsOk = await _seedCollection(
      client: client,
      token: token,
      collection: 'products',
      seedPath: 'tool/seed/products.json',
      toFields: _productFields,
    );
    final categoriesOk = await _seedCollection(
      client: client,
      token: token,
      collection: 'categories',
      seedPath: 'tool/seed/categories.json',
      toFields: _categoryFields,
    );
    final configOk = await _seedCollection(
      client: client,
      token: token,
      collection: 'config',
      seedPath: 'tool/seed/checkout_config.json',
      toFields: _checkoutConfigFields,
    );
    if (!productsOk || !categoriesOk || !configOk) exit(1);
  } finally {
    client.close(force: true);
  }
}

Future<bool> _seedCollection({
  required HttpClient client,
  required String token,
  required String collection,
  required String seedPath,
  required Map<String, dynamic> Function(Map<String, dynamic>) toFields,
}) async {
  final seedFile = File(seedPath);
  if (!seedFile.existsSync()) {
    stderr.writeln('Missing $seedPath');
    return false;
  }

  final docs = jsonDecode(seedFile.readAsStringSync()) as List<dynamic>;
  var ok = 0;
  for (final raw in docs) {
    final doc = raw as Map<String, dynamic>;
    final id = doc['id'] as String;
    final uri = Uri.parse(
      'https://firestore.googleapis.com/v1/projects/$projectId/'
      'databases/(default)/documents/$collection/$id',
    );
    final request = await client.patchUrl(uri);
    request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
    request.headers.contentType = ContentType.json;
    request.add(utf8.encode(jsonEncode({'fields': toFields(doc)})));
    final response = await request.close();
    final body = await utf8.decodeStream(response);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      stdout.writeln('Seeded $collection/$id');
      ok++;
    } else {
      stderr.writeln('Failed $collection/$id (${response.statusCode}): $body');
    }
  }

  stdout.writeln('Done $collection: $ok/${docs.length}');
  return ok == docs.length;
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

Map<String, dynamic> _productFields(Map<String, dynamic> product) {
  final imageUrls = (product['imageUrls'] as List<dynamic>)
      .map((url) => {'stringValue': url as String})
      .toList();
  final fields = <String, dynamic>{
    'name': {'stringValue': product['name']},
    'priceCents': {'integerValue': '${product['priceCents']}'},
    'isFeatured': {'booleanValue': product['isFeatured'] == true},
    'categoryId': {'stringValue': product['categoryId']},
    'imageUrls': {
      'arrayValue': {'values': imageUrls},
    },
    'description': {'stringValue': product['description'] as String? ?? ''},
    'stockQty': {'integerValue': '${product['stockQty'] ?? 0}'},
  };
  final featuredSort = product['featuredSortOrder'];
  if (featuredSort is int) {
    fields['featuredSortOrder'] = {'integerValue': '$featuredSort'};
  }
  final compareAt = product['compareAtPriceCents'];
  if (compareAt is int && compareAt > 0) {
    fields['compareAtPriceCents'] = {'integerValue': '$compareAt'};
  }
  final variants = product['variants'];
  if (variants is List && variants.isNotEmpty) {
    fields['variants'] = {
      'arrayValue': {
        'values': [
          for (final raw in variants)
            {
              'mapValue': {
                'fields': _variantFields(raw as Map<String, dynamic>),
              },
            },
        ],
      },
    };
  }
  final searchTokens = _searchTokensFromName(product['name'] as String? ?? '');
  fields['searchTokens'] = {
    'arrayValue': {
      'values': [
        for (final token in searchTokens) {'stringValue': token},
      ],
    },
  };
  return fields;
}

/// Same rules as app [tokenizeProductSearch]: lower, split non-alphanumeric.
List<String> _searchTokensFromName(String name) {
  final lower = name.toLowerCase().trim();
  if (lower.isEmpty) return const [];
  final unique = <String>{
    for (final part in lower.split(RegExp(r'[^a-z0-9]+')))
      if (part.isNotEmpty) part,
  };
  final tokens = unique.toList()..sort();
  return tokens;
}

Map<String, dynamic> _variantFields(Map<String, dynamic> variant) {
  final fields = <String, dynamic>{
    'id': {'stringValue': variant['id'] as String},
    'stockQty': {'integerValue': '${variant['stockQty'] ?? 0}'},
  };
  final color = variant['color'];
  if (color is String && color.isNotEmpty) {
    fields['color'] = {'stringValue': color};
  }
  final size = variant['size'];
  if (size is String && size.isNotEmpty) {
    fields['size'] = {'stringValue': size};
  }
  final priceCents = variant['priceCents'];
  if (priceCents is int && priceCents > 0) {
    fields['priceCents'] = {'integerValue': '$priceCents'};
  }
  return fields;
}

Map<String, dynamic> _categoryFields(Map<String, dynamic> category) {
  return {
    'name': {'stringValue': category['name']},
    'imageUrl': {'stringValue': category['imageUrl']},
    'productCount': {'integerValue': '${category['productCount']}'},
    'sortOrder': {'integerValue': '${category['sortOrder']}'},
  };
}

Map<String, dynamic> _checkoutConfigFields(Map<String, dynamic> config) {
  return {
    'shippingCents': {'integerValue': '${config['shippingCents']}'},
    'taxBps': {'integerValue': '${config['taxBps']}'},
    'taxAppliesToShipping': {
      'booleanValue': config['taxAppliesToShipping'] == true,
    },
  };
}
