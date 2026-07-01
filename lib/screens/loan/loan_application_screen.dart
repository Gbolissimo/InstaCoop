import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instacoop/screens/loan/loan_offer_screen.dart';

class LoanApplicationScreen extends StatefulWidget {
  const LoanApplicationScreen({Key? key}) : super(key: key);

  @override
  State<LoanApplicationScreen> createState() => _LoanApplicationScreenState();
}

class _LoanApplicationScreenState extends State<LoanApplicationScreen> {
  // Co-op Design System Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const accentGold = Color(0xFFD4AF37);
  static const fieldFill = Color(0xFFA7F3D0);

  final _formKey = GlobalKey<FormState>();

  // State Management Fields
  String _selectedLoanType = 'Cash Addition';
  double _requestedAmount = 250000.00;
  int _repaymentMonths = 6;
  String _selectedPayoutWallet = 'Savings Wallet (₦2,450,000.00)';

  // Mock Configuration Constants
  final double _maxLimit = 1500000.00;
  final double _minLimit = 50000.00;
  final double _interestRatePerAnnum = 0.12; // 12% Per Annum

  // Calculation Inferences
  double get _totalInterest => _requestedAmount * (_interestRatePerAnnum / 12) * _repaymentMonths;
  double get _totalRepayment => _requestedAmount + _totalInterest;
  double get _monthlyInstallment => _totalRepayment / _repaymentMonths;

  @override
  Widget build(BuildContext context) {
    // Value String Formatting Inferences
    final String formattedMonthly = '₦${_monthlyInstallment.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
    final String formattedInterest = '₦${_totalInterest.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
    final String formattedTotal = '₦${_totalRepayment.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Apply for Loan',
          style: TextStyle(color: secondaryColor, fontSize: 18, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. SELECT LOAN SCHEME TYPE
                      const Text(
                        'SELECT LOAN TYPE',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey, letterSpacing: 0.8),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _selectedLoanType,
                        dropdownColor: Colors.white,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: Colors.grey[200]!)),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: Colors.grey[200]!)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: fieldFill)),
                        ),
                        items: ['Cash Addition', 'Asset Acquisition', 'Emergency Medical'].map((String val) {
                          return DropdownMenuItem<String>(
                            value: val,
                            child: Text(val, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: secondaryColor)),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedLoanType = val);
                        },
                      ),
                      const SizedBox(height: 24),

                      // 2. ENTER AMOUNT ELEMENT WITH SLIDER TUNER
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'DESIRED LOAN AMOUNT',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey, letterSpacing: 0.8),
                          ),
                          Text(
                            'Max: ₦1.5M',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.grey[400]),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey[100]!),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '₦${_requestedAmount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: secondaryColor, letterSpacing: -0.5),
                            ),
                            const SizedBox(height: 12),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: primaryColor,
                                inactiveTrackColor: const Color(0xFFF1F5F9),
                                thumbColor: primaryColor,
                                overlayColor: fieldFill.withOpacity(0.2),
                                trackHeight: 6,
                              ),
                              child: Slider(
                                value: _requestedAmount,
                                min: _minLimit,
                                max: _maxLimit,
                                divisions: 29, // 50k intervals across up to 1.5M
                                onChanged: (val) => setState(() => _requestedAmount = val),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // 3. REPAYMENT DURATION CHIPS CONFIG
                      const Text(
                        'REPAYMENT TENURE DURATION',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey, letterSpacing: 0.8),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [3, 6, 9, 12].map((months) {
                          final bool isSelected = _repaymentMonths == months;
                          return Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _repaymentMonths = months),
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                decoration: BoxDecoration(
                                  color: isSelected ? primaryColor : Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: isSelected ? primaryColor : Colors.grey[200]!),
                                ),
                                child: Text(
                                  '$months Mos',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                                    color: isSelected ? Colors.white : Colors.grey[600],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),

                      // 4. DISBURSEMENT DESTINATION WALLET SELECT
                      const Text(
                        'PAYOUT DESTINATION TARGET',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey, letterSpacing: 0.8),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _selectedPayoutWallet,
                        dropdownColor: Colors.white,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: Colors.grey[200]!)),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: Colors.grey[200]!)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: fieldFill)),
                        ),
                        items: ['Savings Wallet (₦2,450,000.00)', 'External Commercial Bank Link'].map((String val) {
                          return DropdownMenuItem<String>(
                            value: val,
                            child: Text(val, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: secondaryColor)),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedPayoutWallet = val);
                        },
                      ),
                      const SizedBox(height: 28),

                      // 5. INTEREST breakdown summary PANEL
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: fieldFill.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: fieldFill.withOpacity(0.3)),
                        ),
                        child: Column(
                          children: [
                            _buildBreakdownRow('Interest Rate Charges', '${(_interestRatePerAnnum * 100).toStringAsFixed(0)}% Per Annum'),
                            const SizedBox(height: 10),
                            _buildBreakdownRow('Calculated Total Interest', formattedInterest),
                            const SizedBox(height: 10),
                            _buildBreakdownRow('Gross Repayment Sum', formattedTotal),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.0),
                              child: Divider(height: 1, color: Color(0xFFE2E8F0)),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Estimated Monthly Installment', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: secondaryColor)),
                                Text(formattedMonthly, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: primaryColor)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // SUBMISSION BUTTON FLOOR PANEL
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoanOfferScreen(),
                        ),
                      );                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 54),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Text('Proceed to Authorization', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBreakdownRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[500], fontSize: 12.5, fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(color: secondaryColor, fontSize: 13, fontWeight: FontWeight.w700)),
      ],
    );
  }
}