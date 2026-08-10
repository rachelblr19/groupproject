import 'package:flutter/material.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
State<ProductPage> createState() => _ProductPageState();

}


class _ProductPageState extends State<ProductPage> {

  String? selectedAnswer;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Page"),
      ),
      body: const Center(child: Text('Press the button below to add a product')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context, 
            builder: (context) {
              return AlertDialog(
                content: SingleChildScrollView(
                child: Column(children: [
                  const TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter product link',
                    ),
                  ), 
                  const Text('Question 1'),
                  const Text('Question 2'),
                ],),
                ),
                actions: [
                  ElevatedButton(
                  onPressed: () {

                  },
                  child: const Text('Add'),
                ),
                ]
              );

            },


          );

        },
        child: Icon(Icons.add),
      ),
    );
  }
}
