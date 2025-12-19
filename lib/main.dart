import 'package:assignment/utils/log/error_log.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'app.dart';
import 'features/user/data/model/user_model.dart';
import 'services/internet/internet_service.dart';
import 'package:hive/hive.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await init();
  runApp(const MyApp());
}

init() async {
  try {
    InternetService.startListening();
    var directory = await getApplicationCacheDirectory();
    Hive.init(directory.path);
    Hive.registerAdapter(UserModelAdapter());
    await Future.wait([
      Hive.openBox<UserModel>('users'),
    ]);
  } catch (e) {
    errorLog(e);
  }
}
