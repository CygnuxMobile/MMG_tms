import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/module/splesh_screen/splash_controller.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      init: SplashController(),
      builder: (_) => Container(color: Colors.white, child: const VideoWidget()),
    );
  }
}

class VideoWidget extends StatefulWidget {
  const VideoWidget({super.key});

  @override
  State<VideoWidget> createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  late VideoPlayerController _controller;
  SplashController splashController = Get.find<SplashController>();

  @override
  void initState() {
    super.initState();
    splashController.getVersionApi();
    _controller = VideoPlayerController.asset('assets/videos/TMS_splash_Screen1.mp4')
      ..initialize().then((_) {
        _controller.setVolume(0.0);
        _controller.setLooping(true);
        _controller.play();
        setState(() {});
      }).catchError((e) {
        debugPrint("Splash video load skipped: $e");
      });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child:
          _controller.value.isInitialized
              ? SizedBox.expand(
                child: Stack(
                  children: [
                    SizedBox(child: VideoPlayer(_controller)),
                    Center(
                      child: SizedBox(
                        height: 140,
                        width: 150,
                        child: Image.asset('assets/image/merulogo.png', fit: BoxFit.contain),
                      ),
                    ),
                  ],
                ),
              )
              : Container(),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}
