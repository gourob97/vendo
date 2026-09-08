// Seeds `products/{id}`, `categories/{id}`, `banners/{id}`, and `config/checkout`
// (client writes are denied by rules).
//
// dart run tool/seed_products.dart
//
// Auth: Firebase CLI (`firebase login`) or gcloud ADC.

import 'dart:convert';
import 'dart:io';

const projectId = 'vendo-48538';

Future<void> main(List<String> args) async {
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
    if (args.contains('--dump')) {
      final id =
          args.where((a) => a != '--dump').firstOrNull ?? 'premium-headphones';
      final ok = await _dumpProduct(client: client, token: token, id: id);
      if (!ok) exit(1);
      return;
    }

    final productsOk = await _seedCollection(
      client: client,
      token: token,
      collection: 'products',
      seedPath: 'tool/seed/products.json',
      toFields: (doc, index) => _productFields(doc, index),
    );
    final categoriesOk = await _seedCollection(
      client: client,
      token: token,
      collection: 'categories',
      seedPath: 'tool/seed/categories.json',
      toFields: (doc, _) => _categoryFields(doc),
    );
    final bannersOk = await _seedCollection(
      client: client,
      token: token,
      collection: 'banners',
      seedPath: 'tool/seed/banners.json',
      toFields: (doc, _) => _bannerFields(doc),
    );
    final configOk = await _seedCollection(
      client: client,
      token: token,
      collection: 'config',
      seedPath: 'tool/seed/checkout_config.json',
      toFields: (doc, _) => _checkoutConfigFields(doc),
    );
    if (!productsOk || !categoriesOk || !bannersOk || !configOk) exit(1);
  } finally {
    client.close(force: true);
  }
}

Future<bool> _seedCollection({
  required HttpClient client,
  required String token,
  required String collection,
  required String seedPath,
  required Map<String, dynamic> Function(Map<String, dynamic> doc, int index)
  toFields,
}) async {
  final seedFile = File(seedPath);
  if (!seedFile.existsSync()) {
    stderr.writeln('Missing $seedPath');
    return false;
  }

  final docs = jsonDecode(seedFile.readAsStringSync()) as List<dynamic>;
  var ok = 0;
  for (var i = 0; i < docs.length; i++) {
    final doc = docs[i] as Map<String, dynamic>;
    final id = doc['id'] as String;
    final fields = toFields(doc, i);
    final uri = Uri(
      scheme: 'https',
      host: 'firestore.googleapis.com',
      path:
          '/v1/projects/$projectId/databases/(default)/documents/$collection/$id',
      queryParameters: {'updateMask.fieldPaths': fields.keys.toList()},
    );
    final request = await client.patchUrl(uri);
    request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
    request.headers.contentType = ContentType.json;
    request.add(utf8.encode(jsonEncode({'fields': fields})));
    final response = await request.close();
    final body = await utf8.decodeStream(response);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (collection == 'products' && !_responseHasCreatedAt(body)) {
        stderr.writeln(
          'Failed $collection/$id: HTTP ${response.statusCode} but createdAt missing',
        );
        continue;
      }
      stdout.writeln('Seeded $collection/$id');
      ok++;
    } else {
      stderr.writeln('Failed $collection/$id (${response.statusCode}): $body');
    }
  }

  stdout.writeln('Done $collection: $ok/${docs.length}');
  return ok == docs.length;
}

bool _responseHasCreatedAt(String body) {
  try {
    final json = jsonDecode(body) as Map<String, dynamic>;
    final fields = json['fields'] as Map<String, dynamic>?;
    final createdAt = fields?['createdAt'];
    if (createdAt is! Map) return false;
    final timestamp = createdAt['timestampValue'];
    return timestamp is String && timestamp.isNotEmpty;
  } catch (_) {
    return false;
  }
}

Future<bool> _dumpProduct({
  required HttpClient client,
  required String token,
  required String id,
}) async {
  final uri = Uri.parse(
    'https://firestore.googleapis.com/v1/projects/$projectId/'
    'databases/(default)/documents/products/$id',
  );
  final request = await client.getUrl(uri);
  request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
  final response = await request.close();
  final body = await utf8.decodeStream(response);
  if (response.statusCode < 200 || response.statusCode >= 300) {
    stderr.writeln('GET products/$id failed (${response.statusCode}): $body');
    return false;
  }

  final json = jsonDecode(body) as Map<String, dynamic>;
  final fields = json['fields'] as Map<String, dynamic>? ?? {};
  stdout.writeln('products/$id fields: ${fields.keys.toList()..sort()}');
  stdout.writeln('createdAt: ${jsonEncode(fields['createdAt'])}');
  stdout.writeln('categoryId: ${jsonEncode(fields['categoryId'])}');
  return true;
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

Map<String, dynamic> _productFields(Map<String, dynamic> product, int index) {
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
    'createdAt': {'timestampValue': _productCreatedAt(product, index)},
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

/// Newest sort (3.6) needs `createdAt`. Later seed rows are newer unless overridden.
String _productCreatedAt(Map<String, dynamic> product, int index) {
  final raw = product['createdAt'];
  final parsed = raw is String ? DateTime.tryParse(raw) : null;
  final day =
      parsed?.toUtc() ?? DateTime.utc(2026, 6, 1).add(Duration(days: index));
  String pad(int n, [int width = 2]) => n.toString().padLeft(width, '0');
  return '${pad(day.year, 4)}-${pad(day.month)}-${pad(day.day)}T'
      '${pad(day.hour)}:${pad(day.minute)}:${pad(day.second)}.000000000Z';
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

Map<String, dynamic> _bannerFields(Map<String, dynamic> banner) {
  final fields = <String, dynamic>{
    'title': {'stringValue': banner['title']},
    'imageUrl': {'stringValue': banner['imageUrl']},
    'sortOrder': {'integerValue': '${banner['sortOrder']}'},
  };
  final subtitle = banner['subtitle'];
  if (subtitle is String && subtitle.isNotEmpty) {
    fields['subtitle'] = {'stringValue': subtitle};
  }
  final categoryId = banner['categoryId'];
  if (categoryId is String && categoryId.isNotEmpty) {
    fields['categoryId'] = {'stringValue': categoryId};
  }
  final productId = banner['productId'];
  if (productId is String && productId.isNotEmpty) {
    fields['productId'] = {'stringValue': productId};
  }
  return fields;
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
