import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mmg_driver/config/app_size.dart';
import 'package:mmg_driver/widget/app_button.dart';
import 'package:mmg_driver/widget/app_text_style.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../config/app_color.dart';
import '../pod_upload_controller.dart';

Future<void> _showPermissionDialog(BuildContext context) async {
  showDialog(
    context: context,
    builder:
        (context) => AlertDialog(
          title: Text("Permission Required"),
          content: Text("To pick images, please allow access to photos/camera."),
          actions: [
            TextButton(
              child: Text("Open Settings"),
              onPressed: () {
                openAppSettings();
                Navigator.of(context).pop();
              },
            ),
            TextButton(child: Text("Cancel"), onPressed: () => Navigator.of(context).pop()),
          ],
        ),
  );
}

Future<List<File>?> imagesFromGallery(BuildContext context) async {
  final List<XFile>? selectedFiles = await ImagePicker().pickMultiImage(imageQuality: 10);
  if (selectedFiles != null && selectedFiles.isNotEmpty) {
    return selectedFiles.map((file) => File(file.path)).toList();
  }
  return null;
}

Future<File?> imageFromCamera(BuildContext context) async {
  PermissionStatus status = await Permission.camera.request();
  if(Platform.isIOS){
    final XFile? capturedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 10,
    );
    if (capturedFile != null) {
      return File(capturedFile.path);
    }
  }else{
  if (status.isGranted) {
    final XFile? capturedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 10,
    );
    if (capturedFile != null) {
      return File(capturedFile.path);
    }
  } else {
    _showPermissionDialog(context);
  }
  }
  return null;
}

Widget imageView({required RxList<File> pickImage}) {
  return GridView.builder(
    scrollDirection: Axis.horizontal,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 1,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1,
    ),
    itemCount: pickImage.length,
    itemBuilder: (context, index) {
      return Stack(
        children: [
          Container(
            width: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(width: 2, color: Colors.grey.shade300),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(pickImage[index], fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 2,
            right: 2,
            child: GestureDetector(
              onTap: () {
                pickImage.removeAt(index);
              },
              child: Container(
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const Icon(CupertinoIcons.xmark_circle_fill, color: Colors.red, size: 20),
              ),
            ),
          ),
        ],
      );
    },
  );
}

podImagePicker({
  required PodUploadController podUploadController,
  required BuildContext context,
  required RxList<File> pickImage,
  required int index,
}) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: SizedBox(
      width: double.infinity,
      child: Obx(() {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 5,
              width: 65,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Pick Image", style: AppTextStyle.common(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap:
                        pickImage.length >= 3
                            ? () {
                              Get.snackbar(
                                'Limit reached',
                                'You can only select up to 3 images.',
                                backgroundColor: Colors.redAccent,
                                colorText: Colors.white,
                              );
                            }
                            : () async {
                              File? image = await imageFromCamera(context);
                              if (image != null && pickImage.length < 3) {
                                pickImage.add(image);
                              }
                            },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        color: const Color(0xffe5eeff),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/image/camera-01.png",
                              scale: 20,
                              color: AppColors.primaryColor,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Camera',
                              style: AppTextStyle.common(
                                color: AppColors.primaryColor,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap:
                        pickImage.length >= 3
                            ? () {
                              Get.snackbar(
                                'Limit reached',
                                'You can only select up to 3 images.',
                                backgroundColor: Colors.redAccent,
                                colorText: Colors.white,
                              );
                            }
                            : () async {
                              List<File> images = await imagesFromGallery(context) ?? <File>[];
                              int remainingSlots = 3 - pickImage.length;
                              if (images.isNotEmpty) {
                                pickImage.addAll(images.take(remainingSlots));
                              }
                            },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        color: const Color(0xffe5eeff),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              "assets/image/Frame.png",
                              scale: 20,
                              color: AppColors.primaryColor,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Gallery',
                              style: AppTextStyle.common(
                                color: AppColors.primaryColor,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            if (pickImage.isNotEmpty) ...{
              SizedBox(
                height: AppSize.size(context).height * 0.12,
                child: imageView(pickImage: pickImage),
              ),
            } else ...{
              SizedBox(),
            },

            if (pickImage.isNotEmpty) ...{
              Column(
                children: [
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      text: "+ Add",
                      color: AppColors.primaryColor,
                      onPressed: () {
                        podUploadController.podList[index].status.value =
                            'Images uploaded - Pending submission';
                        podUploadController.podList[index].buttonName.value = "Edit Pod";
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            } else ...{
              SizedBox(),
            },
          ],
        );
      }),
    ),
  );
}
