import 'dart:math';
import 'dart:ui';

import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/constants/quotes.dart';
import 'package:flutter/material.dart';

class QuoteWidget extends StatefulWidget {
  const QuoteWidget({super.key});

  @override
  State<QuoteWidget> createState() => _QuoteWidgetState();
}

class _QuoteWidgetState extends State<QuoteWidget> {
  String todaysQuote = "";

  String getRandomQuote() {
  final random = Random();
  int index = random.nextInt(Quotes.quotes.length); 
  return Quotes.quotes[index];
}

generateRandomQuote() {
  final quote = getRandomQuote();
  setState(() {
    todaysQuote = quote;
  });
}
  @override
  void initState() {
    super.initState();   
    generateRandomQuote();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,   // to-br
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFF59E0B).withValues(alpha: 0.1), // amber-500/10
            const Color(0xFFF97316).withValues(alpha: 0.1), // orange-500/10
            const Color(0xFFEC4899).withValues(alpha: 0.1), // pink-500/10
          ],
        ),

        borderRadius: BorderRadius.circular(24),

        border: Border.all(
          color: const Color(0xFFF59E0B).withValues(alpha: 0.2), // amber border /20
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4), // shadow-2xl
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
          child:Column(
            children: [
              Row(
              children: [
                Icon( 
                   Icons.emoji_events_outlined,
                  color: AppChartColors.chart5,
                  size:30,
                ),
                  SizedBox(width: 8),
                Text(
                 "Daily Motivation",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppColorsLight.lightIndigoColor.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
              SizedBox(height: 8),
              Text(
                todaysQuote,

                textAlign: TextAlign.center,
                style: TextStyle(
                  color:  Color(0xFFFEF3C7), // slate-400
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
        ),
      ),
    );
  }
}