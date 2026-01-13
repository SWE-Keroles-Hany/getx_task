import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:getx_task/features/home/view/screens/animals_screen.dart';
import 'package:getx_task/features/home/view/screens/clothes_screen.dart';
import 'package:getx_task/features/home/view/screens/friuts_screen.dart';

class ProductContoller extends GetxController {
  String page = "Home";
  RxInt selectedTab = 0.obs;

  void getClothes() {
    page = "Clothes";
    update();
  }

  void getAnimals() {
    page = "Animals";
    update();
  }

  void getFriuts() {
    page = "Friuts";
    update();
  }

  void changeTab(int index) {
    selectedTab.value = index;

    switch (selectedTab.value) {
      case 1:
        Get.toNamed(ClothesScreen.routeName);
        break;
      case 2:
        Get.toNamed(FriutsScreen.routeName);
        break;
      case 3:
        Get.toNamed(AnimalsScreen.routeName);
        break;
    }
  }
}
