import 'package:flutter/material.dart';
import '../models/bill.dart';
import '../models/brand.dart';
import '../widgets/brand_sheet.dart';
import '../widgets/credit_card.dart';

class RewardScreen extends StatefulWidget {
  const RewardScreen({super.key});

  @override
  State<RewardScreen> createState() => _RewardScreenState();
}

class _RewardScreenState extends State<RewardScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _glowController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _glowAnimation;

  final PageController _pageController = PageController();
  int _currentPage = 0;

  /// The shop where the reward was used, or null while it is unused.
  Brand? _redeemedAt;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _animationController.forward();
    _glowController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _glowController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _say(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.grey[800],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
  }

  Future<void> _redeem() async {
    final brand = await showModalBottomSheet<Brand>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const BrandSheet(),
    );
    if (brand == null || !mounted) return;
    setState(() => _redeemedAt = brand);
    _say('Your \$10 reward was used at ${brand.name}.');
  }

  void _showNotifications() {
    final brand = _redeemedAt;
    _say(
      brand == null
          ? 'You have a \$10 reward to redeem.'
          : 'You used your \$10 reward at ${brand.name}.',
    );
  }

  Widget _buildDotIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        sampleBills.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: _currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            color: _currentPage == index ? Colors.blue[400] : Colors.grey[600],
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF151515), Colors.black],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // App Bar section with padding
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        tooltip: 'Notifications',
                        onPressed: _showNotifications,
                        icon: Icon(
                          Icons.notifications_outlined,
                          color: Colors.grey[400],
                          size: 28,
                        ),
                        splashColor: Colors.grey[800],
                        highlightColor: Colors.grey[800]?.withValues(
                          alpha: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),

                // Reward section with padding
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 40, 20, 0),
                  child: AnimatedBuilder(
                    animation: Listenable.merge([
                      _scaleAnimation,
                      _glowAnimation,
                    ]),
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _scaleAnimation.value,
                        child: Column(
                          children: [
                            // Medium-sized icon with glow
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    Colors.yellow[300]!,
                                    Colors.orange[400]!,
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.orange.withValues(
                                      alpha: 0.5 * _glowAnimation.value,
                                    ),
                                    blurRadius: 30 * _glowAnimation.value,
                                    spreadRadius: 5 * _glowAnimation.value,
                                  ),
                                  BoxShadow(
                                    color: Colors.blue.withValues(
                                      alpha: 0.2 * _glowAnimation.value,
                                    ),
                                    blurRadius: 40 * _glowAnimation.value,
                                    spreadRadius: 8 * _glowAnimation.value,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.stars,
                                size: 44,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Reward text with balanced sizing
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Text(
                                _redeemedAt == null
                                    ? "You've unlocked a \$10 reward!"
                                    : 'Reward used at ${_redeemedAt!.name}',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                  shadows: [
                                    Shadow(
                                      color: Colors.blue.withValues(
                                        alpha: 0.4 * _glowAnimation.value,
                                      ),
                                      offset: const Offset(0, 0),
                                      blurRadius: 15 * _glowAnimation.value,
                                    ),
                                    Shadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.5,
                                      ),
                                      offset: const Offset(0, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Medium-sized button
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.blue.withValues(
                                      alpha: 0.3 * _glowAnimation.value,
                                    ),
                                    blurRadius: 20 * _glowAnimation.value,
                                    spreadRadius: 3 * _glowAnimation.value,
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: _redeemedAt == null ? _redeem : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue[600],
                                  foregroundColor: Colors.white,
                                  disabledBackgroundColor: Colors.grey[800],
                                  disabledForegroundColor: Colors.grey[400],
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 0,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _redeemedAt == null
                                          ? 'Redeem Now'
                                          : 'Redeemed',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.5,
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

                const SizedBox(height: 48),

                // Credit Card Bills Section
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Section title with padding
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: const Text(
                          'Recent Credit Card Bills',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Swipeable Credit Cards - Full width, no side padding
                      SizedBox(
                        height: 200,
                        child: PageView.builder(
                          controller: _pageController,
                          onPageChanged: (index) {
                            setState(() {
                              _currentPage = index;
                            });
                          },
                          itemCount: sampleBills.length,
                          itemBuilder: (context, index) {
                            return CreditCard(bill: sampleBills[index]);
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Dot Indicators
                      _buildDotIndicator(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
