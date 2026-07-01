import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FundWalletScreen extends StatelessWidget {
  const FundWalletScreen({Key? key}) : super(key: key);

  // Helper to copy virtual account strings directly to user clipboard
  void _copyToClipboard(BuildContext context, String value, String label) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text('$label copied to clipboard!'),
          ],
        ),
        backgroundColor: const Color(0xFF064E3B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Shared Co-op Design System Constants
    const primaryColor = Color(0xFF064E3B);
    const secondaryColor = Color(0xFF022C22);
    const accentGold = Color(0xFFD4AF37);
    const fieldFill = Color(0xFFA7F3D0);

    // Member-Specific Assignment Variables
    const virtualAccountNo = "9920384711";
    const virtualBankName = "Providus Bank";
    const beneficiaryName = "COOPEXCEL / ADEGBOLA GBOLAHAN";

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Fund Wallet',
          style: TextStyle(color: secondaryColor, fontSize: 18, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. INFO/NOTICE BANNER EXPLORING THE AUTOMATION LOGIC
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: fieldFill.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: fieldFill.withOpacity(0.5)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded, color: primaryColor, size: 22),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Automated Savings Settlement',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: secondaryColor),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Any payment sent to your virtual account details below automatically clears and instantly settles directly into your active savings sub-ledger.',
                          style: TextStyle(fontSize: 12, color: primaryColor, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // SECTION TITLE
            const Text(
              'Bank Transfer Details',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: secondaryColor, letterSpacing: 0.3),
            ),
            const SizedBox(height: 12),

            // 2. DETAILED VIRTUAL ACCOUNT CARD INTERFACE
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey[200]!,
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: Column(
                children: [
                  // Upper Brand / Bank Name Header block
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primaryColor, secondaryColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BANK NAME',
                              style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: 1.0),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              virtualBankName,
                              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                        Icon(Icons.account_balance_rounded, color: accentGold.withOpacity(0.9), size: 26),
                      ],
                    ),
                  ),

                  // Lower Field Meta Grouping Rows (Interactive details)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildDataRow(
                          context,
                          label: 'ACCOUNT NUMBER',
                          value: virtualAccountNo,
                          isBoldValue: true,
                          showCopy: true,
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14.0),
                          child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                        ),
                        _buildDataRow(
                          context,
                          label: 'ACCOUNT NAME / BENEFICIARY',
                          value: beneficiaryName,
                          isBoldValue: false,
                          showCopy: false,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 3. STEP-BY-STEP USER WALKTHROUGH INSTRUCTIONS
            const Text(
              'How to Fund Your Wallet',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: secondaryColor),
            ),
            const SizedBox(height: 16),
            _buildStepRow(
              stepNumber: '1',
              text: 'Copy the unique Providus Bank account number displayed above.',
            ),
            _buildStepRow(
              stepNumber: '2',
              text: 'Open your preferred commercial banking application or USSD platform.',
            ),
            _buildStepRow(
              stepNumber: '3',
              text: 'Initiate an regular bank transfer paste the account number, and verify the beneficiary matches.',
            ),
            _buildStepRow(
              stepNumber: '4',
              text: 'Complete the transfer. Your cooperative savings wallet will automatically post and reflect the update instantly.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(
      BuildContext context, {
        required String label,
        required String value,
        required bool isBoldValue,
        required bool showCopy,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey[400], letterSpacing: 0.5),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: isBoldValue ? 22 : 14,
                  fontWeight: isBoldValue ? FontWeight.w800 : FontWeight.w600,
                  color: const Color(0xFF022C22),
                  letterSpacing: isBoldValue ? 1.0 : 0.0,
                ),
              ),
            ],
          ),
        ),
        if (showCopy)
          IconButton(
            onPressed: () => _copyToClipboard(context, value, 'Account number'),
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFFA7F3D0).withOpacity(0.2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.all(12),
            ),
            icon: const Icon(Icons.copy_rounded, color: Color(0xFF064E3B), size: 20),
          )
      ],
    );
  }

  Widget _buildStepRow({required String stepNumber, required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: Color(0xFF064E3B),
              shape: BoxShape.circle,
            ),
            child: Text(
              stepNumber,
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}