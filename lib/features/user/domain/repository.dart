import 'package:assignment/features/user/data/model/user_model.dart';
import 'package:assignment/services/internet/internet_service.dart';
import 'package:assignment/utils/log/error_log.dart';
import '../data/data_sources/local_data_sources.dart';
import '../data/data_sources/remote_data_sources.dart';

Future<List<UserModel>> getUserRepo([int page = 1]) async {
  List<UserModel> users = <UserModel>[];

  try {
    if (InternetService.hasInternet) {
      users = await getUserRemoteRepo(page);
    } else {
      users = await getUserLocalRepo(page);
    }
  } catch (e) {
    errorLog(e);
  }
  return users;
}
