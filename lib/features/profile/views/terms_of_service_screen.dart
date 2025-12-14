import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vistalia/core/constants/app_colors.dart';

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms of Service'),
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
                  const Icon(Icons.description_outlined, color: AppColors.primary, size: 32),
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
              title: '1. Acceptance of Terms',
              content: '''By accessing and using Vistalia, you accept and agree to be bound by these Terms of Service. If you do not agree, please do not use our service.''',
            ),
            _buildSection(
              context,
              title: '2. Use of Service',
              content: '''You agree to:
• Use the service only for lawful purposes
• Provide accurate and complete information
• Maintain the security of your account
• Not attempt to gain unauthorized access
• Not interfere with the service's operation''',
            ),
            _buildSection(
              context,
              title: '3. Product Information',
              content: '''We strive to provide accurate product descriptions and images. However, we do not warrant that product descriptions or other content is accurate, complete, or error-free.''',
            ),
            _buildSection(
              context,
              title: '4. Pricing and Payment',
              content: '''All prices are in USD unless otherwise stated. We reserve the right to change prices at any time. Payment must be made through accepted payment methods. All sales are final unless otherwise stated in our return policy.''',
            ),
            _buildSection(
              context,
              title: '5. Shipping and Delivery',
              content: '''Shipping times are estimates and not guaranteed. We are not responsible for delays caused by shipping carriers. Risk of loss passes to you upon delivery.''',
            ),
            _buildSection(
              context,
              title: '6. Returns and Refunds',
              content: '''Returns are accepted within 30 days of purchase, subject to our return policy. Items must be in original condition. Refunds will be processed to the original payment method.''',
            ),
            _buildSection(
              context,
              title: '7. Intellectual Property',
              content: '''All content on Vistalia, including text, graphics, logos, and images, is the property of Vistalia and protected by copyright and trademark laws.''',
            ),
            _buildSection(
              context,
              title: '8. Limitation of Liability',
              content: '''Vistalia shall not be liable for any indirect, incidental, special, or consequential damages arising from your use of the service.''',
            ),
            _buildSection(
              context,
              title: '9. Changes to Terms',
              content: '''We reserve the right to modify these terms at any time. Continued use of the service after changes constitutes acceptance of the new terms.''',
            ),
            _buildSection(
              context,
              title: '10. Contact Information',
              content: '''For questions about these Terms of Service, please contact us at:
Email: legal@vistalia.com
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

