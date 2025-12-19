import 'package:assignment/component/image/common_image.dart';
import 'package:assignment/component/text/common_text.dart';
import 'package:assignment/features/user/data/model/user_model.dart';
import 'package:assignment/utils/constants/app_colors.dart';
import 'package:assignment/utils/extensions/extension.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/route/app_routes.dart';

class UserItem extends StatelessWidget {
  const UserItem({super.key, required this.item});

  final UserModel item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(AppRoutes.userDetails, extra: item);
        //TODO: pass user data to user details screen
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 20),
        child: Row(
          children: [
            CommonImage(imageSrc: item.avatar, size: 64, borderRadius: 50),
            12.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: item.fullName,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                  CommonText(
                    text: item.email,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff777777),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
