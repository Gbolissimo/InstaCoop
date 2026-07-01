import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TransactionPinScreen extends StatefulWidget {
  final String transactionSummary; // Brief details of what is being authorized
  final Function(String pin) onPinConfirmed; // Callback on successful PIN completion

  const TransactionPinScreen({
    Key? key,
    required this.transactionSummary,
    required this.onPinConfirmed,
  }) : super(key: key);

  @override
  State<TransactionPinScreen> createState() => _TransactionPinScreenState();
}

class _TransactionPinScreenState extends State<TransactionPinScreen> {
  // Design System Color Palette Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const accentGold = Color(0xFFD4AF37);
  static const fieldFill = Color(0xFFA7F3D0);

  final int _pinLength = 4;
  String _currentPin = "";
  bool _isLoading = false;

  void _handleKeyPress(String value) {
    if (_isLoading) return;
    HapticFeedback.lightImpact();

    setState(() {
      if (_currentPin.length < _pinLength) {
        _currentPin += value;
      }
    });

    if (_currentPin.length == _pinLength) {
      _submitPin();
    }
  }

  void _handleBackspace() {
    if (_isLoading || _currentPin.isEmpty) return;
    HapticFeedback.lightImpact();

    setState(() {
      _currentPin = _currentPin.substring(0, _currentPin.length - 1);
    });
  }

  Future<void> _submitPin() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate standard security verification processing delay
    await Future.delayed(const Duration(milliseconds: 1200));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
      widget.onPinConfirmed(_currentPin);
    }
  }

  void _handleBiometricAuth() {
    // Structural placeholder hook for local_auth platform bindings
    HapticFeedback.mediumImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Initializing biometric authentication..."),
        backgroundColor: primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor, size: 20),
          onPressed: () => Navigator.maybePop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Authorize Transaction",
          style: TextStyle(color: secondaryColor, fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 1),

            // Transaction Context Details Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: fieldFill.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.lock_outline_rounded, color: primaryColor, size: 28),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Enter Transaction PIN",
                    style: TextStyle(color: secondaryColor, fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.transactionSummary,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.black54, fontSize: 13, height: 1.4),
                  ),
                ],
              ),
            ),

            const Spacer(flex: 1),

            // Animated PIN Structural Indicator Code Array Block
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pinLength, (index) {
                bool isFilled = index < _currentPin.length;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isFilled ? primaryColor : Colors.transparent,
                    border: Border.all(
                      color: isFilled ? primaryColor : Colors.grey[300]!,
                      width: 2,
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            // Processing Loader Feedback Hub
            SizedBox(
              height: 20,
              child: _isLoading
                  ? const SizedBox(
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                ),
              )
                  : const SizedBox.shrink(),
            ),

            const Spacer(flex: 2),

            // Secure Custom Pin Keyboard Matrix
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  _buildKeyboardRow(["1", "2", "3"]),
                  const SizedBox(height: 18),
                  _buildKeyboardRow(["4", "5", "6"]),
                  const SizedBox(height: 18),
                  _buildKeyboardRow(["7", "8", "9"]),
                  const SizedBox(height: 18),

                  // Bottom Functional Utility Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Bio-auth Shortcut
                      _buildUtilityButton(
                        icon: Icons.fingerprint_rounded,
                        onPressed: _handleBiometricAuth,
                        color: primaryColor,
                      ),
                      // Zero Core Entry Value
                      _buildNumberButton("0"),
                      // Clean Backspace Key
                      _buildUtilityButton(
                        icon: Icons.backspace_outlined,
                        onPressed: _handleBackspace,
                        color: Colors.grey[700]!,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyboardRow(List<String> values) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: values.map((val) => _buildNumberButton(val)).toList(),
    );
  }

  Widget _buildNumberButton(String value) {
    return InkWell(
      onTap: () => _handleKeyPress(value),
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: 72,
        height: 72,
        alignment: Alignment.center,
        child: Text(
          value,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: secondaryColor,
          ),
        ),
      ),
    );
  }

  Widget _buildUtilityButton({required IconData icon, required VoidCallback onPressed, required Color color}) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: 72,
        height: 72,
        alignment: Alignment.center,
        child: Icon(icon, color: color, size: 24),
      ),
    );
  }
}