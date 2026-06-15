import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/config/app_color.dart';
import 'package:mmg_driver/module/pod_upload/pod_upload_controller.dart';
import 'package:mmg_driver/module/pod_upload/widget/image_bottom_sheet.dart';
import 'package:mmg_driver/module/pod_upload/widget/pod_upload_filter.dart';
import 'package:mmg_driver/widget/app_text_style.dart';
import 'package:permission_handler/permission_handler.dart';

class PodUploadScreen extends StatefulWidget {
  const PodUploadScreen({super.key});

  @override
  State<PodUploadScreen> createState() => _PodUploadScreenState();
}

class _PodUploadScreenState extends State<PodUploadScreen> {
  PodUploadController podUploadController = Get.find<PodUploadController>();

  @override
  void initState() {
    podUploadController.podListApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f5f5),
      appBar: AppBar(
        title: Text(
          "Pod Upload",
          style: AppTextStyle.common(color: AppColors.blackColor, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.whiteColor,
        surfaceTintColor: AppColors.whiteColor,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset("assets/image/arrow-Left.png", scale: 22),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              podUploadBottomSheet(context, podUploadController);
            },
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset("assets/image/filter.png", scale: 22),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          if (podUploadController.podListApiStatus.value == ApiStatus.success) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: ListView.builder(
                itemCount: podUploadController.podList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Color(0xffE2E4E9), width: 1),
                        color: Color(0xffFFFFFF),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Docket No : ",
                                  style: AppTextStyle.common(color: Color(0xff667085)),
                                ),
                                Text(
                                  podUploadController.podList[index].dockno,
                                  style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Obx(() {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Status : ",
                                    style: AppTextStyle.common(color: Color(0xff667085)),
                                  ),
                                  Expanded(
                                    child: Text(
                                      podUploadController.podList[index].status.value,
                                      style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              );
                            }),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () async {
                                      print(
                                        "1>>>>>>>>>>>>${podUploadController.podList[index].podImage.length}",
                                      );
                                      showModalBottomSheet(
                                        context: context,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(
                                            top: Radius.circular(20),
                                          ),
                                        ),
                                        builder:
                                            (context) => podImagePicker(
                                              index: index,
                                              context: context,
                                              podUploadController: podUploadController,
                                              pickImage:
                                                  podUploadController.podList[index].podImage,
                                            ),
                                      );
                                    },

                                    style: OutlinedButton.styleFrom(
                                      side: BorderSide(color: AppColors.primaryColor, width: 1.2),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16.0),
                                      ),
                                    ),
                                    child: Obx(() {
                                      return Text(
                                        podUploadController.podList[index].buttonName.value,
                                        style: AppTextStyle.common(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primaryColor,
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                                SizedBox(width: 15),
                                Obx(() {
                                  return Expanded(
                                    child: ElevatedButton(
                                      onPressed:
                                          podUploadController.podList[index].apiStatus.value ==
                                                  ApiStatus.loading
                                              ? () {}
                                              : () async {
                                                await Permission.storage.request();
                                                await Permission.manageExternalStorage.request();

                                                if (podUploadController
                                                        .podList[index]
                                                        .buttonName
                                                        .value ==
                                                    "Edit Pod") {
                                                  podUploadController.pdfConvert(index: index);
                                                } else {
                                                  Get.snackbar(
                                                    'Limit reached',
                                                    'You will have to pick 3 images from here.',
                                                    backgroundColor: Colors.redAccent,
                                                    colorText: Colors.white,
                                                  );
                                                }
                                              },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primaryColor,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16.0),
                                        ),
                                      ),
                                      child:
                                          podUploadController.podList[index].apiStatus.value ==
                                                  ApiStatus.loading
                                              ? SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: CircularProgressIndicator(
                                                  valueColor: AlwaysStoppedAnimation<Color>(
                                                    AppColors.whiteColor,
                                                  ),
                                                  strokeWidth: 2.0,
                                                ),
                                              )
                                              : Text(
                                                "Submit",
                                                style: AppTextStyle.common(
                                                  color: AppColors.whiteColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          } else if (podUploadController.podListApiStatus.value == ApiStatus.error) {
            return Center(child: Text("No data found"));
          } else {
            return Center(child: CircularProgressIndicator(color: AppColors.primaryColor));
          }
        }),
      ),
    );
  }
}
