import 'package:assignment/component/other_widgets/common_loader.dart';
import 'package:assignment/component/other_widgets/no_data.dart';
import 'package:assignment/features/user/data/model/user_model.dart';
import 'package:assignment/features/user/presentation/controller/user_controller.dart';
import 'package:assignment/utils/extensions/extension.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/user_item.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  @override
  void initState() {
    final controller = Provider.of<UserProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getUser(context);
    });
    super.initState();
  }

  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text("Users")),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              children: [
                TextFormField(
                  focusNode: _focusNode,
                  onChanged: userProvider.searchUser,
                  decoration: InputDecoration(
                    hintText: "Search User",
                    filled: true,
                    focusColor: Colors.transparent,
                    fillColor: Color(0xffe3e0e0),
                    prefixIcon: const Icon(CupertinoIcons.search),
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),

                16.height,
                Consumer<UserProvider>(
                  builder: (context, provider, child) {
                    return Expanded(
                      child: provider.isLoading
                          ? CommonLoader()
                          : provider.users.isEmpty
                          ? NoData()
                          : EasyRefresh.builder(
                              onRefresh: () async {
                                provider.page = 1;
                                provider.users.clear();
                                await provider.getUser(context);
                                return IndicatorResult.success;
                              },
                              onLoad: () async {
                                await provider.moreUser(context);
                                return IndicatorResult.success;
                              },
                              childBuilder: (context, physics) {
                                return ListView.builder(
                                  physics: physics,
                                  itemCount: provider.isLoadingMore
                                      ? provider.users.length + 1
                                      : provider.users.length,
                                  itemBuilder: (context, index) {
                                    if (index >= provider.users.length) {
                                      return const CommonLoader(
                                        size: 40,
                                        strokeWidth: 2,
                                      );
                                    }

                                    UserModel user = provider.users[index];
                                    return UserItem(item: user);
                                  },
                                );
                              },
                            ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
