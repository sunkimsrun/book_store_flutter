import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'safe_image.dart';

/// Navigation drawer with the required 6 menu items:
/// Home, Account, View Book Store, Privacy and Policy, Contact Us, Sign out.
class AppDrawer extends StatelessWidget {
  final VoidCallback? onViewBookStore;

  const AppDrawer({
    super.key,
    this.onViewBookStore,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final user = appState.currentUser;

    return Drawer(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 22),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF263D5C), Color(0xFF455C62)],
                ),
              ),
              child: Row(
                children: [
                  SafeImage(
                    assetPath: user?.imagePath ?? '',
                    width: 64,
                    height: 64,
                    borderRadius: BorderRadius.circular(32),
                    placeholderIcon: Icons.person,
                    placeholderLabel: user?.name,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.name.isNotEmpty == true ? user!.name : 'Reader',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          user?.email.isNotEmpty == true
                              ? user!.email
                              : 'Welcome to Book Store',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Menu Items exactly as required:
            // 1. Home
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
                final currentRoute = ModalRoute.of(context)?.settings.name;
                if (currentRoute != '/home') {
                  Navigator.pushReplacementNamed(context, '/home');
                }
              },
            ),
            // 2. Account
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Account'),
              onTap: () {
                Navigator.pop(context);
                final currentRoute = ModalRoute.of(context)?.settings.name;
                if (currentRoute != '/account') {
                  Navigator.pushNamed(context, '/account');
                }
              },
            ),
            // 3. View Book Store
            ListTile(
              leading: const Icon(Icons.storefront_outlined),
              title: const Text('View Book Store'),
              onTap: () {
                Navigator.pop(context);
                if (onViewBookStore != null) {
                  onViewBookStore!();
                } else {
                  Navigator.pushReplacementNamed(context, '/home');
                }
              },
            ),
            // 4. Privacy and Policy
            ListTile(
              leading: const Icon(Icons.policy_outlined),
              title: const Text('Privacy and Policy'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/privacy');
              },
            ),
            // 5. Contact Us
            ListTile(
              leading: const Icon(Icons.contact_support_outlined),
              title: const Text('Contact Us'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/contact');
              },
            ),
            const Divider(),
            const Spacer(),
            // 6. Sign out
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text(
                'Sign out',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                appState.signOut();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
