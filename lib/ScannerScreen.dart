import 'dart:io';
import 'package:flutter/material.dart';

class ScannerScreen extends StatefulWidget {
  final File image;
  const ScannerScreen(this.image, {super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _isProcessing = false;
  final List<Offset> _cropPoints = [];
  double _brightness = 0.0;
  double _contrast = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Scanner'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.save_alt),
            onPressed: _saveImage,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.black,
              child: Center(
                child: _isProcessing
                    ? const CircularProgressIndicator(color: Colors.white)
                    : InteractiveViewer(
                  panEnabled: true,
                  boundaryMargin: const EdgeInsets.all(0),
                  minScale: 0.5,
                  maxScale: 3.0,
                  child: Image.file(
                    widget.image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          Container(
            color: Colors.grey[900],
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Brightness slider
                Row(
                  children: [
                    const Icon(Icons.brightness_4, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Slider(
                        value: _brightness,
                        min: -1.0,
                        max: 1.0,
                        divisions: 20,
                        label: _brightness.toStringAsFixed(1),
                        onChanged: (value) {
                          setState(() {
                            _brightness = value;
                          });
                          _adjustImage();
                        },
                        activeColor: Colors.white,
                        inactiveColor: Colors.grey,
                      ),
                    ),
                    Text(
                      'Brightness: ${_brightness.toStringAsFixed(1)}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
                // Contrast slider
                Row(
                  children: [
                    const Icon(Icons.contrast, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Slider(
                        value: _contrast,
                        min: -1.0,
                        max: 1.0,
                        divisions: 20,
                        label: _contrast.toStringAsFixed(1),
                        onChanged: (value) {
                          setState(() {
                            _contrast = value;
                          });
                          _adjustImage();
                        },
                        activeColor: Colors.white,
                        inactiveColor: Colors.grey,
                      ),
                    ),
                    Text(
                      'Contrast: ${_contrast.toStringAsFixed(1)}',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _autoCrop,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Auto Crop'),
                    ),
                    ElevatedButton(
                      onPressed: _detectEdges,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Detect Edges'),
                    ),
                    ElevatedButton(
                      onPressed: _resetAdjustments,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[700],
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _autoCrop() {
    // Simulate auto crop functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Auto crop functionality would be implemented here'),
      ),
    );
  }

  void _detectEdges() {
    // Simulate edge detection functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Edge detection functionality would be implemented here'),
      ),
    );
  }

  void _adjustImage() {
    // Simulate image adjustment functionality
    setState(() {
      _isProcessing = true;
    });

    // In a real app, you would apply the actual image processing here
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isProcessing = false;
      });
    });
  }

  void _resetAdjustments() {
    setState(() {
      _brightness = 0.0;
      _contrast = 0.0;
      _cropPoints.clear();
    });
  }

  Future<void> _saveImage() async {
    // Simulate image saving functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Image saved to gallery'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}