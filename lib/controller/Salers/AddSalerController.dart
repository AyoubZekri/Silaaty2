import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/class/Statusrequest.dart';

class AddSalerController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  Statusrequest statusRequest = Statusrequest.none;

  @override
  void onInit() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  void addSaler() {
    if (formKey.currentState!.validate()) {
      statusRequest = Statusrequest.loadeng;
      update();
      // Mocked request to wait
      
      Future.delayed(const Duration(seconds: 1), () {
        statusRequest = Statusrequest.none;
        update();
        Get.back();
        Get.snackbar("success".tr, "product_added_successfully".tr);
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
