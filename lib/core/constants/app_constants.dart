/// App-wide constants (non-UI).
abstract final class AppConstants {
  static const String appName = 'Vendo';

  /// Seeded / demo product document used by the Phase 0 Firestore smoke test.
  static const String smokeTestProductId = 'smoke_test';

  static const String productsCollection = 'products';
  static const String categoriesCollection = 'categories';
  static const String bannersCollection = 'banners';
  static const String usersCollection = 'users';
  static const String cartsCollection = 'carts';
  static const String addressesSubcollection = 'addresses';
  static const String configCollection = 'config';
  static const String checkoutConfigDocId = 'checkout';
  static const String ordersCollection = 'orders';

  /// Never contacted — [MockPaymentInterceptor] answers locally (Spark).
  static const String mockPaymentBaseUrl = 'https://mock.vendo.local';

  static const String processPaymentPath = '/processPayment';

  /// Max featured products loaded on Home (2.1).
  static const int featuredProductsLimit = 10;

  /// Max promotional banners on Home (2.3).
  static const int homeBannersLimit = 10;

  /// Products per category-list page (3.4).
  static const int productPageSize = 20;

  /// Orders per history page (8.1).
  static const int orderPageSize = 15;

  /// Stock at or below this is "low stock" on product detail (4.4).
  static const int lowStockThreshold = 5;

  /// Web OAuth client ID — [GoogleSignIn.initialize] `serverClientId`.
  static const String googleWebClientId =
      '479328073404-n5sp63rt4p7hk5vraib32a2fpth9vuvt.apps.googleusercontent.com';

  /// iOS OAuth client ID from GoogleService-Info.plist.
  static const String googleIosClientId =
      '479328073404-a1i3ipfhdjsd8kf4hg0ke1a9b8nofhh7.apps.googleusercontent.com';
}
