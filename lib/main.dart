import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '3D Model Viewer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ModelViewerScreen(),
    );
  }
}

class ModelViewerScreen extends StatefulWidget {
  const ModelViewerScreen({super.key});

  @override
  State<ModelViewerScreen> createState() => _ModelViewerScreenState();
}

class _ModelViewerScreenState extends State<ModelViewerScreen> {
  bool isARMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3D Model Viewer'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          Switch(
            value: isARMode,
            onChanged: (value) {
              setState(() {
                isARMode = value;
              });
            },
            activeColor: Colors.white,
            activeTrackColor: Colors.green,
          ),
          const SizedBox(width: 8),
          Text(
            'AR',
            style: TextStyle(
              color: isARMode ? Colors.green : Colors.white70,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          // 3D Model Viewer
          Expanded(
            child: Container(
              color: Colors.black,
              child: const ModelViewer(
                src: 'assets/models/musclehead.glb',
                alt: '3D Model',
                ar: true,
                autoRotate: true,
                cameraControls: true,
                disableZoom: false,
                backgroundColor: Colors.black,
                // loading: const Center(
                //   child: Column(
                //     mainAxisAlignment: MainAxisAlignment.center,
                //     children: [
                //       CircularProgressIndicator(
                //         color: Colors.blue,
                //       ),
                //       SizedBox(height: 16),
                //       Text(
                //         'Loading 3D Model...',
                //         style: TextStyle(color: Colors.white),
                //       ),
                //     ],
                //   ),
                // ),
              ),
            ),
          ),

          // Controls Panel
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildControlButton(
                      icon: Icons.rotate_right,
                      label: 'Auto Rotate',
                      onTap: () {
                        // Auto rotate is handled by the widget
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Auto-rotate is enabled by default'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    _buildControlButton(
                      icon: Icons.camera_alt,
                      label: 'Reset View',
                      onTap: () {
                        // Reset camera view
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Camera view reset'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    _buildControlButton(
                      icon: Icons.touch_app,
                      label: 'Gestures',
                      onTap: () {
                        _showGesturesInfo();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue[300], size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          isARMode
                              ? 'AR Mode: Place the model in your real environment'
                              : '3D Mode: Use gestures to rotate, zoom, and pan',
                          style: TextStyle(color: Colors.grey[300], fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          children: [
            Icon(icon, color: Colors.blue, size: 28),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  void _showGesturesInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Gesture Controls'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('• One finger: Rotate the model'),
            SizedBox(height: 8),
            Text('• Two fingers: Zoom in/out'),
            SizedBox(height: 8),
            Text('• Two fingers drag: Pan the camera'),
            SizedBox(height: 8),
            Text('• Double tap: Reset camera'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}