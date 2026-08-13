import 'package:flutter/material.dart';
import 'productpage.dart';
import 'purchasehistory.dart';
import 'productdata.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BuyWise'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              'What would you like to do?',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    IconButton(
                      iconSize: 60,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ProductPage()),
                        );
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                    ),
                    const Text('Add Product'),
                  ],
                ),

                Column(
                  children: [
                    IconButton(
                      iconSize: 60,
                      onPressed: () {},
                      icon: const Icon(Icons.download),
                    ),
                    const Text('Pending Purchases'),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    IconButton(
                      iconSize: 60,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => PurchaseHistoryPage(products: productData.purchasedProducts)),
                        );
                      },
                      icon: const Icon(Icons.history),
                    ),
                    const Text('Purchase History'),
                  ],
                ),

                Column(
                  children: [
                    IconButton(
                      iconSize: 60,
                      onPressed: () {},
                      icon: const Icon(Icons.savings),
                    ),
                    const Text('Savings & Rewards'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}