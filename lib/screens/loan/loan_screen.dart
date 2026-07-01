import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instacoop/screens/loan/loan_application_screen.dart';
import 'package:instacoop/screens/transaction/transaction_pin_screen.dart';

class LoanScreen extends StatefulWidget {
  const LoanScreen({Key? key}) : super(key: key);

  @override
  State<LoanScreen> createState() => _LoanScreenState();
}

class _LoanScreenState extends State<LoanScreen> {
  // Design System Color Palette Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const accentGold = Color(0xFFD4AF37);
  static const fieldFill = Color(0xFFA7F3D0);

  // Mutable State for Real-Time Balance Updates
  double _savingsBalance = 2450000.00; // ₦2,450,000.00
  double _activeDebt = 350000.00;      // ₦350,000.00
  double _nextPaymentAmount = 42500.00; // ₦42,500.00
  final String _nextPaymentDate = "July 05, 2026";

  // Form handling field key variables
  final TextEditingController _amountController = TextEditingController();

  void _showRepaymentBottomSheet(BuildContext context) {
    _amountController.clear();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Repay via Savings Wallet',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: secondaryColor),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Wallet balance validation row card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Available Savings:', style: TextStyle(color: Colors.black54, fontSize: 13, fontWeight: FontWeight.w500)),
                    Text(
                      '₦${_savingsBalance.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                      style: const TextStyle(color: primaryColor, fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'ENTER REPAYMENT AMOUNT (₦)',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey, letterSpacing: 0.8),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                decoration: InputDecoration(
                  hintText: '0.00',
                  prefixText: '₦ ',
                  prefixStyle: const TextStyle(color: secondaryColor, fontWeight: FontWeight.w700),
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey[200]!)),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: primaryColor)),
                ),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: secondaryColor),
              ),
              const SizedBox(height: 12),

              // Quick action utility tags
              Row(
                children: [
                  _buildQuickAmountTag('Pay Next Due', _nextPaymentAmount),
                  const SizedBox(width: 8),
                  _buildQuickAmountTag('Pay Off Total Debt', _activeDebt),
                ],
              ),
              const SizedBox(height: 28),

              ElevatedButton(
                onPressed: () => _processRepayment(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: const Text('Confirm Repayment', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickAmountTag(String label, double amount) {
    return InkWell(
      onTap: () {
        _amountController.text = amount.toStringAsFixed(2);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: fieldFill.withOpacity(0.25),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: fieldFill.withOpacity(0.5)),
        ),
        child: Text(
          label,
          style: const TextStyle(color: primaryColor, fontSize: 11, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  void _processRepayment(BuildContext context) {
    final double? parsedInput = double.tryParse(_amountController.text);

    if (parsedInput == null || parsedInput <= 0) {
      _showNotification('Please enter a valid amount', isError: true);
      return;
    }
    if (parsedInput > _savingsBalance) {
      _showNotification('Insufficient savings balance', isError: true);
      return;
    }
    if (parsedInput > _activeDebt) {
      _showNotification('Repayment exceeds total outstanding debt', isError: true);
      return;
    }

    // Success: Commit the local structural updates
    setState(() {
      _savingsBalance -= parsedInput;
      _activeDebt -= parsedInput;
      if (parsedInput >= _nextPaymentAmount) {
        _nextPaymentAmount = 0.00;
      } else {
        _nextPaymentAmount -= parsedInput;
      }
    });

    Navigator.pop(context);
    _showNotification('Repayment processed successfully!');
  }

  void _showNotification(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red[700] : primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // String Conversion Formats for Values
    final String formattedActiveDebt = '₦${_activeDebt.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
    final String formattedNextPayment = '₦${_nextPaymentAmount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: CustomScrollView(
          slivers: [
            // 1. UPDATED METRICS HEADER WITH FLOATING INTERFACE DELEGATE
            SliverPersistentHeader(
              pinned: true,
              delegate: StickyLoanHeaderDelegate(
                maxExtentHeight: 290,
                minExtentHeight: 110,
                primaryColor: primaryColor,
                secondaryColor: secondaryColor,
                accentGold: accentGold,
                fieldFill: fieldFill,
                activeDebt: formattedActiveDebt,
                nextPaymentAmount: formattedNextPayment,
                nextPaymentDate: _nextPaymentDate,
                onRepayPressed: () => _showRepaymentBottomSheet(context),
              ),
            ),

            // 2. SCROLLABLE LOAN INSIGHTS & HISTORICAL RECORDS
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // LOAN AVAILABILITY & ELIGIBILITY CARD
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: fieldFill.withOpacity(0.4), width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withOpacity(0.04),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: fieldFill.withOpacity(0.2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.verified_user_rounded, color: primaryColor, size: 20),
                                  ),
                                  const SizedBox(width: 10),
                                  const Text(
                                    'Loan Availability & Limit',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: secondaryColor),
                                  ),
                                ],
                              ),
                              // Container(
                              //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              //   decoration: BoxDecoration(
                              //     color: fieldFill.withOpacity(0.3),
                              //     borderRadius: BorderRadius.circular(20),
                              //   ),
                              //   child: const Text(
                              //     'Pre-Approved',
                              //     style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: primaryColor),
                              //   ),
                              // ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 14.0),
                            child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                          ),
                          Text(
                            'MAXIMUM ELIGIBLE LIMIT',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey[400], letterSpacing: 0.5),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            "₦1,500,000.00",
                            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: secondaryColor),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) => TransactionPinScreen(
                              //       transactionSummary: "Authorizing repayment of ₦42,500.00 to your active Cash Addition Loan.",
                              //       onPinConfirmed: (pin) {
                              //         // Handle your backend API check hook here
                              //         print("PIN entered completely: $pin");
                              //         Navigator.pop(context);
                              //       },
                              //     ),
                              //   ),
                              // );

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoanApplicationScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              elevation: 0,
                            ),
                            child: const Text('Apply for New Loan', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),

                    // SECTION: HISTORICAL LOAN LEDGER
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Loan History',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: secondaryColor),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text('See All', style: TextStyle(color: primaryColor, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    ListView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      children: [
                        _buildLoanRecordRow(
                          title: 'Cash Addition Loan',
                          reference: 'LN-2026-0042',
                          amount: formattedActiveDebt,
                          statusText: _activeDebt > 0 ? 'Active' : 'Settled',
                          statusColor: _activeDebt > 0 ? primaryColor : Colors.grey,
                          statusBg: _activeDebt > 0 ? fieldFill.withOpacity(0.3) : Colors.grey[200]!,
                          date: 'Issued: June 02, 2026',
                        ),
                        _buildLoanRecordRow(
                          title: 'Asset Acquisition Loan',
                          reference: 'LN-2025-0918',
                          amount: '₦800,000.00',
                          statusText: 'Fully Paid',
                          statusColor: Colors.grey[600]!,
                          statusBg: Colors.grey[200]!,
                          date: 'Closed: Jan 14, 2026',
                        ),
                        _buildLoanRecordRow(
                          title: 'Emergency Medical Loan',
                          reference: 'LN-2025-0104',
                          amount: '₦150,000.00',
                          statusText: 'Fully Paid',
                          statusColor: Colors.grey[600]!,
                          statusBg: Colors.grey[200]!,
                          date: 'Closed: Mar 10, 2025',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoanRecordRow({
    required String title,
    required String reference,
    required String amount,
    required String statusText,
    required Color statusColor,
    required Color statusBg,
    required String date,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: secondaryColor),
                ),
                const SizedBox(height: 2),
                Text(
                  reference,
                  style: TextStyle(fontSize: 11, color: Colors.grey[400], fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Text(
                  date,
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: secondaryColor),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: statusColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 3. UPDATED STICKY HEADER DELEGATE FEATURING BACK ACTION
class StickyLoanHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double maxExtentHeight;
  final double minExtentHeight;
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentGold;
  final Color fieldFill;
  final String activeDebt;
  final String nextPaymentAmount;
  final String nextPaymentDate;
  final VoidCallback onRepayPressed;

  StickyLoanHeaderDelegate({
    required this.maxExtentHeight,
    required this.minExtentHeight,
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentGold,
    required this.fieldFill,
    required this.activeDebt,
    required this.nextPaymentAmount,
    required this.nextPaymentDate,
    required this.onRepayPressed,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final percent = (shrinkOffset / (maxExtentHeight - minExtentHeight)).clamp(0.0, 1.0);

    return Container(
      color: const Color(0xFFF8FAFC),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Minimal Top App Bar Background & Layout Title
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: minExtentHeight,
            child: Container(
              color: percent > 0.8 ? Colors.white : const Color(0xFFF8FAFC),
              padding: const EdgeInsets.fromLTRB(12, 44, 24, 0), // Adjusted left inset for alignment
              alignment: Alignment.topCenter,
              child: Row(
                children: [
                  // BACK BUTTON HOOK
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor, size: 20),
                    onPressed: () => Navigator.maybePop(context),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Loans Overview',
                    style: TextStyle(color: secondaryColor, fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.account_balance_wallet_rounded,
                    color: percent > 0.8 ? primaryColor : primaryColor.withOpacity(0.6),
                    size: 24,
                  ),
                ],
              ),
            ),
          ),

          // Sliding Floating Metric Panel
          Positioned(
            top: Tween<double>(begin: 106.0, end: 48.0).transform(percent), // Adjusted top margins slightly for spacing
            left: 24,
            right: 24,
            child: Container(
              padding: EdgeInsets.all(Tween<double>(begin: 20.0, end: 12.0).transform(percent)),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(Tween<double>(begin: 0.05, end: 0.02).transform(percent)),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  )
                ],
                border: Border.all(color: Colors.grey[200]!, width: 1),
              ),
              child: percent < 0.7
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TOTAL OUTSTANDING BALANCE',
                    style: TextStyle(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.2),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(activeDebt, style: TextStyle(color: secondaryColor, fontSize: 26, fontWeight: FontWeight.w800)),

                      // INTEGRATED REPAY BUTTON
                      TextButton.icon(
                        onPressed: onRepayPressed,
                        style: TextButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: const Icon(Icons.payment_rounded, size: 14),
                        label: const Text('Repay', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Next Repayment', style: TextStyle(color: Colors.grey[500], fontSize: 11)),
                            const SizedBox(height: 2),
                            Text(nextPaymentAmount, style: TextStyle(color: secondaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('Due Date', style: TextStyle(color: Colors.grey[500], fontSize: 11)),
                            const SizedBox(height: 2),
                            Text(nextPaymentDate, style: const TextStyle(color: Colors.green, fontSize: 14, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              )
                  : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Outstanding Balance', style: TextStyle(color: Colors.grey[500], fontSize: 10, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(activeDebt, style: TextStyle(color: secondaryColor, fontSize: 16, fontWeight: FontWeight.w800)),
                    ],
                  ),

                  TextButton(
                    onPressed: onRepayPressed,
                    style: TextButton.styleFrom(
                      backgroundColor: fieldFill.withOpacity(0.3),
                      foregroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('Repay Now', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => maxExtentHeight;

  @override
  double get minExtent => minExtentHeight;

  @override
  bool shouldRebuild(covariant StickyLoanHeaderDelegate oldDelegate) {
    return maxExtentHeight != oldDelegate.maxExtentHeight ||
        minExtentHeight != oldDelegate.minExtentHeight ||
        activeDebt != oldDelegate.activeDebt ||
        nextPaymentAmount != oldDelegate.nextPaymentAmount;
  }
}