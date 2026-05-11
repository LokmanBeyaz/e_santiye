import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class WeatherFormFields extends StatelessWidget {
  final TextEditingController tempController;
  final TextEditingController statusController;
  final TextEditingController descriptionController;

  const WeatherFormFields({
    super.key,
    required this.tempController,
    required this.statusController,
    required this.descriptionController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                context,
                controller: tempController,
                label: 'Derece',
                hint: 'Örn: 22°C',
                icon: Icons.thermostat_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                context,
                controller: statusController,
                label: 'Hava Durumu',
                hint: 'Örn: Güneşli',
                icon: Icons.wb_sunny_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField(
          context,
          controller: descriptionController,
          label: 'Açıklama',
          hint: 'Hava durumu ile ilgili notlar...',
          icon: Icons.notes_rounded,
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radiusM),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radiusM),
          borderSide: BorderSide(color: context.colors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radiusM),
          borderSide: BorderSide(color: context.colors.primary, width: 2),
        ),
      ),
    );
  }
}
