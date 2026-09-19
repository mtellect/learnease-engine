import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/widgets/home/wallet_summary.dart';

@RoutePage()
class StudentWalletPage extends StatelessWidget {
  const StudentWalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        WalletSummary(wallet: MockData.studentWallet),
      ],
    );
  }
}
