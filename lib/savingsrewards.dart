import 'package:flutter/material.dart';
import 'productdata.dart';
import 'productpage.dart';
import 'purchasehistory.dart';
import 'aicoach.dart';
import 'homepage.dart';

class SavingsRewardsPage extends StatefulWidget {
  const SavingsRewardsPage({super.key});

  @override
  State<SavingsRewardsPage> createState() => _SavingsRewardsPageState();
}

class _SavingsRewardsPageState extends State<SavingsRewardsPage> {
  double calculateTotalSaved() {
    double total = 0;

    for (var product in productData.skippedProducts) {
      total += double.tryParse(product.price) ?? 0;
    }

    return total;
  }

  int calculateSavedThisMonth() {
    final now = DateTime.now();

    return productData.skippedProducts.where((product) {
      return product.skippedAt != null &&
          product.skippedAt!.month == now.month &&
          product.skippedAt!.year == now.year;
    }).length;
  }

  int calculateProductScore(Product product) {
    int score = 0;

    if (product.answer1 == 'No') {
      score++;
    }

    if (product.answer2 == 'Need') {
      score++;
    }

    if (product.answer3 == 'Yes') {
      score++;
    }

    if (product.answer4 == 'Yes') {
      score++;
    }

    if (product.answer5 == 'Yes') {
      score++;
    }

    return score;
  }

  void showSetGoalDialog() {
    final goalController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Set Savings Goal'),
          content: TextField(
            controller: goalController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: 'Enter goal amount',
              prefixText: '\$',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newGoal = double.tryParse(goalController.text);

                if (newGoal != null && newGoal > 0) {
                  setState(() {
                    productData.savingsGoal = newGoal;
                  });

                  Navigator.pop(context);
                }
              },
              child: const Text('Set Goal'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalSaved = calculateTotalSaved();

    final purchasesAvoided = productData.skippedProducts.length;

    final savedThisMonth = calculateSavedThisMonth();

    final goodPurchases =
        productData.purchasedProducts.where((Product product) {
      return calculateProductScore(product) >= 5;
    }).length;

    final double progress =
        (totalSaved / productData.savingsGoal).clamp(0.0, 1.0);

    final bool goalCompleted =
        totalSaved >= productData.savingsGoal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Savings & Rewards'),
      ),

      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Savings Goal',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                '\$${totalSaved.toStringAsFixed(0)} / \$${productData.savingsGoal.toStringAsFixed(0)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: ElevatedButton(
                  onPressed: showSetGoalDialog,
                  child: const Text('Set Goal'),
                ),
              ),

              const SizedBox(height: 25),

              // SAVINGS VIAL
              Center(
                child: Container(
                  width: 120,
                  height: 220,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: 3,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        heightFactor: progress,
                        widthFactor: 1,
                        child: Container(
                          color: Colors.lightBlueAccent,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // GOAL COMPLETION MESSAGE
              if (goalCompleted) ...[
                const SizedBox(height: 20),

                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          '🎉 Savings Goal Complete!',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'You reached your savings goal!',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 45),

              const Text(
                'Your Progress',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // PURCHASES AVOIDED THIS MONTH
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Purchases Avoided This Month',
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        '$savedThisMonth',
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // MONEY SAVED
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Money Saved',
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        '\$${totalSaved.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // TOTAL PURCHASES AVOIDED
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Purchases Avoided',
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        '$purchasesAvoided',
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // GOOD PURCHASES
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Good Purchases',
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        '$goodPurchases',
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      // ============================================================
      // BOTTOM NAVIGATION BAR
      // ============================================================
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // HOME
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const HomePage(),
                  ),
                );
              },
            ),

            // PRODUCTS
            IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProductPage(),
                  ),
                );
              },
            ),

            // PURCHASE HISTORY
            IconButton(
              icon: const Icon(Icons.history),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PurchaseHistoryPage(
                      products: productData.purchasedProducts,
                    ),
                  ),
                );
              },
            ),

            // SAVINGS
            IconButton(
              icon: const Icon(Icons.savings),
              onPressed: () {
                // Already on Savings & Rewards
              },
            ),

            // AI SPENDING COACH
            IconButton(
              icon: const Icon(Icons.smart_toy),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AiCoachPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}