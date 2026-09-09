import 'package:mocktail/mocktail.dart';
import 'package:vendo/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:vendo/features/auth/domain/repositories/auth_repository.dart';
import 'package:vendo/features/cart/data/datasources/firestore_cart_datasource.dart';
import 'package:vendo/features/cart/domain/repositories/cart_repository.dart';
import 'package:vendo/features/checkout/data/datasources/firestore_address_datasource.dart';
import 'package:vendo/features/checkout/data/datasources/firestore_checkout_config_datasource.dart';
import 'package:vendo/features/checkout/data/datasources/payment_api_datasource.dart';
import 'package:vendo/features/checkout/domain/repositories/address_repository.dart';
import 'package:vendo/features/checkout/domain/repositories/checkout_config_repository.dart';
import 'package:vendo/features/checkout/domain/repositories/payment_repository.dart';
import 'package:vendo/features/checkout/domain/usecases/place_order_use_case.dart';
import 'package:vendo/features/home/data/datasources/firestore_banner_datasource.dart';
import 'package:vendo/features/home/domain/repositories/banner_repository.dart';
import 'package:vendo/features/orders/data/datasources/firestore_order_datasource.dart';
import 'package:vendo/features/orders/domain/repositories/order_repository.dart';
import 'package:vendo/features/products/data/datasources/firestore_product_datasource.dart';
import 'package:vendo/features/products/domain/repositories/product_repository.dart';
import 'package:vendo/features/profile/data/datasources/firestore_profile_datasource.dart';
import 'package:vendo/features/profile/domain/repositories/profile_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockProductRepository extends Mock implements ProductRepository {}

class MockBannerRepository extends Mock implements BannerRepository {}

class MockFirestoreBannerDataSource extends Mock
    implements FirestoreBannerDataSource {}

class MockFirestoreProductDataSource extends Mock
    implements FirestoreProductDataSource {}

class MockCartRepository extends Mock implements CartRepository {}

class MockFirestoreCartDataSource extends Mock
    implements FirestoreCartDataSource {}

class MockAddressRepository extends Mock implements AddressRepository {}

class MockFirestoreAddressDataSource extends Mock
    implements FirestoreAddressDataSource {}

class MockCheckoutConfigRepository extends Mock
    implements CheckoutConfigRepository {}

class MockFirestoreCheckoutConfigDataSource extends Mock
    implements FirestoreCheckoutConfigDataSource {}

class MockPaymentRepository extends Mock implements PaymentRepository {}

class MockPaymentApiDataSource extends Mock implements PaymentApiDataSource {}

class MockPlaceOrderUseCase extends Mock implements PlaceOrderUseCase {}

class MockOrderRepository extends Mock implements OrderRepository {}

class MockFirestoreOrderDataSource extends Mock
    implements FirestoreOrderDataSource {}

class MockProfileRepository extends Mock implements ProfileRepository {}

class MockFirestoreProfileDataSource extends Mock
    implements FirestoreProfileDataSource {}
