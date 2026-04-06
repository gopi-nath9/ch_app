import 'package:flutter/material.dart';

class AppColorsLight {
  static const background = Color(0xFFFFFFFF);
  static const foreground = Color(0xFF0A0A0A);

  static const primary = Color(0xFF030213);
  static const primaryForeground = Color(0xFFFFFFFF);

  static const secondary = Color(0xFFF1F2F6);
  static const secondaryForeground = Color(0xFF030213);

  static const muted = Color(0xFFECECF0);
  static const mutedForeground = Color(0xFF8A8AA0);

  static const accent = Color(0xFFE9EBEF);
  static const accentForeground = Color(0xFF030213);

  static const destructive = Color(0xFFD4183D);
  static const destructiveForeground = Color(0xFFFFFFFF);

  static const border = Color(0x1A000000); // 10% opacity
  static const inputBackground = Color(0xFFF3F3F5);
  static const switchBackground = Color(0xFFCBCED4);
  static const slateColor = Color(0xFF94A3B8);
  static const lightIndigoColor = Color(0xFFCBD5F5);
}
class AppColorsDark {
  static const background = Color(0xFF0A0A0A);
  static const foreground = Color(0xFFF5F5F5);

  static const primary = Color(0xFFF5F5F5);
  static const primaryForeground = Color(0xFF333333);

  static const secondary = Color(0xFF2A2A2A);
  static const secondaryForeground = Color(0xFFF5F5F5);

  static const muted = Color(0xFF2A2A2A);
  static const mutedForeground = Color(0xFFB3B3B3);

  static const accent = Color(0xFF2A2A2A);
  static const accentForeground = Color(0xFFF5F5F5);

  static const destructive = Color(0xFF7A1C2E);
  static const destructiveForeground = Color(0xFFFF6B81);

  static const border = Color(0xFF2A2A2A);
  static const input = Color(0xFF2A2A2A);  
  static const slateColor = Color(0xFF94A3B8);
  static const lightIndigoColor = Color(0xFFCBD5F5);
}
class AppChartColors {
  static const chart1 = Color(0xFFE76F00); // orange-ish
  static const chart2 = Color(0xFF00A8A8); // teal
  static const chart3 = Color(0xFF3A5F7D); // blue-grey
  static const chart4 = Color(0xFFFFD166); // yellow
  static const chart5 = Color(0xFFFF9F1C); // orange
}
class AppSidebarColors {
  static const background = Color(0xFFF9F9F9);
  static const foreground = Color(0xFF0A0A0A);

  static const primary = Color(0xFF030213);
  static const primaryForeground = Color(0xFFF9F9F9);

  static const accent = Color(0xFFF2F2F2);
  static const accentForeground = Color(0xFF333333);

  static const border = Color(0xFFEAEAEA);
}
const LinearGradient appBackgroundGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color(0xFF0F172A), // slate-900
    Color(0xFF581C87), // purple-900
    Color(0xFF0F172A), // slate-900
  ],
);

const LinearGradient textGradient = LinearGradient(
                          colors: [
                            Color(0xFFFDE68A),
                            Color(0xFFFED7AA),
                            Color(0xFFF9A8D4),
                          ],
                        );


 const LinearGradient btnGradient = LinearGradient(
                          colors: [
                           Color(0xFFF59E0B),
                                    Color(0xFFF97316),
                                    Color(0xFFEC4899),
                          ],
                        );

                

enum DayState {
  completed,
  current,
  future,
}
class DayCardStyles {
  static BoxDecoration? getDecoration(DayState state) {
    switch (state) {

      /// ✅ COMPLETED
      case DayState.completed:
        return BoxDecoration(          
          shape: BoxShape.rectangle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF34D399), // emerald-400
              Color(0xFF14B8A6), // teal-500
            ],
          ),
          borderRadius: BorderRadius.circular(8),
          // boxShadow: [
          //   BoxShadow(
          //     color: const Color(0xFF34D399).withOpacity(0.2),
          //     blurRadius: 20,
          //     offset: const Offset(0, 10),
          //   ),
          // ],
        );

      /// 🔥 CURRENT
      case DayState.current:
        return BoxDecoration(          
          shape: BoxShape.rectangle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFBBF24), // amber-400
              Color(0xFFF97316), // orange-500
            ],
          ),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color(0xFFF97316).withOpacity(0.5),
            width: 2, // ring-2
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFF97316).withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        );

      /// ⏳ FUTURE
      case DayState.future:
        return BoxDecoration(
          shape: BoxShape.rectangle,
          color: const Color(0xFF334155).withOpacity(0.3), // slate-700/30
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color(0xFF334155).withOpacity(0.5),
          ),
        );
    }
  }
}