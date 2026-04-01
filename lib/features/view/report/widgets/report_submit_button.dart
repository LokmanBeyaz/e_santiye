import 'package:flutter/material.dart';

class ReportSubmitButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const ReportSubmitButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: isLoading ? null : onPressed,
      icon: isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : const Icon(Icons.check_circle_outline_rounded, size: 20),
      label: Text(
        isLoading ? 'GÖNDERİLİYOR...' : 'RAPORU TAMAMLA VE GÖNDER',
        style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange.shade800,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        elevation: 2,
        shadowColor: Colors.orange.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
