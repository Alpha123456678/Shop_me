import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_me/const/my_icons.dart';
import 'package:shop_me/providers/cart_provider.dart';
import 'package:shop_me/services/global_method.dart';
import 'package:shop_me/services/payment.dart';
import 'package:shop_me/screens/cart/cart_empty.dart';
import 'package:shop_me/screens/cart/cart_full.dart';
import 'package:shop_me/const/colors.dart';
import 'package:uuid/uuid.dart';

class CartScreen extends StatefulWidget {
  static String routeName = '/cart';

  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    StripeService.init();
  }

  var response;

  Future<void> payWithCard({
    required BuildContext context,
    required int amount,
  }) async {
    // Show AwesomeDialog as a loading indicator
    final loadingDialog = AwesomeDialog(
      context: context,
      dialogType: DialogType.noHeader,
      animType: AnimType.scale,
      dismissOnTouchOutside: false,
      dismissOnBackKeyPress: false,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Please wait...',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );

    loadingDialog.show();

    try {
      // Simulate Stripe payment response (replace with your own)
      final response = await StripeService.payWithNewCard(
        currency: 'USD',
        amount: amount.toString(),
      );

      loadingDialog.dismiss();

      AwesomeDialog(
        context: context,
        dialogType: response.success ? DialogType.success : DialogType.error,
        animType: AnimType.bottomSlide,
        title: response.success ? 'Payment Successful' : 'Payment Failed',
        desc: response.message,
        btnOkOnPress: () {},
      ).show();
    } catch (e) {
      loadingDialog.dismiss();
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.bottomSlide,
        title: 'Error',
        desc: 'Payment failed. Please try again.\n\n$e',
        btnOkOnPress: () {},
      ).show();
    }
  }
    GlobalMethod globalMethods = GlobalMethod();
  @override
  Widget build(BuildContext context) {

    final cartProvider = Provider.of<CartProvider>(context);

    return cartProvider.getCartItems.isEmpty
        ? Scaffold(body: CartEmpty())
        : Scaffold(
            bottomSheet: checkoutSection(context, cartProvider.totalAmount),
            appBar: AppBar(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              title: Text('Cart (${cartProvider.getCartItems.length})'),
              actions: [
                IconButton(
                  onPressed: () {
                    globalMethods.showDialogg(
                      'Clear Cart!',
                      'Your cart will be cleared!',
                      () => cartProvider.clearCart(),
                      context,
                    );
                    // cartProvider.clearCart();
                  },
                  icon: Icon(MyIcons.trash),
                ),
              ],
            ),
            body: Container(
              margin: EdgeInsets.only(bottom: 60),
              child: ListView.builder(
                itemCount: cartProvider.getCartItems.length,
                itemBuilder: (BuildContext ctx, int index) {
                  return ChangeNotifierProvider.value(
                    value: cartProvider.getCartItems.values.toList()[index],
                    child: CartFull(
                      // id: cartProvider.getCartItems.values.toList()[index].id,
                      productId: cartProvider.getCartItems.keys.toList()[index],
                      // title: cartProvider.getCartItems.values
                      //     .toList()[index]
                      //     .title,
                      // quantity: cartProvider.getCartItems.values
                      //     .toList()[index]
                      //     .quantity,
                      // price: cartProvider.getCartItems.values
                      //     .toList()[index]
                      //     .price,
                      // imageUrl: cartProvider.getCartItems.values
                      //     .toList()[index]
                      //     .imageUrl,
                    ),
                  );
                },
              ),
            ),
          );
  }

  Widget checkoutSection(BuildContext ctx, double subTotal) {
   final cartProvider = Provider.of<CartProvider>(context);
    var uuid = Uuid();
    final FirebaseAuth auth = FirebaseAuth.instance;
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    colors: [
                      ColorsConsts.gradiendLStart,
                      ColorsConsts.gradiendLEnd,
                    ],
                    stops: [0.0, 0.7],
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: () async {
                        await payWithCard(amount: subTotal.toInt(), context: context);
                       if(response.success == true){ 
                        User? user = auth.currentUser;
                        final uid = user?.uid;
                        cartProvider.getCartItems
                            .forEach((key, orderValue) async {
                          final orderId = uuid.v4();
                          try {
                            await FirebaseFirestore.instance
                                .collection('order')
                                .doc(orderId)
                                .set({
                              'orderId': orderId,
                              'userId': uid,
                              'productId': orderValue.productId,
                              'title': orderValue.title,
                              'price': orderValue.price * orderValue.quantity,
                              'imageUrl': orderValue.imageUrl,
                              'quantity': orderValue.quantity,
                              'orderDate': Timestamp.now(),
                            });
                          } catch (err) {
                            print('error occured $err');
                          }
                        });
                    }else{
                      globalMethods.authErrorHandle(
                              'Please enter your true information', context);
                    }
                    },

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Checkout',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(
                            ctx,
                          ).textSelectionTheme.selectionColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Spacer(),
            Text(
              'Total: ',
              style: TextStyle(
                color: Theme.of(ctx).textSelectionTheme.selectionColor,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'US ${subTotal.toStringAsFixed(3)}',
              style: TextStyle(
                color: Colors.blue,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
