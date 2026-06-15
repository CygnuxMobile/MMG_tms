import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../config/app_color.dart';
import '../../../widget/app_text_style.dart';

class PdfOpener extends StatelessWidget {
  const PdfOpener({super.key, required this.docketNo, required this.url});

  final String docketNo;
  final String url;

  Future<void> downloadPDF(BuildContext context) async {
    try {
      // Request storage permission
      if (Platform.isAndroid) {
        var status = await Permission.manageExternalStorage.request();
        if (!status.isGranted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Storage permission is required to download the PDF")),
          );
          return;
        }
      } else {
        var status = await Permission.storage.request();
        if (!status.isGranted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Storage permission is required to download the PDF")),
          );
          return;
        }
      }

      Directory? dir;
      if (Platform.isAndroid) {
        dir = Directory('/storage/emulated/0/Download');
      } else {
        dir = await getApplicationDocumentsDirectory();
      }

      final filePath = "${dir.path}/$docketNo.pdf";
      final file = File(filePath);

      await Dio().download(url, file.path);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("PDF downloaded to $filePath")));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Download failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final PdfViewerController pdfViewerController = PdfViewerController();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        title: Text(
          docketNo,
          style: AppTextStyle.common(color: AppColors.blackColor, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.whiteColor,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Image.asset("assets/image/arrow-Left.png", scale: 22),
        ),
        actions: [
          GestureDetector(
            onTap: () => downloadPDF(context),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset("assets/image/Downoad.png", scale: 22),
            ),
          ),
        ],
      ),
      body: SfPdfViewer.network(
        url,
        controller: pdfViewerController,
        canShowScrollHead: true,
        canShowScrollStatus: true,
        onDocumentLoadFailed: (details) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Failed to load PDF: ${details.description}')));
        },
        onDocumentLoaded: (details) {
          debugPrint('PDF loaded with ${details.document.pages.count} pages');
        },
        onPageChanged: (details) {
          debugPrint('Page changed to ${details.newPageNumber}');
        },
      ),
    );
  }
}
