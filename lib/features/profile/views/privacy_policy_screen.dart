import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vistalia/core/constants/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.privacy_tip_outlined, color: AppColors.primary, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Last Updated',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        const Text(
                          'December 2024',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              title: '1. Information We Collect',
              content: '''We collect information that you provide directly to us, including:
• Personal information (name, email, phone number)
• Payment information (processed securely through third-party providers)
• Shipping addresses
• Order history and preferences''',
            ),
            _buildSection(
              context,
              title: '2. How We Use Your Information',
              content: '''We use the information we collect to:
• Process and fulfill your orders
• Communicate with you about your orders
• Send you marketing communications (with your consent)
• Improve our services and user experience
• Detect and prevent fraud''',
            ),
            _buildSection(
              context,
              title: '3. Information Sharing',
              content: '''We do not sell your personal information. We may share your information with:
• Service providers who assist us in operating our business
• Shipping carriers to deliver your orders
• Payment processors to handle transactions
• Legal authorities when required by law''',
            ),
            _buildSection(
              context,
              title: '4. Data Security',
              content: '''We implement appropriate security measures to protect your personal information. However, no method of transmission over the internet is 100% secure.''',
            ),
            _buildSection(
              context,
              title: '5. Your Rights',
              content: '''You have the right to:
• Access your personal information
• Correct inaccurate information
• Request deletion of your information
• Opt-out of marketing communications
• Data portability''',
            ),
            _buildSection(
              context,
              title: '6. Cookies',
              content: '''We use cookies to enhance your experience, analyze site usage, and assist in marketing efforts. You can control cookies through your browser settings.''',
            ),
            _buildSection(
              context,
              title: '7. Contact Us',
              content: '''If you have questions about this Privacy Policy, please contact us at:
Email: privacy@vistalia.com
Phone: +1 (800) VISTALIA''',
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => context.push('/contact'),
                icon: const Icon(Icons.contact_support_outlined),
                label: const Text('Contact Us'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, {required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              color: Colors.grey[700],
              height: 1.6,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

