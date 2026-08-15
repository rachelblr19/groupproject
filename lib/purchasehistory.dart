import 'package:flutter/material.dart';
import 'productpage.dart';
import 'homepage.dart';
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
              padding: const EdgeInsets.all(8.0),
              children: [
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
                      subtitle: LinkPreview(
                        text: product.link,
                        onLinkPreviewDataFetched: (data) {},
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
              },
            ),
          ],
        ),
      ),
    );
  }
}