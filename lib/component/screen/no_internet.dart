import 'package:assignment/utils/extensions/extension.dart';
import 'package:flutter/material.dart';
import '../../../utils/constants/app_string.dart';
import '../text/common_text.dart';

class NoInternet extends StatelessWidget {
  const NoInternet({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppString.noInternet)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Center(child: Icon(Icons.wifi_off, size: 100)),
            16.height,
            const CommonText(text: AppString.noInternet, fontSize: 18),
            8.height,
            const CommonText(text: AppString.checkInternet),
            20.height,
            ElevatedButton(
              onPressed: () {
                onTap?.call();
                Navigator.pop(context);
              },
              child: Text(AppString.tryAgain),
            ),
          ],
        ),
      ),
    );
  }
}
