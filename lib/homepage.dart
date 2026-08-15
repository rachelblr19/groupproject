import 'package:flutter/material.dart';
import 'productpage.dart';
import 'purchasehistory.dart';
import 'productdata.dart';
import 'savingsrewards.dart';
import 'aicoach.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

  final totalSaved = productData.skippedProducts.fold<double>(
  0,
  (sum, product) {
    return sum + (double.tryParse(product.price) ?? 0.0);
  },
);

final double progress =
        (totalSaved / productData.savingsGoal).clamp(0.0, 1.0);


    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // =================================================
              // HEADER
              // =================================================

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'BuyLater',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF172033),
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        'Shop smarter. Save more.',
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFF7A8499),
                        ),
                      ),
                    ],
                  ),

                  // Profile button
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      color: Color(0xFF172033),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // =================================================
              // WELCOME CARD
              // =================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF4F7CFF),
                      Color(0xFF6B5CFF),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4F7CFF).withValues(alpha: 0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Welcome to BuyLater 👋',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            'Keep track of your purchases and discover better ways to save.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),

                    const Text(
                      '💡',
                      style: TextStyle(
                        fontSize: 52,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // =================================================
              // SECTION TITLE
              // =================================================

              const Text(
                'What would you like to do?',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF172033),
                ),
              ),

              const SizedBox(height: 16),

              // =================================================
              // FIRST ROW OF FEATURE CARDS
              // =================================================

Row(
  children: [
    Expanded(
      child: _FeatureCard(
        emoji: '🛒',
        title: 'Add Product',
        subtitle: 'Add something to track',
        color: const Color(0xFFF4F7CF),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProductPage(),
            ),
          );
        },
      ),
    ),
    const SizedBox(width: 16),

    Expanded(
      child: _FeatureCard(
        emoji: '🤖',
        title: 'AI Spending Coach',
        subtitle: 'Build your spending plan',
        color: const Color.fromARGB(255, 245, 171, 96),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AiCoachPage(),
            ),
          );
        },
      ),
    ),

  ],
),

              const SizedBox(height: 16),

              // =================================================
              // SECOND ROW OF FEATURE CARDS
              // =================================================

              Row(
                children: [
                  Expanded(
                    child: _FeatureCard(
                      emoji: '📜',
                      title: 'Purchase History',
                      subtitle: 'Review your purchases',
                      color: const Color(0xFF9B59B6),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PurchaseHistoryPage(
                              products: productData.purchasedProducts,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _FeatureCard(
                      emoji: '💰',
                      title: 'Savings & Rewards',
                      subtitle: 'See your savings',
                      color: const Color(0xFF27AE60),
                      onPressed: () {
                        Navigator.push(
                          context,
                            MaterialPageRoute(
                              builder: (context) => const SavingsRewardsPage(),
                            ),
                          );
                        },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),



              const SizedBox(height: 28),

              // =================================================
              // OVERVIEW
              // =================================================

              const Text(
                'Your BuyLater Overview',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF172033),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      emoji: '🛍️',
                      number: productData.products.length.toString(),
                      label: 'Products In Cart',
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _StatCard(
                      emoji: '💵',
                      number: '\$${totalSaved.toStringAsFixed(2)}',
                      label: 'Saved',
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _StatCard(
                      emoji: '⭐',
                      number: '${(progress * 100).toStringAsFixed(0)}%',
                      label: 'Savings Goal',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ============================================================
// FEATURE CARD
// ============================================================

class _FeatureCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onPressed;

  const _FeatureCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,

      child: Container(
        padding: const EdgeInsets.all(18),
        height: 190,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.055),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Emoji circle
            Container(
              width: 62,
              height: 62,

              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),

              child: Center(
                child: Text(
                  emoji,
                  style: const TextStyle(
                    fontSize: 32,
                  ),
                ),
              ),
            ),

            const Spacer(),

            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172033),
              ),
            ),

            const SizedBox(height: 5),

            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF8A94A8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// ============================================================
// STAT CARD
// ============================================================

class _StatCard extends StatelessWidget {
  final String emoji;
  final String number;
  final String label;

  const _StatCard({
    required this.emoji,
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 8,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        children: [
          Text(
            emoji,
            style: const TextStyle(
              fontSize: 24,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            number,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172033),
            ),
          ),

          const SizedBox(height: 3),

          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF8A94A8),
            ),
          ),
        ],
      ),
    );
  }
}