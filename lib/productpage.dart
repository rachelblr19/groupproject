import 'package:flutter/material.dart';
import 'purchasehistory.dart';
import 'productdata.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_link_previewer/flutter_link_previewer.dart';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'savingsrewards.dart';
import 'aicoach.dart';

class Product {
  final String name;
  final String link;
  final String price;
  final String answer1;
  final String answer2;
  final String answer3;
  final String answer4;
  final String answer5;

  bool aiAsked = false;
  bool aiLoading = false; 
  bool aiExpanded = false;
  bool aiLoading = false;
  dynamic aiAnalysis;


  final DateTime createdAt = DateTime.now();
  DateTime? purchasedAt;
  DateTime? skippedAt;
  late final DateTime deadline;

  Product({
    required this.name,
    required this.link,
    required this.price,
    required this.answer1,
    required this.answer2,
    required this.answer3,
    required this.answer4,
    required this.answer5,
  }) {
    deadline = createdAt.add(const Duration(days: 7));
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

    refresh = Timer.periodic(const Duration(seconds: 1), (timer) {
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
  String? answer4;
  String? answer5;

  final productName = TextEditingController();
  final productLink = TextEditingController();
  final productPrice = TextEditingController();

  Future<void> askAi(Product product) async {
    setState(() {
      product.aiLoading = true;
    });

    final response = await http.post(
      Uri.parse('http://127.0.0.1:8000/ask-ai'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': product.name,
        'price': product.price,
        'link': product.link,
        'answer1': product.answer1,
        'answer2': product.answer2,
        'answer3': product.answer3,
        'answer4': product.answer4,
        'answer5': product.answer5,
        'purchasedProducts':
            productData.purchasedProducts.map((p) {
          return {
            'name': p.name,
            'price': p.price,
            'link': p.link,
          };
        }).toList(),
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        product.aiAnalysis = data;
        product.aiAsked = true;
        product.aiLoading = false;
      });
    } else {
      setState(() {
        product.aiLoading = false;
        product.aiAsked = true;
        product.aiAnalysis =
            'AI is temporarily unavailable. Please try again in a moment.';
      });

      print('AI ERROR: ${response.statusCode}');
      print(response.body);
    }
  }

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

    if (product.answer4 == 'Yes') {
      score += 1;
    }

    if (product.answer5 == 'Yes') {
      score += 1;
    }

    return score;
  }

  Color getColorForScore(int score) {
    if (score == 5) {
      return Colors.green.withValues(alpha: 0.5);
    } else if (score == 4 || score == 3) {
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
    return product.deadline.difference(DateTime.now());
  }

  String formatDuration(Duration duration) {
    if (duration.isNegative) {
      return 'Timer is over';
    }

    final days = duration.inDays;
    final hours = duration.inHours % 24;
    final minutes = duration.inMinutes % 60;

    return '$days d $hours hr $minutes m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Page"),
      ),
        body: productData.products.isEmpty 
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
          ...productData.products.map((product) => Card(
            color: getColorForScore(calculateScore(product)),
            child: InkWell(
              onTap: () {
                openProductLink(product.link);
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.name),
                          Text('\$${product.price}'),
                          LinkPreview(
                            onLinkPreviewDataFetched: (data) {
                              setState(() {});
                            },
                            text: product.link,
                          ),
                          const SizedBox(height: 12),
                          if (product.aiLoading)
                            const Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(),
                                ),
                                SizedBox(width: 10),
                                Text('Analyzing product...'),
                              ],
                            ),
                          if (product.aiAsked == false && product.aiLoading == false)
                            ElevatedButton(
                              onPressed: () {
                                askAi(product);
                              },
                              child: const Text('Ask AI'),
                            ),
                          if (product.aiAsked == true) 
                             Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(product.aiAnalysis.toString(),
                                maxLines: product.aiExpanded ? null : 3,
                                  overflow: product.aiExpanded
                                  ? TextOverflow.visible : TextOverflow.ellipsis,
                                 ),
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      product.aiExpanded = !product.aiExpanded;
                                     });
                                    },
                                  child: Text(product.aiExpanded ? 'Show less' : 'Show more', ),
                                 ),
                                ],
                              ), 
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(formatDuration(getTimeRemaining(product))),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              visualDensity: VisualDensity.compact,
                              value: getTimeRemaining(product).isNegative,
                              onChanged: (bool? value) {
                                setState(() {
                                  if (value == true && getTimeRemaining(product).isNegative) {
                                    product.purchasedAt = DateTime.now();
                                    productData.products.remove(product);
                                    productData.purchasedProducts.add(product);
                                  } else if (value == true && getTimeRemaining(product).isNegative == false) {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: const Text('Are you sure?'),
                                          content: const Text('The timer is not over yet.'),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                                product.purchasedAt = DateTime.now();
                                                productData.products.remove(product);
                                                productData.purchasedProducts.add(product);
                                              },
                                              child: const Text('Yes'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                                setState(() {
                                                  product.skippedAt = DateTime.now();
                                                  productData.products.remove(product);
                                                });
                                              },
                                              child: const Text('Don\'t buy yet'),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  }
                                });
                              },
                            ),
                            const SizedBox(width: 8),
                            const Text('Mark as bought'),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () {
                            productData.products.remove(product);
                            productData.skippedProducts.add(product);
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: const Text('Congrats!'),
                                  content: Text('You just saved ${product.price} dollars'),
                                );
                              },
                            );
                          },
                          child: const Text('Remove'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )),
        ],
      ),

      body: productData.products.isEmpty
          ? const Center(
              child: Text(
                'Press the button below to add a product',
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(8.0),
              children: [
                const Card(
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      Text(
                        'Your Products',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),

                ...productData.products.map(
                  (product) => Card(
                    color: getColorForScore(
                      calculateScore(product),
                    ),
                    child: ListTile(
                      title: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(product.name),
                          Text('\$${product.price}'),

                          LinkPreview(
                            onLinkPreviewDataFetched: (data) {
                              setState(() {});
                            },
                            text: product.link,
                          ),
                        ],
                      ),

                      trailing: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            formatDuration(
                              getTimeRemaining(product),
                            ),
                          ),

                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Checkbox(
                                visualDensity:
                                    VisualDensity.compact,
                                value: getTimeRemaining(product)
                                    .isNegative,
                                onChanged: (bool? value) {
                                  setState(() {
                                    if (value == true &&
                                        getTimeRemaining(product)
                                            .isNegative) {
                                      productData.products
                                          .remove(product);

                                      productData
                                          .purchasedProducts
                                          .add(product);
                                    } else if (value == true &&
                                        getTimeRemaining(product)
                                                .isNegative ==
                                            false) {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                            title: const Text(
                                              'Are you sure?',
                                            ),
                                            content: const Text(
                                              'The timer is not over yet.',
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(
                                                    context,
                                                  ).pop();

                                                  productData
                                                      .products
                                                      .remove(
                                                        product,
                                                      );

                                                  productData
                                                      .purchasedProducts
                                                      .add(
                                                        product,
                                                      );
                                                },
                                                child:
                                                    const Text(
                                                  'Yes',
                                                ),
                                              ),

                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(
                                                    context,
                                                  ).pop();

                                                  setState(() {
                                                    product
                                                            .skippedAt =
                                                        DateTime
                                                            .now();

                                                    productData
                                                        .products
                                                        .remove(
                                                      product,
                                                    );

                                                    productData
                                                        .skippedProducts
                                                        .add(
                                                      product,
                                                    );
                                                  });
                                                },
                                                child:
                                                    const Text(
                                                  'Don\'t buy',
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    }
                                  });
                                },
                              ),

                              const SizedBox(width: 8),

                              const Text(
                                'Mark as bought',
                              ),
                            ],
                          ),
                        ],
                      ),

                      onTap: () {
                        openProductLink(product.link);
                      },

                      subtitle: Column(
                        children: [
                          if (product.aiLoading)
                            const Row(
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child:
                                      CircularProgressIndicator(),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Analyzing product...',
                                ),
                              ],
                            ),

                          if (product.aiAsked == false &&
                              product.aiLoading == false)
                            ElevatedButton(
                              onPressed: () {
                                askAi(product);
                              },
                              child: const Text('Ask AI'),
                            ),

                          if (product.aiAsked == true)
                            Text(
                              product.aiAnalysis ?? '',
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          answer1 = null;
          answer2 = null;
          answer3 = null;
          answer4 = null;
          answer5 = null;

          productName.clear();
          productLink.clear();
          productPrice.clear();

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
                            controller: productName,
                            decoration:
                                const InputDecoration(
                              hintText:
                                  'Enter product name',
                            ),
                          ),

                          TextField(
                            controller: productLink,
                            decoration:
                                const InputDecoration(
                              hintText:
                                  'Enter product link',
                            ),
                          ),

                          TextField(
                            controller: productPrice,
                            decoration:
                                const InputDecoration(
                              hintText: 'Enter price',
                            ),
                          ),

                          const SizedBox(height: 20),

                          const Text(
                            'Do you already own something similar to this product?',
                          ),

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
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'Yes',
                                    ),
                                    const Text('Yes'),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'No',
                                    ),
                                    const Text('No'),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const Text(
                            'Do you need this product or want it?',
                          ),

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
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'Need',
                                    ),
                                    const Text('Need'),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'Want',
                                    ),
                                    const Text('Want'),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const Text(
                            'Will you be able to consistently use this product?',
                          ),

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
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'Yes',
                                    ),
                                    const Text('Yes'),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'No',
                                    ),
                                    const Text('No'),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const Text(
                            'Is this product a good value for the price?',
                          ),

                          RadioGroup<String>(
                            groupValue: answer4,
                            onChanged: (value) {
                              setDialogState(() {
                                answer4 = value;
                              });
                            },
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'Yes',
                                    ),
                                    const Text('Yes'),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'No',
                                    ),
                                    const Text('No'),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const Text(
                            'Is this affordable and within your budget?',
                          ),

                          RadioGroup<String>(
                            groupValue: answer5,
                            onChanged: (value) {
                              setDialogState(() {
                                answer5 = value;
                              });
                            },
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
                                      value: 'Yes',
                                    ),
                                    const Text('Yes'),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    const Radio<String>(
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
                          if (productName.text.isEmpty ||
                              productLink.text.isEmpty ||
                              productPrice.text.isEmpty ||
                              answer1 == null ||
                              answer2 == null ||
                              answer3 == null ||
                              answer4 == null ||
                              answer5 == null) {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title:
                                      const Text('Error'),
                                  content: const Text(
                                    'Please fill in all fields and answer all questions.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(
                                          context,
                                        ).pop();
                                      },
                                      child:
                                          const Text('OK'),
                                    ),
                                  ],
                                );
                              },
                            );

                            return;
                          }

                          final newProduct = Product(
                            name: productName.text,
                            link: productLink.text,
                            price: productPrice.text,
                            answer1: answer1 ?? '',
                            answer2: answer2 ?? '',
                            answer3: answer3 ?? '',
                            answer4: answer4 ?? '',
                            answer5: answer5 ?? '',
                          );

                          setState(() {
                            productData.products
                                .add(newProduct);
                          });

                          Navigator.of(context).pop();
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
        child: const Icon(Icons.add),
      ),

      // BOTTOM HOTBAR
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceEvenly,
          children: [
            // HOME
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                Navigator.pop(context);
              },
            ),

            // PRODUCTS
            IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: () {
                // Already on Product Page
              },
            ),

            // PURCHASE HISTORY
            IconButton(
              icon: const Icon(Icons.history),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PurchaseHistoryPage(
                      products:
                          productData.purchasedProducts,
                    ),
                  ),
                );
              },
            ),

            // SAVINGS
            IconButton(
              icon: const Icon(Icons.savings),
              onPressed: () async {
              await Navigator.push(
               context,
                MaterialPageRoute(
                builder: (context) => const SavingsRewardsPage(),
                ),
              );
              setState(() {});
              },
            ),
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