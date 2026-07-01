import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({Key? key}) : super(key: key);

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  // Co-op Design System Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const fieldFill = Color(0xFFA7F3D0);

  String _selectedCategory = 'All';
  final _searchController = TextEditingController();

  // Mock FAQ database context structures
  final List<Map<String, dynamic>> _faqData = [
    {
      "question": "How long does loan disbursement take?",
      "answer": "Once authorized via your transaction PIN, pre-approved loan sums are typically disbursed into your designated wallet within 60 seconds. External bank links may take up to 30 minutes depending on interbank clearing windows.",
      "category": "Loans"
    },
    {
      "question": "How do I change my transaction authorization PIN?",
      "answer": "Navigate directly to Settings & Security -> Security PIN Update. You will be required to input your current PIN before registering and confirming your new 4-digit security code authorization matrix.",
      "category": "Security"
    },
    {
      "question": "What are the interest rates on Asset Acquisition?",
      "answer": "Asset acquisition funding scales at a highly competitive 10.5% per annum baseline standard, computed transparently dynamically over your preferred month-tenure durations.",
      "category": "Loans"
    },
    {
      "question": "My transaction failed but I was debited. What do I do?",
      "answer": "Rest assured, automated reversal matching logic rectifies interbank hitches within 24 hours. If your account statement balance isn't updated after one business day, log a direct ticket using our dispute portal desk below.",
      "category": "Transactions"
    }
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Filter matching criteria logic pipeline
    final filteredFaqs = _faqData.where((faq) {
      final matchesCategory = _selectedCategory == 'All' || faq['category'] == _selectedCategory;
      final matchesSearch = faq['question'].toLowerCase().contains(_searchController.text.toLowerCase()) ||
          faq['answer'].toLowerCase().contains(_searchController.text.toLowerCase());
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
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: secondaryColor, size: 20),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Help & Dispute Support',
          style: TextStyle(color: secondaryColor, fontSize: 17, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // TOP INTEGRATED SEARCH ELEMENT HUB
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: TextFormField(
                controller: _searchController,
                onChanged: (val) => setState(() {}),
                decoration: InputDecoration(
                  hintText: "Search questions, keywords, policies...",
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13.5),
                  prefixIcon: const Icon(Icons.search_rounded, color: primaryColor, size: 20),
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFF1F5F9)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: primaryColor, width: 1.2),
                  ),
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24.0),
                children: [
                  // 1. ACTIONABLE DIRECT ESCALATION CHANNELS
                  Text(
                    "DIRECT CHANNELS",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.6),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildSupportChannelCard(
                        icon: Icons.chat_bubble_outline_rounded,
                        title: "Live Chat",
                        color: primaryColor,
                        onTap: () {},
                      ),
                      const SizedBox(width: 12),
                      _buildSupportChannelCard(
                        icon: Icons.whatshot_sharp,
                        title: "WhatsApp",
                        color: const Color(0xFF25D366),
                        onTap: () {},
                      ),
                      const SizedBox(width: 12),
                      _buildSupportChannelCard(
                        icon: Icons.phone_in_talk_outlined,
                        title: "Call Desk",
                        color: secondaryColor,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // 2. HORIZONTAL CATEGORY MENU SLIDER
                  Text(
                    "BROWSE BY TOPIC",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.6),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['All', 'Loans', 'Security', 'Transactions'].map((category) {
                        final bool isSelected = _selectedCategory == category;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedCategory = category),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected ? primaryColor : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: isSelected ? primaryColor : const Color(0xFFE2E8F0)),
                            ),
                            child: Text(
                              category,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                                color: isSelected ? Colors.white : Colors.grey[600],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // 3. FREQUENTLY ASKED QUESTIONS ACCORDION BLOCK
                  Text(
                    "FREQUENTLY ASKED QUESTIONS",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.grey[400], letterSpacing: 0.6),
                  ),
                  const SizedBox(height: 12),
                  if (filteredFaqs.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Text(
                          "No results match your lookup.",
                          style: TextStyle(color: Colors.grey[400], fontSize: 13),
                        ),
                      ),
                    )
                  else
                    ...filteredFaqs.map((faq) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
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
                            title: Text(
                              faq['question']!,
                              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: secondaryColor),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                                child: Text(
                                  faq['answer']!,
                                  style: TextStyle(fontSize: 12.5, color: Colors.grey[600], height: 1.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportChannelCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: secondaryColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}