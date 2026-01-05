import 'package:shop_me/const/my_icons.dart';
import 'package:shop_me/screens/home.dart';
import 'package:shop_me/screens/feeds.dart';

import 'package:shop_me/screens/cart/cart.dart';
import 'package:shop_me/screens/search.dart';
import 'package:shop_me/screens/user_info.dart';
import 'package:flutter/material.dart';

class BottomBarScreen extends StatefulWidget {
  static const routeName = '/BottomBarScreen';

  const BottomBarScreen({super.key});
  @override
  _BottomBarScreenState createState() => _BottomBarScreenState();
}

class _BottomBarScreenState extends State<BottomBarScreen> {
  List? _pages;

  // var _pages;
  int _selectedIndex = 1;

  @override
  void initState() {
    _pages = [
      HomeScreen(),
      FeedsScreen(),
      SearchScreen(),
      CartScreen(),
      UserInfo(),
    ];
    // _pages = [
    //   {'page': HomeScreen(), 'title': 'Home Screen'},
    //   {'page': FeedsScreen(), 'title': 'Feeds screen'},
    //   {'page': SearchScreen(), 'title': 'Search Screen'},
    //   {'page': CartScreen(), 'title': 'CartScreen'},
    //   {'page': UserScreen(), 'title': 'UserScreen'}
    // ];
    super.initState();
  }

  void _selectedPage(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages![_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectedPage,
        backgroundColor: Theme.of(context).primaryColor,
        unselectedItemColor:
            Theme.of(context).textSelectionTheme.selectionColor ?? Colors.purple,
        selectedItemColor: Colors.purple,
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(MyIcons.home),
            tooltip: 'Home',
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(MyIcons.rss),
            tooltip: 'Feeds',
            label: 'Feeds',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, color: Colors.transparent),
            tooltip: 'Search',
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(MyIcons.bag),
            tooltip: 'Cart',
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(MyIcons.user),
            tooltip: 'User',
            label: 'User',
          ),
        ],
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        tooltip: 'Search',
        elevation: 5,
        child: (Icon(MyIcons.search)),
        onPressed: () {
          setState(() {
            _selectedIndex = 2;
          });
        },
      ),
    );
  }
}
