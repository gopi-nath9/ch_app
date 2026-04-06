import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/widgets/card_bg.dart';
import 'package:ch_app/widgets/card_title.dart';
import 'package:ch_app/widgets/legend_item.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class DayGrid extends StatefulWidget {
  const DayGrid({super.key,  required this.currentDay});
  final int currentDay;

  @override
  State<DayGrid> createState() => _DayGridState();
}

class _DayGridState extends State<DayGrid> {
   int startOffset = 2; 
  @override
  Widget build(BuildContext context) {
    return CardBG(child: Column(        
      children: [
        CardTitle(title: "21-Day Journey", icon: Icons.calendar_month),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: 21+startOffset,
          itemBuilder: (context, index) {
             if (index < startOffset) {
      return const SizedBox(); // empty box
    }
            int  day=index-startOffset+1;
            bool isCompleted = widget.currentDay-1 >= day;
            bool isCurrent = day == widget.currentDay && day <= 21;
            // bool isFuture = day > widget.currentDay;
            return Pulse(
              animate: isCurrent,
              infinite: true, // Makes it loop forever
              duration: Duration(seconds: 2),
              from: 1.0,
              to:1.1,
              child: Container(
                decoration: DayCardStyles.getDecoration(
                isCompleted
                      ? DayState.completed
                      : isCurrent
                          ? DayState.current
                          : DayState.future,                  
                ),
                child: Center(
                  child: Text(
                    '',                  
                  ),
                ),
              ),
            );
          },
        )
      
      ,
      SizedBox(height: 16),
    Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: const [
      LegendItem(
        label: "Complete",
        state: DayState.completed,
      ),
      SizedBox(width: 24),
    
      LegendItem(
        label: "Today",
        state: DayState.current,
      ),
      SizedBox(width: 24),
    
      LegendItem(
        label: "Upcoming",
        state: DayState.future,
      ),
    ],
        )
      ],
    ));
  }
}