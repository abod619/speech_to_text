
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraTranslationPage extends StatefulWidget {
  const CameraTranslationPage({super.key});

  @override
  State<CameraTranslationPage> createState() => _CameraTranslationPageState();
}

class _CameraTranslationPageState extends State<CameraTranslationPage> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  IconData _handGestureIcon = Icons.help_outline; // Default icon

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    _cameras = await availableCameras();
    if (_cameras != null && _cameras!.isNotEmpty) {
      _cameraController = CameraController(
        _cameras![0], // Use the first available camera
        ResolutionPreset.medium,
      );

      _cameraController?.initialize().then((_) {
        if (!mounted) {
          return;
        }
        setState(() {});
      }).catchError((Object e) {
        if (e is CameraException) {
          switch (e.code) {
            case 'CameraAccessDenied':
              print('User denied camera access.');
              break;
            default:
              print('Handle other errors here.');
              break;
          }
        }
      });
    }
  }

  // Placeholder function to simulate hand movement detection
  void _detectHandMovement() {
    // In a real application, this would involve image processing from the camera
    // and a machine learning model to detect hand gestures.
    // For now, we'll just cycle through a few icons.
    setState(() {
      if (_handGestureIcon == Icons.help_outline) {
        _handGestureIcon = Icons.pan_tool;
      } else if (_handGestureIcon == Icons.pan_tool) {
        _handGestureIcon = Icons.waving_hand;
      } else {
        _handGestureIcon = Icons.help_outline;
      }
    });
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Camera Translation')),
      body: Stack(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: CameraPreview(_cameraController!),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _handGestureIcon,
                    size: 100,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _detectHandMovement,
                    child: const Text('Simulate Hand Movement'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
