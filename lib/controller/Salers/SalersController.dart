import 'package:get/get.dart';

import '../../core/class/Statusrequest.dart';
import '../../core/constant/routes.dart';

class SalerController extends GetxController {
  Statusrequest statusrequest = Statusrequest.success;
  List salers = [];
  String query = '';

  refreshData() async {
    update();
  }

  getSalers() {
    update();
  }

  void gotoAddSaler() {
    // Navigate to add saler
    Get.toNamed(Approutes.addSaler);
  }

  void gotoEditSaler(String id) {
    // Navigate to edit saler
    Get.toNamed(Approutes.editsaler, arguments: {"id": id});
  }

  void deleteSaler(String id) {
    // Delete saler logic
  }

  void gotoSalerDetails(param0) {
    Get.toNamed(Approutes.detailsaler, arguments: {"id": param0});
  }
}
