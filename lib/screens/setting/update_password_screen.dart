import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({Key? key}) : super(key: key);

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  // Design System Color Palette Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const fieldFill = Color(0xFFA7F3D0);

  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Visibility States
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;

  // Real-time Validation States
  bool _hasMinLength = false;
  bool _hasUppercase = false;
  bool _hasNumber = false;
  bool _hasSpecialChar = false;

  @override
  void initState() {
    super.initState();
    _newPasswordController.addListener(_validatePasswordMetrics);
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validatePasswordMetrics() {
    final text = _newPasswordController.text;
    setState(() {
      _hasMinLength = text.length >= 8;
      _hasUppercase = text.contains(RegExp(r'[A-Z]'));
      _hasNumber = text.contains(RegExp(r'[0-9]'));
      _hasSpecialChar = text.contains(RegExp(r'[!@#\$&*~_.-]'));
    });
  }

  bool _isPasswordPolicySatisfied() {
    return _hasMinLength && _hasUppercase && _hasNumber && _hasSpecialChar;
  }

  void _handlePasswordUpdatePipeline() async {
    if (!_formKey.currentState!.validate() || !_isPasswordPolicySatisfied()) {
      HapticFeedback.vibrate();
      return;
    }

    setState(() => _isLoading = true);
    HapticFeedback.mediumImpact();

    // Simulating secure core authentication API latency
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Password updated successfully!"),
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
          "Update Password",
          style: TextStyle(color: secondaryColor, fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24.0),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              const SizedBox(height: 8),
              Text(
                "Create a Secure Password",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: secondaryColor),
              ),
              const SizedBox(height: 6),
              Text(
                "Ensure your new password uses a strong combination of characters that you do not share anywhere else.",
                style: TextStyle(fontSize: 13, color: Colors.grey[500], height: 1.4),
              ),
              const SizedBox(height: 32),

              // Current Password Field
              _buildInputFieldLabel("CURRENT PASSWORD"),
              TextFormField(
                controller: _currentPasswordController,
                obscureText: _obscureCurrent,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: secondaryColor),
                decoration: _buildInputDecoration(
                  hint: "Enter current password",
                  isObscured: _obscureCurrent,
                  onToggleVisibility: () => setState(() => _obscureCurrent = !_obscureCurrent),
                ),
                validator: (val) => (val == null || val.isEmpty) ? "Current password is required" : null,
              ),
              const SizedBox(height: 24),

              // New Password Field
              _buildInputFieldLabel("NEW PASSWORD"),
              TextFormField(
                controller: _newPasswordController,
                obscureText: _obscureNew,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: secondaryColor),
                decoration: _buildInputDecoration(
                  hint: "Enter new password",
                  isObscured: _obscureNew,
                  onToggleVisibility: () => setState(() => _obscureNew = !_obscureNew),
                ),
              ),
              const SizedBox(height: 16),

              // Password Complexity Metric Panel
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "PASSWORD SECURITY REQUIREMENTS",
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.5),
                    ),
                    const SizedBox(height: 12),
                    _buildValidationRequirementRow("At least 8 characters long", _hasMinLength),
                    _buildValidationRequirementRow("At least one uppercase letter (A-Z)", _hasUppercase),
                    _buildValidationRequirementRow("At least one numerical digit (0-9)", _hasNumber),
                    _buildValidationRequirementRow("At least one special symbol (e.g. @, #, \$, !)", _hasSpecialChar),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Confirm New Password Field
              _buildInputFieldLabel("CONFIRM NEW PASSWORD"),
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _obscureConfirm,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: secondaryColor),
                decoration: _buildInputDecoration(
                  hint: "Repeat your new password",
                  isObscured: _obscureConfirm,
                  onToggleVisibility: () => setState(() => _obscureConfirm = !_obscureConfirm),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return "Please confirm your new password";
                  if (val != _newPasswordController.text) return "Passwords do not match";
                  return null;
                },
              ),
              const SizedBox(height: 40),

              // Save Action Button
              ElevatedButton(
                onPressed: (_isLoading || !_isPasswordPolicySatisfied()) ? null : _handlePasswordUpdatePipeline,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: primaryColor.withOpacity(0.4),
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: _isLoading
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
                    : const Text(
                  "Update Password Credentials",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        label,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.6),
      ),
    );
  }

  InputDecoration _buildInputDecoration({
    required String hint,
    required bool isObscured,
    required VoidCallback onToggleVisibility,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14, fontWeight: FontWeight.w500),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: primaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.red, width: 1.5),
      ),
      suffixIcon: IconButton(
        onPressed: onToggleVisibility,
        icon: Icon(
          isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: Colors.grey[400],
          size: 20,
        ),
      ),
    );
  }

  Widget _buildValidationRequirementRow(String text, bool isSatisfied) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(
            isSatisfied ? Icons.check_circle_rounded : Icons.circle_outlined,
            color: isSatisfied ? primaryColor : Colors.grey[300],
            size: 16,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSatisfied ? FontWeight.w600 : FontWeight.w500,
                color: isSatisfied ? secondaryColor : Colors.grey[400],
              ),
            ),
          ),
        ],
      ),
    );
  }
}