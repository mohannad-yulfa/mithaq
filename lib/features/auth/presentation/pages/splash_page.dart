import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/mithaq_brand_mark.dart';
import '../controllers/auth_controller.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Get.find<AuthController>().checkSession();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authCanvas(context),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MithaqBrandMark(size: 48, color: AppColors.primaryAuth),
            const SizedBox(height: 16),
            Text('app_name'.tr, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 6),
            Text('app_tagline'.tr, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 28),
            SizedBox(
              width: 120,
              child: LinearProgressIndicator(
                minHeight: 2.5,
                backgroundColor: AppColors.border(context),
                color: AppColors.primaryAuth,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
