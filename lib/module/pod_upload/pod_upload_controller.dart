import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mmg_driver/config/app_shared_pref.dart';
import 'package:mmg_driver/config/app_url.dart';
import 'package:mmg_driver/model/pod_upload/pod_upload_response.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';

import '../../utils/api_handler.dart';

enum ApiStatus { none, loading, success, error }

class PodUploadController extends GetxController {
  Rx<TextEditingController> formDate =
      TextEditingController(
        text: DateFormat('d MMM yyyy').format(DateTime.now().subtract(const Duration(days: 200))),
      ).obs;
  Rx<TextEditingController> toDate =
      TextEditingController(text: DateFormat('d MMM yyyy').format(DateTime.now()).toString()).obs;

  RxList<Pod> podList = <Pod>[].obs;

  Rx<ApiStatus> podListApiStatus = ApiStatus.none.obs;

  podListApi() async {
    podListApiStatus.value = ApiStatus.loading;
    final response = await ApiHandler.postRequest(
      url: ApiEndPoint.podUploadList,
      data: {
        "brcd": "HQTR",
        "userName": Pref.getUserId(),
        "companyCode": Pref.getCompanyCode(),
        "fromDate": formDate.value.text,
        "toDate": toDate.value.text,
        "gcNo": "",
      },
    );

    if (response.statusCode == 200) {
      if (response.data["data"] != null) {
        podListApiStatus.value = ApiStatus.success;
        PodListResponse podListResponse = podListResponseFromJson(jsonEncode(response.data));
        podList.value = podListResponse.data.pod;
      } else {
        podListApiStatus.value = ApiStatus.error;
      }
    } else {
      podListApiStatus.value = ApiStatus.error;
    }
  }

  podSubmitApi({required int index, required File file}) async {
    final response = await ApiHandler.multiPartRequest(
      url: ApiEndPoint.uploadPODImage,
      file: file,
      data: {
        "BRCD": "HQTR",
        "UserName": Pref.getUserId() ?? '',
        "CompanyCode": "C003",
        "GCNo": podList[index].dockno,
        "TripSheetNo": podList[index].tripSheetNo,
      },
    );
    if (response.statusCode == 200) {
      podList[index].apiStatus.value = ApiStatus.success;
      Get.snackbar(
        'Success',
        'POD for ${podList[index].dockno} uploaded successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      podList.removeAt(index);
      print("1>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>${response.statusCode}");
    } else {
      podList[index].apiStatus.value = ApiStatus.error;
      print("2>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>${response.statusCode}");
    }
  }

  // Future<void> pdfConvert({required int index}) async {
  //   podList[index].apiStatus.value = ApiStatus.loading;
  //   String newPath = "";
  //   podList[index].apiStatus.value = ApiStatus.loading;
  //   final pdf = pw.Document();
  //
  //   try {
  //     for (var imageFile in podList[index].podImage) {
  //       final dir = await getTemporaryDirectory();
  //       final compressedImagePath = p.join(
  //         dir.path,
  //         "${DateTime.now().millisecondsSinceEpoch}.jpg",
  //       );
  //
  //       final compressedImage = await FlutterImageCompress.compressAndGetFile(
  //         imageFile.path,
  //         compressedImagePath,
  //         quality: 25,
  //       );
  //
  //       if (compressedImage == null) continue;
  //
  //       final image = pw.MemoryImage(await compressedImage.readAsBytes());
  //
  //       pdf.addPage(
  //         pw.Page(
  //           pageFormat: PdfPageFormat.a4,
  //           build: (pw.Context context) {
  //             return pw.Center(child: pw.Image(image));
  //           },
  //         ),
  //       );
  //     }
  //
  //     final fileName = '${podList[index].dockno}.pdf';
  //
  //     Directory? directory = await getExternalStorageDirectory();
  //
  //     List<String> paths = directory!.path.split("/");
  //     for (int x = 1; x < paths.length; x++) {
  //       String folder = paths[x];
  //       if (folder != "Android") {
  //         newPath += "/$folder";
  //       } else {
  //         break;
  //       }
  //     }
  //     newPath = "$newPath/MMG_DRIVER";
  //     directory = Directory(newPath);
  //
  //     if (!directory.existsSync()) {
  //       try {
  //         directory.createSync(recursive: false);
  //       } on Exception catch (e) {
  //         print("Error creating directory: $e");
  //       }
  //     }
  //
  //     if (await directory.exists()) {
  //       final File finalPdfFile = File("${directory.path}/$fileName");
  //       await finalPdfFile.writeAsBytes(await pdf.save());
  //       print("PDF generated at: ${finalPdfFile.path}");
  //       podSubmitApi(index: index, file: finalPdfFile);
  //     }
  //   } catch (e) {
  //     print("PDF conversion error: $e");
  //     podList[index].apiStatus.value = ApiStatus.error;
  //   }
  // }

  Future<void> pdfConvert({required int index}) async {
    podList[index].apiStatus.value = ApiStatus.loading;

    final pdf = pw.Document();

    try {
      for (var imageFile in podList[index].podImage) {
        final dir = await getTemporaryDirectory();
        final compressedImagePath = p.join(
          dir.path,
          "${DateTime.now().millisecondsSinceEpoch}.jpg",
        );

        final compressedImage = await FlutterImageCompress.compressAndGetFile(
          imageFile.path,
          compressedImagePath,
          quality: 25,
        );

        if (compressedImage == null) continue;

        final image = pw.MemoryImage(await compressedImage.readAsBytes());

        pdf.addPage(
          pw.Page(
            pageFormat: PdfPageFormat.a4,
            build: (pw.Context context) => pw.Center(child: pw.Image(image)),
          ),
        );
      }

      final fileName = '${podList[index].dockno}.pdf';

      /// Get app-specific directory
      Directory? directory;

      if (Platform.isAndroid) {
        if (await _requestStoragePermission()) {
          directory = await getExternalStorageDirectory();
          directory = Directory("${directory!.path}/MMG_DRIVER");
        } else {
          throw Exception("Storage permission denied");
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
        directory = Directory("${directory.path}/MMG_DRIVER");
      }

      if (!(await directory.exists())) {
        await directory.create(recursive: true);
      }

      final File finalPdfFile = File("${directory.path}/$fileName");
      await finalPdfFile.writeAsBytes(await pdf.save());

      debugPrint("✅ PDF generated at: ${finalPdfFile.path}");

      podSubmitApi(index: index, file: finalPdfFile);
    } catch (e) {
      debugPrint("❌ PDF conversion error: $e");
      podList[index].apiStatus.value = ApiStatus.error;
    }
  }

  Future<bool> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();
      return status.isGranted;
    }
    return true;
  }
}
