import 'dart:io';

// import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';
// import 'package:video_thumbnail/video_thumbnail.dart';
class DocumentViewerScreen extends StatefulWidget {
  final String fileUrl;

  const DocumentViewerScreen({super.key, required this.fileUrl});

  @override
  State<DocumentViewerScreen> createState() => _DocumentViewerScreenState();
}

class _DocumentViewerScreenState extends State<DocumentViewerScreen> {
  // PDFDocument? document;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Make the status bar transparent
        statusBarIconBrightness: Brightness.light, // Light icons for dark backgrounds
      ),
    );

    loadDocument();
  }
  @override
  void dispose() {
    // Reset to default status bar style
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Transparent for consistent design
      statusBarIconBrightness: Brightness.dark, // Dark icons for light backgrounds
    ));

    super.dispose();
  }
  Future<void> loadDocument() async {
    try {
      // Load PDF from URL or file
      // document = await PDFDocument.fromURL(widget.fileUrl);

      // For local files, use:
      // document = await PDFDocument.fromFile(File(widget.fileUrl));
    } catch (e) {
      // Handle error
      // if (kDebugMode) {
      //  // print("Error loading PDF: $e");
      // }
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      // appBar: const PreferredSize(
      //   preferredSize: Size.fromHeight(55),
      //   child: GradientAppBar(
      //     title: "",
      //   ),
      // ),
      body: Container()/*isLoading
          ? const Center(child: CircularProgressIndicator())
          : document != null
          ? PDFViewer(document: document!)
          : const Center(child: Text("Failed to load PDF")),*/
    );
  }
}
class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerScreen({super.key, required this.videoUrl});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  @override
  void initState() {
    super.initState();

    // Set status bar icon color to light
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Make the status bar transparent
        statusBarIconBrightness: Brightness.light, // Light icons for dark backgrounds
      ),
    );

    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {}); // Refresh the UI when the video is loaded
        _controller.play();
      });
  }
  // @override
  // void initState() {
  //   super.initState();
  //   _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
  //     ..initialize().then((_) {
  //       setState(() {}); // Refresh the UI when the video is loaded
  //       _controller.play();
  //     });
  // }
  @override
  void dispose() {
    _controller.dispose();

    // Reset to default status bar style
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Transparent for consistent design
      statusBarIconBrightness: Brightness.dark, // Dark icons for light backgrounds
    ));

    super.dispose();
  }
  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: Stack(
            children: [

              VideoPlayer(_controller),
              Positioned(top: 10,left: 20,child: GestureDetector(
                onTap: (){
                  pop(context);
                },
                  child: Icon(Icons.arrow_back_ios,color: black,size: 32,))),
              Center(
                child: GestureDetector(
                  onTap: (){
                    setState(() {
                      if (_controller.value.isPlaying) {
                        _controller.pause();
                      } else {
                        _controller.play();
                      }
                    });
                  },
                  child: Icon(
                    _controller.value.isPlaying ? Icons.pause_circle_filled : Icons.play_circle, color:_controller.value.isPlaying ? mainColor:mainColor,
                    size: 50,
                  ),
                ),
              ),
            ],
          ),
        )
            : const CircularProgressIndicator(),
      ),
    );
  }
}


class VideoThumbnailWidget extends StatefulWidget {
  final String videoUrl;

  const VideoThumbnailWidget({super.key, required this.videoUrl});

  @override
  State<VideoThumbnailWidget> createState() => _VideoThumbnailWidgetState();
}

class _VideoThumbnailWidgetState extends State<VideoThumbnailWidget> {
  Uint8List? _thumbnail;

  @override
  void initState() {
    super.initState();
    _generateThumbnail();
  }

  Future<Uint8List?> _getCachedThumbnail(String videoUrl) async {
    final cacheDir = await getTemporaryDirectory();
    final fileName = videoUrl.hashCode.toString();
    final filePath = "${cacheDir.path}/$fileName.jpg";

    if (File(filePath).existsSync()) {
      return File(filePath).readAsBytes();
    } else {
      // final thumbnail = await VideoThumbnail.thumbnailData(
      //   video: videoUrl,
      //   imageFormat: ImageFormat.JPEG,
      //   maxWidth: 128,
      //   quality: 50,
      // );
      //
      // if (thumbnail != null) {
      //   await File(filePath).writeAsBytes(thumbnail);
      // }
      // return thumbnail;
    }
  }

  Future<void> _generateThumbnail() async {
    try {
      final thumbnail = await _getCachedThumbnail(widget.videoUrl);
      setState(() {
        _thumbnail = thumbnail;
      });
    } catch (e) {
      // if (kDebugMode) {
      //   print("Error generating thumbnail: $e");
      // }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Center(
      child: _thumbnail != null
          ? Image.memory(_thumbnail!,fit: BoxFit.contain,width: deviceWidth(context))
          : const CircularProgressIndicator(),
    );
  }
}
