import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AdminManagementScreen extends StatefulWidget {
  const AdminManagementScreen({Key? key}) : super(key: key);

  @override
  State<AdminManagementScreen> createState() => _AdminManagementScreenState();
}

class _AdminManagementScreenState extends State<AdminManagementScreen> with SingleTickerProviderStateMixin {
  // Co-op Premium Deep Green Design System Color Palette
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const accentGold = Color(0xFFD4AF37);
  static const fieldFill = Color(0xFFA7F3D0);
  static const surfaceBg = Color(0xFFF8FAFC);

  late TabController _tabController;
  double _eligibilityMultiplier = 2.0; // Dynamic multiplier setting (e.g., x2 baseline)

  // Mock Global Portfolio State Balances
  final String _totalSavingsPortfolio = "₦148,250,000.00";
  final String _totalActiveLoansPortfolio = "₦64,800,000.00";

  // Mock Live Datastores
  final List<Map<String, dynamic>> _members = [
    {'id': 'COOP-041', 'name': 'Adegbola Gbolahan', 'savings': 4500000, 'loans': 1200000, 'status': 'Active'},
    {'id': 'COOP-092', 'name': 'Chioma Nwachukwu', 'savings': 2100000, 'loans': 0, 'status': 'Active'},
    {'id': 'COOP-115', 'name': 'Babajide Sanwo', 'savings': 850000, 'loans': 1500000, 'status': 'Flagged'},
    {'id': 'COOP-184', 'name': 'Aminu Kano', 'savings': 6200000, 'loans': 4000000, 'status': 'Active'},
  ];

  final List<Map<String, dynamic>> _pendingLoans = [
    {'id': 'LN-2026-88', 'name': 'Chioma Nwachukwu', 'requestAmount': 3500000, 'currentSavings': 2100000, 'date': '22 Jun 2026'},
    {'id': 'LN-2026-91', 'name': 'Babajide Sanwo', 'requestAmount': 2500000, 'currentSavings': 850000, 'date': '23 Jun 2026'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // --- BUSINESS LOGIC PANEL OPERATIONS ---

  void _showOnboardMemberBottomSheet() {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final initialDepositController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Onboard New Member", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: secondaryColor)),
            const SizedBox(height: 20),
            _buildModalTextField(label: "FULL LEGAL NAME", controller: nameController, hint: "e.g. John Doe"),
            const SizedBox(height: 16),
            _buildModalTextField(label: "PHONE NUMBER", controller: phoneController, hint: "e.g. 08031234567", keyboardType: TextInputType.phone),
            const SizedBox(height: 16),
            _buildModalTextField(label: "INITIAL SHARE CAPITAL / SAVINGS DEPOSIT", controller: initialDepositController, hint: "₦0.00", keyboardType: TextInputType.number),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                Navigator.pop(context);
                _showSuccessSnackBar("Member profile generated and registered successfully.");
              },
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor, minimumSize: const Size(double.infinity, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Text("Complete Registration", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
            )
          ],
        ),
      ),
    );
  }

  void _showCommunicationsBottomSheet(String? specificMemberName) {
    final titleController = TextEditingController();
    final messageController = TextEditingController();
    bool sendAsPush = true;
    bool sendAsSms = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                specificMemberName != null ? "Message: $specificMemberName" : "Broadcast Broadcast Notification",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: secondaryColor),
              ),
              const SizedBox(height: 20),
              _buildModalTextField(label: "NOTIFICATION TITLE", controller: titleController, hint: "e.g. Scheduled Audit Meeting Update"),
              const SizedBox(height: 16),
              _buildModalTextField(label: "MESSAGE BODY TEXT", controller: messageController, hint: "Type executive communication log...", maxLines: 3),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                      value: sendAsPush,
                      activeColor: primaryColor,
                      onChanged: (val) => setModalState(() => sendAsPush = val ?? true)
                  ),
                  const Text("In-App Push ID", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: secondaryColor)),
                  const SizedBox(width: 20),
                  Checkbox(
                      value: sendAsSms,
                      activeColor: primaryColor,
                      onChanged: (val) => setModalState(() => sendAsSms = val ?? false)
                  ),
                  const Text("Network SMS", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: secondaryColor)),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  Navigator.pop(context);
                  _showSuccessSnackBar("Dispatch pipeline finalized successfully.");
                },
                style: ElevatedButton.styleFrom(backgroundColor: primaryColor, minimumSize: const Size(double.infinity, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text("Broadcast Message", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: primaryColor, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
    );
  }

  // --- CORE UI BUILD ARCHITECTURE ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surfaceBg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: const Text("Admin Suite", style: TextStyle(color: secondaryColor, fontSize: 18, fontWeight: FontWeight.w900)),
        actions: [
          IconButton(
            onPressed: () => _showCommunicationsBottomSheet(null),
            icon: const Icon(Icons.campaign_rounded, color: primaryColor, size: 26),
            tooltip: "Broadcast Announcement",
          ),
          const SizedBox(width: 8),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: primaryColor,
          unselectedLabelColor: Colors.grey[400],
          indicatorColor: primaryColor,
          indicatorSize: TabBarIndicatorSize.tab,
          labelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
          tabs: const [
            Tab(text: "Overview"),
            Tab(text: "Members Ledger"),
            Tab(text: "Credit Desk"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showOnboardMemberBottomSheet,
        backgroundColor: primaryColor,
        icon: const Icon(Icons.person_add_alt_1_rounded, color: Colors.white, size: 18),
        label: const Text("Onboard Member", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildOverviewTab(),
            _buildMembersTab(),
            _buildCreditDeskTab(),
          ],
        ),
      ),
    );
  }

  // --- TAB WINDOW MODULES ---

  Widget _buildOverviewTab() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // 1. GLOBAL BALANCES SUMMARY BLOCK
        Text("PORTFOLIO ASSET MONITOR", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.8)),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildPortfolioCard(title: "Total Savings", balance: _totalSavingsPortfolio, assetColor: primaryColor, icon: Icons.account_balance_wallet_rounded),
            const SizedBox(width: 12),
            _buildPortfolioCard(title: "Active Risk Credit", balance: _totalActiveLoansPortfolio, assetColor: accentGold, icon: Icons.monetization_on_rounded),
          ],
        ),
        const SizedBox(height: 28),

        // 2. RISK MANAGEMENT POLICY REGULATOR
        Text("CREDIT CAP RISK CONTROLS", style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.8)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Borrowing Threshold Cap", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: secondaryColor)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: fieldFill.withOpacity(0.3), borderRadius: BorderRadius.circular(8)),
                    child: Text("x${_eligibilityMultiplier.toStringAsFixed(1)} Savings", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: primaryColor)),
                  )
                ],
              ),
              const SizedBox(height: 6),
              Text("Calibrates default ceilings based on multiples of an applicant's savings equity ledger.", style: TextStyle(fontSize: 11.5, color: Colors.grey[500], height: 1.3)),
              const SizedBox(height: 16),
              Slider.adaptive(
                value: _eligibilityMultiplier,
                min: 1.0,
                max: 5.0,
                divisions: 8,
                activeColor: primaryColor,
                inactiveColor: Colors.grey[100],
                onChanged: (val) => setState(() => _eligibilityMultiplier = val),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        // QUICK AUDIT METRIC ROW
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              const Icon(Icons.gavel_rounded, color: Color(0xFFB45309), size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  "All loan limits are set dynamically to match policies requiring x${_eligibilityMultiplier.toStringAsFixed(1)} leverage constraints.",
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFFB45309), height: 1.3),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildMembersTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: _members.length,
      itemBuilder: (context, index) {
        final member = _members[index];
        final bool isFlagged = member['status'] == 'Flagged';

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[100]!)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(member['name'], style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: secondaryColor)),
                        const SizedBox(height: 2),
                        Text(member['id'], style: TextStyle(fontSize: 11, color: Colors.grey[400], fontWeight: FontWeight.w700)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: isFlagged ? const Color(0xFFFEF2F2) : const Color(0xFFECFDF5), borderRadius: BorderRadius.circular(6)),
                      child: Text(member['status'], style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: isFlagged ? Colors.red : primaryColor)),
                    )
                  ],
                ),
                const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider(height: 1, color: Color(0xFFF1F5F9))),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("SAVINGS LEDGER", style: TextStyle(fontSize: 9, color: Colors.grey[400], fontWeight: FontWeight.w700)),
                        const SizedBox(height: 2),
                        Text("₦${(member['savings'] / 100).toStringAsFixed(2)}", style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: secondaryColor)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("ACTIVE LIABILITIES", style: TextStyle(fontSize: 9, color: Colors.grey[400], fontWeight: FontWeight.w700)),
                        const SizedBox(height: 2),
                        Text("₦${(member['loans'] / 100).toStringAsFixed(2)}", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: member['loans'] > 0 ? accentGold : secondaryColor)),
                      ],
                    ),
                    IconButton(
                      onPressed: () => _showCommunicationsBottomSheet(member['name']),
                      icon: const Icon(Icons.mail_outline_rounded, color: primaryColor, size: 20),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCreditDeskTab() {
    if (_pendingLoans.isEmpty) {
      return Center(child: Text("All pipeline lines cleared. No pending credit files.", style: TextStyle(color: Colors.grey[400], fontSize: 13)));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: _pendingLoans.length,
      itemBuilder: (context, index) {
        final loan = _pendingLoans[index];
        double capLimit = loan['currentSavings'] * _eligibilityMultiplier;
        bool exceedsPolicyLimit = loan['requestAmount'] > capLimit;

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: exceedsPolicyLimit ? Colors.red.withOpacity(0.2) : Colors.grey[100]!)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(loan['name'], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: secondaryColor)),
                    Text(loan['date'], style: TextStyle(fontSize: 11, color: Colors.grey[400], fontWeight: FontWeight.w600)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDeskMetric(label: "REQUEST SUM", value: "₦${(loan['requestAmount'] / 100).toStringAsFixed(0)}", highlighted: true),
                    _buildDeskMetric(label: "SAVINGS LOG", value: "₦${(loan['currentSavings'] / 100).toStringAsFixed(0)}"),
                    _buildDeskMetric(label: "POLICY CEILING", value: "₦${(capLimit / 100).toStringAsFixed(0)}", color: exceedsPolicyLimit ? Colors.red : primaryColor),
                  ],
                ),
                if (exceedsPolicyLimit) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: const Color(0xFFFFF1F2), borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      children: const [
                        Icon(Icons.warning_amber_rounded, color: Colors.red, size: 14),
                        SizedBox(width: 8),
                        Expanded(child: Text("CRITICAL EXCEEDS SET CEILING CAPACITY POLICY", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.red))),
                      ],
                    ),
                  )
                ],
                const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider(height: 1, color: Color(0xFFF1F5F9))),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          setState(() => _pendingLoans.removeAt(index));
                          _showSuccessSnackBar("Credit file declined.");
                        },
                        style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFFE2E8F0)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                        child: const Text("Decline File", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          HapticFeedback.mediumImpact();
                          setState(() => _pendingLoans.removeAt(index));
                          _showSuccessSnackBar("Liquidity disbursement protocol initiated.");
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: primaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                        child: const Text("Authorize Loan", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  // --- REUSABLE COMPONENT WIDGET SUB-TREE BUILDERS ---

  Widget _buildPortfolioCard({required String title, required String balance, required Color assetColor, required IconData icon}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[100]!)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: assetColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: assetColor, size: 16),
            ),
            const SizedBox(height: 10),
            Text(title, style: TextStyle(fontSize: 11, color: Colors.grey[400], fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(balance, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: secondaryColor, letterSpacing: -0.2)),
          ],
        ),
      ),
    );
  }

  Widget _buildDeskMetric({required String label, required String value, bool highlighted = false, Color? color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 9, color: Colors.grey[400], fontWeight: FontWeight.w800)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: color ?? (highlighted ? primaryColor : secondaryColor))),
      ],
    );
  }

  Widget _buildModalTextField({required String label, required TextEditingController controller, required String hint, TextInputType keyboardType = TextInputType.text, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.5)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: secondaryColor),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[300], fontSize: 13),
            filled: true,
            fillColor: surfaceBg,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: primaryColor, width: 1.2)),
          ),
        )
      ],
    );
  }
}