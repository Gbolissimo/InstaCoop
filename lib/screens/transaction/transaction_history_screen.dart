import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({Key? key}) : super(key: key);

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  // Co-op Design System Palette Colors
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const fieldFill = Color(0xFFA7F3D0);

  // Filter Segment Control State
  String _activeCategoryFilter = 'All'; // 'All', 'Inflow', 'Outflow'
  final TextEditingController _searchController = TextEditingController();

  // Mock Transaction Ledger Dataset
  final List<Map<String, dynamic>> _mockTransactions = [
    {
      'title': 'Cash Addition Loan Payout',
      'subtext': 'Credited to Savings Wallet',
      'date': 'Today, June 23',
      'amount': '₦350,000.00',
      'isInflow': true,
      'type': 'Inflow',
      'icon': Icons.south_west_rounded,
    },
    {
      'title': 'Loan Monthly Repayment',
      'subtext': 'Auto-debit from Savings',
      'date': 'Today, June 23',
      'amount': '₦42,500.00',
      'isInflow': false,
      'type': 'Outflow',
      'icon': Icons.north_east_rounded,
    },
    {
      'title': 'Savings Contribution',
      'subtext': 'Direct Bank Transfer deposit',
      'date': 'Yesterday, June 22',
      'amount': '₦50,000.00',
      'isInflow': true,
      'type': 'Inflow',
      'icon': Icons.wallet_rounded,
    },
    {
      'title': 'Emergency Medical Payout',
      'subtext': 'Disbursed via Reference #402',
      'date': 'June 18, 2026',
      'amount': '₦150,000.00',
      'isInflow': true,
      'type': 'Inflow',
      'icon': Icons.health_and_safety_rounded,
    },
    {
      'title': 'Share Capital Dividends',
      'subtext': 'Annual Quarter Distribution',
      'date': 'June 15, 2026',
      'amount': '₦18,450.00',
      'isInflow': true,
      'type': 'Inflow',
      'icon': Icons.workspace_premium_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Live client filtering logic based on Search Terms & Selected Category
    final filteredTransactions = _mockTransactions.where((tx) {
      final matchesCategory = _activeCategoryFilter == 'All' || tx['type'] == _activeCategoryFilter;
      final matchesSearch = tx['title'].toLowerCase().contains(_searchController.text.toLowerCase()) ||
          tx['subtext'].toLowerCase().contains(_searchController.text.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Transactions',
          style: TextStyle(color: secondaryColor, fontSize: 18, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.tune_rounded, color: primaryColor),
            onPressed: () {
              // Context hook for advanced data configuration sheets
            },
          )
        ],
      ),
      body: Column(
        children: [
          // 1. FILTER CONTROLS & COMPACT SEARCH BAR
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
            child: Column(
              children: [
                // Clean Minimal Search Field Input Text Box
                TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search details, reference, logs...',
                    hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                    prefixIcon: const Icon(Icons.search_rounded, color: primaryColor, size: 20),
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: Colors.grey[100]!)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: fieldFill)),
                  ),
                  style: const TextStyle(fontSize: 14, color: secondaryColor),
                ),
                const SizedBox(height: 16),

                // Inline Categorized Filter Segments Selector
                Row(
                  children: [
                    _buildCategoryTab('All'),
                    const SizedBox(width: 8),
                    _buildCategoryTab('Inflow'),
                    const SizedBox(width: 8),
                    _buildCategoryTab('Outflow'),
                  ],
                ),
              ],
            ),
          ),

          // 2. SCROLLABLE TRANSACTION LIST
          Expanded(
            child: filteredTransactions.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              itemCount: filteredTransactions.length,
              itemBuilder: (context, index) {
                final item = filteredTransactions[index];
                final bool showHeader = index == 0 || filteredTransactions[index - 1]['date'] != item['date'];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (showHeader) ...[
                      Padding(
                        padding: const EdgeInsets.only(top: 14, bottom: 10, left: 4),
                        child: Text(
                          item['date'].toUpperCase(),
                          style: TextStyle(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.0),
                        ),
                      ),
                    ],
                    _buildTransactionCard(item),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTab(String label) {
    final bool isSelected = _activeCategoryFilter == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeCategoryFilter = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? primaryColor : const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isSelected ? primaryColor : Colors.grey[200]!),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
              color: isSelected ? Colors.white : Colors.grey[500],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionCard(Map<String, dynamic> item) {
    final bool isInflow = item['isInflow'];
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.01),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          // Dynamic Type Action Status Icon Wrap
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: isInflow ? fieldFill.withOpacity(0.2) : Colors.red[50],
              shape: BoxShape.circle,
            ),
            child: Icon(
              item['icon'],
              color: isInflow ? primaryColor : Colors.red[700],
              size: 18,
            ),
          ),
          const SizedBox(width: 14),

          // Central Summary Title Context
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['title'],
                  style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: secondaryColor),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  item['subtext'],
                  style: TextStyle(fontSize: 11, color: Colors.grey[400], fontWeight: FontWeight.w500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Colored Value Metric
          Text(
            '${isInflow ? "+" : "-"}${item['amount']}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: isInflow ? primaryColor : Colors.red[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(color: Color(0xFFF1F5F9), shape: BoxShape.circle),
            child: Icon(Icons.receipt_long_rounded, color: Colors.grey[400], size: 36),
          ),
          const SizedBox(height: 14),
          const Text('No transactions found', style: TextStyle(color: secondaryColor, fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text('Try altering your search or active filter filters.', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}