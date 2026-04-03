import 'package:ch_app/widgets/milestone_progress.dart';
import 'package:ch_app/widgets/milestone_success.dart';
import 'package:flutter/material.dart';

class MilestoneWidget extends StatelessWidget {
  final int milestoneDay;
  const MilestoneWidget({super.key, required this.milestoneDay});

  @override
  Widget build(BuildContext context) {
    return Container(      
      child: milestoneDay == 7
      ? MilestoneProgress(
          icon: "🎯",
          title: "1 Week Milestone!",
          description:
              "You're on fire! One week down, two more to go!",
        )
      : milestoneDay == 14
          ? MilestoneProgress(
              icon: "🔥",
              title: "2 Week Milestone!",
              description:
                  "Incredible! You're in the home stretch now!",
            )
          :milestoneDay==21
          ?MilestoneSuccess(onRestart: (){})          
          : const SizedBox(),
    );
  }
}