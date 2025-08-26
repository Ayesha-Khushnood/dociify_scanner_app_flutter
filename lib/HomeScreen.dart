import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// Import screens with unique names to avoid conflicts
import 'ScannerScreen.dart' as scanner;
import 'RecognizerScreen.dart' as recognizer;
import 'EnhanceScreen.dart' as enhancer;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ImagePicker picker;
  File? _currentImage;
  int _selectedAction = 1; // 0: Scan, 1: Recognize, 2: Enhance

  @override
  void initState() {
    super.initState();
    picker = ImagePicker();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'DocScan Pro',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          if (_currentImage != null)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                setState(() {
                  _currentImage = null;
                });
              },
            )
        ],
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            // Action Cards
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionButton(
                    icon: Icons.scanner_rounded,
                    label: "Scan",
                    index: 0,
                    onTap: () {
                      setState(() {
                        _selectedAction = 0;
                      });
                    },
                  ),
                  _buildActionButton(
                    icon: Icons.document_scanner,
                    label: "Recognize",
                    index: 1,
                    onTap: () {
                      setState(() {
                        _selectedAction = 1;
                      });
                    },
                  ),
                  _buildActionButton(
                    icon: Icons.assignment_sharp,
                    label: "Enhance",
                    index: 2,
                    onTap: () {
                      setState(() {
                        _selectedAction = 2;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Image Preview with action indicator
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Action indicator
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      child: Text(
                        _getActionText(),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),

                    Expanded(
                      child: _currentImage == null
                          ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_outlined,
                            size: 64,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No image selected',
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Use camera or gallery to add an image',
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      )
                          : ClipRRect(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                        ),
                        child: Image.file(
                          _currentImage!,
                          fit: BoxFit.contain,
                          width: double.infinity,
                        ),
                      ),
                    ),

                    // Process button
                    if (_currentImage != null)
                      Container(
                        padding: const EdgeInsets.all(16),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              _processImage();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).colorScheme.primary,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              _getActionButtonText(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Bottom Controls
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildControlButton(
                    icon: Icons.rotate_left_rounded,
                    onTap: () {
                      if (_currentImage != null) {
                        // In a real app, you would implement image rotation
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Image rotation functionality would be implemented here'),
                          ),
                        );
                      }
                    },
                  ),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).colorScheme.primary,
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.camera_alt_rounded,
                        size: 28,
                        color: Colors.white,
                      ),
                      onPressed: ()  async {
                        XFile? xfile = await picker.pickImage(
                          source: ImageSource.camera,
                          imageQuality: 90,
                        );
                        if (xfile != null) {
                          setState(() {
                            _currentImage = File(xfile.path);
                          });
                        }
                      },
                    ),
                  ),
                  _buildControlButton(
                    icon: Icons.image_outlined,
                    onTap: () async {
                      XFile? xfile = await picker.pickImage(
                        source: ImageSource.gallery,
                        imageQuality: 90,
                      );
                      if (xfile != null) {
                        setState(() {
                          _currentImage = File(xfile.path);
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required int index,
    required VoidCallback onTap,
  }) {
    final bool isSelected = _selectedAction == index;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 90,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 28,
              color: isSelected
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey[600],
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey[600],
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey[100],
        ),
        child: Icon(
          icon,
          size: 24,
          color: Colors.grey[700],
        ),
      ),
    );
  }

  String _getActionText() {
    switch (_selectedAction) {
      case 0:
        return 'Scan Document';
      case 1:
        return 'Text Recognition';
      case 2:
        return 'Image Enhancement';
      default:
        return 'Text Recognition';
    }
  }

  String _getActionButtonText() {
    switch (_selectedAction) {
      case 0:
        return 'Scan Document';
      case 1:
        return 'Extract Text';
      case 2:
        return 'Enhance Image';
      default:
        return 'Extract Text';
    }
  }

  void _processImage() {
    if (_currentImage == null) return;

    switch (_selectedAction) {
      case 0:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => scanner.ScannerScreen(_currentImage!),
          ),
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => recognizer.RecognizerScreen(_currentImage!),
          ),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => enhancer.EnhanceScreen(_currentImage!),
          ),
        );
        break;
    }
  }
}