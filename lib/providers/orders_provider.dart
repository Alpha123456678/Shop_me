
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:shop_me/models/orders_attr.dart';

class OrdersProvider with ChangeNotifier {
  final List<OrdersAttr> _orders = [];
  List<OrdersAttr> get getOrders {
    return [..._orders];
  }

  Future<void> fetchOrders() async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    User? user = auth.currentUser;
    var uid = user?.uid;
    print('the user Id is equal to $uid');
    try {
      await FirebaseFirestore.instance
          .collection('order')
          .where('userId', isEqualTo: uid)
          .get()
          .then((QuerySnapshot ordersSnapshot) {
        _orders.clear();
        for (var element in ordersSnapshot.docs) {
          // print('element.get(productBrand), ${element.get('productBrand')}');
          _orders.insert(
              0,
              OrdersAttr(
                orderId: element.get('orderId'),
                productId: element.get('productId'),
                userId: element.get('userId'),
                price: element.get('price').toString(),
                quantity: element.get('quantity').toString(),
                imageUrl: element.get('imageUrl'),
                title: element.get('title'),
                orderDate: element.get('orderDate'),
              ));
        }
      });
    } catch (error) {
      print('Printing error wwhile fetching order $error');
    }
    notifyListeners();
  }
}
