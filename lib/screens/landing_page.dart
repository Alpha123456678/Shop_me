import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'
    show FirebaseAuth, GoogleAuthProvider;
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shop_me/const/my_icons.dart';
import 'package:shop_me/screens/auth/login.dart';
import 'package:shop_me/services/global_method.dart';
import 'package:shop_me/widgets/button.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  _LandingPageState createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  List<String> images = [
    'https://media.istockphoto.com/photos/man-at-the-shopping-picture-id868718238?k=6&m=868718238&s=612x612&w=0&h=ZUPCx8Us3fGhnSOlecWIZ68y3H4rCiTnANtnjHk0bvo=',
    'https://thumbor.forbes.com/thumbor/fit-in/1200x0/filters%3Aformat%28jpg%29/https%3A%2F%2Fspecials-images.forbesimg.com%2Fdam%2Fimageserve%2F1138257321%2F0x0.jpg%3Ffit%3Dscale',
    'https://e-shopy.org/wp-content/uploads/2020/08/shop.jpeg',
    'https://e-shopy.org/wp-content/uploads/2020/08/shop.jpeg',
  ];
  final _auth = FirebaseAuth.instance;
  final GlobalMethod _globalMethod = GlobalMethod();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    images.shuffle();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 20),
    );
    _animation =
        CurvedAnimation(parent: _animationController, curve: Curves.linear)
          ..addStatusListener((animationStatus) {
            if (animationStatus == AnimationStatus.completed) {
              _animationController.reset();
              _animationController.forward();
            }
          });

    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _googleSignIn() async {
  final GoogleSignIn googleSignIn = GoogleSignIn(
    scopes: <String>['email'],
  );

  final googleAccount = await googleSignIn.signIn();


  if (googleAccount != null) {
    // Updated type: use final var
    final googleAuth = await googleAccount.auth;

    // googleAuth has accessToken and idToken fields
    if (googleAuth.accessToken != null && googleAuth.idToken != null) {
      try {
        var date = DateTime.now().toString();
    var dateparse = DateTime.parse(date);
    var formattedDate = "${dateparse.day}-${dateparse.month}-${dateparse.year}";
       final authResult = await _auth.signInWithCredential(
          GoogleAuthProvider.credential(
            idToken: googleAuth.idToken,
            accessToken: googleAuth.accessToken,

          ),
        );
        await FirebaseFirestore.instance.collection('users').doc(authResult.user!.uid).set({
          'id': authResult.user!.uid,
          'name': authResult.user!.displayName,
          'email': authResult.user!.email,
          'phoneNumber': authResult.user!.phoneNumber ?? '',
          'imageUrl': '',
          'createdAt': Timestamp.now(),
          'joinedAt': formattedDate,
        });
      } catch (error) {
        _globalMethod.authErrorHandle(error.toString(), context);
      }
    }
  }
}
void _logingAnonymosly() async {
    
      setState(() {
        _isLoading = true;
      });
      
      try {
        await _auth.signInAnonymously();
      } catch (error) {
        _globalMethod.authErrorHandle(error.toString(), context);
        print('error occured $error');
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
}
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;

              final totalWidth = width * images.length;

              final offset = -_animation.value * totalWidth;

              return Stack(
                children: [
                  Transform.translate(
                    offset: Offset(offset, 0),
                    child: Row(
                      children: images.map((url) {
                        return SizedBox(
                          width: width,
                          height: constraints.maxHeight,
                          child: CachedNetworkImage(
                            imageUrl: url,
                            fit: BoxFit.cover,
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  Transform.translate(
                    offset: Offset(offset + totalWidth, 0),
                    child: Row(
                      children: images.map((url) {
                        return SizedBox(
                          width: width,
                          height: constraints.maxHeight,
                          child: CachedNetworkImage(
                            imageUrl: url,
                            fit: BoxFit.cover,
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              );
            },
          ),

          Positioned.fill(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Welcome',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      'Welcome to the biggest online store',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                children: [
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: Icon(MyIcons.user, size: 18),
                      label: Text(
                        'Login',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 17,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, LoginScreen.routeName);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: Icon(MyIcons.userplus, size: 18),
                      label: Text(
                        'Sign up',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 17,
                        ),
                      ),
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink.shade400,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                ],
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Divider(color: Colors.white, thickness: 2),
                    ),
                  ),
                  Text(
                    'Or continue with',
                    style: TextStyle(color: Colors.white),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Divider(color: Colors.white, thickness: 2),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _isLoading ? CircularProgressIndicator(): CustomOutlinedButton(
                    text: 'Google +',
                    color: Colors.red,
                    onPressed: _googleSignIn,
                  ),
                  const SizedBox(height: 12),
                  CustomOutlinedButton(
                    text: 'Sign in as a guest',
                    color: Colors.deepPurple,
                    onPressed: () {
                      _logingAnonymosly();
                      // Navigator.pushNamed(context, '/SignUpScreen');
                    },
                  ),
                ],
              ),
              SizedBox(height: 40),
            ],
          ),
        ],
      ),
    );
  }
}
    