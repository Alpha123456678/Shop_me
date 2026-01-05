import 'package:flutter/material.dart';
import 'package:shop_me/screens/upload_product_form.dart';
import 'package:shop_me/screens/bottom_bar.dart';

class MainScreen extends StatelessWidget{
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView(
      children: [
       BottomBarScreen(), UploadProductForm(),
      ],
    );
  }
}