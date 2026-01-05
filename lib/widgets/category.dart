import 'package:flutter/material.dart';
import 'package:shop_me/inner_screens/categories_feeds.dart';

class CategoryWidget extends StatefulWidget {
  final int index;

  const CategoryWidget({super.key, required this.index});

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  List<Map<String, Object>> categories = [
    {
      'categoryName': 'Phones',
      'categoryImage': 'assets/image/pexels-zeleboba-33061129.jpg',
    },
    {
      'categoryName': 'Fashion',
      'categoryImage': 'assets/image/pexels-kowalievska-1148957.jpg',
    },
    {
      'categoryName': 'Shoes',
      'categoryImage': 'assets/image/pexels-ingo-609771.jpg',
    },
    {
      'categoryName': 'Beauty',
      'categoryImage': 'assets/image/shamblen-studios-xwM61TPMlYk-unsplash.jpg',
    },
    {
      'categoryName': 'Laptops',
      'categoryImage':
          'assets/image/pexels-junior-teixeira-1064069-2047905.jpg',
    },
    {
      'categoryName': 'Furniture',
      'categoryImage':
          'assets/image/living-room-scandinavian-interior-design.jpg',
    },
    {
      'categoryName': 'Watches',
      'categoryImage': 'assets/image/pexels-tdcat-437037.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InkWell(
          onTap: () {
            Navigator.of(context).pushNamed(
              CategoriesFeedsScreen.routeName,
              arguments: '${categories[widget.index]['categoryName']}',
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(
                  categories[widget.index]['categoryImage'] as String,
                ),
                fit: BoxFit.cover,
              ),
            ),
            margin: EdgeInsets.symmetric(horizontal: 10),
            width: 150,
            height: 150,
          ),
        ),
        Positioned(
          bottom: 0,
          left: 10,
          right: 10,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            color: Theme.of(context).scaffoldBackgroundColor,
            child: Text(
              categories[widget.index]['categoryName'] as String,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).textSelectionTheme.selectionColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
