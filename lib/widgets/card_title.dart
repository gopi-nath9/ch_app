import 'package:ch_app/constants/colors.dart';
import 'package:flutter/material.dart';

class CardTitle extends StatefulWidget {
  const CardTitle({super.key, required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  State<CardTitle> createState() => _CardTitleState();
}

class _CardTitleState extends State<CardTitle> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 5),
      width: double.infinity,
      child: Row(
              children: [
                Icon( 
                  widget.icon,
                  color: AppChartColors.chart5,
                  size: 20,
                ),
                  SizedBox(width: 8),
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
    );
  }
}