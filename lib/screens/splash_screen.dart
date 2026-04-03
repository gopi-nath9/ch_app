import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/screens/dashboard.dart';
import 'package:ch_app/screens/start_commit.dart';
import 'package:ch_app/utils/navigation_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin{
var box = Hive.box('appBox');

late AnimationController _controller;
  late Animation<double> logoScale;
  late Animation<double> titleOpacity;
  late Animation<Offset> titleSlide;
  late Animation<double> subtitleOpacity;
  late Animation<Offset> subtitleSlide;

  @override
  void initState() {
    super.initState();   
 _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // 🎯 Logo Scale
    logoScale = Tween(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    // 🎯 Title Animation
    titleOpacity = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.6)),
    );

    titleSlide = Tween(begin: const Offset(0, 0.5), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.6)),
    );

    // 🎯 Subtitle Animation
    subtitleOpacity = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.9)),
    );

    subtitleSlide = Tween(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.9)),
    );

    _controller.forward();


    // Navigate after delay
    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return; 
       var commitData = box.get('commit');
    if(commitData != null){
      Navigator.pushReplacement(context, FadeScaleRoute(page: Dashboard()));
    } else{

       Navigator.pushReplacement(context, FadeScaleRoute(page: StartCommit()));
    }
    });
  }
@override
  void dispose() {
    _controller.dispose(); 
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: appBackgroundGradient
          ),
         child: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
      children: [
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              
              ScaleTransition(
                scale: logoScale,
                child: Icon(Icons.terrain, size: 80, color: Colors.white.withValues(alpha: 0.85))
                ),
      
              SizedBox(height: 5),
      
              FadeTransition(
                opacity: titleOpacity,
                child: SlideTransition(
                  position: titleSlide,
                  child: ShaderMask(
                    shaderCallback: (bounds) => textGradient.createShader(bounds),
                    child: Text(
                      "Commit Today.",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
      
              SizedBox(height: 4),
      
              FadeTransition(
                opacity: subtitleOpacity,
                child: SlideTransition(
                  position: subtitleSlide,
                  child: Text(
                    "Transform Tomorrow.",
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 1,
                      color: AppColorsLight.mutedForeground, // slate-400
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      
        Positioned(
          left: 24,
          bottom: 30,
          child: Center(
            child: Transform.translate(
              offset: Offset(0, -40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "21",
                    style: TextStyle(
                      fontSize: 88,
                      fontWeight: FontWeight.w300,
                      color: Colors.white.withValues(alpha: 0.03),
                      height: 1,
                    ),
                  ),
              
                  SizedBox(height: 4),
              
                  Text(
                    "DAYS",
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w300,
                      letterSpacing: 8,
                      color: Colors.white.withValues(alpha: 0.03),
                      height: 0.9,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
       Positioned(
        right: 16,
        bottom: 16,
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(6, (row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(row + 1, (col) {
              return Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.02),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              );
            }),
          ),
        );
      }),
        ),
      )
      ],
        ),
      )
        ),
      ),
    );
  }
}