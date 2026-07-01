import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class UpdateProfilePictureScreen extends StatefulWidget {
  const UpdateProfilePictureScreen({Key? key}) : super(key: key);

  @override
  State<UpdateProfilePictureScreen> createState() => _UpdateProfilePictureScreenState();
}

class _UpdateProfilePictureScreenState extends State<UpdateProfilePictureScreen> {
  // Design System Color Palette Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const accentGold = Color(0xFFD4AF37);
  static const fieldFill = Color(0xFFA7F3D0);

  File? _selectedImageFile; // Target storage link if picking physical files via image_picker
  bool _isUploading = false;

  // Mock Avatar Presets for quick generation selection
  final List<String> _initialsPresets = ['AG', 'TG', 'GB', 'WS'];
  String _selectedPreset = 'AG';

  void _showSourcePickerBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Upload Photo",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: secondaryColor),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.camera_alt_rounded, color: primaryColor),
                  ),
                  title: const Text("Take a New Photo", style: TextStyle(fontWeight: FontWeight.w700, color: secondaryColor)),
                  onTap: () {
                    Navigator.pop(context);
                    _simulateImageCapture();
                  },
                ),
                const Divider(height: 1, color: Color(0xFFF1F5F9)),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.photo_library_rounded, color: primaryColor),
                  ),
                  title: const Text("Choose from Gallery", style: TextStyle(fontWeight: FontWeight.w700, color: secondaryColor)),
                  onTap: () {
                    Navigator.pop(context);
                    _simulateImageCapture();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _simulateImageCapture() {
    HapticFeedback.mediumImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Image selector initialized successfully."),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _handleProfileSavePipeline() async {
    setState(() => _isUploading = true);
    HapticFeedback.lightImpact();

    // Simulating API network payload transmission delay
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isUploading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Profile picture updated successfully!"),
          backgroundColor: primaryColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      Navigator.maybePop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor, size: 20),
          onPressed: () => Navigator.maybePop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Profile Picture",
          style: TextStyle(color: secondaryColor, fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Interactive Avatar Centerpiece
              Center(
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withOpacity(0.08),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          )
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 64,
                        backgroundColor: fieldFill.withOpacity(0.4),
                        child: Text(
                          _selectedPreset,
                          style: const TextStyle(color: primaryColor, fontSize: 36, fontWeight: FontWeight.w800, letterSpacing: -1),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 4,
                      child: GestureDetector(
                        onTap: _showSourcePickerBottomSheet,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                            color: primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.photo_camera_rounded, color: Colors.white, size: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Adegbola Gbolahan",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: secondaryColor),
              ),
              const SizedBox(height: 4),
              Text(
                "JPG or PNG formats up to 5MB max size limits.",
                style: TextStyle(fontSize: 12, color: Colors.grey[400], fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 40),
              const Divider(height: 1, color: Color(0xFFE2E8F0)),
              const SizedBox(height: 32),

              // Profile initials presets generator grid title
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "PRESET GENERATOR OPTIONS",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.6),
                ),
              ),
              const SizedBox(height: 14),

              // Direct initials switcher layout builder row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _initialsPresets.map((preset) {
                  final bool isSelected = _selectedPreset == preset;
                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _selectedPreset = preset);
                    },
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : const Color(0xFFF1F5F9),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? primaryColor : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          preset,
                          style: TextStyle(
                            color: isSelected ? primaryColor : Colors.black45,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const Spacer(),

              // Direct persistence save changes processing action button
              ElevatedButton(
                onPressed: _isUploading ? null : _handleProfileSavePipeline,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: primaryColor.withOpacity(0.5),
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: _isUploading
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
                    : const Text(
                    "Save Profile Picture",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}