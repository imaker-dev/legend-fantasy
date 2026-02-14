import 'dart:io';
import 'dart:ui';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
class DocumentScannerScreen extends StatefulWidget {
  const DocumentScannerScreen({super.key});

  @override
  State<DocumentScannerScreen> createState() => _DocumentScannerScreenState();
}

class _DocumentScannerScreenState extends State<DocumentScannerScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  File? _capturedImage;
  File? _croppedImage;
  bool _showPreview = false;
  bool _processing = false;

  // Store the frame dimensions for cropping
  late double frameX;
  late double frameY;
  late double frameWidth;
  late double frameHeight;

  @override
  void initState() {
    super.initState();
    initializeCamera();
  }

  Future<void> initializeCamera() async {
    _cameras = await availableCameras();
    _cameraController = CameraController(
        _cameras![0],
        ResolutionPreset.high,
        enableAudio: false
    );
    await _cameraController!.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Calculate frame dimensions
    frameWidth = MediaQuery.of(context).size.width * 0.9;
    frameHeight = frameWidth / 1.4; // PAN card aspect ratio
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    // Calculate the position of the cutout rectangle
    frameX = (screenWidth - frameWidth) / 2;
    frameY = (screenHeight - frameHeight) / 2;

    return Scaffold(
      backgroundColor: Colors.black,
      body: _processing
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text(
              "Processing image...",
              style: TextStyle(color: Colors.white),
            )
          ],
        ),
      )
          : _showPreview
          ? _buildImagePreviewScreen()
          : (_cameraController == null || !_cameraController!.value.isInitialized
          ? const Center(child: CircularProgressIndicator())
          : Stack(
        children: [
          // Single camera preview in the background
          Positioned.fill(
            child: CameraPreview(_cameraController!),
          ),

          // Custom overlay with hole for the scanning area
          CustomPaint(
            size: Size(screenWidth, screenHeight),
            painter: HoleOverlayPainter(
              holeRect: Rect.fromLTWH(frameX, frameY, frameWidth, frameHeight),
              overlayColor: Colors.black.withOpacity(0.5),
            ),
          ),

          // Blurred overlay for outside areas
          Positioned.fill(
            child: ClipPath(
              clipper: InverseRectClipper(
                rect: Rect.fromLTWH(frameX, frameY, frameWidth, frameHeight),
                borderRadius: 8.0,
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),

          // Green scanning frame
          Positioned(
            left: frameX,
            top: frameY,
            child: Container(
              width: frameWidth,
              height: frameHeight,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 4),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),

          // Capture button
          Positioned(
            bottom: 50,
            left: screenWidth / 2 - 30,
            child: FloatingActionButton(
              shape: const CircleBorder(),
              onPressed: captureImage,
              backgroundColor: Colors.white,
              child: const Icon(Icons.camera, color: Colors.black,size: 35,),
            ),
          ),
        ],
      )),
    );
  }

  // Build the image preview screen
  Widget _buildImagePreviewScreen() {
    return Stack(
      children: [
        // Display the cropped image
        Positioned.fill(
          child: Image.file(
            _croppedImage!,
            fit: BoxFit.contain,
          ),
        ),

        // Bottom action buttons
        Positioned(
          bottom: 30,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Retake button
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _showPreview = false;
                      _capturedImage = null;
                      _croppedImage = null;
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("Retake"),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),

                // Confirm button
                ElevatedButton.icon(
                  onPressed: () {
                    // Handle the confirmed image
                    saveProcessedImage();
                  },
                  icon: const Icon(Icons.check),
                  label: const Text("Confirm"),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Crop the image to match the frame rectangle
  Future<void> cropImage() async {
    setState(() {
      _processing = true;
    });

    try {
      // Read the image file
      final originalImage = img.decodeImage(await _capturedImage!.readAsBytes());
      if (originalImage == null) throw Exception("Failed to decode image");

      // Calculate the crop ratios
      final screenWidth = MediaQuery.of(context).size.width;
      final screenHeight = MediaQuery.of(context).size.height;

      // Calculate the scaling factors between screen dimensions and image dimensions
      final scaleX = originalImage.width / screenWidth;
      final scaleY = originalImage.height / screenHeight;

      // Calculate the crop rectangle in the original image's coordinates
      final cropX = (frameX * scaleX).round();
      final cropY = (frameY * scaleY).round();
      final cropWidth = (frameWidth * scaleX).round();
      final cropHeight = (frameHeight * scaleY).round();

      // Make sure we stay within the original image bounds
      final safeX = cropX.clamp(0, originalImage.width - 1);
      final safeY = cropY.clamp(0, originalImage.height - 1);
      final safeWidth = cropWidth.clamp(1, originalImage.width - safeX);
      final safeHeight = cropHeight.clamp(1, originalImage.height - safeY);

      // Crop the image
      final croppedImage = img.copyCrop(
        originalImage,
        x: safeX,
        y: safeY,
        width: safeWidth,
        height: safeHeight,
      );

      // Save the cropped image to a temporary file
      final tempDir = await getTemporaryDirectory();
      final tempPath = '${tempDir.path}/cropped_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final croppedFile = File(tempPath);
      await croppedFile.writeAsBytes(img.encodeJpg(croppedImage));

      // Update state
      setState(() {
        _croppedImage = croppedFile;
        _processing = false;
        _showPreview = true;
      });
    } catch (e) {
      print("Error cropping image: $e");
      // If cropping fails, just use the original image
      setState(() {
        _croppedImage = _capturedImage;
        _processing = false;
        _showPreview = true;
      });
    }
  }
  void saveProcessedImage() {
    if (_croppedImage != null) {
      Navigator.pop(context, _croppedImage);
    } else {
      Navigator.pop(context, _capturedImage);
    }
    setState(() {
      _showPreview = false;
      _capturedImage = null;
      _croppedImage = null;
    });
  }
  // void saveProcessedImage() {
  //   // Here you would handle the confirmed cropped image
  //   print("Cropped image saved: ${_croppedImage!.path}");
  //
  //   // Example of navigating to another screen
  //   // Navigator.pushReplacement(
  //   //   context,
  //   //   MaterialPageRoute(
  //   //     builder: (context) => ResultScreen(imagePath: _croppedImage!.path),
  //   //   ),
  //   // );
  //
  //   // For now, just go back to camera
  //   setState(() {
  //     _showPreview = false;
  //     _capturedImage = null;
  //     _croppedImage = null;
  //   });
  // }

  void captureImage() async {
    if (!_cameraController!.value.isInitialized) return;
    try {
      XFile file = await _cameraController!.takePicture();
      setState(() {
        _capturedImage = File(file.path);
      });

      // Crop the image to the rectangle area
      await cropImage();
    } catch (e) {
      print("Error capturing image: $e");
    }
  }
}

// Custom clipper that clips everything EXCEPT the rectangle
class InverseRectClipper extends CustomClipper<Path> {
  final Rect rect;
  final double borderRadius;

  InverseRectClipper({required this.rect, this.borderRadius = 0});

  @override
  Path getClip(Size size) {
    final path = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    final rectPath = Path()
      ..addRRect(RRect.fromRectAndRadius(
        rect,
        Radius.circular(borderRadius),
      ));

    return Path.combine(PathOperation.difference, path, rectPath);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}

// Custom painter to draw a semi-transparent overlay with a hole
class HoleOverlayPainter extends CustomPainter {
  final Rect holeRect;
  final Color overlayColor;

  HoleOverlayPainter({required this.holeRect, required this.overlayColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = overlayColor;

    final path = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRRect(RRect.fromRectAndRadius(
        holeRect,
        const Radius.circular(8),
      ))
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}