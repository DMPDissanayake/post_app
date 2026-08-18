import 'package:post_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:post_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:post_app/services/post_app_service.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final AuthRemoteDataSource remoteDataSource;
  final PostAppService postAppService;

  DashboardRepositoryImpl({
    required this.remoteDataSource,
    required this.postAppService,
  });
}
