import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/company_selection/company_selection_view_model.dart';
import 'package:e_santiye/features/view/company_selection/widgets/company_list_item.dart';

class CompanyGridList extends StatelessWidget {
  final CompanySelectionViewModel viewModel;

  const CompanyGridList({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thumbVisibility: true,
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: 0,
          vertical: context.lowValue,
        ),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 600,
          mainAxisExtent: context.isMobile ? 110 : 150,
          mainAxisSpacing: 0,
          crossAxisSpacing: 0,
        ),
        itemCount: viewModel.companies.length,
        itemBuilder: (context, index) {
          final company = viewModel.companies[index];
          return CompanyListItem(
            index: (index + 1).toString(),
            company: company,
            isSelected: viewModel.selectedCompany?.anaFirmaId == company.anaFirmaId,
            onTap: () => viewModel.selectCompany(company),
          );
        },
      ),
    );
  }
}
