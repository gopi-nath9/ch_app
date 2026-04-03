import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/screens/dashboard.dart';
import 'package:ch_app/utils/navigation_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';

class StartCommit extends StatefulWidget {
  const StartCommit({super.key});

  @override
  State<StartCommit> createState() => _StartCommitState();
}

class _StartCommitState extends State<StartCommit> {
var box = Hive.box('appBox');
final TextEditingController habitController = TextEditingController();

double _buttonScale = 1.0;


  void handleStart() {
    if (habitController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a habit to commit."),behavior: SnackBarBehavior.floating, backgroundColor: Colors.redAccent,),
      );
      return;
    };
    var data={
      "habitName": habitController.text.trim(),
      "startDate": DateTime.now(),
    };
    box.put('commit', data);
     ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Dream it. Wish it. Do it."),behavior: SnackBarBehavior.floating, backgroundColor: Colors.green,),
      );
    Navigator.pushAndRemoveUntil(context, SlideFadeRoute(page: Dashboard()), (route) => false);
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
          padding: const EdgeInsets.all(16),
      
          // 🌈 Background Gradient
          decoration: const BoxDecoration(
            gradient: appBackgroundGradient
          ),
      
          child: Center(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
      
                    Container(
                      margin: const EdgeInsets.only(bottom: 32),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFBBF24), // amber
                            Color(0xFFF97316), // orange
                            Color(0xFFEC4899), // pink
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.3),
                            blurRadius: 30,
                            spreadRadius: 5,
                          )
                        ],
                      ),
                      child: const Icon(Icons.terrain,
                          color: Colors.white, size: 48),
                    ),
      
                    /// 🏆 TITLE
                    ShaderMask(
                      shaderCallback: (bounds) => textGradient.createShader(bounds),
                      child: const Text(
                        "21 Day Challenge",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
      
                    const SizedBox(height: 10),
      
                    const Text(
                      "Transform your life, one day at a time",
                      style: TextStyle(
                        color: AppColorsLight.mutedForeground, // slate-400
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),
      
                    const SizedBox(height: 30),
      
                    /// 🧊 CARD
                    Container(
                      padding: const EdgeInsets.all(24),
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B).withOpacity(0.6),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: const Color(0xFF334155).withOpacity(0.6),
                        ),
                      ),
      
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
      
                          /// LABEL
                          const Text(
                            "What's your commitment?",
                            style: TextStyle(
                              color: Color(0xFFCBD5F5),
                              fontSize: 14,
                            ),
                          ),
      
                          const SizedBox(height: 10),
      
                          /// INPUT
                          TextField(
                            controller: habitController,
                            style: const TextStyle(color: Colors.white),
                            onSubmitted: (_) => handleStart(),
                            decoration: InputDecoration(
                              hintText:
                                  "e.g., Morning meditation, Read daily...",
                              hintStyle:
                                  const TextStyle(color: Color(0xFF64748B)),
                              filled: true,
                              fillColor:
                                  const Color(0xFF0F172A).withOpacity(0.6),
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 18, horizontal: 16),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                    color: Color(0xFF334155), width: 2),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                    color: Color(0xFF334155), width: 2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                    color: Color(0xFFF59E0B), width: 2),
                              ),
                            ),
                          ),
      
                          const SizedBox(height: 20),
      
                          /// 🚀 BUTTON                     
      
      
                       GestureDetector(
        onTapDown: (_) => setState(() => _buttonScale = 0.94), // Sinks in
        onTapUp: (_) => setState(() => _buttonScale = 1.0),   // Pops back
        onTapCancel: () => setState(() => _buttonScale = 1.0),
        onTap: () {
      HapticFeedback.lightImpact(); // Adds that premium physical click feel
      handleStart();
        },
        child: AnimatedScale(
      scale: _buttonScale,
      duration: const Duration(milliseconds: 100),
      curve: Curves.decelerate,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: btnGradient,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(_buttonScale == 1.0 ? 0.4 : 0.2),
              blurRadius: _buttonScale == 1.0 ? 12 : 6,
              offset: Offset(0, _buttonScale == 1.0 ? 6 : 2),
            ),
          ],
        ),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 100),
          opacity: _buttonScale == 1.0 ? 1.0 : 0.8, // Text dims slightly when pressed
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.auto_awesome, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  "Start My Journey",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
        ),
      )
                        ],
                      ),
                    ),
      
                    /// 📊 INFO
                    const Column(
                       crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon( Icons.local_fire_department, color: Color(0xFFFEF3C7)), 
                            SizedBox(width: 8),
                            Text("Build lasting habits",
                                style: TextStyle(color: AppColorsLight.mutedForeground)),
                          ],
                        ),
                        SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon( Icons.bar_chart_rounded, color: Color(0xFFFEF3C7)), 
                            SizedBox(width: 8),
                            Text(" Track your progress daily",
                                style: TextStyle(color: AppColorsLight.mutedForeground)),
                          ],
                        ),
                        SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon( Icons.flag_rounded, color: Color(0xFFFEF3C7)), 
                            SizedBox(width: 8),
                            Text("Achieve your 21-day goal",
                                style: TextStyle(color: AppColorsLight.mutedForeground)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}