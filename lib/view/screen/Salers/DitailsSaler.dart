import 'package:Silaaty/core/constant/Colorapp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DitailsSaler extends StatelessWidget {
  const DitailsSaler({super.key});

  @override
  Widget build(BuildContext context) {
    // You can also use a controller here to pass arguments:
    // final String name = Get.arguments?['name'] ?? 'بائع افتراضي';
    // final String email = Get.arguments?['email'] ?? 'saler@example.com';
    // final String salesAmount = Get.arguments?['salesAmount'] ?? '0';
    // final String password = Get.arguments?['password'] ?? '123456';

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        title: Text(
          'Seller Details'.tr,
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: AppColor.backgroundcolor,
                fontSize: 24,
              ),
        ),
        backgroundColor: AppColor.white,
        iconTheme: const IconThemeData(
          color: AppColor.backgroundcolor,
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(width: 0.5, color: AppColor.grey),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 8,
                    )
                  ],
                ),
                child: const Icon(Icons.person,
                    size: 85, color: AppColor.backgroundcolor),
              ),
            ),
            const SizedBox(height: 35),
            _buildDetailItem(
                context, 'Name'.tr, 'بائع افتراضي', Icons.person_outline),
            _buildDetailItem(
                context, 'Email'.tr, 'saler@example.com', Icons.email_outlined),
            _buildDetailItem(context, 'Sales Amount'.tr, '50000 ${"DA".tr}',
                Icons.monetization_on_outlined),
            _buildPasswordItem(context, 'Password'.tr, '123456789'),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Delete logic
                      Get.defaultDialog(
                        backgroundColor: AppColor.white,
                        title: "Alert".tr,
                        titleStyle: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColor.backgroundcolor),
                        middleText: "delete_seller_warning".tr,
                        onConfirm: () {
                          // perform delete
                          Get.back();
                          Get.back();
                        },
                        onCancel: () {},
                        buttonColor: AppColor.backgroundcolor,
                        confirmTextColor: AppColor.primarycolor,
                        cancelTextColor: AppColor.backgroundcolor,
                      );
                    },
                    icon: const Icon(Icons.delete_outline, color: Colors.white),
                    label: Text(
                      'Delete'.tr,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Edit logic
                    },
                    icon: const Icon(Icons.edit_outlined,
                        color: AppColor.primarycolor),
                    label: Text(
                      'Edit'.tr,
                      style: const TextStyle(
                          color: AppColor.primarycolor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.backgroundcolor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(
      BuildContext context, String title, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColor.backgroundcolor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColor.backgroundcolor, size: 28),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      color: AppColor.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                      color: AppColor.backgroundcolor,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordItem(BuildContext context, String title, String value) {
    bool obscureText = true;
    return StatefulBuilder(builder: (context, setState) {
      return Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              spreadRadius: 1,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColor.backgroundcolor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.lock_outline,
                  color: AppColor.backgroundcolor, size: 28),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        color: AppColor.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    obscureText ? '••••••••' : value,
                    style: const TextStyle(
                        color: AppColor.backgroundcolor,
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  obscureText = !obscureText;
                });
              },
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: AppColor.grey,
              ),
            )
          ],
        ),
      );
    });
  }
}
