import 'dart:ui';
import 'dart:async' as async;
import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:ch_app/constants/colors.dart';
import 'package:flutter/material.dart';
class DashboardHeader extends StatefulWidget {
  final String habitName;
  final int currentDay;
  final VoidCallback onReset;

  const DashboardHeader({
    super.key,
    required this.habitName,
    required this.currentDay,
    required this.onReset,
  });

  @override
  State<DashboardHeader> createState() => _DashboardHeaderState();
}

class _DashboardHeaderState extends State<DashboardHeader> {
   async.Timer? _timer;
  String timeLeft = "00h 00m";

  void startTimer() {
    _timer = async.Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();

      final endOfDay = DateTime(
        now.year,
        now.month,
        now.day + 1,
      );

      final remaining = endOfDay.difference(now);

      setState(() {
        timeLeft = formatDuration(remaining);
      });
    });
  }

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final hours = twoDigits(d.inHours);
    final minutes = twoDigits(d.inMinutes.remainder(60));

    return "${hours}h ${minutes}m";
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }
@override
  void dispose() {
    _timer?.cancel(); 
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
      final int streak = widget.currentDay - 1; // days fully completed
      final double progress = (streak / 21) * 100;

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),

          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFFF59E0B).withValues(alpha: 0.10),
                const Color(0xFFF97316).withValues(alpha: 0.10),
                const Color(0xFFEC4899).withValues(alpha: 0.10),
              ],
            ),
            border: Border(
              bottom: BorderSide(
                color: AppColorsLight.border.withValues(alpha: 0.5),
              ),
            ),
          ),

          child: SafeArea(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
            
                      /// LEFT TEXT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        
                            Text(
                              "Your Journey",
                              style: TextStyle(
                                color: AppColorsLight.lightIndigoColor,
                                fontSize: 12,
                              ),
                            ),
                        
                            const SizedBox(height: 4),
                        
                            /// 🌈 Gradient Title
                            ShaderMask(
                              shaderCallback: (bounds) => textGradient.createShader(bounds),
                              child: Text(
                                widget.habitName,  
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.left,                      
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
            
                      /// 🔄 RESET BUTTON
                      InkWell(
                        onTap: widget.onReset,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(10),                       
                          child: Icon(
                            Icons.refresh,
                            color: AppColorsLight.lightIndigoColor,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
            
                  const SizedBox(height: 24),
            
                  /// 📅 DAY COUNTER CARD
                  Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFF334155).withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      children: [
                        ShaderMask(
  shaderCallback: (bounds) => textGradient.createShader(bounds),
  child: Row(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.center, 
    children: [
      const Text(
        "Day ",
        style: TextStyle(
          fontSize: 42,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
      SizedBox(
        width: 65, 
        height: 52,
        child: Center(
          child: ClipRect(
            child: AnimatedFlipCounter(
              value: widget.currentDay,
              duration: const Duration(milliseconds: 700), 
              curve: Curves.easeInOutCubic, 
              textStyle: const TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1.0,
                letterSpacing: 1.2, 
                fontFeatures: [
                  FontFeature.tabularFigures(), 
                ],
              ),
            ),
          ),
        ),
      ),

     SizedBox(width: 2),
      Padding(
        padding: const EdgeInsets.only(top:16.0),
        child: Text(
          " / 21",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: AppColorsLight.mutedForeground.withValues(alpha: 0.6),
          ),
        ),
      ),
    ],
  ),
),
            
                        const SizedBox(height: 10),
            
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Icon(Icons.local_fire_department,
                                color: Colors.orange, size: 16),
                            const SizedBox(width: 6),
                            Text(
                              "$streak day${streak != 1 ? "s" : ""} completed",
                              style: TextStyle(
                                color: AppColorsLight.mutedForeground,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(                          
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.hourglass_top_rounded, color: Colors.orange, size: 16),
                             const SizedBox(width: 6),
                            Text("Next day in $timeLeft", style: TextStyle(
                              color: AppColorsLight.mutedForeground,
                              fontSize: 12,
                            ),),
                          ],
                        )
                      ],
                    ),
                  ),
            
                  /// 📊 PROGRESS BAR
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
            
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Progress",
                            style: TextStyle(
                              color: AppColorsLight.lightIndigoColor,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "${progress.toStringAsFixed(0)}%",
                            style: TextStyle(
                              color: AppColorsLight.lightIndigoColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
            
                      const SizedBox(height: 8),
            
                      /// BAR BG
                      Container(
                        height: 12,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B).withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: const Color(0xFF334155).withValues(alpha: 0.5),
                          ),
                        ),
            
                        child: Stack(
                          children: [
                            /// PROGRESS FILL
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 500),
                              width: (progress / 100) *
                                  MediaQuery.of(context).size.width *
                                  0.8,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFFF59E0B),
                                    Color(0xFFF97316),
                                    Color(0xFFEC4899),
                                  ],
                                ),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}