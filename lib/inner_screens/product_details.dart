import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_me/const/colors.dart';
import 'package:shop_me/const/my_icons.dart';
import 'package:shop_me/providers/cart_provider.dart';
import 'package:shop_me/providers/dark_theme_providers.dart';
import 'package:shop_me/providers/favs_provider.dart';
import 'package:shop_me/providers/products.dart';
import 'package:shop_me/screens/cart/cart.dart';
import 'package:shop_me/screens/wishlist/wishlist.dart';
import 'package:shop_me/widgets/feed_products.dart';

class ProductDetails extends StatefulWidget {
  static const routeName = '/product-details';

  const ProductDetails({super.key});
  @override
  _ProductDetailsState createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  GlobalKey previewContainer = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final productsData = Provider.of<Products>(context, listen: false);
    final productId = ModalRoute.of(context)!.settings.arguments.toString();
    final cartProvider = Provider.of<CartProvider>(context);

    final favsProvider = Provider.of<FavsProvider>(context);
    print('productId $productId');
    final prodAttr = productsData.findById(productId);
    final productsList = productsData.products;
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Container(
            foregroundDecoration: BoxDecoration(color: Colors.black12),
            height: MediaQuery.of(context).size.height * 0.45,
            width: double.infinity,
            child: Image.network(prodAttr.imageUrl, fit: BoxFit.contain),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.only(top: 16, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: 250),
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          splashColor: Colors.purple.shade200,
                          borderRadius: BorderRadius.circular(30),
                          onTap: () {},
                          child: Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(
                              Icons.save,
                              size: 23,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          splashColor: Colors.purple.shade200,
                          borderRadius: BorderRadius.circular(30),
                          onTap: () {},
                          child: Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(
                              Icons.share,
                              size: 23,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.9,
                              child: Text(
                                prodAttr.title,
                                maxLines: 2,
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'US \$ ${prodAttr.price}',
                              style: TextStyle(
                                color:
                                    Provider.of<DarkThemeProvider>(
                                      context,
                                    ).darkTheme
                                    ? Theme.of(context).disabledColor
                                    : ColorsConsts.subtitle,
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 3),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Divider(
                          thickness: 1,
                          color: Colors.grey,
                          height: 1,
                        ),
                      ),
                      SizedBox(height: 5),
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          prodAttr.description,
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w600,
                            color:
                                Provider.of<DarkThemeProvider>(
                                  context,
                                ).darkTheme
                                ? Theme.of(context).disabledColor
                                : ColorsConsts.subtitle,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Divider(
                          thickness: 1,
                          color: Colors.grey,
                          height: 1,
                        ),
                      ),
                      _details(
                        themeState: Provider.of<DarkThemeProvider>(
                          context,
                        ).darkTheme,
                        title: 'Brand:',
                        info: prodAttr.brand,
                      ),
                      _details(
                        themeState: Provider.of<DarkThemeProvider>(
                          context,
                        ).darkTheme,
                        title: 'Quantity: ',
                        info: prodAttr.quantity.toString(),
                      ),
                      _details(
                        themeState: Provider.of<DarkThemeProvider>(
                          context,
                        ).darkTheme,
                        title: 'Category: ',
                        info: prodAttr.productCategoryName,
                      ),
                      _details(
                        themeState: Provider.of<DarkThemeProvider>(
                          context,
                        ).darkTheme,
                        title: 'Popularity: ',
                        info: prodAttr.isPopular ? 'Popular' : 'No',
                      ),
                      SizedBox(height: 15),
                      Divider(thickness: 1, color: Colors.grey, height: 1),
                      Container(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 10),
                            Padding(
                              padding: EdgeInsets.all(8),
                              child: Text(
                                'No reviews yet',
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).textSelectionTheme.selectionColor,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(2),
                              child: Text(
                                'Be the first review!',
                                style: TextStyle(
                                  color:
                                      Provider.of<DarkThemeProvider>(
                                        context,
                                      ).darkTheme
                                      ? Theme.of(context).disabledColor
                                      : ColorsConsts.subtitle,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            SizedBox(height: 70),
                            Divider(
                              thickness: 1,
                              color: Colors.grey,
                              height: 1,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  width: double.infinity,
                  child: Text(
                    'Suggested products',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
                  ),
                ),
                Container(
                  height: 340,
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 30),
                  child: ListView.builder(
                    itemCount: productsList.length < 10 ? productsList.length : 10,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (BuildContext ctx, int index) {
                      return ChangeNotifierProvider.value(
                        value: productsList[index],
                        child: FeedProducts(),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              title: Text(
                'DETAIL',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
              ),
              actions: <Widget>[
                Consumer<FavsProvider>(
                  builder:(_, favs, child) => badges.Badge(
                    badgeStyle: badges.BadgeStyle(
                      badgeColor: ColorsConsts.cartBadgeColor,
                    ),
                    badgeAnimation: badges.BadgeAnimation.slide(
                      animationDuration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    position: badges.BadgePosition.topEnd(top: 5, end: 7),
                    badgeContent: Text(favs.getFavsItems.length.toString(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        )),
                    child: IconButton(
                      icon: Icon(MyIcons.wishlist, color: ColorsConsts.favColor),
                      onPressed: () {
                        Navigator.of(context).pushNamed(WishlistScreen.routeName);
                      },
                    ),
                  ),
                ),
                Consumer<CartProvider>(
                  builder:(_, cart, child) => badges.Badge(
                    badgeStyle: badges.BadgeStyle(
                      badgeColor: ColorsConsts.cartBadgeColor,
                    ),
                    badgeAnimation: badges.BadgeAnimation.slide(
                      animationDuration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                    position: badges.BadgePosition.topEnd(top: 5, end: 7),
                    badgeContent: Text(cart.getCartItems.length.toString(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        )),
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
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(side: BorderSide.none),
                      ),
                      onPressed:
                          cartProvider.getCartItems.containsKey(productId)
                          ? () {}
                          : () {
                              cartProvider.addProductToCart(
                                productId,
                                prodAttr.price,
                                prodAttr.title,
                                prodAttr.imageUrl,
                              );
                            },
                      child: Text(
                        cartProvider.getCartItems.containsKey(productId)
                            ? 'In Cart'
                            : 'Add to Cart'.toUpperCase(),
                        style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(side: BorderSide.none),
                        backgroundColor: Theme.of(
                          context,
                        ).scaffoldBackgroundColor,
                      ),
                      onPressed: () {},
                      child: Row(
                        children: [
                          Text(
                            'Buy now'.toUpperCase(),
                            style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(
                                context,
                              ).textSelectionTheme.selectionColor,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.payment,
                            color: Colors.green.shade700,
                            size: 19,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Provider.of<DarkThemeProvider>(context).darkTheme
                        ? Theme.of(context).disabledColor
                        : ColorsConsts.subtitle,
                    height: 50,
                    child: InkWell(
                      splashColor: ColorsConsts.favColor,
                      onTap: () {
                        favsProvider.addAndRemoveFromFav(
                          productId,
                          prodAttr.price,
                          prodAttr.title,
                          prodAttr.imageUrl,
                          
                        );
                      },
                      child: Center(
                        child: Icon(
                          favsProvider.getFavsItems.containsKey(productId)
                              ? Icons.favorite
                              : MyIcons.wishlist,
                          color:
                              favsProvider.getFavsItems.containsKey(productId)
                              ? Colors.red
                              : ColorsConsts.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _details({
    required bool themeState,
    required String title,
    required String info,
  }) {
    return Padding(
      padding: EdgeInsets.only(top: 15, right: 16, left: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).textSelectionTheme.selectionColor,
            ),
          ),
          Text(
            info,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: themeState
                  ? Theme.of(context).disabledColor
                  : ColorsConsts.title,
            ),
          ),
        ],
      ),
    );
  }
}
