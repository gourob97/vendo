import 'package:mocktail/mocktail.dart';
import 'package:vendo/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:vendo/features/auth/domain/repositories/auth_repository.dart';
import 'package:vendo/features/products/data/datasources/firestore_product_datasource.dart';
import 'package:vendo/features/products/domain/repositories/product_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockProductRepository extends Mock implements ProductRepository {}

class MockFirestoreProductDataSource extends Mock
    implements FirestoreProductDataSource {}
