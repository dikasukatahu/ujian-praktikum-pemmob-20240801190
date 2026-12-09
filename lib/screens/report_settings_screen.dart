import 'package:flutter/material.dart';
import 'package:ujianpraktikum/l10n/app_localizations.dart';

import '../constants.dart';
import '../models/expense.dart';

class ReportSettingsScreen extends StatelessWidget {
  final List<Expense> expenses;

  const ReportSettingsScreen({
    super.key,
    required this.expenses,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final total = Expense.calculateTotal(expenses);

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.expenseSummary,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.totalTransactions),
                    Text(
                      '${expenses.length}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.totalExpense),
                    Text(
                      'Rp $total',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(l10n.studentProfile),
            subtitle: const Text(
              '${AppConstants.studentName}\nNIM: ${AppConstants.studentNim}\n${AppConstants.packageInfo}',
            ),
            isThreeLine: true,
          ),
        ),
      ],
    );
  }
}
