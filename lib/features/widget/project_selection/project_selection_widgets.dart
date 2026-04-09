// import 'package:flutter/material.dart';
// import 'package:e_santiye/core/constants/app_constants.dart';
// import 'package:e_santiye/core/extensions/responsive_helper.dart';
// import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';

// class ProjectFilterCard extends StatelessWidget {
//   final ProjectSelectionViewModel viewModel;

//   const ProjectFilterCard({super.key, required this.viewModel});

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Container(
//       margin: EdgeInsets.all(context.normalValue),
//       padding: EdgeInsets.all(context.normalValue),
//       decoration: BoxDecoration(
//         color: isDark
//             ? const Color(0xFF1E293B).withValues(alpha: 0.5)
//             : Colors.white,
//         borderRadius: BorderRadius.circular(AppConstants.borderRadiusL),
//         border: Border.all(
//           color: context.colors.onSurface.withValues(alpha: 0.1),
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildStartDate(context),
//           SizedBox(height: context.lowValue),
//           _buildEndDate(context),
//         ],
//       ),
//     );
//   }

//   Widget _buildStartDate(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildLabel(context, 'BAŞLANGIÇ TARİHİ'),
//         InkWell(
//           onTap: () async {
//             final picked = await showDatePicker(
//               context: context,
//               initialDate:
//                   viewModel.selectedProject != null &&
//                       viewModel.selectedProject?.basTarih != null
//                   ? DateTime.tryParse(viewModel.selectedProject!.basTarih!) ??
//                         DateTime.now()
//                   : DateTime.now(),
//               firstDate: DateTime(2020),
//               lastDate: DateTime(2030),
//               locale: const Locale('tr', 'TR'),
//             );
//             if (picked != null) viewModel.setStartDate(picked);
//           },
//           borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
//           child: _buildFakeInput(
//             context,
//             viewModel.startDateText,
//             Icons.calendar_month_outlined,
//             hasError: viewModel.startDateErrorMessage != null,
//           ),
//         ),
//         if (viewModel.startDateErrorMessage != null)
//           _buildErrorText(context, viewModel.startDateErrorMessage!),
//       ],
//     );
//   }

//   Widget _buildEndDate(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildLabel(context, 'BİTİŞ TARİHİ'),
//         InkWell(
//           onTap: () async {
//             final picked = await showDatePicker(
//               context: context,
//               initialDate:
//                   viewModel.selectedProject != null &&
//                       viewModel.selectedProject?.bitTarih != null
//                   ? DateTime.tryParse(viewModel.selectedProject!.bitTarih!) ??
//                         DateTime.now()
//                   : DateTime.now(),
//               firstDate: DateTime(2020),
//               lastDate: DateTime(2030),
//               locale: const Locale('tr', 'TR'),
//             );
//             if (picked != null) viewModel.setEndDate(picked);
//           },
//           borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
//           child: _buildFakeInput(
//             context,
//             viewModel.endDateText,
//             Icons.calendar_month_outlined,
//             hasError: viewModel.endDateErrorMessage != null,
//           ),
//         ),
//         if (viewModel.endDateErrorMessage != null)
//           _buildErrorText(context, viewModel.endDateErrorMessage!),
//       ],
//     );
//   }

//   Widget _buildLabel(BuildContext context, String text) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8, left: 4),
//       child: Text(
//         text,
//         style: context.textTheme.labelSmall?.copyWith(
//           fontWeight: FontWeight.bold,
//           letterSpacing: 1.2,
//           color: context.colors.onSurface.withValues(alpha: 0.5),
//         ),
//       ),
//     );
//   }

//   Widget _buildFakeInput(
//     BuildContext context,
//     String value,
//     IconData icon, {
//     bool hasError = false,
//   }) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       decoration: BoxDecoration(
//         color: isDark ? Colors.black26 : Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
//         border: Border.all(
//           color: hasError
//               ? context.colors.error
//               : context.colors.onSurface.withValues(alpha: 0.1),
//           width: hasError ? 1.5 : 1,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             value,
//             style: context.textTheme.bodyMedium?.copyWith(
//               fontWeight: FontWeight.w600,
//               color: hasError ? context.colors.error : null,
//             ),
//           ),
//           Icon(
//             icon,
//             size: 20,
//             color: hasError
//                 ? context.colors.error
//                 : context.colors.onSurface.withValues(alpha: 0.6),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildErrorText(BuildContext context, String text) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 6, left: 4),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: context.colors.error,
//           fontSize: 12,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     );
//   }
// }
