import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/class/Statusrequest.dart';

class EditSalerController extends GetxController {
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

    // In a real app we fetch these from arguments. Example:
    // nameController.text = Get.arguments?['name'] ?? 'بائع افتراضي';
    // emailController.text = Get.arguments?['email'] ?? 'saler@example.com';
    // phoneController.text = Get.arguments?['phone'] ?? '0555555555';
    // passwordController.text = Get.arguments?['password'] ?? '12345678';

    super.onInit();
  }

  void editSaler() {
    if (formKey.currentState!.validate()) {
      statusRequest = Statusrequest.loadeng;
      update();
      // Mocked request to wait
      Future.delayed(const Duration(seconds: 1), () {
        statusRequest = Statusrequest.none;
        update();
        Get.back();
        Get.snackbar("success".tr, "product_updated_successfully".tr);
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
