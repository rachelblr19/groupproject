import 'package:flutter/material.dart';
import 'homepage.dart';

void main() {
  runApp(const MyApp());
}

// ==================================================
// MAIN APP
// ==================================================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Survey App',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 125, 239, 193),
        ),
        useMaterial3: true,
      ),

      home: const WelcomePage(),
    );
  }
}

// ==================================================
// WELCOME PAGE
// ==================================================

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome!'),
        backgroundColor: const Color.fromARGB(
          255,
          99,
          205,
          217,
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              const Text(
                'Welcome!',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Please click Start to begin the survey.',
                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 20,
                ),
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (context) =>
                          const SurveyPage(),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color.fromARGB(
                    255,
                    102,
                    136,
                    187,
                  ),

                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 18,
                  ),

                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                child: const Text('Start'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================
// SURVEY PAGE
// ==================================================

class SurveyPage extends StatefulWidget {
  const SurveyPage({super.key});

  @override
  State<SurveyPage> createState() =>
      _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {

  // Current question
  int currentQuestion = 0;

  // Name
  final TextEditingController nameController =
      TextEditingController();

  // Selected multiple-choice answer
  String? selectedAnswer;

  // ==================================================
  // SURVEY QUESTIONS
  // ==================================================

  final List<Map<String, dynamic>> questions = [

    {
      'question':
          'How often do you shop online?',

      'answers': [
        'Daily',
        'Several times a week',
        'Once a week',
        'A few times a month',
        'Rarely',
      ],
    },

    {
      'question':
          'How often do you buy things you didn’t originally plan to buy?',

      'answers': [
        'Never',
        'Rarely',
        'Sometimes',
        'Often',
        'Always',
      ],
    },

    {
      'question':
          'What are your main concerns when it comes to budgeting?',

      'answers': [
        'Spending too much',
        'Impulse purchases',
        'Unexpected expenses',
        'Saving enough money',
        'Sticking to a budget',
      ],
    },

    {
      'question':
          'What would be the biggest benefit of using this app?',

      'answers': [
        'Saving money',
        'Avoiding impulse purchases',
        'Reducing purchase regret',
        'Staying within a budget',
        'Making better spending decisions',
      ],
    },

    {
      'question':
          'Have you ever bought something and later wished you had waited?',

      'answers': [
        'Never',
        'Rarely',
        'Sometimes',
        'Often',
        'Always',
      ],
    },

    {
      'question':
          'What types of things are you most likely to buy impulsively?',

      'answers': [
        'Clothing and accessories',
        'Electronics',
        'Entertainment and games',
        'Home and lifestyle items',
        'Other',
      ],
    },
  ];

  // ==================================================
  // NEXT QUESTION
  // ==================================================

  void nextQuestion() {

    // ----------------------------------------------
    // NAME QUESTION
    // ----------------------------------------------

    if (currentQuestion == 0) {

      if (nameController.text.trim().isEmpty) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Please enter your name.',
            ),
          ),
        );

        return;
      }

      setState(() {
        currentQuestion++;
        selectedAnswer = null;
      });

      return;
    }

    // ----------------------------------------------
    // MULTIPLE CHOICE QUESTION
    // ----------------------------------------------

    if (selectedAnswer == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select an answer before continuing.',
          ),
        ),
      );

      return;
    }

    // ----------------------------------------------
    // MOVE TO NEXT QUESTION
    // ----------------------------------------------

    if (currentQuestion < questions.length) {

      setState(() {
        currentQuestion++;
        selectedAnswer = null;
      });

      return;
    }

    // ----------------------------------------------
    // SURVEY COMPLETE
    // ----------------------------------------------

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(
          title: const Text(
            'Survey Complete!',
          ),

          content: const Text(
            'Thank you for completing the survey.',
          ),

          actions: [

            TextButton(
              onPressed: () {

                Navigator.pop(context);

                Navigator.pushReplacement(
                  context,

                  MaterialPageRoute(
                    builder: (context) =>
                        HowToUsePage(
                      name: nameController.text.trim(),
                    ),
                  ),
                );
              },

              child: const Text(
                'Done',
              ),
            ),
          ],
        );
      },
    );
  }

  // ==================================================
  // SURVEY DESIGN
  // ==================================================

  @override
  Widget build(BuildContext context) {

    final int totalQuestions =
        questions.length + 1;

    return Scaffold(

      appBar: AppBar(
        title: const Text('Survey'),

        backgroundColor:
            const Color.fromARGB(
          255,
          150,
          225,
          209,
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24.0),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            // ----------------------------------------
            // QUESTION NUMBER
            // ----------------------------------------

            Text(
              'Question ${currentQuestion + 1} '
              'of $totalQuestions',

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // ----------------------------------------
            // NAME QUESTION
            // ----------------------------------------

            if (currentQuestion == 0) ...[

              const Text(
                'What is your name?',

                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              TextField(
                controller: nameController,

                decoration:
                    const InputDecoration(
                  border: OutlineInputBorder(),

                  labelText: 'Enter your name',

                  hintText: 'Your name',
                ),
              ),
            ]

            // ----------------------------------------
            // MULTIPLE CHOICE QUESTIONS
            // ----------------------------------------

            else ...[

              Text(
                questions[
                    currentQuestion - 1
                ]['question'],

                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              Expanded(
                child: ListView.builder(

                  itemCount:
                      questions[
                          currentQuestion - 1]
                      ['answers']
                      .length,

                  itemBuilder:
                      (context, index) {

                    final String answer =
                        questions[
                            currentQuestion - 1]
                        ['answers'][index];

                    return Card(

                      margin:
                          const EdgeInsets.only(
                        bottom: 12,
                      ),

                      child:
                          RadioListTile<String>(

                        title: Text(
                          answer,

                          style:
                              const TextStyle(
                            fontSize: 18,
                          ),
                        ),

                        value: answer,

                        groupValue:
                            selectedAnswer,

                        activeColor:
                            const Color.fromARGB(
                          255,
                          186,
                          107,
                          235,
                        ),

                        onChanged:
                            (value) {

                          setState(() {
                            selectedAnswer =
                                value;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
            ],

            // ----------------------------------------
            // NEXT / SUBMIT BUTTON
            // ----------------------------------------

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed:
                    nextQuestion,

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      const Color.fromARGB(
                    255,
                    76,
                    229,
                    163,
                  ),

                  foregroundColor:
                      Colors.white,

                  padding:
                      const EdgeInsets.symmetric(
                    vertical: 18,
                  ),
                ),

                child: Text(

                  currentQuestion ==
                          questions.length
                      ? 'Submit Survey'
                      : 'Next',

                  style:
                      const TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// HOW TO USE APP PAGE
// ==================================================

class HowToUsePage extends StatelessWidget {

  final String name;

  const HowToUsePage({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'How to Use App',
        ),

        backgroundColor:
            const Color.fromARGB(255, 100, 239, 234),
      ),

      // ------------------------------------------------
      // SCROLLABLE PAGE
      // ------------------------------------------------

      body: SingleChildScrollView(

        child: Padding(
          padding:
              const EdgeInsets.all(24.0),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.center,

            children: [

              const SizedBox(height: 30),

              // ==================================================
              // PERSONALIZED WELCOME
              // ==================================================

              Text(
                'Welcome, $name!',

                style: const TextStyle(
                  fontSize: 32,
                  fontWeight:
                      FontWeight.bold,
                ),

                textAlign:
                    TextAlign.center,
              ),

              const SizedBox(height: 25),

              // ==================================================
              // INTRODUCTION
              // ==================================================

              const Text(
                'This app helps you make thoughtful '
                'purchasing decisions, keep track of '
                'products you are considering, and see '
                'how much money you can save.',

                style: TextStyle(
                  fontSize: 18,
                  height: 1.5,
                ),

                textAlign:
                    TextAlign.center,
              ),

              const SizedBox(height: 30),

              // ==================================================
              // 1. SAVE A PRODUCT
              // ==================================================

              const Align(
                alignment:
                    Alignment.centerLeft,

                child: Text(
                  '1. Save a Product',

                  style: TextStyle(
                    fontSize: 21,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Paste a link to a product you are '
                'thinking about buying. Choose how long '
                'you would like to wait before receiving '
                'a reminder. You will then answer a few '
                'questions about the product to help '
                'decide whether it is worth buying.',

                style: TextStyle(
                  fontSize: 17,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // 2. PENDING PURCHASES
              // ==================================================

              const Align(
                alignment:
                    Alignment.centerLeft,

                child: Text(
                  '2. View Pending Purchases',

                  style: TextStyle(
                    fontSize: 21,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Scroll through your saved products to see '
                'what you are currently considering and '
                'when each product was added.',

                style: TextStyle(
                  fontSize: 17,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // 3. PURCHASE HISTORY
              // ==================================================

              const Align(
                alignment:
                    Alignment.centerLeft,

                child: Text(
                  '3. Check Your Purchase History',

                  style: TextStyle(
                    fontSize: 21,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'View your previous purchases and see how '
                'much you have spent over the past week '
                'or month. The app can also help you '
                'identify products that are similar to '
                'things you have purchased before.',

                style: TextStyle(
                  fontSize: 17,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // 4. AI
              // ==================================================

              const Align(
                alignment:
                    Alignment.centerLeft,

                child: Text(
                  '4. Use AI for Recommendations',

                  style: TextStyle(
                    fontSize: 21,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'The AI can explain what a product is useful '
                'for and help you decide whether you really '
                'need it. It can also compare the product '
                'to things you have purchased in the past.',

                style: TextStyle(
                  fontSize: 17,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // 5. COLORS
              // ==================================================

              const Align(
                alignment:
                    Alignment.centerLeft,

                child: Text(
                  '5. Understand the Colors',

                  style: TextStyle(
                    fontSize: 21,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Green = Good purchase\n'
                'Orange = Think carefully before buying\n'
                'Red = Consider avoiding this purchase',

                style: TextStyle(
                  fontSize: 17,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // 6. REWARDS
              // ==================================================

              const Align(
                alignment:
                    Alignment.centerLeft,

                child: Text(
                  '6. View Your Rewards',

                  style: TextStyle(
                    fontSize: 21,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'The rewards page shows the number of '
                'purchases you saved this month, how much '
                'money you saved, the number of purchases '
                'you avoided, and the number of good '
                'purchases you made.',

                style: TextStyle(
                  fontSize: 17,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 35),

              // ==================================================
              // CONTINUE BUTTON
              // ==================================================

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(

                  onPressed: () {
                    Navigator.push(
                     context,
                      MaterialPageRoute(
                        builder: (context) => const HomePage(),
                      ),
                    );
                  },
                    

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        const Color.fromARGB(255, 255, 135, 215),

                    foregroundColor:
                        Colors.white,

                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 18,
                    ),
                  ),

                  child: const Text(
                    'Continue',

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}