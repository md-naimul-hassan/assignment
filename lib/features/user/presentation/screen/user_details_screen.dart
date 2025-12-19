import 'package:assignment/utils/extensions/extension.dart';
import 'package:flutter/material.dart';

import '../../../../component/image/common_image.dart';
import '../../../../component/text/common_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../data/model/user_model.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key, required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Details")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            children: [
              CommonImage(imageSrc: user.avatar, size: 120, borderRadius: 50),
              24.height,
              CommonText(
                text: user.fullName,
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
              8.height,
              CommonText(
                text: user.email,
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Color(0xff777777),
              ).center,
            ],
          ),
        ),
      ),
    );
  }
}
