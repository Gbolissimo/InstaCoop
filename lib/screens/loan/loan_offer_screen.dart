import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoanOfferScreen extends StatefulWidget {
  const LoanOfferScreen({Key? key}) : super(key: key);

  @override
  State<LoanOfferScreen> createState() => _LoanOfferScreenState();
}

class _LoanOfferScreenState extends State<LoanOfferScreen> {
  // Design System Color Palette Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const accentGold = Color(0xFFD4AF37);
  static const fieldFill = Color(0xFFA7F3D0);

  // Simulated Pre-approved Offers Data
  final List<Map<String, dynamic>> _loanOffers = [
    {
      "id": "offer_cash",
      "type": "Cash Addition Loan",
      "description": "Instant liquid cash injection directly into your savings wallet.",
      "maxAmount": 1500000.00,
      "interestRate": "12% p.a.",
      "maxTenure": "12 Months",
      "isPopular": true,
      "icon": Icons.speed_rounded,
    },
    {
      "id": "offer_asset",
      "type": "Asset Acquisition Loan",
      "description": "Financing tailored for computing hardware, office utilities, or asset purchases.",
      "maxAmount": 3000000.00,
      "interestRate": "10.5% p.a.",
      "maxTenure": "24 Months",
      "isPopular": false,
      "icon": Icons.devices_other_rounded,
    },
    {
      "id": "offer_emergency",
      "type": "Emergency Medical Loan",
      "description": "Immediate access funding for critical healthcare and unexpected medical overheads.",
      "maxAmount": 500000.00,
      "interestRate": "8.0% p.a.",
      "maxTenure": "6 Months",
      "isPopular": false,
      "icon": Icons.health_and_safety_rounded,
    }
  ];

  void _handleOfferSelection(Map<String, dynamic> offer) {
    HapticFeedback.mediumImpact();
    // Hook point to push to your LoanApplicationScreen passing the selected config
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Selected ${offer['type']}"),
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
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor, size: 20),
          onPressed: () => Navigator.maybePop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Pre-Approved Offers",
          style: TextStyle(color: secondaryColor, fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Structural Explainer Header block
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Tailored Financing for You",
                    style: TextStyle(color: secondaryColor, fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -0.5),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Select an eligible pre-approved tier computed explicitly from your average savings profile activity performance.",
                    style: TextStyle(color: Colors.grey[600], fontSize: 13, height: 1.4),
                  ),
                ],
              ),
            ),

            // Scrollable Offers List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                itemCount: _loanOffers.length,
                itemBuilder: (context, index) {
                  final offer = _loanOffers[index];
                  final String formattedMax = '₦${offer['maxAmount'].toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';

                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: offer['isPopular'] ? primaryColor.withOpacity(0.5) : Colors.grey[200]!,
                        width: offer['isPopular'] ? 1.5 : 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.02),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: Stack(
                      children: [
                        // Popular Tag Flag Ribbon Indicator
                        if (offer['isPopular'])
                          Positioned(
                            top: 0,
                            right: 24,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: const BoxDecoration(
                                color: primaryColor,
                                borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
                              ),
                              child: const Text(
                                "BEST MATCH",
                                style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 0.5),
                              ),
                            ),
                          ),

                        // Main Card Layout Parameters
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: fieldFill.withOpacity(0.2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(offer['icon'] as IconData, color: primaryColor, size: 22),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          offer['type'] as String,
                                          style: const TextStyle(color: secondaryColor, fontSize: 16, fontWeight: FontWeight.w800),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          "Guaranteed instant processing",
                                          style: TextStyle(color: Colors.grey[400], fontSize: 11, fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Text(
                                offer['description'] as String,
                                style: const TextStyle(color: Colors.black54, fontSize: 12.5, height: 1.4),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16.0),
                                child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                              ),

                              // Structural Parameters Metric Row
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildMetricColumn("MAX ELIGIBLE", formattedMax, isBoldValue: true),
                                  _buildMetricColumn("INTEREST", offer['interestRate'] as String),
                                  _buildMetricColumn("MAX TENURE", offer['maxTenure'] as String),
                                ],
                              ),

                              const SizedBox(height: 20),

                              // Direct action access hook button
                              ElevatedButton(
                                onPressed: () => _handleOfferSelection(offer),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: offer['isPopular'] ? primaryColor : const Color(0xFFF1F5F9),
                                  foregroundColor: offer['isPopular'] ? Colors.white : secondaryColor,
                                  minimumSize: const Size(double.infinity, 48),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  elevation: 0,
                                ),
                                child: const Text(
                                    "Configure Offer",
                                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricColumn(String subtitle, String value, {bool isBoldValue = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          subtitle,
          style: TextStyle(color: Colors.grey[400], fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.5),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: secondaryColor,
            fontSize: isBoldValue ? 15 : 13,
            fontWeight: isBoldValue ? FontWeight.w800 : FontWeight.w700,
          ),
        ),
      ],
    );
  }
}