import 'package:assignment/features/user/data/model/user_model.dart';
import 'package:assignment/features/user/domain/repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import '../../../../utils/helpers/debounce_helper.dart';
import '../../../../utils/log/error_log.dart';

class UserProvider extends ChangeNotifier {
  bool isLoading = true;
  bool isLoadingMore = false;
  int page = 1;

  List<UserModel> users = <UserModel>[];
  List<UserModel> temporaryUsers = <UserModel>[];

  Future<void> getUser(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    final fetchedUsers = await getUserRepo(context, page);

    users
      ..clear()
      ..addAll(fetchedUsers);

    temporaryUsers
      ..clear()
      ..addAll(fetchedUsers);

    isLoading = false;
    notifyListeners();
  }

  final Debounce debounce = Debounce(milliseconds: 300);

  void searchUser(String query) {
    debounce.cancel();
    debounce.run(() {
      final searchText = query.trim().toLowerCase();

      final filteredUsers = temporaryUsers.where((user) {
        return user.firstName.toLowerCase().contains(searchText);
      }).toList();

      users
        ..clear()
        ..addAll(filteredUsers);

      notifyListeners();
    });
  }

  Future<void> moreUser(BuildContext context) async {
    try {
      if (isLoadingMore || isLoading) return;

      isLoadingMore = true;
      notifyListeners();

      page++;

      final newUsers = await getUserRepo(context, page);

      if (newUsers.isNotEmpty) {
        users.addAll(newUsers);
        temporaryUsers.addAll(newUsers);
      }

      isLoadingMore = false;
      notifyListeners();
    } catch (e) {
      errorLog(e);
    } finally {
      isLoadingMore = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    debounce.cancel();
    super.dispose();
  }
}
