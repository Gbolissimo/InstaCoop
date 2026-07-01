import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ChangeTransactionPinScreen extends StatefulWidget {
  const ChangeTransactionPinScreen({Key? key}) : super(key: key);

  @override
  State<ChangeTransactionPinScreen> createState() => _ChangeTransactionPinScreenState();
}

class _ChangeTransactionPinScreenState extends State<ChangeTransactionPinScreen> {
  // Design System Color Palette Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const fieldFill = Color(0xFFA7F3D0);

  // Workflow tracking states: 0 = Current PIN, 1 = New PIN, 2 = Confirm New PIN
  int _currentStep = 0;

  String _currentPinText = "";
  String _newPinText = "";
  String _confirmPinText = "";

  bool _isLoading = false;

  void _handleKeyPress(String value) {
    HapticFeedback.lightImpact();

    setState(() {
      if (_currentStep == 0) {
        if (_currentPinText.length < 4) _currentPinText += value;
        if (_currentPinText.length == 4) _moveToNextStep();
      } else if (_currentStep == 1) {
        if (_newPinText.length < 4) _newPinText += value;
        if (_newPinText.length == 4) _moveToNextStep();
      } else if (_currentStep == 2) {
        if (_confirmPinText.length < 4) _confirmPinText += value;
        if (_confirmPinText.length == 4) _finalizePinChangePipeline();
      }
    });
  }

  void _handleBackspace() {
    HapticFeedback.lightImpact();
    setState(() {
      if (_currentStep == 0 && _currentPinText.isNotEmpty) {
        _currentPinText = _currentPinText.substring(0, _currentPinText.length - 1);
      } else if (_currentStep == 1 && _newPinText.isNotEmpty) {
        _newPinText = _newPinText.substring(0, _newPinText.length - 1);
      } else if (_currentStep == 2 && _confirmPinText.isNotEmpty) {
        _confirmPinText = _confirmPinText.substring(0, _confirmPinText.length - 1);
      }
    });
  }

  void _moveToNextStep() async {
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() {
      if (_currentStep == 0) {
        _currentStep = 1;
      } else if (_currentStep == 1) {
        _currentStep = 2;
      }
    });
  }

  void _finalizePinChangePipeline() async {
    if (_newPinText != _confirmPinText) {
      HapticFeedback.vibrate();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("New PIN entries do not match. Please try again."),
          backgroundColor: Colors.red,
        ),
      );
      setState(() {
        _currentStep = 1;
        _newPinText = "";
        _confirmPinText = "";
      });
      return;
    }

    setState(() => _isLoading = true);
    // Simulating secure API encryption transmission latency
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Transaction PIN updated successfully!"),
          backgroundColor: primaryColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      Navigator.maybePop(context);
    }
  }

  String _getActiveHeaderTitle() {
    switch (_currentStep) {
      case 1:
        return "Enter New PIN";
      case 2:
        return "Confirm New PIN";
      default:
        return "Enter Current PIN";
    }
  }

  String _getActiveSubtitleText() {
    switch (_currentStep) {
      case 1:
        return "Create a new 4-digit transaction authorization key.";
      case 2:
        return "Please repeat the new PIN code to confirm matching logic.";
      default:
        return "Provide your active transaction security PIN key to proceed.";
    }
  }

  String _getCurrentTargetBuffer() {
    if (_currentStep == 0) return _currentPinText;
    if (_currentStep == 1) return _newPinText;
    return _confirmPinText;
  }

  @override
  Widget build(BuildContext context) {
    final String currentBuffer = _getCurrentTargetBuffer();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor, size: 20),
          onPressed: () {
            if (_currentStep > 0) {
              setState(() {
                if (_currentStep == 1) _currentPinText = "";
                if (_currentStep == 2) _newPinText = "";
                _currentStep--;
              });
            } else {
              Navigator.maybePop(context);
            }
          },
        ),
        centerTitle: true,
        title: const Text(
          "Security PIN Update",
          style: TextStyle(color: secondaryColor, fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 32),
            // Header Content Box
            Text(
              _getActiveHeaderTitle(),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: secondaryColor),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                _getActiveSubtitleText(),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.grey[500], height: 1.4),
              ),
            ),

            const SizedBox(height: 48),

            // PIN Dot Blocks Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                bool isFilled = currentBuffer.length > index;
                return Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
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

            const Spacer(),

            // Custom Integrated Digital Keypad Frame Panel
            if (_isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 100.0),
                  child: CircularProgressIndicator(color: primaryColor),
                ),
              )
            else
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    _buildKeyboardRow(["1", "2", "3"]),
                    _buildKeyboardRow(["4", "5", "6"]),
                    _buildKeyboardRow(["7", "8", "9"]),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 64, height: 64), // Layout spacer placeholder
                        _buildKeyboardButton("0"),
                        SizedBox(
                          width: 64,
                          height: 64,
                          child: IconButton(
                            onPressed: _handleBackspace,
                            icon: const Icon(Icons.backspace_outlined, color: secondaryColor, size: 22),
                          ),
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: values.map((val) => _buildKeyboardButton(val)).toList(),
      ),
    );
  }

  Widget _buildKeyboardButton(String value) {
    return InkWell(
      onTap: () => _handleKeyPress(value),
      borderRadius: BorderRadius.circular(32),
      child: Container(
        width: 64,
        height: 64,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: Center(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: secondaryColor,
            ),
          ),
        ),
      ),
    );
  }
}