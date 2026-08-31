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
import '../../features/checkout/data/repositories/address_repository_impl.dart';
import '../../features/checkout/data/repositories/checkout_config_repository_impl.dart';
import '../../features/checkout/domain/repositories/address_repository.dart';
import '../../features/checkout/domain/repositories/checkout_config_repository.dart';
import '../../features/products/data/datasources/firestore_product_datasource.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../firebase/firebase_bootstrap.dart';
import '../network/dio_client.dart';
import 'firestore_smoke_tester.dart';

/// Global Kiwi container — resolve with `injector.resolve<T>()`.
///
/// Native parallel: Swinject / Koin container.
final KiwiContainer injector = KiwiContainer();

/// Registers app-wide dependencies. Call once after [FirebaseBootstrap.init].
void configureDependencies() {
  injector.registerSingleton<Dio>((_) => createDioClient());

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
}
