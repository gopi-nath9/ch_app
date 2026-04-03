import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/screens/start_commit.dart';
import 'package:ch_app/utils/navigation_helper.dart';
import 'package:ch_app/widgets/dashboard_header.dart';
import 'package:ch_app/widgets/day_grid.dart';
import 'package:ch_app/widgets/milestone_widget.dart';
import 'package:ch_app/widgets/quote_widget.dart';
import 'package:ch_app/widgets/reset_dialog.dart';
import 'package:ch_app/widgets/stats_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
int daysPassed = 1;
String habitName = "Your Habit";
var box = Hive.box('appBox');

@override
 void initState() {
    super.initState();
    var commitData = box.get('commit');
    // Debug print to check data structure
    if(commitData != null){
      habitName = commitData['habitName'] ?? habitName;
      DateTime startDate = commitData['startDate'] ?? DateTime.now();
      //daysPassed = DateTime.now().difference(startDate).inDays + 1;
      DateTime now = DateTime.now();
      DateTime today = DateTime(now.year, now.month, now.day);
      DateTime start = DateTime(
        startDate.year,
        startDate.month,
        startDate.day,
      );

      daysPassed = today.difference(start).inDays + 1;
    }
  }
void confirmRestart(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.transparent, // 🔥 remove default bg
        elevation: 0,
        contentPadding: EdgeInsets.zero,

        content: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFFF59E0B),
                const Color(0xFFF97316),
                const Color(0xFFEC4899),
              ],
            ),
            border: Border.all(color: Colors.white12),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🏷 Title
              const Text(
                "Confirm",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              // ✍ Content
              const Text(
                "Are you sure you want to restart from day 1?",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 20),

              // 🎯 Actions
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);

                        box.delete('commit'); 
                        Navigator.pushAndRemoveUntil(context, FadeScaleRoute(page: StartCommit()), (route) => false); 
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("OK", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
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
            gradient:appBackgroundGradient, 
          ),
          child: SingleChildScrollView(
            child: Column(                        
              children: [
                DashboardHeader(habitName:habitName , onReset: () => showResetDialog(context), currentDay: daysPassed),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      MilestoneWidget(milestoneDay: daysPassed),                               
                      DayGrid(currentDay: daysPassed),
                      const SizedBox(height: 24),
                      StatsCard( currentDay: daysPassed),
                      SizedBox(height: 24),
                      QuoteWidget(),   
                       SizedBox(height:60),                
                    ],
                  ),
                ),
              
              ],
            ),
          ),
        ),
      ),
    );
  }
}