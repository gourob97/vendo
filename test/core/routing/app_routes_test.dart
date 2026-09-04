import 'package:flutter_test/flutter_test.dart';
import 'package:vendo/core/routing/app_routes.dart';

void main() {
  group('AppRoutes.safeReturnPath', () {
    test('accepts known in-app paths', () {
      expect(AppRoutes.safeReturnPath('/orders'), '/orders');
      expect(AppRoutes.safeReturnPath('/home'), '/home');
      expect(AppRoutes.safeReturnPath('/checkout'), '/checkout');
      expect(AppRoutes.safeReturnPath('/search'), '/search');
      expect(AppRoutes.safeReturnPath('/orders/abc'), '/orders/abc');
      expect(
        AppRoutes.safeReturnPath('/categories/electronics'),
        '/categories/electronics',
      );
      expect(
        AppRoutes.safeReturnPath('/products/headphones'),
        '/products/headphones',
      );
      expect(
        AppRoutes.safeReturnPath('/checkout/address'),
        '/checkout/address',
      );
    });

    test('rejects splash, public auth, and external URLs', () {
      expect(AppRoutes.safeReturnPath('/'), isNull);
      expect(AppRoutes.safeReturnPath('/login'), isNull);
      expect(AppRoutes.safeReturnPath('https://evil.example'), isNull);
      expect(AppRoutes.safeReturnPath('//evil.example'), isNull);
      expect(AppRoutes.safeReturnPath('/unknown'), isNull);
    });
  });

  test('categoryProducts builds the list path', () {
    expect(
      AppRoutes.categoryProducts('electronics'),
      '/categories/electronics',
    );
  });

  test('product builds the detail path', () {
    expect(AppRoutes.product('headphones'), '/products/headphones');
  });

  test('checkoutAddressEdit stashes the id as a query param', () {
    expect(AppRoutes.checkoutAddressEdit('a1'), '/checkout/address?id=a1');
  });

  group('AppRoutes.loginWithReturn', () {
    test('omits query when from is unsafe', () {
      expect(AppRoutes.loginWithReturn('https://evil.example'), '/login');
      expect(AppRoutes.loginWithReturn('/login'), '/login');
    });

    test('stashes a safe path', () {
      expect(AppRoutes.loginWithReturn('/orders'), '/login?from=%2Forders');
    });
  });
}
