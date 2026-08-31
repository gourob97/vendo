import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/cart/data/mappers/cart_mapper.dart';
import 'package:vendo/features/cart/data/models/cart_dto.dart';
import 'package:vendo/features/cart/domain/entities/cart.dart';

void main() {
  test('fromJson maps item map to sorted entities', () {
    final dto = CartDto.fromJson({
      'items': {
        'speaker__sp-1': {
          'productId': 'speaker',
          'variantId': 'sp-1',
          'name': 'Speaker',
          'imageUrl': 'https://img/s.jpg',
          'unitPriceCents': 4900,
          'quantity': 1,
        },
        'headphones__hp-black': {
          'productId': 'headphones',
          'variantId': 'hp-black',
          'name': 'Premium Headphones',
          'imageUrl': 'https://img/a.jpg',
          'color': 'Black',
          'size': 'M',
          'unitPriceCents': 12900,
          'quantity': 2,
        },
      },
    });

    final cart = CartMapper.toEntity(dto);

    expect(cart.items, [
      const CartItem(
        id: 'headphones__hp-black',
        productId: 'headphones',
        variantId: 'hp-black',
        name: 'Premium Headphones',
        imageUrl: 'https://img/a.jpg',
        color: 'Black',
        size: 'M',
        unitPriceCents: 12900,
        quantity: 2,
      ),
      const CartItem(
        id: 'speaker__sp-1',
        productId: 'speaker',
        variantId: 'sp-1',
        name: 'Speaker',
        imageUrl: 'https://img/s.jpg',
        unitPriceCents: 4900,
        quantity: 1,
      ),
    ]);
    expect(cart.itemCount, 3);
    expect(cart.subtotalCents, 12900 * 2 + 4900);
    expect(cart.items.first.variantLabel, 'Size M · Black');
    expect(cart.items.first.lineTotalCents, 25800);
  });

  test('missing items is an empty cart', () {
    expect(CartMapper.toEntity(CartDto.fromJson({})), const Cart());
  });

  test('toDto fills line id when empty', () {
    const item = CartItem(
      id: '',
      productId: 'headphones',
      variantId: 'hp-black',
      name: 'Premium Headphones',
      unitPriceCents: 12900,
      quantity: 1,
    );

    expect(CartMapper.toDto(item).id, 'headphones__hp-black');
  });
}
