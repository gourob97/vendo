import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:kiwi/kiwi.dart';

import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/cart/data/datasources/firestore_cart_datasource.dart';
import '../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../features/cart/domain/repositories/cart_repository.dart';
import '../../features/checkout/data/datasources/firestore_address_datasource.dart';
import '../../features/checkout/data/datasources/firestore_checkout_config_datasource.dart';
import '../../features/checkout/data/datasources/payment_api_datasource.dart';
import '../../features/checkout/data/repositories/address_repository_impl.dart';
import '../../features/checkout/data/repositories/checkout_config_repository_impl.dart';
import '../../features/checkout/data/repositories/payment_repository_impl.dart';
import '../../features/checkout/domain/repositories/address_repository.dart';
import '../../features/checkout/domain/repositories/checkout_config_repository.dart';
import '../../features/checkout/domain/repositories/payment_repository.dart';
import '../../features/checkout/domain/usecases/place_order_use_case.dart';
import '../../features/home/data/datasources/firestore_banner_datasource.dart';
import '../../features/home/data/repositories/banner_repository_impl.dart';
import '../../features/home/domain/repositories/banner_repository.dart';
import '../../features/orders/data/datasources/firestore_order_datasource.dart';
import '../../features/orders/data/repositories/order_repository_impl.dart';
import '../../features/orders/domain/repositories/order_repository.dart';
import '../../features/profile/data/datasources/firestore_profile_datasource.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/products/data/datasources/firestore_product_datasource.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../firebase/firebase_bootstrap.dart';
import '../network/connectivity_observer.dart';
import '../network/dio_client.dart';
import 'firestore_smoke_tester.dart';

/// Global Kiwi container — resolve with `injector.resolve<T>()`.
///
/// Native parallel: Swinject / Koin container.
final KiwiContainer injector = KiwiContainer();

/// Registers app-wide dependencies. Call once after [FirebaseBootstrap.init].
void configureDependencies() {
  injector.registerSingleton<ConnectivityObserver>(
    (_) => ConnectivityPlusObserver(),
  );

  injector.registerSingleton<Dio>((c) {
    FirebaseAuth? auth;
    if (FirebaseBootstrap.isReady) {
      auth = c.resolve<FirebaseAuth>();
    }
    return createDioClient(firebaseAuth: auth);
  });

  if (FirebaseBootstrap.isReady) {
    injector.registerInstance<FirebaseAuth>(FirebaseAuth.instance);
    injector.registerInstance<FirebaseFirestore>(FirebaseFirestore.instance);
    injector.registerInstance<FirebaseStorage>(FirebaseStorage.instance);
    injector.registerInstance<FirebaseMessaging>(FirebaseMessaging.instance);

    injector.registerFactory<FirestoreSmokeTester>(
      (c) => FirestoreSmokeTester(c.resolve<FirebaseFirestore>()),
    );
  }

  injector.registerSingleton<AuthRemoteDataSource>(
    (c) => AuthRemoteDataSource(
      firebaseAuth: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseAuth>()
          : null,
      firestore: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseFirestore>()
          : null,
    ),
  );
  injector.registerSingleton<AuthRepository>(
    (c) => AuthRepositoryImpl(c.resolve<AuthRemoteDataSource>()),
  );

  injector.registerSingleton<FirestoreProductDataSource>(
    (c) => FirestoreProductDataSource(
      firestore: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseFirestore>()
          : null,
    ),
  );
  injector.registerSingleton<ProductRepository>(
    (c) => ProductRepositoryImpl(c.resolve<FirestoreProductDataSource>()),
  );

  injector.registerSingleton<FirestoreBannerDataSource>(
    (c) => FirestoreBannerDataSource(
      firestore: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseFirestore>()
          : null,
    ),
  );
  injector.registerSingleton<BannerRepository>(
    (c) => BannerRepositoryImpl(c.resolve<FirestoreBannerDataSource>()),
  );

  injector.registerSingleton<FirestoreCartDataSource>(
    (c) => FirestoreCartDataSource(
      firestore: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseFirestore>()
          : null,
      firebaseAuth: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseAuth>()
          : null,
    ),
  );
  injector.registerSingleton<CartRepository>(
    (c) => CartRepositoryImpl(c.resolve<FirestoreCartDataSource>()),
  );

  injector.registerSingleton<FirestoreAddressDataSource>(
    (c) => FirestoreAddressDataSource(
      firestore: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseFirestore>()
          : null,
      firebaseAuth: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseAuth>()
          : null,
    ),
  );
  injector.registerSingleton<AddressRepository>(
    (c) => AddressRepositoryImpl(c.resolve<FirestoreAddressDataSource>()),
  );

  injector.registerSingleton<FirestoreCheckoutConfigDataSource>(
    (c) => FirestoreCheckoutConfigDataSource(
      firestore: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseFirestore>()
          : null,
    ),
  );
  injector.registerSingleton<CheckoutConfigRepository>(
    (c) => CheckoutConfigRepositoryImpl(
      c.resolve<FirestoreCheckoutConfigDataSource>(),
    ),
  );

  injector.registerSingleton<PaymentApiDataSource>(
    (c) => PaymentApiDataSource(c.resolve<Dio>()),
  );
  injector.registerSingleton<PaymentRepository>(
    (c) => PaymentRepositoryImpl(c.resolve<PaymentApiDataSource>()),
  );

  injector.registerSingleton<FirestoreOrderDataSource>(
    (c) => FirestoreOrderDataSource(
      firestore: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseFirestore>()
          : null,
      firebaseAuth: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseAuth>()
          : null,
    ),
  );
  injector.registerSingleton<OrderRepository>(
    (c) => OrderRepositoryImpl(c.resolve<FirestoreOrderDataSource>()),
  );

  injector.registerSingleton<FirestoreProfileDataSource>(
    (c) => FirestoreProfileDataSource(
      firestore: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseFirestore>()
          : null,
      firebaseAuth: FirebaseBootstrap.isReady
          ? c.resolve<FirebaseAuth>()
          : null,
    ),
  );
  injector.registerSingleton<ProfileRepository>(
    (c) => ProfileRepositoryImpl(c.resolve<FirestoreProfileDataSource>()),
  );

  injector.registerSingleton<PlaceOrderUseCase>(
    (c) => PlaceOrderUseCase(
      cartRepository: c.resolve<CartRepository>(),
      paymentRepository: c.resolve<PaymentRepository>(),
      orderRepository: c.resolve<OrderRepository>(),
      productRepository: c.resolve<ProductRepository>(),
    ),
  );
}
