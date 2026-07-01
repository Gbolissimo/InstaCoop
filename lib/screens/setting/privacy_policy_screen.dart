import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  // Co-op Design System Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const fieldFill = Color(0xFFA7F3D0);

  // Structured Policy Clause Content Matrix
  final List<Map<String, dynamic>> _policyClauses = [
    {
      "icon": Icons.assignment_ind_outlined,
      "title": "1. Information We Collect",
      "content": "We collect personal identity metrics (including your legal name, BVN, NIN, and contact links) alongside precise financial metrics (including transactional logs, deposit histories, and balance computations) strictly necessary to manage your compliance profiles and compute eligible pre-approved loan tiers safely."
    },
    {
      "icon": Icons.security_rounded,
      "title": "2. Data Protection & Processing",
      "content": "All information vectors undergo high-grade end-to-end cryptographic encryption (AES-256 standards) during rest and transit phases. Access protocols strictly filter through localized biometric authentications or multi-factor token signatures, preventing rogue operational modifications or data disclosure vectors."
    },
    {
      "icon": Icons.share_location_rounded,
      "title": "3. Third-Party Sharing Limits",
      "content": "We do not trade, rent, or distribute personal metrics to external advertisers. Data sets are securely channeled exclusively to verified credit bureaus, Central Bank switching gateways, or law enforcement bodies only when commanded by statutory judicial or regulatory reporting structures."
    },
    {
      "icon": Icons.gavel_rounded,
      "title": "4. Your Statutory Legal Rights",
      "content": "In strict compliance with global and national data frameworks, you retain complete rights to audit recorded logs, request absolute profile erasures, object to automated profiling computations, or restrict transactional log processing pipelines by contacting our Data Protection Officer."
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor, size: 20),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Privacy Framework',
          style: TextStyle(color: secondaryColor, fontSize: 17, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24.0),
                children: [
                  // HEADER LOGO INTRO
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: fieldFill.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.shield_outlined, color: primaryColor, size: 32),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      "Data Privacy & Governance",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: secondaryColor),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      "Last Updated: June 2026",
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Colors.grey[400]),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    "Please read this governance framework to completely understand how we securely safeguard your financial logs, personal metadata, and credit-score profiling structures.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600], height: 1.4),
                  ),
                  const SizedBox(height: 32),

                  // REGULATORY COMPLIANCE BADGE FRAME
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.verified_user_rounded, color: primaryColor, size: 22),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Compliant Data Controller",
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: secondaryColor),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                "Fully aligned with NDPA 2023 guidelines.",
                                style: TextStyle(fontSize: 11, color: Colors.grey[400], fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ACCORDION CLAUSES EXPANSION LIST
                  ..._policyClauses.map((clause) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Theme(
                        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          iconColor: primaryColor,
                          collapsedIconColor: Colors.grey[400],
                          leading: Icon(clause['icon'] as IconData, color: primaryColor, size: 20),
                          title: Text(
                            clause['title']!,
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: secondaryColor),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                              child: Text(
                                clause['content']!,
                                style: TextStyle(fontSize: 12.5, color: Colors.grey[600], height: 1.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // FIXED ACCEPTANCE FOOTER REGION
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.maybePop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        "Close View",
                        style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w700, fontSize: 13.5),
                      ),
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
}