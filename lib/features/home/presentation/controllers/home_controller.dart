import 'package:get/get.dart';

class HomeController extends GetxController {
  final RxInt currentTabIndex = 0.obs;
  void switchTab(int index) => currentTabIndex.value = index;
}
