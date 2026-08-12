import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_link_previewer/flutter_link_previewer.dart';
import 'dart:async';

class Product {
  final String name;
  final String link;
  final String answer1;
  final String answer2;
  final String answer3;
  
  final DateTime createdAt = DateTime.now();
  late final DateTime deadline;

  Product({required this.name, required this.link, required this.answer1, required this.answer2, required this.answer3}) {
    deadline = createdAt.add(Duration(days: 7));
  }
}

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
State<ProductPage> createState() => _ProductPageState();

}


class _ProductPageState extends State<ProductPage> {

  Timer? refresh; 

  @override
  void initState() {
    super.initState();
    refresh = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {});
    });
  }

  @override 
  void dispose() {
    refresh?.cancel();
    super.dispose();
  }

  String? answer1;
  String? answer2;
  String? answer3;

  final productName = TextEditingController();
  final productLink = TextEditingController();

  List<Product> products = [];

  int calculateScore(Product product) {
    int score = 0;

    if (product.answer1 == 'No') {
      score += 1;
    }

    if (product.answer2 == 'Need') {
      score += 1;
    }

    if (product.answer3 == 'Yes') {
      score += 1;
    }
    
    return score;
  }

  Color getColorForScore(int score) {
    if (score == 3) {
      return Colors.green.withValues(alpha: 0.5);
    } else if (score == 2) {
      return Colors.yellow.withValues(alpha: 0.5);
    } else {
      return Colors.red.withValues(alpha: 0.5);
    }
  }

  Future<void> openProductLink(String link) async {
    final Uri url = Uri.parse(link);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $link';
    }
  }

  Duration getTimeRemaining(Product product) {
  final remaining = product.deadline.difference(DateTime.now());


  return remaining;
}

  String formatDuration(Duration duration) {
  if (duration.isNegative) {
    return 'Timer is over';
  }

  final days = duration.inDays;
  final hours = duration.inHours % 24;
  final minutes = duration.inMinutes % 60;

  final result = '$days d $hours hr $minutes m';


  return result;
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Page"),
      ),
        body: products.isEmpty 
        ? const Center(child: Text('Press the button below to add a product')) 
        : ListView(
          padding: const EdgeInsets.all(8.0),
          children: [
          Card(
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Your Products',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          ...products.map((product) => Card(
            color: getColorForScore(calculateScore(product)),
            child: ListTile(
              title: Text(product.name),
              subtitle: LinkPreview(
                onLinkPreviewDataFetched: (data) {
                  setState(() {});
                },
                text: product.link,
              ),
              trailing: Text(formatDuration(getTimeRemaining(product))),
              onTap: () {
                openProductLink(product.link);
              },
            ),
          )),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
         showDialog(
  context: context,
  builder: (context) {
    return StatefulBuilder(
      builder: (context, setDialogState) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: productLink,
                  decoration: const InputDecoration(
                    hintText: 'Enter product link',
                  ),
                ),
                TextField(
                  controller: productName,
                  decoration: const InputDecoration(
                    hintText: 'Enter product name',
                  ),
                ),

                const Text('Do you own this product already?'),

                RadioGroup<String>(
                  groupValue: answer1,
                  onChanged: (value) {
                    setDialogState(() {
                      answer1 = value;
                    });
                  },
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<String>(
                            value: 'Yes',
                          ),
                          const Text('Yes'),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<String>(
                            value: 'No',
                          ),
                          const Text('No'),
                        ],
                      ),
                    ],
                  ),
                ),

                const Text('Do you need this product or want it?'),

                RadioGroup<String>(
                  groupValue: answer2,
                  onChanged: (value) {
                    setDialogState(() {
                      answer2 = value;
                    });
                  },
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<String>(
                            value: 'Need',
                          ),
                          const Text('Need'),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<String>(
                            value: 'Want',
                          ),
                          const Text('Want'),
                        ],
                      ),
                    ],
                  ),
                ),

                const Text('Will you be able to consistently use this product?'),

                RadioGroup<String>(
                  groupValue: answer3,
                  onChanged: (value) {
                    setDialogState(() {
                      answer3 = value;
                    });
                  },
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<String>(
                            value: 'Yes',
                          ),
                          const Text('Yes'),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<String>(
                            value: 'No',
                          ),
                          const Text('No'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          actions: [
            ElevatedButton(
              onPressed: () {
                final newProduct = Product(
                  name: productName.text,
                  link: productLink.text,
                  answer1: answer1 ?? '',
                  answer2: answer2 ?? '',
                  answer3: answer3 ?? '',
                );
                setState(() {
                  products.add(newProduct);
                });
              
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  },
);

        },
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: () {
                // Navigate to the shopping cart page
              },
            ),
            IconButton(
              icon: const Icon(Icons.history),
              onPressed: () {
                // Navigate to the purchase history page
              },
            ),
            IconButton(
              icon: const Icon(Icons.savings),
              onPressed: () {
                // Navigate to the savings page
              },
            ),
          ],
        ),
      ),
    );
  }
}

