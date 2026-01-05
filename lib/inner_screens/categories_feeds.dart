import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:shop_me/const/my_icons.dart';
import 'package:shop_me/providers/products.dart';
import 'package:shop_me/widgets/feed_products.dart';

class CategoriesFeedsScreen extends StatelessWidget {
  static String routeName = '/feeds';

  const CategoriesFeedsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProviders = Provider.of<Products>(context, listen: false);
    final categoryName = ModalRoute.of(context)!.settings.arguments as String;
    final productsList = productProviders.findByCategory(categoryName);

    return Scaffold(
      body: productsList.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(MyIcons.database, size: 80),
                  SizedBox(height: 40),
                  Text(
                    'No products related to this category',
                    // textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                ],
              ),
            )
          : StaggeredGridView.countBuilder(
              crossAxisCount: 6,
              itemCount: 8,
              itemBuilder: (BuildContext context, int index) =>
                  ChangeNotifierProvider.value(
                    value: productsList[index],
                    child: ChangeNotifierProvider.value(
                      value: productsList[index],
                      child: FeedProducts(),
                    ),
                  ),
              staggeredTileBuilder: (int index) =>
                  StaggeredTile.count(3, index.isEven ? 4 : 5),
              mainAxisSpacing: 8.0,
              crossAxisSpacing: 6.0,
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
