import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instacoop/screens/fund/fund_wallet_screen.dart';
import 'package:instacoop/screens/loan/loan_screen.dart';
import 'package:instacoop/screens/setting/settings_screen.dart';
import 'package:instacoop/screens/transaction/account_statement_screen.dart';
import 'package:instacoop/screens/transaction/transaction_history_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  void _copyToClipboard(BuildContext context, String accountNo) {
    Clipboard.setData(ClipboardData(text: accountNo));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text('Virtual account copied successfully!'),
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
    const primaryColor = Color(0xFF064E3B);
    const secondaryColor = Color(0xFF022C22);
    const accentGold = Color(0xFFD4AF37);
    const fieldFill = Color(0xFFA7F3D0);

    const virtualAccountNo = "9920384711";
    const virtualBankName = "Providus Bank / COOPEXCEL Settlement";

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: CustomScrollView(
          slivers: [
            // 1. REFACTORED STICKY HEADER WITH LOAN INFO PRESERVED
            SliverPersistentHeader(
              pinned: true,
              delegate: StickyCoopHeaderDelegate(
                maxExtentHeight: 340, // Increased slightly to comfortably anchor sub-ledgers
                minExtentHeight: 130, // Increased slightly to hold both balances side-by-side when collapsed
                primaryColor: primaryColor,
                secondaryColor: secondaryColor,
                fieldFill: fieldFill,
              ),
            ),

            // 2. SCROLLABLE BODY CONTENT
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // Virtual Account Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
                    child: Container(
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
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Your Personal Funding Account',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: secondaryColor),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Payments auto-reflect instantly in savings',
                                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                                  ),
                                ],
                              ),
                              Icon(Icons.shield_moon, color: accentGold.withOpacity(0.8), size: 22),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.0),
                            child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    virtualBankName,
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey[400], letterSpacing: 0.5),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    virtualAccountNo,
                                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: secondaryColor, letterSpacing: 1.0),
                                  ),
                                ],
                              ),
                              IconButton(
                                onPressed: () => _copyToClipboard(context, virtualAccountNo),
                                style: IconButton.styleFrom(
                                  backgroundColor: fieldFill.withOpacity(0.15),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  padding: const EdgeInsets.all(12),
                                ),
                                icon: const Icon(Icons.copy_rounded, color: primaryColor, size: 20),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Quick Actions & History
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Quick Actions',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: secondaryColor),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildActionButton(Icons.account_balance_wallet_outlined, 'Fund Wallet', primaryColor, onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const FundWalletScreen(),
                                ),
                              );
                            }),
                            _buildActionButton(Icons.handshake_rounded, 'Apply Loan', primaryColor, onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoanScreen(),
                                ),
                              );
                            }),
                            _buildActionButton(Icons.receipt_long_rounded, 'Statements', primaryColor, onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AccountStatementScreen(),
                                ),
                              );
                            }),
                            _buildActionButton(Icons.trending_up_rounded, 'Settings', primaryColor, onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SettingsScreen(),
                                ),
                              );
                            }),
                          ],
                        ),
                        const SizedBox(height: 28),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Wallet History',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: secondaryColor),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const TransactionHistoryScreen(),
                                  ),
                                );
                              },
                              child: const Text('See All', style: TextStyle(color: accentGold, fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ListView(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          children: [
                            _buildTransactionRow(
                              icon: Icons.add_to_photos_rounded,
                              title: 'Virtual Account Deposit',
                              subtitle: 'Settled to Savings account',
                              date: 'Today, 14:32',
                              amount: '+₦50,000.00',
                              isCredit: true,
                              color: primaryColor,
                            ),
                            _buildTransactionRow(
                              icon: Icons.arrow_upward_rounded,
                              title: 'Wallet Withdrawal Deduction',
                              subtitle: 'Transfer out to Bank Account',
                              date: 'June 18, 2026',
                              amount: '-₦12,500.00',
                              isCredit: false,
                              color: Colors.red[700]!,
                            ),
                            _buildTransactionRow(
                              icon: Icons.autorenew_rounded,
                              title: 'Automated Dividend Re-invest',
                              subtitle: 'Wallet profit rollover',
                              date: 'May 28, 2026',
                              amount: '+₦120,000.00',
                              isCredit: true,
                              color: primaryColor,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
      IconData icon,
      String label,
      Color primaryColor, {
        required VoidCallback onTap, // Added tap callback parameter
      }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey[200]!,
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          // ClipRRect ensures the splash ripple stays inside the rounded corners
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              onTap: onTap,
              splashColor: primaryColor.withOpacity(0.1),
              highlightColor: primaryColor.withOpacity(0.05),
              child: Icon(icon, color: primaryColor, size: 24),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600, // Slightly bumped weight for clearer UI scannability
            color: Color(0xFF022C22),    // Swapped to your deep secondary dark green text color
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required String date,
    required String amount,
    required bool isCredit,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF022C22)),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 11, color: color.withOpacity(0.8), fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isCredit ? const Color(0xFF064E3B) : Colors.red[700],
                ),
              ),
              const SizedBox(height: 2),
              Text(date, style: TextStyle(fontSize: 11, color: Colors.grey[400])),
            ],
          ),
        ],
      ),
    );
  }
}

// 3. PERSISTENT COOP HEADER DELEGATE PRESERVING LOAN DETAILS ON COLLAPSE
class StickyCoopHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double maxExtentHeight;
  final double minExtentHeight;
  final Color primaryColor;
  final Color secondaryColor;
  final Color fieldFill;

  StickyCoopHeaderDelegate({
    required this.maxExtentHeight,
    required this.minExtentHeight,
    required this.primaryColor,
    required this.secondaryColor,
    required this.fieldFill,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final percent = shrinkOffset / maxExtentHeight;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor, secondaryColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40 * (1 - percent)),
          bottomRight: Radius.circular(40 * (1 - percent)),
        ),
      ),
      child: Stack(
        children: [
          // Expanded view (Fades out cleanly as the layout scrolls upwards)
          if (percent < 0.45)
            Positioned(
              top: 60,
              left: 24,
              right: 24,
              child: Opacity(
                opacity: (1 - percent * 2.2).clamp(0.0, 1.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: fieldFill.withOpacity(0.2),
                              child: const Icon(Icons.account_balance_wallet_rounded, color: Colors.white, size: 22),
                            ),
                            const SizedBox(width: 12),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Itesiwaju Cooperative Group', style: TextStyle(color: Colors.white60, fontSize: 12)),
                                Text('Adegbola Gbolahan', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text('TOTAL SAVINGS (WALLET BALANCE)', style: TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                    const Text('₦2,450,000.00', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 20),

                    // Subledger breakdown tiles
                    Row(
                      children: [
                        _buildMiniTile('Auto-Settled Savings', '₦2,450,000', fieldFill),
                        Container(width: 1, height: 30, color: Colors.white24),
                        const SizedBox(width: 16),
                        _buildMiniTile('Active Loan Debt', '₦350,000', Colors.red[200]!),
                      ],
                    ),
                  ],
                ),
              ),
            ),

          // Collapsed View: Keeps track of both Savings balance and Loan debt in the compact toolbar
          if (percent >= 0.45)
            Positioned(
              bottom: 16,
              left: 24,
              right: 24,
              child: Opacity(
                opacity: ((percent - 0.45) * 2.2).clamp(0.0, 1.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Savings Info Block
                    const Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Savings Balance', style: TextStyle(color: Colors.white60, fontSize: 11)),
                        Text('₦2,450,000.00', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    // Loan info block pinned tightly opposite
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('Active Loan', style: TextStyle(color: Colors.white60, fontSize: 11)),
                        Text('₦350,000.00', style: TextStyle(color: Colors.red[200], fontSize: 16, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMiniTile(String title, String amount, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white60, fontSize: 12)),
          const SizedBox(height: 2),
          Text(amount, style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  double get maxExtent => maxExtentHeight;

  @override
  double get minExtent => minExtentHeight;

  @override
  bool shouldRebuild(covariant StickyCoopHeaderDelegate oldDelegate) {
    return maxExtentHeight != oldDelegate.maxExtentHeight ||
        minExtentHeight != oldDelegate.minExtentHeight ||
        primaryColor != oldDelegate.primaryColor;
  }
}