import 'package:flutter/material.dart';
import 'homepage.dart';

void main() {
  runApp(const MyApp());
}

// ==================================================
// APP COLORS
// ==================================================

const Color primaryBlue = Color(0xFF4F7CFF);
const Color primaryPurple = Color(0xFF6755F5);
const Color accentPink = Color(0xFFE86AA8);
const Color accentTeal = Color(0xFF43C6B8);
const Color accentYellow = Color(0xFFFFC857);

const Color lightBlue = Color(0xFFEFF4FF);
const Color lightPurple = Color(0xFFF4F0FF);
const Color lightPink = Color(0xFFFFF0F7);
const Color lightTeal = Color(0xFFEAF9F6);
const Color lightYellow = Color(0xFFFFF8E8);

const Color darkText = Color(0xFF18243D);
const Color softText = Color(0xFF71809B);
const Color appBackground = Color(0xFFF6F8FC);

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
        useMaterial3: true,

        scaffoldBackgroundColor: appBackground,

        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          brightness: Brightness.light,
        ),

        fontFamily: 'sans-serif',

        appBarTheme: const AppBarTheme(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,

          titleTextStyle: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,

          labelStyle: const TextStyle(
            color: softText,
            fontSize: 16,
          ),

          hintStyle: const TextStyle(
            color: Color(0xFF9AA6BA),
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFFDCE3F0),
            ),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFFDCE3F0),
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: primaryBlue,
              width: 2,
            ),
          ),
        ),

        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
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
        backgroundColor: primaryBlue,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                width: 90,
                height: 90,

                decoration: const BoxDecoration(
                  color: lightBlue,
                  shape: BoxShape.circle,
                ),

                child: const Center(
                  child: Text(
                    '👋',
                    style: TextStyle(
                      fontSize: 48,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Welcome!',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: darkText,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Please click Start to begin the survey.',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 20,
                  height: 1.5,
                  color: softText,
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
                  backgroundColor: primaryPurple,
                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                    horizontal: 55,
                    vertical: 18,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                child: const Text(
                  'Start',

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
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

  int currentQuestion = 0;

  final TextEditingController nameController =
      TextEditingController();

  String? selectedAnswer;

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

    if (currentQuestion == 0) {

      if (nameController.text.trim().isEmpty) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Please enter your name.',
              textAlign: TextAlign.center,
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

    if (selectedAnswer == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select an answer before continuing.',
            textAlign: TextAlign.center,
          ),
        ),
      );

      return;
    }

    if (currentQuestion < questions.length) {

      setState(() {
        currentQuestion++;
        selectedAnswer = null;
      });

      return;
    }

    showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: const Text(
            'Survey Complete! 🎉',
            textAlign: TextAlign.center,

            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: darkText,
            ),
          ),

          content: const Text(
            'Thank you for completing the survey.',
            textAlign: TextAlign.center,

            style: TextStyle(
              color: softText,
              fontSize: 16,
            ),
          ),

          actionsAlignment:
              MainAxisAlignment.center,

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

                style: TextStyle(
                  color: primaryPurple,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==================================================
  // SURVEY PAGE DESIGN
  // ==================================================

  @override
  Widget build(BuildContext context) {

    final int totalQuestions =
        questions.length + 1;

    return Scaffold(

      appBar: AppBar(
        title: const Text('Survey'),
        backgroundColor: primaryPurple,
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.center,

          children: [

            Text(
              'Question ${currentQuestion + 1} '
              'of $totalQuestions',

              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: accentTeal,
              ),
            ),

            const SizedBox(height: 28),

            if (currentQuestion == 0) ...[

              const Text(
                'What is your name?',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: darkText,
                ),
              ),

              const SizedBox(height: 25),

              TextField(
                controller: nameController,
                textAlign: TextAlign.center,

                decoration:
                    const InputDecoration(
                  labelText: 'Enter your name',
                  hintText: 'Your name',
                ),
              ),
            ]

            else ...[

              Text(
                questions[
                    currentQuestion - 1]
                ['question'],

                textAlign: TextAlign.center,

                style: const TextStyle(
                  fontSize: 26,
                  height: 1.3,
                  fontWeight: FontWeight.w800,
                  color: darkText,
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

                    final bool isSelected =
                        selectedAnswer == answer;

                    return Card(

                      color: isSelected
                          ? lightPurple
                          : Colors.white,

                      margin:
                          const EdgeInsets.only(
                        bottom: 12,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(16),

                        side: BorderSide(
                          color: isSelected
                              ? primaryPurple
                              : Colors.transparent,

                          width: 1.5,
                        ),
                      ),

                      child:
                          RadioListTile<String>(

                        title: Text(
                          answer,

                          textAlign:
                              TextAlign.center,

                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: darkText,
                          ),
                        ),

                        value: answer,

                        groupValue:
                            selectedAnswer,

                        activeColor:
                            primaryPurple,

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

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed:
                    nextQuestion,

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      currentQuestion ==
                              questions.length
                          ? accentPink
                          : primaryPurple,

                  foregroundColor:
                      Colors.white,

                  padding:
                      const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(14),
                  ),
                ),

                child: Text(
                  currentQuestion ==
                          questions.length
                      ? 'Submit Survey'
                      : 'Next',

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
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
// HOW TO USE PAGE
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

        backgroundColor: accentPink,
      ),

      body: Center(

        child: SingleChildScrollView(

          child: ConstrainedBox(

            constraints: const BoxConstraints(
              maxWidth: 900,
            ),

            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 28,
                vertical: 35,
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.center,

                children: [

                  // ==================================================
                  // WELCOME
                  // ==================================================

                  Container(
                    width: 85,
                    height: 85,

                    decoration: const BoxDecoration(
                      color: lightPink,
                      shape: BoxShape.circle,
                    ),

                    child: const Center(
                      child: Text(
                        '💡',
                        style: TextStyle(
                          fontSize: 44,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    'Welcome, $name!',

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: darkText,
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'This app helps you make thoughtful '
                    'purchasing decisions, keep track of '
                    'products you are considering, and see '
                    'how much money you can save.',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 17,
                      height: 1.55,
                      color: softText,
                    ),
                  ),

                  const SizedBox(height: 35),

                  // ==================================================
                  // SECTION 1
                  // ==================================================

                  const _InfoSection(
                    number: '1',
                    icon: '🛒',
                    title: 'Save a Product',
                    color: primaryBlue,
                    backgroundColor: lightBlue,

                    description:
                        'Paste a link to a product you are '
                        'thinking about buying. Choose how long '
                        'you would like to wait before receiving '
                        'a reminder. You will then answer a few '
                        'questions about the product to help '
                        'decide whether it is worth buying.',
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // SECTION 2
                  // ==================================================

                  const _InfoSection(
                    number: '2',
                    icon: '📋',
                    title: 'View Pending Purchases',
                    color: primaryPurple,
                    backgroundColor: lightPurple,

                    description:
                        'Scroll through your saved products to see '
                        'what you are currently considering and '
                        'when each product was added.',
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // SECTION 3
                  // ==================================================

                  const _InfoSection(
                    number: '3',
                    icon: '🧾',
                    title: 'Check Your Purchase History',
                    color: accentTeal,
                    backgroundColor: lightTeal,

                    description:
                        'View your previous purchases and see how '
                        'much you have spent over the past week '
                        'or month. The app can also help you '
                        'identify products that are similar to '
                        'things you have purchased before.',
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // SECTION 4
                  // ==================================================

                  const _InfoSection(
                    number: '4',
                    icon: '✨',
                    title: 'Use AI for Recommendations',
                    color: accentPink,
                    backgroundColor: lightPink,

                    description:
                        'The AI can explain what a product is useful '
                        'for and help you decide whether you really '
                        'need it. It can also compare the product '
                        'to things you have purchased in the past.',
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // SECTION 5
                  // ==================================================

                  const _InfoSection(
                    number: '5',
                    icon: '🎨',
                    title: 'Understand the Colors',
                    color: accentYellow,
                    backgroundColor: lightYellow,

                    description:
                        'Green = Good purchase\n'
                        'Yellow = Think carefully before buying\n'
                        'Red = Consider avoiding this purchase',
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // SECTION 6
                  // ==================================================

                  const _InfoSection(
                    number: '6',
                    icon: '🏆',
                    title: 'View Your Savings',
                    color: primaryBlue,
                    backgroundColor: lightBlue,

                    description:
                        'The savings page shows the number of '
                        'purchases you saved this month, how much '
                        'money you saved, the number of purchases '
                        'you avoided, and the number of good '
                        'purchases you made.',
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
                            builder: (context) =>
                                const HomePage(),
                          ),
                        );
                      },

                      style:
                          ElevatedButton.styleFrom(

                        backgroundColor:
                            const Color.fromARGB(255, 182, 54, 225),

                        foregroundColor:
                            Colors.white,

                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 18,
                        ),

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text(
                        'Continue',

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==================================================
// INFORMATION SECTION CARD
// ==================================================

class _InfoSection extends StatelessWidget {

  final String number;
  final String icon;
  final String title;
  final String description;
  final Color color;
  final Color backgroundColor;

  const _InfoSection({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.center,

        children: [

          // ==================================================
          // ICON
          // ==================================================

          Container(
            width: 65,
            height: 65,

            decoration: BoxDecoration(
              color: backgroundColor,
              shape: BoxShape.circle,
            ),

            child: Center(
              child: Text(
                icon,
                style: const TextStyle(
                  fontSize: 31,
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          // ==================================================
          // TITLE
          // ==================================================

          Text(
            '$number. $title',

            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: darkText,
            ),
          ),

          const SizedBox(height: 10),

          // ==================================================
          // DESCRIPTION
          // ==================================================

          Text(
            description,

            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 16,
              height: 1.55,
              color: softText,
            ),
          ),
        ],
      ),
    );
  }
}