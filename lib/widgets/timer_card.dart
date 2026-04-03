import 'dart:async' as async;
import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/widgets/card_bg.dart';
import 'package:ch_app/widgets/card_title.dart';
import 'package:flutter/material.dart';

class TimerCard extends StatefulWidget {
  final int currentDay;

  const TimerCard({
    super.key,
    required this.currentDay,
  });

  @override
  State<TimerCard> createState() => _TimerCardState();
}

class _TimerCardState extends State<TimerCard> {
  async.Timer? _timer;
  String timeLeft = "00:00:00";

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
    final seconds = twoDigits(d.inSeconds.remainder(60));

    return "$hours:$minutes:$seconds";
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
    return Container(
      width: double.infinity,      
      child: CardBG(child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
         CardTitle(title: "Time Left Today", icon: Icons.access_time),
          ShaderMask(shaderCallback: (bounds) => textGradient.createShader(bounds),
          child: Text(
            timeLeft,
            style: TextStyle(
              fontSize: 48,
                    fontWeight: FontWeight.w900,
                    fontFamily: 'Roboto',
              color: Colors.white,
              letterSpacing: 1
            ),
          ),),
          const SizedBox(height: 8),

              Text(
                "Until Day ${widget.currentDay < 21 ? widget.currentDay + 1 : 21} begins",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColorsLight.lightIndigoColor, // slate-400
                  fontSize: 12,
                ),
              ),
        ],
      )),
    );
  }
}