import 'package:mocktail/mocktail.dart';
import 'package:vendo/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:vendo/features/auth/domain/repositories/auth_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}
