// Landing screen: full-screen image intro with auto-advance and tap-to-continue.
import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/safe_image.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Auto-advance to Language screen after 3 seconds
    _timer = Timer(const Duration(seconds: 3), _goToLanguage);
  }

  void _goToLanguage() {
    if (!mounted) return;
    _timer?.cancel();
    Navigator.pushReplacementNamed(context, '/language');
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // SafeImage displays a fallback when the landing image is unavailable.
    return Scaffold(
      body: InkWell(
        onTap: _goToLanguage,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background Image
            const SafeImage(
              assetPath: 'assets/images/landing-page1.jpg',
              fit: BoxFit.cover,
              placeholderIcon: Icons.menu_book_rounded,
              placeholderLabel: 'Book Store',
            ),
            // Semi-translucent Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF142C3B).withValues(alpha: 0.58),
                    const Color(0xFF142C3B).withValues(alpha: 0.88),
                  ],
                ),
              ),
            ),
            // Centered Content
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFEAC3A3).withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color:
                                const Color(0xFFEAC3A3).withValues(alpha: 0.5),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.local_library_rounded,
                          size: 64,
                          color: Color(0xFFFFE6CC),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Welcome to Book Store',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 32,
                          fontFamily: 'serif',
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: -0.5,
                          shadows: [
                            Shadow(
                              offset: Offset(0, 2),
                              blurRadius: 4,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Discover, share, and connect with fellow book lovers',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withValues(alpha: 0.9),
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 48),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                'Tap anywhere to start',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.95),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
