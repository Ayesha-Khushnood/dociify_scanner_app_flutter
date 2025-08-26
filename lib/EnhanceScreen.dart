import 'dart:io';
import 'package:flutter/material.dart';

class EnhanceScreen extends StatefulWidget {
  final File image;
  const EnhanceScreen(this.image, {super.key});

  @override
  State<EnhanceScreen> createState() => _EnhanceScreenState();
}

class _EnhanceScreenState extends State<EnhanceScreen> {
  bool _isProcessing = false;
  double _brightness = 0.0;
  double _contrast = 0.0;
  double _saturation = 0.0;
  double _sharpness = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Enhancement'),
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
                _buildSlider(
                  icon: Icons.brightness_4,
                  value: _brightness,
                  min: -1.0,
                  max: 1.0,
                  label: 'Brightness',
                  onChanged: (value) {
                    setState(() {
                      _brightness = value;
                    });
                    _adjustImage();
                  },
                ),
                const SizedBox(height: 8),
                // Contrast slider
                _buildSlider(
                  icon: Icons.contrast,
                  value: _contrast,
                  min: -1.0,
                  max: 1.0,
                  label: 'Contrast',
                  onChanged: (value) {
                    setState(() {
                      _contrast = value;
                    });
                    _adjustImage();
                  },
                ),
                const SizedBox(height: 8),
                // Saturation slider
                _buildSlider(
                  icon: Icons.color_lens,
                  value: _saturation,
                  min: -1.0,
                  max: 1.0,
                  label: 'Saturation',
                  onChanged: (value) {
                    setState(() {
                      _saturation = value;
                    });
                    _adjustImage();
                  },
                ),
                const SizedBox(height: 8),
                // Sharpness slider
                _buildSlider(
                  icon: Icons.details,
                  value: _sharpness,
                  min: -1.0,
                  max: 1.0,
                  label: 'Sharpness',
                  onChanged: (value) {
                    setState(() {
                      _sharpness = value;
                    });
                    _adjustImage();
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _autoEnhance,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Auto Enhance'),
                    ),
                    ElevatedButton(
                      onPressed: _applyFilters,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Apply Filters'),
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

  Widget _buildSlider({
    required IconData icon,
    required double value,
    required double min,
    required double max,
    required String label,
    required ValueChanged<double> onChanged,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: 20,
            label: value.toStringAsFixed(1),
            onChanged: onChanged,
            activeColor: Colors.white,
            inactiveColor: Colors.grey,
          ),
        ),
        Text(
          '$label: ${value.toStringAsFixed(1)}',
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }

  void _autoEnhance() {
    // Simulate auto enhance functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Auto enhance functionality would be implemented here'),
      ),
    );
  }

  void _applyFilters() {
    // Simulate filter application functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Filter application functionality would be implemented here'),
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
      _saturation = 0.0;
      _sharpness = 0.0;
    });
  }

  Future<void> _saveImage() async {
    // Simulate image saving functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Enhanced image saved to gallery'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}