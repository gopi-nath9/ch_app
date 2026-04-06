import 'dart:ui';
import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/widgets/hero_stats_card.dart';
import 'package:ch_app/widgets/milestone_progressbar.dart';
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
    
  @override
  Widget build(BuildContext context) {

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),

        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),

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
            HeroStatsCard(currentDay: widget.currentDay),
                 
             const SizedBox(height: 24),
                  MilestoneProgressBar(currentDay: widget.currentDay),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}