import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/module/pod_upload/pod_upload_controller.dart';
import 'package:mmg_driver/module/pod_view/pod_view_controller.dart';
import 'package:mmg_driver/module/pod_view/widget/pdf_view.dart';
import 'package:mmg_driver/module/pod_view/widget/pod_view_filter.dart';

import '../../config/app_color.dart';
import '../../widget/app_text_style.dart';

class PodViewScreen extends StatefulWidget {
  const PodViewScreen({super.key});

  @override
  State<PodViewScreen> createState() => _PodViewScreenState();
}

class _PodViewScreenState extends State<PodViewScreen> {
  PodViewController podViewController = Get.find<PodViewController>();

  @override
  void initState() {
    // TODO: implement initState
    podViewController.podViewApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f5f5),
      appBar: AppBar(
        title: Text(
          "Pod View",
          style: AppTextStyle.common(color: AppColors.blackColor, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.whiteColor,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset("assets/image/arrow-Left.png", scale: 22),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              podViewBottomSheet(context, podViewController);
            },
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset("assets/image/filter.png", scale: 22),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Obx(() {
            if (podViewController.podViewListApiStatus.value == ApiStatus.success) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: ListView.builder(
                  itemCount: podViewController.podDetList.length,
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
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  podViewController.podDetList[index].tripSheetNo.isNotEmpty
                                      ? RichText(
                                        text: TextSpan(
                                          style: AppTextStyle.common(),
                                          children: [
                                            TextSpan(
                                              text: 'TripSheet No: ',
                                              style: AppTextStyle.common(color: Color(0xff667085)),
                                            ),
                                            TextSpan(
                                              text: podViewController.podDetList[index].tripSheetNo,
                                              style: AppTextStyle.common(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      )
                                      : SizedBox(),
                                  SizedBox(
                                    height:
                                        podViewController.podDetList[index].tripSheetNo.isNotEmpty
                                            ? 5
                                            : 0,
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "Docket No : ",
                                        style: AppTextStyle.common(color: Color(0xff667085)),
                                      ),
                                      Text(
                                        podViewController.podDetList[index].documentNo,
                                        style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5),
                                  Row(
                                    children: [
                                      Text(
                                        "Docket Date : ",
                                        style: AppTextStyle.common(color: Color(0xff667085)),
                                      ),
                                      Text(
                                        podViewController.podDetList[index].documentDate,
                                        style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Spacer(),
                              GestureDetector(
                                onTap: () {
                                  Get.to(
                                    PdfOpener(
                                      url: podViewController.podDetList[index].podLink,
                                      docketNo: podViewController.podDetList[index].documentNo,
                                    ),
                                  );
                                },
                                child: Image.asset("assets/image/view.png", scale: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            } else if (podViewController.podViewListApiStatus.value == ApiStatus.error) {
              return Center(child: Text("No data found"));
            } else {
              return Center(child: CircularProgressIndicator(color: AppColors.primaryColor));
            }
          }),
        ),
      ),
    );
  }
}
