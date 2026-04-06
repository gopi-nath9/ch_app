import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/screens/start_commit.dart';
import 'package:ch_app/utils/navigation_helper.dart';
import 'package:ch_app/widgets/dashboard_header.dart';
import 'package:ch_app/widgets/day_grid.dart';
import 'package:ch_app/widgets/quote_widget.dart';
import 'package:ch_app/widgets/reset_dialog.dart';
import 'package:ch_app/widgets/show_milestone_award.dart';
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
      WidgetsBinding.instance.addPostFrameCallback((_) {
      celebrateMilestone(daysPassed);});
    }
  }
void celebrateMilestone(int cday) async {  
  if (!mounted) return; 
  if ([1,7, 14, 21].contains(cday)) {
    showMilestoneAward(context, cday);
  }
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
                      DayGrid(currentDay: daysPassed),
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