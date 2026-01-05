import 'package:another_carousel_pro/another_carousel_pro.dart';
import 'package:backdrop/backdrop.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper_plus/flutter_swiper_plus.dart';
import 'package:provider/provider.dart';
import 'package:shop_me/const/colors.dart';
import 'package:shop_me/inner_screens/brands_navigatin_rail.dart';
import 'package:shop_me/providers/products.dart';
import 'package:shop_me/screens/feeds.dart';
import 'package:shop_me/widgets/backlayer.dart';
import 'package:shop_me/widgets/category.dart';
import 'package:shop_me/widgets/popular_products.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List _carouselIcons = [
    'assets/image/carousel1.png',
    'assets/image/carousel2.jpeg',
    'assets/image/carousel3.jpg',
    'assets/image/carousel4.png',
  ];

  final List _brandImages = [
    'assets/image/addidas.jpg',
    'assets/image/apple.jpg',
    'assets/image/Dell.jpg',
    'assets/image/h&m.jpg',
    'assets/image/Huawei.jpg',
    'assets/image/nike.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    final productsData = Provider.of<Products>(context);
    productsData.FetchProducts();

    final popularItems = productsData.popularProducts;
    print('popularItems length is ${popularItems.length}');
    
    return BackdropScaffold(
      frontLayerBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
      headerHeight: MediaQuery.of(context).size.height * 0.25,
      appBar: BackdropAppBar(
        title: Text('Home'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ColorsConsts.starterColor, ColorsConsts.endColor],
            ),
          ),
        ),
        actions: <Widget>[
          IconButton(
            iconSize: 10,
            padding: const EdgeInsets.all(10),
            icon: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 13,
                backgroundImage: NetworkImage(
                  'https://cdn1.vectorstock.com/i/thumb-large/62/60/default-avatar-photo-placeholder-profile-image-vector-21666260.jpg',
                ),
              ),
            ),
            onPressed: () {},
          ),
        ],
      ),
      backLayer: BackLayerMenu(),
      frontLayer: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 190.0,
              width: double.infinity,
              child: AnotherCarousel(
                boxFit: BoxFit.fill,
                autoplay: true,
                animationCurve: Curves.fastOutSlowIn,
                animationDuration: Duration(milliseconds: 1000),
                dotSize: 5.0,
                dotIncreasedColor: Colors.purple,
                dotBgColor: Color.fromRGBO(255, 255, 255, 0.2),
                dotPosition: DotPosition.bottomCenter,
                showIndicator: true,
                indicatorBgPadding: 5.0,
                images: [
                  ExactAssetImage(_carouselIcons[0]),
                  ExactAssetImage(_carouselIcons[1]),
                  ExactAssetImage(_carouselIcons[2]),
                  ExactAssetImage(_carouselIcons[3]),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Categories',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),
            SizedBox(
              height: 180,
              width: double.infinity,
              child: ListView.builder(
                itemCount: 7,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  return CategoryWidget(index: index);
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'Popular Brands',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      'View all...',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 210,
              width: MediaQuery.of(context).size.width * 0.95,
              child: Swiper(
                itemCount: _brandImages.length,
                autoplay: true,
                viewportFraction: 0.8,
                scale: 0.9,
                onTap: (index) {
                  Navigator.of(context).pushNamed(
                    BrandNavigationRailScreen.routeName,
                    arguments: index,
                  );
                },
                itemBuilder: (BuildContext ctx, int index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      color: Colors.blueGrey,
                      child: Image.asset(_brandImages[index], fit: BoxFit.fill),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'Popular Products',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of( context).pushNamed(FeedsScreen.routeName, arguments: 'popular');
                    },
                    child: Text(
                      'View all...',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              height: 285,
              margin: EdgeInsets.symmetric(horizontal: 3),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: popularItems.length,
                itemBuilder: (BuildContext ctx, int index) {
                  return ChangeNotifierProvider.value(
                    value: popularItems[index],
                    child: PopularProducts(
                      // imageUrl: popularItems[index].imageUrl,
                      // description: popularItems[index].description,
                      // price: popularItems[index].price,
                      // title: popularItems[index].title,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
