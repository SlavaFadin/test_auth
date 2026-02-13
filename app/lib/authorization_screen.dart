import 'dart:ui';
import 'package:flutter/material.dart';

class AuthorizationScreen extends StatefulWidget {
  const AuthorizationScreen({super.key});

  @override
  State<AuthorizationScreen> createState() => AuthorizationScreenState();
}

class AuthorizationScreenState extends State<AuthorizationScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _textLoginController = TextEditingController();
  final TextEditingController _textPasswordController = TextEditingController();
  final FocusNode _focusLoginNode = FocusNode();
  final FocusNode _focusPasswordNode = FocusNode();
  bool _passworVisible = false;
  bool _loading = false;
  bool _isVisible = false;

  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  final List<String> _backgroundImages = [
    'assets/backgrountAuth/phone_f.jpg',
    'assets/backgrountAuth/phone_fo.png',
    'assets/backgrountAuth/phone_s.jpg',
    'assets/backgrountAuth/phone_t.jpg',
    'assets/backgrountAuth/phone_fi.jpg',
    'assets/backgrountAuth/phone_se.png',
  ];
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 1500),
            transitionBuilder: (Widget child, Animation<double> animation){
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: child,
                ),
              );
            },
            child: Container(
              key: ValueKey<int>(_currentImageIndex),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(_backgroundImages[_currentImageIndex]),
                  fit: BoxFit.cover,
                )
              ),
            ),
          ),
          GestureDetector(
            onTap: (){
              FocusScope.of(context).unfocus();
            },
            child: Center(
              child: Container(
                width: 370,
                padding: const EdgeInsets.all(2.1),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                      color: Colors.white.withOpacity(0.35),
                      width: 2
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 25,
                        spreadRadius: 3,
                        offset: const Offset(0, 8)
                    ),
                    BoxShadow(
                        color: Colors.white.withOpacity(0.05),
                        blurRadius: 5,
                        spreadRadius: -3,
                        offset: const Offset(0, -3)
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(25),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                    child: Padding(
                      padding: const EdgeInsetsGeometry.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          TweenAnimationBuilder(
                            tween: Tween(begin: 50.0, end: 0.0),
                            duration: Duration(milliseconds: 900),
                            curve: Curves.easeOut,
                            child: Text(
                              'АВТОРИЗАЦИЯ',
                              style: TextStyle(
                                fontSize: 35,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.0,
                                shadows: [
                                  Shadow(
                                      color: Colors.black26,
                                      blurRadius: 4,
                                      offset: Offset(1, 1)
                                  )
                                ],
                              ),
                            ),
                            builder: (context, double offset, child) {
                              return Transform.translate(
                                offset: Offset(0, offset),
                                child: Opacity(
                                  opacity: _isVisible ? 1.0 - (offset / 100) : 0.0,
                                  child: child,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 2),

                          TweenAnimationBuilder(
                            tween: Tween(begin: 50.0, end: 0.0),
                            duration: Duration(milliseconds: 900),
                            curve: Curves.easeOut,
                            child: Text(
                              'войдите в систему',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.90),
                                shadows: [
                                  Shadow(
                                    color: Colors.black26,
                                    blurRadius: 3,
                                    offset: Offset(1, 1),
                                  ),
                                ],
                              ),
                            ),
                            builder: (context, double offset, child) {
                              return Transform.translate(
                                offset: Offset(0, offset),
                                child: Opacity(
                                  opacity: _isVisible ? 1.0 - (offset / 100) : 0.0,
                                  child: child,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 30,),

                          TweenAnimationBuilder(
                            tween: Tween(begin: 50.0, end: 0.0),
                            duration: Duration(milliseconds: 900),
                            curve: Curves.easeOut,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(12),
                                color: Colors.white.withOpacity(0.07),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.12),
                                  width: 0.8,
                                ),
                              ),
                              child: TextField(
                                controller: _textLoginController,
                                focusNode: _focusLoginNode,
                                maxLength: 30,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  labelText: 'ЛОГИН',
                                  labelStyle: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 14,
                                  ),
                                  counterText: '',
                                  prefixIcon: Icon(
                                    Icons.person_outline,
                                    color: Colors.white.withOpacity(0.8),
                                    size: 20,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 16,
                                  ),
                                ),
                              ),
                            ),
                            builder: (context, double offset, child) {
                              return Transform.translate(
                                offset: Offset(0, offset),
                                child: Opacity(
                                  opacity: _isVisible ? 1.0 - (offset / 100) : 0.0,
                                  child: child,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 20),

                          TweenAnimationBuilder(
                            tween: Tween(begin: 50.0, end: 0.0),
                            duration: Duration(milliseconds: 900),
                            curve: Curves.easeOut,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusGeometry.circular(12),
                                color: Colors.white.withOpacity(0.07),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.12),
                                  width: 0.8,
                                ),
                              ),
                              child: TextField(
                                controller: _textPasswordController,
                                focusNode: _focusPasswordNode,
                                obscureText: !_passworVisible,
                                maxLength: 15,
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white.withOpacity(0.9),
                                    fontWeight: FontWeight.w500
                                ),
                                decoration: InputDecoration(
                                  labelText: 'ПАРОЛЬ',
                                  labelStyle: TextStyle(
                                    color: Colors.white.withOpacity(0.8),
                                    fontSize: 14,
                                  ),
                                  counterText: '',
                                  prefixIcon: Icon(
                                    Icons.lock_outline,
                                    color: Colors.white.withOpacity(0.8),
                                    size: 20,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _passworVisible
                                          ? Icons.visibility : Icons.visibility_off,
                                      color: Colors.white.withOpacity(0.8),
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _passworVisible = !_passworVisible;
                                      });
                                    },
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 16,
                                  ),
                                ),
                              ),
                            ),
                            builder: (context, double offset, child) {
                              return Transform.translate(
                                offset: Offset(0, offset),
                                child: Opacity(
                                  opacity: _isVisible ? 1.0 - (offset / 100) : 0.0,
                                  child: child,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 5),

                          TweenAnimationBuilder(
                            tween: Tween(begin: 50.0, end: 0.0),
                            duration: Duration(milliseconds: 900),
                            curve: Curves.easeOut,
                            child: TextButton(
                              onPressed: () {

                              },
                              child: Text(
                                'Забыли пароль?',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    shadows: [
                                      const Shadow(
                                        color: Colors.black26,
                                        blurRadius: 3,
                                        offset: Offset(1, 1),
                                      )
                                    ]
                                ),
                              ),
                            ),
                            builder: (context, double offset, child) {
                              return Transform.translate(
                                offset: Offset(0, offset),
                                child: Opacity(
                                  opacity: _isVisible ? 1.0 - (offset / 100) : 0.0,
                                  child: child,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 15),

                          TweenAnimationBuilder(
                            tween: Tween(begin: 50.0, end: 0.0),
                            duration: Duration(milliseconds: 900),
                            curve: Curves.easeOut,
                            child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white.withOpacity(0.1),
                                    foregroundColor: Colors.white.withOpacity(0.8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.circular(12),
                                      side: BorderSide(
                                        color: Colors.white.withOpacity(0.2),
                                        width: 1,
                                      ),
                                    ),
                                    elevation: 0,
                                    shadowColor: Colors.transparent,
                                  ),
                                  child: _loading
                                      ? SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white.withOpacity(0.8),
                                    ),
                                  )
                                      : const Text(
                                    'ВОЙТИ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                    ),
                                  )
                              ),
                            ),
                            builder: (context, double offset, child) {
                              return Transform.translate(
                                offset: Offset(0, offset),
                                child: Opacity(
                                  opacity: _isVisible ? 1.0 - (offset / 100) : 0.0,
                                  child: child,
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 10),

                          TweenAnimationBuilder(
                            tween: Tween(begin: 50.0, end: 0.0),
                            duration: Duration(milliseconds: 900),
                            curve: Curves.easeOut,
                            child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white.withOpacity(0.1),
                                  foregroundColor: Colors.white.withOpacity(0.8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    side: BorderSide(
                                      color: Colors.white.withOpacity(0.2),
                                      width: 1,
                                    ),
                                  ),
                                  elevation: 0,
                                  shadowColor: Colors.transparent,
                                ),
                                child: _loading
                                    ? SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Colors.white,
                                  ),
                                )
                                    : Opacity(
                                  opacity: 0.8,
                                  child: Image.asset(
                                    'assets/google_icon.png',
                                    width: 30,
                                    height: 30,
                                  ),
                                ),
                              ),
                            ),
                            builder: (context, double offset, child) {
                              return Transform.translate(
                                offset: Offset(0, offset),
                                child: Opacity(
                                  opacity: _isVisible ? 1.0 - (offset / 100) : 0.0,
                                  child: child,
                                ),
                              );
                            },
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState(){
    super.initState();

    _scaleController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeInOut
      ),
    );

    backgroundImageSlideShow();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _isVisible = true;
      });
    });
  }

  @override
  void dispose(){
    _scaleController.dispose();
    super.dispose();
  }

  void backgroundImageSlideShow(){
    _scaleController.forward(from: 0.0);

    Future.delayed(const Duration(seconds: 10), () {
      if (mounted){
        setState(() {
          _currentImageIndex = (_currentImageIndex + 1) % _backgroundImages.length;
        });
        _scaleController.reset();
        backgroundImageSlideShow();
      }
    });
  }
}
