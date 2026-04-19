import 'package:Silaaty/core/class/handlingview.dart';
import 'package:Silaaty/core/constant/Colorapp.dart';
import 'package:Silaaty/view/widget/Home/custemSearch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/Salers/SalersController.dart';
import '../../widget/Salers/CustemcartSaler.dart';


class Saler extends StatefulWidget {
  const Saler({super.key});

  @override
  State<Saler> createState() => _SalerState();
}

class _SalerState extends State<Saler> {
  SalerController controller = Get.put(SalerController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SalerController>(builder: (controller) {
      return Scaffold(
          backgroundColor: AppColor.white,
          appBar: AppBar(
            backgroundColor: AppColor.white,
            iconTheme: const IconThemeData(
              color: AppColor.backgroundcolor,
            ),
            title: Text(
              'Salers'.tr,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: AppColor.backgroundcolor,
                    fontSize: 24,
                  ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              controller.gotoAddSaler();
            },
            backgroundColor: AppColor.backgroundcolor,
            child: const Icon(Icons.add, color: Colors.white),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
          body: RefreshIndicator(
            onRefresh: () async {
              await controller.refreshData();
            },
            child: Column(
              children: [
                Custemsearch(
                  Search: "Search".tr,
                  onChanged: (text) {
                    controller.query = text;
                    controller.getSalers();
                  },
                ),
                const SizedBox(
                  height: 5,
                ),
                Expanded(
                  child: Handlingview(
                    statusrequest: controller.statusrequest,
                    iconData: Icons.people,
                    title: controller.query.isNotEmpty
                        ? "لم يتم العثور على بائعين مطابق للبحث".tr
                        : "لم تتم إضافة بائعين".tr,
                    widget: ListView.builder(
                      shrinkWrap: true,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        final saler = controller.salers.isNotEmpty
                            ? controller.salers[index]
                            : null;
                        return TweenAnimationBuilder(
                          tween: Tween<double>(begin: 0, end: 1),
                          duration: Duration(milliseconds: 300 + (index * 2)),
                          builder: (context, value, child) {
                            return Opacity(
                              opacity: value,
                              child: Transform.translate(
                                offset: Offset(50 * (1 - value), 0),
                                child: child,
                              ),
                            );
                          },
                          child: CustemcartSaler(
                            title:
                                saler?['name'] ?? 'بائع افتراضي ${index + 1}',
                            body: saler?['phone'] ?? '0000000000',
                            onEdit: () {
                              controller.gotoEditSaler(
                                  saler?['id'] ?? index.toString());
                            },
                            onDelete: () {
                              controller.deleteSaler(
                                  saler?['id'] ?? index.toString());
                            },
                            onTap: () => controller.gotoSalerDetails(
                                saler?['id'] ?? index.toString()),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ));
    });
  }
}
