import 'package:post_app/features/auth/data/datasources/auth_remote_data_source.dart';
import '../../../../core/network/api_helper.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiHelper apiHelper;

  AuthRemoteDataSourceImpl({required this.apiHelper});
}
