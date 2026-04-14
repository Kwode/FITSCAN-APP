import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ScannerTab extends StatefulWidget {
  const ScannerTab({super.key});

  @override
  State<ScannerTab> createState() => _ScannerTabState();
}

class _ScannerTabState extends State<ScannerTab> {
  XFile? _image;
  bool _loading = false;
  Map<String, dynamic>? _result;

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: source,
      imageQuality: 80,
    );
    if (pickedFile != null) {
      setState(() {
        _image = pickedFile;
        _result = null;
      });
    }
  }

  Future<void> _scan() async {
    if (_image == null) return;

    setState(() => _loading = true);
    
    // Simulate AI processing delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _loading = false;
      _result = {
        'name': 'Healthy Avocado Toast',
        'calories': 350,
      };
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Food analyzed! 🥗'),
        backgroundColor: Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
            'AI Food Scanner',
            style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w900, letterSpacing: -0.5)
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Image Preview Area
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
                ),
                child: _image == null
                    ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)
                            ]
                        ),
                        child: const Icon(LucideIcons.camera, size: 48, color: Color(0xFF10B981)),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                          'Snap your meal',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))
                      ),
                      const Text(
                          'AI will calculate the calories for you',
                          style: TextStyle(color: Color(0xFF64748B))
                      ),
                    ],
                  ),
                )
                    : Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Image.file(File(_image!.path), fit: BoxFit.cover),
                    ),
                    Positioned(
                      top: 16,
                      right: 16,
                      child: IconButton(
                        onPressed: () => setState(() { _image = null; _result = null; }),
                        icon: const CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(LucideIcons.x, color: Colors.red, size: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Results Display
            if (_result != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.05),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFF10B981).withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _result!['name'] ?? 'Unknown Food',
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1E293B)),
                          ),
                          const SizedBox(height: 4),
                          const Text('Estimated Calories', style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${_result!['calories'] ?? 0}',
                          style: const TextStyle(fontSize: 32, color: Color(0xFF10B981), fontWeight: FontWeight.w900),
                        ),
                        const Text('kcal', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF10B981))),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Action Buttons
            Row(
              children: [
                _buildActionButton(
                  onPressed: () => _pickImage(ImageSource.gallery),
                  icon: LucideIcons.image,
                  label: 'Gallery',
                  isPrimary: false,
                ),
                const SizedBox(width: 12),
                _buildActionButton(
                  onPressed: (_image == null || _loading) ? null : _scan,
                  icon: LucideIcons.zap,
                  label: _loading ? 'Analyzing...' : 'Scan Food',
                  isPrimary: true,
                  isLoading: _loading,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required VoidCallback? onPressed,
    required IconData icon,
    required String label,
    required bool isPrimary,
    bool isLoading = false,
  }) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: isLoading
            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
            : Icon(icon, size: 20),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? const Color(0xFF10B981) : Colors.white,
          foregroundColor: isPrimary ? Colors.white : const Color(0xFF1E293B),
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: isPrimary ? BorderSide.none : const BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
      ),
    );
  }
}