// Privacy policy screen: displays placeholder terms and privacy information.
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF222222),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy and Policy'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF263D5C), Color(0xFF455C62)],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF263D5C)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined,
                      size: 36, color: Colors.white),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Privacy Matters',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Last updated: October 2026 (Demo Version)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '1. Overview & Demonstration Notice',
              'This application runs entirely on your local device for demonstration purposes. No personal data, passwords, or browsing activity are transmitted to external servers, cloud databases, or third parties.',
            ),
            _buildSection(
              '2. In-Memory Data Storage',
              'Any profile edits, new account credentials, and book likes are retained solely in local runtime memory. When the application process terminates or restarts, memory state resets to initial default demo records.',
            ),
            _buildSection(
              '3. Sample Book Listings',
              'All books, poster names, contact numbers, and avatars featured in this catalog are hard-coded fictitious demo records intended strictly for UI visualization and UX prototyping.',
            ),
            _buildSection(
              '4. Permissions & Device Access',
              'Book Store requires no network access, camera permissions, or location tracking. All image assets are packaged statically within the application.',
            ),
            _buildSection(
              '5. Contact for Inquiries',
              'If you have questions regarding this demonstration prototype, please refer to the Contact Us screen accessible from the navigation drawer.',
            ),
          ],
        ),
      ),
    );
  }
}
