import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reward App',
      theme: ThemeData(
        brightness: Brightness.dark,
        //primarySwatch: Colors.green,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF1976D2),
          secondary: Color(0xFF64B5F6),
          surface: Color(0xFF121212),
          background: Color(0xFF000000),
        ),
      ),
      home: const RewardScreen(),
    );
  }
}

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

  PageController _pageController = PageController();
  int _currentPage = 0;

  // Enhanced mock data for credit card bills
  final List<Map<String, dynamic>> creditCardBills = [
    {
      "amount": "\$120.50",
      "date": "Aug 20, 2025",
      "status": "Paid",
      "cardType": "Visa",
      "cardNumber": "**** **** **** 4532",
      "cardColors": [Color(0xFF1a1a1a), Color(0xFF2d2d2d)],
      "chipColor": Color(0xFFFFD700),
    },
    {
      "amount": "\$75.00",
      "date": "Aug 15, 2025",
      "status": "Pending",
      "cardType": "Mastercard",
      "cardNumber": "**** **** **** 8765",
      "cardColors": [Color(0xFF2a2a2a), Color(0xFF3a3a3a)],
      "chipColor": Color(0xFFFFD700),
    },
    {
      "amount": "\$200.30",
      "date": "Aug 10, 2025",
      "status": "Paid",
      "cardType": "American Express",
      "cardNumber": "**** **** **** 1098",
      "cardColors": [Color(0xFF1a1a1a), Color(0xFF2a2a2a)],
      "chipColor": Color(0xFFFFD700),
    },
  ];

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

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _glowAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    ));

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

  void _simulateNavigation() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.black, // Keep transparent for custom container
      //barrierColor: Colors.black.withOpacity(0.7), // Darker barrier to match theme
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: BoxDecoration(
            // Use the same gradient as your main page
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF272727),
                Colors.black,
              ],
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
            // Enhanced shadow to match the dark theme
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5), // Stronger shadow
                blurRadius: 30,
                offset: const Offset(0, -10),
              ),
              BoxShadow(
                color: Colors.grey[900]!.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            children: [
              // Drag handle with better visibility
              Container(
                margin: const EdgeInsets.symmetric(vertical: 15),
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[500], // Slightly lighter for better visibility
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                child: const Text(
                  'Choose Your Brand',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 50),
                  children: [
                    _buildBrandCard('Amazon', Icons.shopping_cart,
                        [Color(0xFFFF9A56), Color(0xFFFF6A43)]),
                    _buildBrandCard('Starbucks', Icons.local_cafe,
                        [Color(0xFF00C851), Color(0xFF007E33)]),
                    _buildBrandCard('Nike', Icons.sports_basketball,
                        [Color(0xFF434343), Color(0xFF000000)]),
                    _buildBrandCard('Apple', Icons.phone_iphone,
                        [Color(0xFFBDBDBD), Color(0xFF616161)]),
                    _buildBrandCard('Target', Icons.local_grocery_store,
                        [Color(0xFFE53935), Color(0xFFB71C1C)]),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }


  Widget _buildBrandCard(String name, IconData icon, List<Color> colors) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        // Use dark theme gradient similar to your main page
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.grey[900]!,
            Colors.black54,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        // Enhanced shadow for dark theme depth
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: Colors.grey[700]!.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        // Subtle border for definition
        border: Border.all(
          color: Colors.grey[700]!.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          // Custom splash colors for dark theme
          splashColor: Colors.grey[600]!.withOpacity(0.2),
          highlightColor: Colors.grey[600]!.withOpacity(0.1),
          onTap: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Selected $name! Redirecting to redemption...'),
                backgroundColor: Colors.grey[800],
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    // Brand-colored accent container
                    gradient: LinearGradient(
                      colors: colors,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    // Subtle glow effect
                    boxShadow: [
                      BoxShadow(
                        color: colors.last.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600, // Slightly bolder
                          letterSpacing: 0.5, // Added letter spacing
                        ),
                      ),
                      const SizedBox(height: 4), // Added spacing
                      Text(
                        'Redeem your \$10 reward at $name',
                        style: TextStyle(
                          color: Colors.grey[400], // Lighter grey for better contrast
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[700]!.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey,
                      size: 16
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildCreditCard(Map<String, dynamic> bill) {
    return Container(
      width: double.infinity,
      height: 200, // Changed from 180 to 200
      margin: const EdgeInsets.symmetric(horizontal: 8),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: bill['cardColors'],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          // Background pattern
          Positioned(
            right: -50,
            top: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            right: -100,
            bottom: -100,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          // Card content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      bill['cardType'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getStatusColor(bill['status']),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        bill['status'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                // Chip
                Container(
                  width: 45,
                  height: 30,
                  decoration: BoxDecoration(
                    color: bill['chipColor'],
                    borderRadius: BorderRadius.circular(6),
                    gradient: LinearGradient(
                      colors: [
                        bill['chipColor'],
                        bill['chipColor'].withOpacity(0.8),
                      ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 6,
                        top: 5,
                        child: Container(
                          width: 10,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.grey[700],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 6,
                        top: 5,
                        child: Container(
                          width: 10,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.grey[700],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 6,
                        bottom: 5,
                        child: Container(
                          width: 10,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.grey[700],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 6,
                        bottom: 5,
                        child: Container(
                          width: 10,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.grey[700],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    bill['cardNumber'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      letterSpacing: 2,
                      fontFamily: 'monospace',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AMOUNT',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 11,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          bill['amount'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'DUE DATE',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 11,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          bill['date'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildDotIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        creditCardBills.length,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: _currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            color: _currentPage == index
                ? Colors.blue[400]
                : Colors.grey[600],
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Colors.green[600]!;
      case 'pending':
        return Colors.orange[600]!;
      default:
        return Colors.grey[600]!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF151515),
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column( // Removed padding from here
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // App Bar section with padding
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Empty container for spacing
                      Container(),
                      // Notification icon without container background
                      IconButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('No new notifications'),
                              backgroundColor: Colors.grey[800],
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.notifications_outlined,
                          color: Colors.grey[400],
                          size: 28,
                        ),
                        splashColor: Colors.grey[800],
                        highlightColor: Colors.grey[800]?.withOpacity(0.3),
                      ),
                    ],
                  ),
                ),

                // Reward section with padding
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 40, 20, 0),
                  child: AnimatedBuilder(
                    animation: Listenable.merge([_scaleAnimation, _glowAnimation]),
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
                                    color: Colors.orange.withOpacity(0.5 * _glowAnimation.value),
                                    blurRadius: 30 * _glowAnimation.value,
                                    spreadRadius: 5 * _glowAnimation.value,
                                  ),
                                  BoxShadow(
                                    color: Colors.blue.withOpacity(0.2 * _glowAnimation.value),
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
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                "You've unlocked a \$10 reward!",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                  shadows: [
                                    Shadow(
                                      color: Colors.blue.withOpacity(0.4 * _glowAnimation.value),
                                      offset: const Offset(0, 0),
                                      blurRadius: 15 * _glowAnimation.value,
                                    ),
                                    Shadow(
                                      color: Colors.black.withOpacity(0.5),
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
                                    color: Colors.blue.withOpacity(0.3 * _glowAnimation.value),
                                    blurRadius: 20 * _glowAnimation.value,
                                    spreadRadius: 3 * _glowAnimation.value,
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: _simulateNavigation,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue[600],
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 0,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Redeem Now',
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
                          itemCount: creditCardBills.length,
                          itemBuilder: (context, index) {
                            return _buildCreditCard(creditCardBills[index]);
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
