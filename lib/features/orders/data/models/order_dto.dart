/// Firestore shape for one line under `orders/{id}.items`.
class OrderLineDto {
  const OrderLineDto({
    required this.productId,
    required this.variantId,
    required this.name,
    this.imageUrl = '',
    this.color,
    this.size,
    required this.unitPriceCents,
    required this.quantity,
  });

  final String productId;
  final String variantId;
  final String name;
  final String imageUrl;
  final String? color;
  final String? size;
  final int unitPriceCents;
  final int quantity;

  factory OrderLineDto.fromJson(Map<String, dynamic> json) {
    return OrderLineDto(
      productId: json['productId'] as String? ?? '',
      variantId: json['variantId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      color: _readOptionalString(json['color']),
      size: _readOptionalString(json['size']),
      unitPriceCents: _readInt(json['unitPriceCents']),
      quantity: _readInt(json['quantity']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'variantId': variantId,
      'name': name,
      'imageUrl': imageUrl,
      if (color != null) 'color': color,
      if (size != null) 'size': size,
      'unitPriceCents': unitPriceCents,
      'quantity': quantity,
    };
  }

  static String? _readOptionalString(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static int _readInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}

class OrderAddressDto {
  const OrderAddressDto({
    this.label = '',
    this.recipientName = '',
    this.phone = '',
    this.line1 = '',
    this.line2,
    this.city = '',
    this.state = '',
    this.postalCode = '',
    this.country = '',
  });

  final String label;
  final String recipientName;
  final String phone;
  final String line1;
  final String? line2;
  final String city;
  final String state;
  final String postalCode;
  final String country;

  factory OrderAddressDto.fromJson(Map<String, dynamic> json) {
    return OrderAddressDto(
      label: json['label'] as String? ?? '',
      recipientName: json['recipientName'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      line1: json['line1'] as String? ?? '',
      line2: OrderLineDto._readOptionalString(json['line2']),
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      postalCode: json['postalCode'] as String? ?? '',
      country: json['country'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'recipientName': recipientName,
      'phone': phone,
      'line1': line1,
      if (line2 != null) 'line2': line2,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
    };
  }
}

/// One Firestore page of order DTOs. [nextCursor] stays a document id.
class OrderDtoPage {
  const OrderDtoPage({required this.items, this.nextCursor});

  final List<OrderDto> items;
  final String? nextCursor;
}

/// Firestore shape for `orders/{id}`.
class OrderDto {
  const OrderDto({
    required this.id,
    required this.orderNumber,
    required this.userId,
    required this.status,
    required this.items,
    required this.address,
    required this.subtotalCents,
    required this.shippingCents,
    required this.taxCents,
    required this.totalCents,
    required this.paymentId,
    this.createdAt,
  });

  final String id;
  final String orderNumber;
  final String userId;
  final String status;
  final List<OrderLineDto> items;
  final OrderAddressDto address;
  final int subtotalCents;
  final int shippingCents;
  final int taxCents;
  final int totalCents;
  final String paymentId;
  final DateTime? createdAt;

  factory OrderDto.fromJson(String id, Map<String, dynamic> json) {
    return OrderDto(
      id: id,
      orderNumber: json['orderNumber'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      status: json['status'] as String? ?? 'placed',
      items: _readItems(json['items']),
      address: _readAddress(json['address']),
      subtotalCents: OrderLineDto._readInt(json['subtotalCents']),
      shippingCents: OrderLineDto._readInt(json['shippingCents']),
      taxCents: OrderLineDto._readInt(json['taxCents']),
      totalCents: OrderLineDto._readInt(json['totalCents']),
      paymentId: json['paymentId'] as String? ?? '',
      createdAt: json['createdAt'] is DateTime
          ? json['createdAt'] as DateTime
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderNumber': orderNumber,
      'userId': userId,
      'status': status,
      'items': [for (final item in items) item.toJson()],
      'address': address.toJson(),
      'subtotalCents': subtotalCents,
      'shippingCents': shippingCents,
      'taxCents': taxCents,
      'totalCents': totalCents,
      'paymentId': paymentId,
    };
  }

  static List<OrderLineDto> _readItems(Object? raw) {
    if (raw is! List) return const [];
    return [
      for (final row in raw)
        if (row is Map)
          OrderLineDto.fromJson(Map<String, dynamic>.from(row)),
    ];
  }

  static OrderAddressDto _readAddress(Object? raw) {
    if (raw is! Map) return const OrderAddressDto();
    return OrderAddressDto.fromJson(Map<String, dynamic>.from(raw));
  }
}
