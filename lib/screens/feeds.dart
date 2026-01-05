import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:shop_me/const/colors.dart';
import 'package:shop_me/const/my_icons.dart';
import 'package:shop_me/providers/cart_provider.dart';
import 'package:shop_me/providers/favs_provider.dart';
import 'package:shop_me/providers/products.dart';
import 'package:shop_me/screens/cart/cart.dart';
import 'package:shop_me/screens/wishlist/wishlist.dart';
import 'package:shop_me/widgets/feed_products.dart';
import 'package:shop_me/models/product.dart';

class FeedsScreen extends StatefulWidget {
  static String routeName = '/feeds';

  const FeedsScreen({super.key});

  @override
  State<FeedsScreen> createState() => _FeedsScreenState();
}

class _FeedsScreenState extends State<FeedsScreen> {
  Future<void> _getProductsOnRefresh() async {
    await Provider.of<Products>(context, listen: false).FetchProducts();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final popular = ModalRoute.of(context)!.settings.arguments.toString();
    final productProviders = Provider.of<Products>(context);
    
    List<Product> productsList = productProviders.products;
    if (popular == 'popular') {
      productsList = productProviders.popularProducts;
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorsConsts.cartColor,
        title: Text('Feeds'),
        actions: [
          Consumer<FavsProvider>(
            builder: (_, favs, child) => badges.Badge(
              badgeStyle: badges.BadgeStyle(
                badgeColor: ColorsConsts.cartBadgeColor,
              ),
              badgeAnimation: badges.BadgeAnimation.slide(
                animationDuration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              ),
              position: badges.BadgePosition.topEnd(top: 5, end: 7),
              badgeContent: Text(
                favs.getFavsItems.length.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: IconButton(
                icon: Icon(MyIcons.wishlist, color: ColorsConsts.favColor),
                onPressed: () {
                  Navigator.of(context).pushNamed(WishlistScreen.routeName);
                },
              ),
            ),
          ),
          Consumer<CartProvider>(
            builder: (_, cart, child) => badges.Badge(
              badgeStyle: badges.BadgeStyle(
                badgeColor: ColorsConsts.cartBadgeColor,
              ),
              badgeAnimation: badges.BadgeAnimation.slide(
                animationDuration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              ),
              position: badges.BadgePosition.topEnd(top: 5, end: 7),
              badgeContent: Text(
                cart.getCartItems.length.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: IconButton(
                icon: Icon(MyIcons.cart, color: ColorsConsts.cartColor),
                onPressed: () {
                  Navigator.of(context).pushNamed(CartScreen.routeName);
                },
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _getProductsOnRefresh,
        child: StaggeredGridView.countBuilder(
          crossAxisCount: 6,
          itemCount: productsList.length,
          itemBuilder: (BuildContext context, int index) =>
              ChangeNotifierProvider.value(
                value: productsList[index],
                child: FeedProducts(),
              ),
          staggeredTileBuilder: (int index) =>
              StaggeredTile.count(3, index.isEven ? 4 : 5),
          mainAxisSpacing: 8.0,
          crossAxisSpacing: 6.0,
        ),
      ),
      // GridView.count(
      //   crossAxisCount: 2,
      //   childAspectRatio: 240/290,
      //   crossAxisSpacing: 8,
      //   mainAxisSpacing: 8,
      //   children: List.generate(100, (index) {
      //     return FeedProducts();
      //   }),
      // ),
    );
  }
}
