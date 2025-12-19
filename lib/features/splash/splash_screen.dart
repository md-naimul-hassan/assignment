import 'package:assignment/utils/extensions/extension.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/route/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2), () {
      context.goNamed(AppRoutes.users);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: FlutterLogo(size: 70).center);
  }
}
