import 'dart:async';
import 'package:dev_05/HomeScreen.dart';
import 'package:dev_05/OnBoardingScreen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    _fadeAnim = CurvedAnimation(
      parent: _fadeCtrl,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut),
    );

    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 3));
    final pref = await SharedPreferences.getInstance();
    final showHome = pref.getBool('showHome') ?? false;
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) =>
        showHome ? const Homescreen() : const OnboardingScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDeep,
      body: Stack(
        children: [
          // ── Ambient glows ──────────────────────────────────────
          Positioned(
            top: -80,
            right: -80,
            child: _AmbientGlow(
              size: 320,
              color: AppTheme.teal.withOpacity(0.10),
            ),
          ),
          Positioned(
            bottom: -60,
            left: -60,
            child: _AmbientGlow(
              size: 240,
              color: AppTheme.amber.withOpacity(0.06),
            ),
          ),

          // ── Content ────────────────────────────────────────────
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: Column(
                  children: [
                    const Spacer(flex: 2),

                    // Logo ring with lottie
                    _LogoRing(),

                    const SizedBox(height: 52),

                    // App wordmark
                    Text(
                      'WEATHERLY',
                      style: AppTheme.displayFont(
                        size: 36,
                        weight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                        letterSpacing: 9,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Tagline with side lines
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ThinLine(),
                        const SizedBox(width: 12),
                        Text(
                          'WEATHER AT YOUR FINGERTIPS',
                          style: AppTheme.bodyFont(
                            size: 10,
                            color: AppTheme.textMuted,
                            letterSpacing: 2.5,
                          ),
                        ),
                        const SizedBox(width: 12),
                        _ThinLine(),
                      ],
                    ),

                    const Spacer(flex: 3),

                    // Animated loading dots
                    _LoadingDots(),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _AmbientGlow extends StatelessWidget {
  final double size;
  final Color color;
  const _AmbientGlow({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, Colors.transparent],
        ),
      ),
    );
  }
}

class _LogoRing extends StatefulWidget {
  @override
  State<_LogoRing> createState() => _LogoRingState();
}

class _LogoRingState extends State<_LogoRing>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
    _scale = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Container(
        width: 128,
        height: 128,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppTheme.teal.withOpacity(0.22),
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.teal.withOpacity(0.08),
            ),
            child: Lottie.asset(
              'assets/animations/Screen1.json',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}

class _ThinLine extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppTheme.teal.withOpacity(0.5),
          ],
        ),
      ),
    );
  }
}

class _LoadingDots extends StatefulWidget {
  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(3, (i) {
      final c = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      );
      Future.delayed(Duration(milliseconds: i * 180), () {
        if (mounted) c.repeat(reverse: true);
      });
      return c;
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        return AnimatedBuilder(
          animation: _controllers[i],
          builder: (_, __) => Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.teal
                  .withOpacity(0.3 + (_controllers[i].value * 0.7)),
            ),
          ),
        );
      }),
    );
  }
}