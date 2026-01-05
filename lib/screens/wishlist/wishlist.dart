import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_me/const/my_icons.dart';
import 'package:shop_me/providers/favs_provider.dart';
import 'package:shop_me/services/global_method.dart';
import 'package:shop_me/screens/wishlist/whislist_empty.dart';
import 'package:shop_me/screens/wishlist/wishlist_full.dart';

class WishlistScreen extends StatelessWidget {
  static String routeName = '/wishlist';

  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalMethod globalMethods = GlobalMethod();
    final favsProvider = Provider.of<FavsProvider>(context);
    return favsProvider.getFavsItems.isEmpty
        ? Scaffold(body: WishlistEmpty())
        : Scaffold(
          appBar: AppBar(
              title: Text('Wishlist (${favsProvider.getFavsItems.length})'),
              actions: [
                IconButton(
                  onPressed: () {
                    globalMethods.showDialogg(
                      'Clear Wishlist!',
                      'Your wishlist will be cleared!',
                      () => favsProvider.clearFavs(),context,
                    );
                    // cartProvider.clearCart();
                  },
                  icon: Icon(MyIcons.trash),
                ),
              ],
          ),
            body: ListView.builder(
              itemBuilder: (BuildContext ctx, int index) {
              return ChangeNotifierProvider.value(
                value: favsProvider.getFavsItems.values.toList()[index],
                child: WishlistFull(
                  productId: favsProvider.getFavsItems.keys.toList()[index],
                ));
            }, itemCount: favsProvider.getFavsItems.length,
            ),
          );
  }
}

  