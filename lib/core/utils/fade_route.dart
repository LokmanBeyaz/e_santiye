import 'package:flutter/material.dart';

/// Sayfalar arası geçişlerde Fade (Sönümleme) ve Slide (Kayma) 
/// efektlerini birleştiren premium geçiş sınıfı.
class FadeRoute extends PageRouteBuilder {
  final Widget page;

  FadeRoute({required this.page})
    : super(
        pageBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) => page,
        transitionsBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
          Widget child,
        ) {
          // 1. Sönümleme (Fade) Animasyonu
          final fadeTransition = FadeTransition(
            opacity: animation,
            child: child,
          );

          // 2. Aşağıdan Yukarı Kayma (Slide) Animasyonu
          // Başlangıç noktası ekranın biraz altı (0.05), bitiş noktası tam merkez (0.0)
          const begin = Offset(0.0, 0.05);
          const end = Offset.zero;
          const curve = Curves.easeOutCubic; // Daha yumuşak bir ivmelenme

          final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          final offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: fadeTransition,
          );
        },
        transitionDuration: const Duration(milliseconds: 400), // Akıcı bir süre
      );
}
