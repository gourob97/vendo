/// Central route path constants — use these instead of string literals.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  static const String home = '/home';
  static const String categories = '/categories';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String checkoutAddress = '/checkout/address';
  static const String checkoutSuccessPrefix = '/checkout/success';
  static const String orders = '/orders';
  static const String profile = '/profile';
  static const String search = '/search';

  /// Product list for a category — `/categories/:categoryId`.
  static String categoryProducts(String categoryId) =>
      '$categories/$categoryId';

  /// Product detail — `/products/:id`.
  static const String productsPrefix = '/products';

  static String product(String productId) => '$productsPrefix/$productId';

  /// Order detail — `/orders/:orderId`.
  static String order(String orderId) => '$orders/$orderId';

  /// Edit address during checkout — `/checkout/address?id=`.
  static String checkoutAddressEdit(String addressId) =>
      Uri(path: checkoutAddress, queryParameters: {'id': addressId}).toString();

  /// Order confirmation — `/checkout/success/:orderId`.
  static String checkoutSuccess(String orderId) =>
      '$checkoutSuccessPrefix/$orderId';

  /// Dev-only styleguide (not a product feature).
  static const String themeGallery = '/dev/theme-gallery';

  static const String fromQueryParam = 'from';

  static const Set<String> publicAuthPaths = {login, register, forgotPassword};

  /// `/login` or `/login?from=/orders` when [from] is a safe in-app path.
  static String loginWithReturn(String? from) {
    final safe = safeReturnPath(from);
    if (safe == null) return login;
    return Uri(path: login, queryParameters: {fromQueryParam: safe}).toString();
  }

  /// Internal path only — rejects schemes, `//`, auth/splash, unknown routes.
  static String? safeReturnPath(String? from) {
    if (from == null || from.isEmpty) return null;
    if (!from.startsWith('/') || from.startsWith('//')) return null;
    if (from.contains('://')) return null;

    final uri = Uri.tryParse(from);
    if (uri == null || uri.hasScheme) return null;
    final path = uri.path;
    if (path.isEmpty) return null;
    if (path == splash || publicAuthPaths.contains(path)) return null;

    const allowedExact = {
      home,
      categories,
      cart,
      checkout,
      orders,
      profile,
      search,
      themeGallery,
    };
    if (allowedExact.contains(path)) return path;

    if (path.startsWith('$orders/') ||
        path.startsWith('$categories/') ||
        path.startsWith('$profile/') ||
        path.startsWith('$productsPrefix/') ||
        path.startsWith('$checkout/')) {
      return path;
    }
    return null;
  }
}
