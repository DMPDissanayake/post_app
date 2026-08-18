import 'package:post_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:post_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:post_app/services/post_app_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final PostAppService postAppService;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.postAppService,
  });
}
