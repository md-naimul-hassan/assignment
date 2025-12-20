import 'package:assignment/features/user/data/model/user_model.dart';
import 'package:assignment/utils/log/error_log.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/api/api_end_point.dart';
import '../../../../config/route/app_routes.dart';
import '../../../../services/api/api_service.dart';
import '../../../../utils/app_utils.dart';
import 'local_data_sources.dart';

Future<List<UserModel>> getUserRemoteRepo(
  BuildContext context, [
  int page = 1,
]) async {
  List<UserModel> users = <UserModel>[];
  try {
    String url = "${ApiEndPoint.users}?per_page=10&page=$page";
    var response = await ApiService.get(url);
    if (response.isSuccess) {
      var data = response.data['data'] ?? {};
      for (var json in data) {
        users.add(UserModel.fromJson(json));
      }
      addUserLocal(users);
    } else {
      Utils.errorSnackBar(response.statusCode, response.message);
      context.pushNamed(AppRoutes.errorScreen);
    }
  } catch (e) {
    errorLog(e);
  }

  return users;
}
