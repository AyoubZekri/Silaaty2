import 'package:Silaaty/core/constant/Colorapp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustemcartSaler extends StatefulWidget {
  final String title;
  final String body;
  final void Function()? onTap;
  final void Function()? onEdit;
  final void Function()? onDelete;

  const CustemcartSaler({
    super.key,
    required this.title,
    required this.body,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  State<CustemcartSaler> createState() => _CustemcartSalerState();
}

class _CustemcartSalerState extends State<CustemcartSaler> {
  bool showActions = false;

  @override
  Widget build(BuildContext context) {
    final isEn = Get.locale?.languageCode == 'en';

    return GestureDetector(
      onTap: () {
        if (showActions) {
          setState(() {
            showActions = false;
          });
        } else {
          widget.onTap?.call();
        }
      },
      onLongPress: () {
        setState(() {
          showActions = !showActions;
        });
      },
      child: Stack(
        children: [
          if (showActions)
            Positioned.fill(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: widget.onEdit,
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: widget.onDelete,
                  ),
                  const SizedBox(width: 10),
                ],
              ),
            ),
          AnimatedPadding(
            duration: const Duration(milliseconds: 200),
            padding: isEn
                ? EdgeInsets.only(right: showActions ? 100 : 0)
                : EdgeInsets.only(left: showActions ? 100 : 0),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Container(
                      height: 80,
                      width: 80,
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(width: 0.4, color: AppColor.grey),
                      ),
                      child: const Icon(Icons.person, size: 50, color: AppColor.backgroundcolor),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.title,
                            style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontSize: 20),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            widget.body,
                            style: Theme.of(context).textTheme.bodyMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
