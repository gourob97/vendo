import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/features/orders/domain/order_number.dart';

void main() {
  test('uses last four of id and UTC date', () {
    expect(
      OrderNumber.fromDocId('abcxyz12', DateTime.utc(2026, 9, 1)),
      'ORD-20260901-YZ12',
    );
  });

  test('pads short ids', () {
    expect(
      OrderNumber.fromDocId('ab', DateTime.utc(2026, 1, 2)),
      'ORD-20260102-XXAB',
    );
  });
}
