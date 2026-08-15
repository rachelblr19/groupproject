import 'package:flutter/material.dart';
import 'productpage.dart';
import 'homepage.dart';
import 'productdata.dart';
import 'savingsrewards.dart';
import 'savingsrewards.dart';
import 'aicoach.dart';
import 'package:flutter_link_previewer/flutter_link_previewer.dart';

class PurchaseHistoryPage extends StatelessWidget {
  final List<Product> products;

  const PurchaseHistoryPage({
    super.key,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
   final now = DateTime.now();

   final totalSpentThisMonth = products.fold<double>(
    0,
    (sum, product) {
      if (product.purchasedAt != null &&
         product.purchasedAt!.month == now.month &&
         product.purchasedAt!.year == now.year) {
      return sum + (double.tryParse(product.price) ?? 0.0);
      }

      return sum;
    },
   );

   final totalSpent = products.fold<double>(
    0,
    (sum, product) {
      return sum + (double.tryParse(product.price) ?? 0.0);
     },
   );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Purchase History'),
      ),

      body: products.isEmpty
          ? const Center(
              child: Text(
                'You haven\'t purchased anything yet',
              ),
            )
          : ListView(
          ? const Center(child: Text('You haven\'t purchased anything yet'))
          : ListView(
              padding: const EdgeInsets.all(8.0),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text('Money Spent This Month',
                      style: TextStyle(
                        fontSize: 18,
                      )),
                      const SizedBox(height: 10),
                      Text('\$${totalSpentThisMonth.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text('Total Money Spent',
                      style: TextStyle(
                        fontSize: 18,
                      )),
                      const SizedBox(height: 10),
                      Text('\$${totalSpent.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                    ),
                  ),
                ),
                ...products.map(
                  (product) => Card(
                    child: ListTile(
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.name),
                          Text('\$${product.price}'),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LinkPreview(
                            text: product.link,
                            onLinkPreviewDataFetched: (data) {},
                          ),
                          Text(
                            'Date purchased: ${product.purchasedAt?.month}/${product.purchasedAt?.day}/${product.purchasedAt?.year}',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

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
                    builder: (context) => const HomePage(),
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
                // Already on Purchase History
              },
            ),

            // SAVINGS
            IconButton(
              icon: const Icon(Icons.savings),
              onPressed: () {
                // Already on Purchase History
              },
            ),

            // SAVINGS
            IconButton(
              icon: const Icon(Icons.savings),
              onPressed: () {
                 Navigator.push(
                  context,
                   MaterialPageRoute(
                    builder: (context) => const SavingsRewardsPage(),
             ),
            );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const SavingsRewardsPage(),
                  ),
                );
              },
            ),

            // AI SPENDING COACH
            IconButton(
              icon: const Icon(Icons.smart_toy),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const AiCoachPage(),
                  ),
                );
                 Navigator.push(
                  context,
                   MaterialPageRoute(
                    builder: (context) => const SavingsRewardsPage(),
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