import 'package:assignment/features/user/data/model/user_model.dart';
import 'package:assignment/utils/log/app_log.dart';
import 'package:assignment/utils/log/error_log.dart';
import '../../../../services/hive/boxes.dart';

Future<List<UserModel>> getUserLocalRepo([int page = 1]) async {
  try {
    final box = Boxes.getData();
    final users = box.values.cast<UserModel>().toList();

    appLog('Local users count: ${users.length}');
    return users.skip((page - 1) * 10).take(10).toList();
  } catch (e) {
    errorLog(e);
    return [];
  }
}

Future<void> addUserLocal(List<UserModel> users) async {
  try {
    final box = Boxes.getData();
    if (users.isEmpty) return;

    for (final user in users) {
      await box.put(user.id, user);
    }

    appLog('Users saved locally: ${box.values.length}');
  } catch (e) {
    errorLog(e);
  }
}
