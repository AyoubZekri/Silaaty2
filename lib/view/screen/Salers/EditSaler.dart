import 'package:Silaaty/core/class/handlingview.dart';
import 'package:Silaaty/core/constant/Colorapp.dart';
import 'package:Silaaty/core/functions/valiedinput.dart';
import 'package:Silaaty/view/widget/addItem/CustemButton.dart';
import 'package:Silaaty/view/widget/addItem/CustemTextFromFild.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/Salers/EditsalerController.dart';

class EditSaler extends StatelessWidget {
  const EditSaler({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(EditSalerController());
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        title: Text('Edit Saler'.tr,
            style: Theme.of(context)
                .textTheme
                .headlineMedium!
                .copyWith(color: AppColor.backgroundcolor, fontSize: 24)),
        backgroundColor: AppColor.white,
        iconTheme: const IconThemeData(
          color: AppColor.backgroundcolor,
        ),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
        child: GetBuilder<EditSalerController>(builder: (controller) {
          return Form(
              key: controller.formKey,
              child: HandlingviewAuth(
                statusrequest: controller.statusRequest,
                widget: ListView(
                  children: [
                    Column(
                      children: [
                        Custemtextfromfild(
                          MyController: controller.nameController,
                          keyboardType: TextInputType.name,
                          hintText: "Name".tr,
                          label: "Name".tr,
                          iconData: Icons.person_outline,
                          enabled: true,
                        ),
                        Custemtextfromfild(
                          MyController: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          hintText: "Email".tr,
                          label: "Email".tr,
                          iconData: Icons.email_outlined,
                          enabled: true,
                        ),
                        Custemtextfromfild(
                          MyController: controller.phoneController,
                          keyboardType: TextInputType.phone,
                          hintText: "Phone".tr,
                          label: "Phone".tr,
                          iconData: Icons.phone_outlined,
                          enabled: true,
                        ),
                        Custemtextfromfild(
                          MyController: controller.passwordController,
                          keyboardType: TextInputType.visiblePassword,
                          hintText: "Password".tr,
                          label: "Password".tr,
                          iconData: Icons.lock_outline,
                          enabled: true,
                        ),
                        Custembutton(
                          text: "Edit".tr,
                          onPressed: () {
                            if (!validInputsnak(controller.nameController.text, 1, 50, "Name".tr)) {
                              return;
                            }
                            if (!validInputsnak(controller.emailController.text, 5, 50, "Email".tr)) {
                              return;
                            }
                            if (!validInputsnak(controller.passwordController.text, 6, 20, "Password".tr)) {
                               return;
                            }
                            controller.editSaler();
                          },
                          vertical: 10,
                          horizontal: 10,
                          paddingvertical: 15,
                        )
                      ],
                    ),
                  ],
                ),
              ));
        }),
      ),
    );
  }
}
