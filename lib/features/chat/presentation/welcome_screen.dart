import 'package:flutter/material.dart';
import 'package:flutter_gemini_chat_app/core/theme/colors.dart';
import 'chat_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _floatController;
  late Animation<Offset> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _floatAnimation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(0, 0.05),
    ).animate(CurvedAnimation(
      parent: _floatController,
      curve: Curves.easeInOut,
    ));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          // Background soft glow
          Positioned(
            top: MediaQuery.of(context).size.height * 0.2,
            left: MediaQuery.of(context).size.width * 0.5 - 144,
            child: Container(
              width: 288,
              height: 288,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.6) : AppColors.borderLight.withValues(alpha: 0.6),
                boxShadow: [
                  BoxShadow(
                    color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.4) : AppColors.borderLight.withValues(alpha: 0.4),
                    blurRadius: 72,
                    spreadRadius: 20,
                  ),
                ],
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 36,
                            width: 36,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white : AppColors.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.chat_bubble_outline,
                              size: 18,
                              color: isDark ? AppColors.primary : Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Chat App',
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () => _navigateToChat(context),
                        child: Text(
                          'SKIP',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                            color: AppColors.accent.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Animated Hero Visual
                          SlideTransition(
                            position: _floatAnimation,
                            child: SizedBox(
                              height: 256,
                              width: 256,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Background floating cards
                                  Transform.rotate(
                                    angle: -0.2,
                                    child: Container(
                                      height: 128,
                                      width: 128,
                                      margin: const EdgeInsets.only(right: 120, bottom: 80),
                                      decoration: BoxDecoration(
                                        color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.4) : Colors.white.withValues(alpha: 0.4),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                                      ),
                                    ),
                                  ),
                                  Transform.rotate(
                                    angle: 0.2,
                                    child: Container(
                                      height: 128,
                                      width: 128,
                                      margin: const EdgeInsets.only(left: 120, top: 80),
                                      decoration: BoxDecoration(
                                        color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.4) : Colors.white.withValues(alpha: 0.4),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
                                      ),
                                    ),
                                  ),
                                  // Main Card
                                  Container(
                                    height: 144,
                                    width: 144,
                                    decoration: BoxDecoration(
                                      color: isDark ? AppColors.surfaceDark : Colors.white,
                                      borderRadius: BorderRadius.circular(24),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.08),
                                          blurRadius: 40,
                                          offset: const Offset(0, 20),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: isDark ? AppColors.borderDark : Colors.white.withValues(alpha: 0.1),
                                      ),
                                    ),
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        const Icon(
                                          Icons.forum_outlined,
                                          size: 48,
                                          color: AppColors.accent,
                                        ),
                                        Positioned(
                                          top: 38,
                                          right: 38,
                                          child: Container(
                                            height: 10,
                                            width: 10,
                                            decoration: BoxDecoration(
                                              color: isDark ? Colors.white : AppColors.primary,
                                              shape: BoxShape.circle,
                                              border: Border.all(color: isDark ? AppColors.surfaceDark : Colors.white, width: 2),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // Text Content
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40),
                            child: Column(
                              children: [
                                RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                      color: isDark ? Colors.white : AppColors.primary,
                                      height: 1.15,
                                    ),
                                    children: [
                                      const TextSpan(text: 'Modern AI Chat App\n'),
                                      TextSpan(
                                        text: 'Built By Sedem',
                                        style: TextStyle(
                                          color: isDark ? AppColors.textSecondaryDark : AppColors.accent,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'A minimalist environment tailored for focus. Secure, fast, and purely professional.',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: isDark ? AppColors.textSecondaryDark : AppColors.accent,
                                    height: 1.6,
                                  ),
                                ),
                              ],
                            ),
                          ),
  
                          const SizedBox(height: 32),
  
                          // Pagination dots
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 6,
                                width: 32,
                                decoration: BoxDecoration(
                                  color: isDark ? AppColors.primary : AppColors.primary,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                height: 6,
                                width: 6,
                                decoration: BoxDecoration(
                                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                height: 6,
                                width: 6,
                                decoration: BoxDecoration(
                                  color: isDark ? AppColors.borderDark : AppColors.borderLight,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Footer Button
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 48),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () => _navigateToChat(context),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: 56,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: isDark ? Colors.white : AppColors.primary,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              if (!isDark)
                                BoxShadow(
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                            ],
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Get Chatting',
                                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: isDark ? AppColors.primary : Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.arrow_forward,
                                  size: 20,
                                  color: isDark ? AppColors.primary : Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Click the button to ',
                            style: TextStyle(
                              color: isDark ? AppColors.textSecondaryDark : AppColors.accent,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Chat',
                            style: TextStyle(
                              color: isDark ? Colors.white : AppColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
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

  void _navigateToChat(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => ChatScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }
}
