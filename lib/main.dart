import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shop_me/inner_screens/brands_navigatin_rail.dart';
import 'package:shop_me/inner_screens/categories_feeds.dart';
import 'package:shop_me/inner_screens/product_details.dart';
import 'package:shop_me/providers/cart_provider.dart';
import 'package:shop_me/providers/dark_theme_providers.dart';
import 'package:shop_me/providers/favs_provider.dart';
import 'package:shop_me/providers/products.dart';
import 'package:shop_me/const/theme_data.dart';
import 'package:provider/provider.dart';
import 'package:shop_me/screens/auth/forget_password.dart';
import 'package:shop_me/screens/auth/login.dart';
import 'package:shop_me/screens/auth/sign_up.dart';
import 'package:shop_me/screens/bottom_bar.dart';
import 'package:shop_me/screens/cart/cart.dart';
import 'package:shop_me/screens/feeds.dart';
import 'package:shop_me/screens/orders/order.dart';
import 'package:shop_me/screens/user_state.dart';
import 'package:shop_me/screens/wishlist/wishlist.dart';
import 'package:shop_me/firebase_options.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  DarkThemeProvider themeChangeProvider = DarkThemeProvider();

  void getCurrentAppTheme() async {
    themeChangeProvider.darkTheme = await themeChangeProvider
        .darkThemePreferences
        .getTheme();
  }

  @override
  void initState() {
    getCurrentAppTheme();
    super.initState();
  }

 final Future<FirebaseApp> _initialization = Firebase.initializeApp();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initialization,
      builder: (context, asyncSnapshot) {
        if(asyncSnapshot.connectionState == ConnectionState.waiting){
          return MaterialApp(
            home: Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        } else if (asyncSnapshot.hasError){
          return MaterialApp(
            home: Scaffold(
              body: Center(
                child: Text("An error occurred"),
              ),
            ),
          );
        }
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) {
                return themeChangeProvider;
              },
            ),
            ChangeNotifierProvider(create: (_) => Products()),
            ChangeNotifierProvider(create: (_) => CartProvider()),
            ChangeNotifierProvider(create: (_) => FavsProvider()),
          ],
          child: Consumer<DarkThemeProvider>(
            builder: (context, themeData, child) {
              return MaterialApp(
                title: 'Flutter Demo',
                theme: Styles.themeData(themeChangeProvider.darkTheme, context),
                home: UserState(),
                routes: {
                  FeedsScreen.routeName: (ctx) => FeedsScreen(),
                  CartScreen.routeName: (ctx) => CartScreen(),
                  WishlistScreen.routeName: (ctx) => WishlistScreen(),
                  ProductDetails.routeName: (ctx) => ProductDetails(),
                  CategoriesFeedsScreen.routeName: (ctx) => CategoriesFeedsScreen(),
                  BrandNavigationRailScreen.routeName: (ctx) =>
                      BrandNavigationRailScreen(),
                  LoginScreen.routeName: (ctx) => LoginScreen(),
                  SignUpScreen.routeName: (ctx) => SignUpScreen(),
                  BottomBarScreen.routeName: (ctx) => BottomBarScreen(),
                  ForgetPassword.routeName: (ctx) => ForgetPassword(),
                  OrderScreen.routeName: (ctx) => OrderScreen(),
                },
              );
            },
          ),
        );
      }
    );
  }
}
