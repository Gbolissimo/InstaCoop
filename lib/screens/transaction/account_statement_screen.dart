import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AccountStatementScreen extends StatefulWidget {
  const AccountStatementScreen({Key? key}) : super(key: key);

  @override
  State<AccountStatementScreen> createState() => _AccountStatementScreenState();
}

class _AccountStatementScreenState extends State<AccountStatementScreen> {
  // Selection State Variables
  String _selectedLedger = 'Auto-Settled Savings';
  String _selectedFormat = 'PDF Document (.pdf)';
  DateTimeRange? _selectedDateRange;

  // Constants matching the Co-op Design System
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const accentGold = Color(0xFFD4AF37);
  static const fieldFill = Color(0xFFA7F3D0);

  // Helper method to present native date picker range frame
  Future<void> _selectDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      initialDateRange: _selectedDateRange,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: secondaryColor,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDateRange) {
      setState(() {
        _selectedDateRange = picked;
      });
    }
  }

  void _triggerStatementGeneration() {
    if (_selectedDateRange == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please pick a date range first'),
          backgroundColor: Colors.red[700],
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // Process complete snackbar confirmation animation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.downloading_rounded, color: Colors.white),
            SizedBox(width: 10),
            Text('Generating your statement compiled file...'),
          ],
        ),
        backgroundColor: primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateDisplayString = _selectedDateRange == null
        ? 'Select Date Window'
        : '${_selectedDateRange!.start.day}/${_selectedDateRange!.start.month}/${_selectedDateRange!.start.year} - ${_selectedDateRange!.end.day}/${_selectedDateRange!.end.month}/${_selectedDateRange!.end.year}';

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
          'Account Statement',
          style: TextStyle(color: secondaryColor, fontSize: 18, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. FLOATING SPECIFICATION CARD WITH FORM CONTROLS
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey[200]!),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Configure Statement Criteria',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: secondaryColor),
                  ),
                  const SizedBox(height: 20),

                  // SELECT WALLET LEDGER DROPDOWN
                  _buildInputLabel('SELECT WALLET / SUB-LEDGER'),
                  _buildCustomDropdown(
                    value: _selectedLedger,
                    items: ['Auto-Settled Savings', 'Active Loan Debt', 'Dividends Rollover'],
                    onChanged: (val) => setState(() => _selectedLedger = val!),
                  ),
                  const SizedBox(height: 18),

                  // DATE RANGE PICKER TRIGGER FIELD
                  _buildInputLabel('SPECIFY TIME PERIOD'),
                  GestureDetector(
                    onTap: () => _selectDateRange(context),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            dateDisplayString,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _selectedDateRange == null ? Colors.grey[400] : secondaryColor,
                            ),
                          ),
                          const Icon(Icons.calendar_month_rounded, color: primaryColor, size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // DOCUMENT FORMAT SELECTOR DROPDOWN
                  _buildInputLabel('DOCUMENT FORMAT'),
                  _buildCustomDropdown(
                    value: _selectedFormat,
                    items: ['PDF Document (.pdf)', 'Excel Spreadsheet (.xlsx)', 'CSV Raw Format (.csv)'],
                    onChanged: (val) => setState(() => _selectedFormat = val!),
                  ),
                  const SizedBox(height: 24),

                  // SUBMISSION TRIGGER CALL TO ACTION BUTTON
                  ElevatedButton(
                    onPressed: _triggerStatementGeneration,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.analytics_rounded, size: 20),
                        SizedBox(width: 8),
                        Text('Compile & Generate', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 2. RECENT RUNS AND ARCHIVE LOGS SECTION
            const Text(
              'Recent Downloads Archive',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: secondaryColor),
            ),
            const SizedBox(height: 12),

            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              children: [
                _buildArchiveRecordRow(
                  ledger: 'Auto-Settled Savings',
                  dateRange: 'Jan 01, 2026 - May 31, 2026',
                  formatExtension: 'PDF',
                  fileSize: '342 KB',
                ),
                _buildArchiveRecordRow(
                  ledger: 'Active Loan Debt',
                  dateRange: 'Jun 14, 2025 - Dec 31, 2025',
                  formatExtension: 'EXCEL',
                  fileSize: '1.2 MB',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Text(
        text,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.grey[400], letterSpacing: 0.8),
      ),
    );
  }

  Widget _buildCustomDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: primaryColor),
          style: const TextStyle(color: secondaryColor, fontSize: 14, fontWeight: FontWeight.w600),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildArchiveRecordRow({
    required String ledger,
    required String dateRange,
    required String formatExtension,
    required String fileSize,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFA7F3D0).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.description_rounded, color: primaryColor, size: 22),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ledger,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: secondaryColor),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    dateRange,
                    style: TextStyle(fontSize: 11, color: Colors.grey[400], fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatExtension,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: secondaryColor),
              ),
              const SizedBox(height: 2),
              Text(
                fileSize,
                style: TextStyle(fontSize: 11, color: Colors.grey[400]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}