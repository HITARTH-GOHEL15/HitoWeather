import 'package:dev_05/HomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final PageController _controller = PageController();
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  int currentIndex = 0;

  final List<Map<String, String>> data = [
    {
      'animation': 'assets/animations/Screen3.json',
      'title': 'REAL-TIME WEATHER\nUPDATES',
      'desc':
      'Get accurate live conditions for any place in the world — instantly and effortlessly.',
    },
    {
      'animation': 'assets/animations/Screen2.json',
      'title': 'SEARCH CITIES\nWORLDWIDE',
      'desc':
      'Find weather details for cities across the globe with smart suggestions as you type.',
    },
    {
      'animation': 'assets/animations/snow.json',
      'title': 'FORECASTS YOU\nCAN TRUST',
      'desc':
      'Check hourly and daily forecasts to plan your day with complete confidence.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();
    _buildAnims();
  }

  void _buildAnims() {
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));
  }

  void _onPageChanged(int index) {
    setState(() => currentIndex = index);
    _animCtrl.forward(from: 0);
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: Stack(
        children: [
          // Ambient teal top-left glow
          Positioned(
            top: -100,
            left: -60,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [
                  AppTheme.teal.withOpacity(0.07),
                  Colors.transparent,
                ]),
              ),
            ),
          ),
          // Ambient amber bottom-right glow
          Positioned(
            bottom: -60,
            right: -60,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [
                  AppTheme.amber.withOpacity(0.06),
                  Colors.transparent,
                ]),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // ── Skip button ──────────────────────────────────
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20, top: 12),
                    child: GestureDetector(
                      onTap: () async {
                        final pref = await SharedPreferences.getInstance();
                        pref.setBool('showHome', true);
                        if (!mounted) return;
                        Navigator.of(context).pushReplacement(
                          PageRouteBuilder(
                            pageBuilder: (_, __, ___) => const Homescreen(),
                            transitionsBuilder: (_, anim, __, child) =>
                                FadeTransition(opacity: anim, child: child),
                            transitionDuration:
                            const Duration(milliseconds: 500),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppTheme.glassFill,
                          border: Border.all(color: AppTheme.glassBorder),
                        ),
                        child: Text(
                          'Skip',
                          style: AppTheme.bodyFont(
                            size: 13,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Pages ────────────────────────────────────────
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: data.length,
                    onPageChanged: _onPageChanged,
                    itemBuilder: (_, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Animation card
                            Container(
                              width: double.infinity,
                              height: 240,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(28),
                                color: AppTheme.teal.withOpacity(0.05),
                                border: Border.all(
                                  color: AppTheme.teal.withOpacity(0.10),
                                  width: 1,
                                ),
                              ),
                              child: Lottie.asset(
                                data[index]['animation']!,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(height: 44),

                            // Title + accent bar
                            FadeTransition(
                              opacity: _fadeAnim,
                              child: SlideTransition(
                                position: _slideAnim,
                                child: Column(
                                  children: [
                                    Text(
                                      data[index]['title']!,
                                      textAlign: TextAlign.center,
                                      style: AppTheme.displayFont(
                                        size: 22,
                                        weight: FontWeight.w700,
                                        color: AppTheme.teal,
                                        letterSpacing: 1.2,
                                        height: 1.3,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    // Amber accent line
                                    Container(
                                      width: 36,
                                      height: 2,
                                      decoration: BoxDecoration(
                                        color: AppTheme.amber,
                                        borderRadius: BorderRadius.circular(1),
                                      ),
                                    ),
                                    const SizedBox(height: 18),
                                    Text(
                                      data[index]['desc']!,
                                      textAlign: TextAlign.center,
                                      style: AppTheme.bodyFont(
                                        size: 14,
                                        color: AppTheme.textSecondary,
                                        height: 1.65,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // ── Dot indicators ───────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(data.length, (index) {
                    final isActive = currentIndex == index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: 5,
                      width: isActive ? 28 : 5,
                      decoration: BoxDecoration(
                        color: isActive ? AppTheme.teal : AppTheme.textMuted,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 32),

                // ── Navigation buttons ───────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Back
                      AnimatedOpacity(
                        opacity: currentIndex == 0 ? 0 : 1,
                        duration: const Duration(milliseconds: 250),
                        child: IgnorePointer(
                          ignoring: currentIndex == 0,
                          child: GestureDetector(
                            onTap: () => _controller.previousPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 22, vertical: 13),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border:
                                Border.all(color: AppTheme.glassBorder),
                                color: AppTheme.glassFill,
                              ),
                              child: Text(
                                'Back',
                                style: AppTheme.bodyFont(
                                  size: 15,
                                  weight: FontWeight.w500,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Next / Get Started
                      GestureDetector(
                        onTap: () async {
                          if (currentIndex == data.length - 1) {
                            final pref =
                            await SharedPreferences.getInstance();
                            pref.setBool('showHome', true);
                            if (!mounted) return;
                            Navigator.of(context).pushReplacement(
                              PageRouteBuilder(
                                pageBuilder: (_, __, ___) =>
                                const Homescreen(),
                                transitionsBuilder: (_, anim, __, child) =>
                                    FadeTransition(
                                        opacity: anim, child: child),
                                transitionDuration:
                                const Duration(milliseconds: 500),
                              ),
                            );
                          } else {
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 26, vertical: 13),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: AppTheme.teal,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.teal.withOpacity(0.22),
                                blurRadius: 18,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                currentIndex == data.length - 1
                                    ? 'Get Started'
                                    : 'Next',
                                style: AppTheme.displayFont(
                                  size: 15,
                                  weight: FontWeight.w600,
                                  color: AppTheme.bgDeep,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                currentIndex == data.length - 1
                                    ? Icons.check_rounded
                                    : Icons.arrow_forward_rounded,
                                color: AppTheme.bgDeep,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}