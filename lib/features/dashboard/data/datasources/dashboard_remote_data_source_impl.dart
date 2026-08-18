import 'package:post_app/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import '../../../../core/network/api_helper.dart';

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final ApiHelper apiHelper;

  DashboardRemoteDataSourceImpl({required this.apiHelper});
}
