import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'homepage.dart';
import 'productpage.dart';
import 'purchasehistory.dart';
import 'productdata.dart';
import 'savingsrewards.dart';

class AiCoachPage extends StatefulWidget {
  const AiCoachPage({super.key});

  @override
  State<AiCoachPage> createState() => _AiCoachPageState();
}

class _AiCoachPageState extends State<AiCoachPage> {
  String? budget;
  String? goal;
  String? spendingStyle;
  String? overspendingTrigger;
  String? strictness;
  String? timeFrame;

  int currentStep = 0;

  bool aiLoading = false;
  String? aiPlan;

  final ScrollController scrollController = ScrollController();

  void goToNextStep(int step) {
    setState(() {
      currentStep = step;
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  Future<void> createPlan() async {
    setState(() {
      aiLoading = true;
      aiPlan = null;
    });

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/create-plan'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'budget': budget,
          'goal': goal,
          'spendingStyle': spendingStyle,
          'overspendingTrigger': overspendingTrigger,
          'strictness': strictness,
          'timeFrame': timeFrame,
        }),
      );

      if (response.statusCode == 200) {
        setState(() {
          aiPlan = jsonDecode(response.body);
          aiLoading = false;
        });

        Future.delayed(const Duration(milliseconds: 200), () {
          if (scrollController.hasClients) {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }
        });
      } else {
        setState(() {
          aiPlan = 'AI is temporarily unavailable. Please try again.';
          aiLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        aiPlan = 'Could not connect to the AI server.';
        aiLoading = false;
      });
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Spending Coach'),
      ),

      body: SingleChildScrollView(
        controller: scrollController,
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI Spending Coach',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Answer a few questions so I can build a plan for you.',
              style: TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 35),

            // QUESTION 1
            const Text(
              'What is your current budget situation?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ChoiceChip(
                  label: const Text('Very Limited'),
                  selected: budget == 'Very Limited',
                  selectedColor: Colors.blue,
                  onSelected: (selected) {
                    budget = 'Very Limited';
                    goToNextStep(1);
                  },
                ),
                ChoiceChip(
                  label: const Text('Tight'),
                  selected: budget == 'Tight',
                  selectedColor: Colors.blue,
                  onSelected: (selected) {
                    budget = 'Tight';
                    goToNextStep(1);
                  },
                ),
                ChoiceChip(
                  label: const Text('Moderate'),
                  selected: budget == 'Moderate',
                  selectedColor: Colors.blue,
                  onSelected: (selected) {
                    budget = 'Moderate';
                    goToNextStep(1);
                  },
                ),
                ChoiceChip(
                  label: const Text('Comfortable'),
                  selected: budget == 'Comfortable',
                  selectedColor: Colors.blue,
                  onSelected: (selected) {
                    budget = 'Comfortable';
                    goToNextStep(1);
                  },
                ),
                ChoiceChip(
                  label: const Text('Flexible'),
                  selected: budget == 'Flexible',
                  selectedColor: Colors.blue,
                  onSelected: (selected) {
                    budget = 'Flexible';
                    goToNextStep(1);
                  },
                ),
              ],
            ),

            // QUESTION 2
            if (currentStep >= 1) ...[
              const SizedBox(height: 40),

              const Text(
                'What is your main financial goal?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ChoiceChip(
                    label: const Text('Save More'),
                    selected: goal == 'Save More',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      goal = 'Save More';
                      goToNextStep(2);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Reduce Impulse Buying'),
                    selected: goal == 'Reduce Impulse Buying',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      goal = 'Reduce Impulse Buying';
                      goToNextStep(2);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Save for Something'),
                    selected: goal == 'Save for Something',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      goal = 'Save for Something';
                      goToNextStep(2);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Build Emergency Fund'),
                    selected: goal == 'Build Emergency Fund',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      goal = 'Build Emergency Fund';
                      goToNextStep(2);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Stick to a Budget'),
                    selected: goal == 'Stick to a Budget',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      goal = 'Stick to a Budget';
                      goToNextStep(2);
                    },
                  ),
                ],
              ),
            ],

            // QUESTION 3
            if (currentStep >= 2) ...[
              const SizedBox(height: 40),

              const Text(
                'What best describes your spending habits?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ChoiceChip(
                    label: const Text('Frequent Small Purchases'),
                    selected: spendingStyle == 'Frequent Small Purchases',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      spendingStyle = 'Frequent Small Purchases';
                      goToNextStep(3);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Occasional Big Purchases'),
                    selected: spendingStyle == 'Occasional Big Purchases',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      spendingStyle = 'Occasional Big Purchases';
                      goToNextStep(3);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Mostly Online Shopping'),
                    selected: spendingStyle == 'Mostly Online Shopping',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      spendingStyle = 'Mostly Online Shopping';
                      goToNextStep(3);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Mostly Necessities'),
                    selected: spendingStyle == 'Mostly Necessities',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      spendingStyle = 'Mostly Necessities';
                      goToNextStep(3);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('A Mix of Everything'),
                    selected: spendingStyle == 'A Mix of Everything',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      spendingStyle = 'A Mix of Everything';
                      goToNextStep(3);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('I Tend to Impulse Buy'),
                    selected: spendingStyle == 'I Tend to Impulse Buy',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      spendingStyle = 'I Tend to Impulse Buy';
                      goToNextStep(3);
                    },
                  ),
                ],
              ),
            ],

            // QUESTION 4
            if (currentStep >= 3) ...[
              const SizedBox(height: 40),

              const Text(
                'What usually causes you to overspend?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ChoiceChip(
                    label: const Text('Sales & Discounts'),
                    selected: overspendingTrigger == 'Sales & Discounts',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      overspendingTrigger = 'Sales & Discounts';
                      goToNextStep(4);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Social Media'),
                    selected: overspendingTrigger == 'Social Media',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      overspendingTrigger = 'Social Media';
                      goToNextStep(4);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Boredom'),
                    selected: overspendingTrigger == 'Boredom',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      overspendingTrigger = 'Boredom';
                      goToNextStep(4);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Stress or Emotions'),
                    selected: overspendingTrigger == 'Stress or Emotions',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      overspendingTrigger = 'Stress or Emotions';
                      goToNextStep(4);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Friends / Social Activities'),
                    selected:
                        overspendingTrigger == 'Friends / Social Activities',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      overspendingTrigger = 'Friends / Social Activities';
                      goToNextStep(4);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Convenience'),
                    selected: overspendingTrigger == 'Convenience',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      overspendingTrigger = 'Convenience';
                      goToNextStep(4);
                    },
                  ),
                  ChoiceChip(
                    label: const Text("I Don't Usually Overspend"),
                    selected:
                        overspendingTrigger == "I Don't Usually Overspend",
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      overspendingTrigger = "I Don't Usually Overspend";
                      goToNextStep(4);
                    },
                  ),
                ],
              ),
            ],

            // QUESTION 5
            if (currentStep >= 4) ...[
              const SizedBox(height: 40),

              const Text(
                'How strict do you want your plan to be?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ChoiceChip(
                    label: const Text('Relaxed'),
                    selected: strictness == 'Relaxed',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      strictness = 'Relaxed';
                      goToNextStep(5);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Balanced'),
                    selected: strictness == 'Balanced',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      strictness = 'Balanced';
                      goToNextStep(5);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Strict'),
                    selected: strictness == 'Strict',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      strictness = 'Strict';
                      goToNextStep(5);
                    },
                  ),
                ],
              ),
            ],

            // QUESTION 6
            if (currentStep >= 5) ...[
              const SizedBox(height: 40),

              const Text(
                'What time frame do you want to focus on?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ChoiceChip(
                    label: const Text('1 Month'),
                    selected: timeFrame == '1 Month',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      timeFrame = '1 Month';
                      goToNextStep(6);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('3 Months'),
                    selected: timeFrame == '3 Months',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      timeFrame = '3 Months';
                      goToNextStep(6);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('6 Months'),
                    selected: timeFrame == '6 Months',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      timeFrame = '6 Months';
                      goToNextStep(6);
                    },
                  ),
                  ChoiceChip(
                    label: const Text('1 Year'),
                    selected: timeFrame == '1 Year',
                    selectedColor: Colors.blue,
                    onSelected: (selected) {
                      timeFrame = '1 Year';
                      goToNextStep(6);
                    },
                  ),
                ],
              ),
            ],

            // CREATE PLAN
            if (currentStep >= 6) ...[
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: aiLoading ? null : createPlan,
                  child: const Text('Create My Plan'),
                ),
              ),
            ],

            if (aiLoading) ...[
              const SizedBox(height: 30),

              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Creating your plan...'),
                  ],
                ),
              ),
            ],

            if (aiPlan != null && !aiLoading) ...[
              const SizedBox(height: 30),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your AI Plan',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        aiPlan!,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 40),
          ],
        ),
      ),

      // BOTTOM NAVIGATION BAR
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SavingsRewardsPage(),
                  ),
                );
              },
            ),

            // AI COACH
            IconButton(
              icon: const Icon(Icons.smart_toy),
              onPressed: () {
                // Already on AI Spending Coach
              },
            ),
          ],
        ),
      ),
    );
  }
}