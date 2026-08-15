import 'productpage.dart';

class ProductData {
  List<Product> products = [];
  List<Product> purchasedProducts = [];
  List<Product> skippedProducts = [];

  double savingsGoal = 500;
}

final productData = ProductData();