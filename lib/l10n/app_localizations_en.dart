// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Personal Expense Tracker';

  @override
  String get addExpense => 'Add Expense';

  @override
  String get delete => 'Delete';

  @override
  String get totalExpense => 'Total Expense';

  @override
  String get expenseName => 'Expense Name';

  @override
  String get amount => 'Amount';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterExpenseName => 'Enter expense name';

  @override
  String get enterAmount => 'Enter amount';

  @override
  String get startRecording => 'Start Recording';

  @override
  String get studentIdentity => 'Student Identity';

  @override
  String get home => 'Home';

  @override
  String get reportAndSettings => 'Report & Settings';

  @override
  String get expenseDetail => 'Expense Detail';

  @override
  String get getLocation => 'Get Location (LBS)';

  @override
  String get saveExpense => 'Save Expense';

  @override
  String get language => 'Language';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get english => 'English';

  @override
  String get studentProfile => 'Student Profile';

  @override
  String get expenseSummary => 'Expense Summary';

  @override
  String get totalTransactions => 'Total Transactions';

  @override
  String get simulatedData => 'Simulated';

  @override
  String get fieldRequired => 'This field cannot be empty';

  @override
  String get invalidAmount => 'Enter a valid positive number';

  @override
  String get expenseAdded => 'Expense added successfully';

  @override
  String get expenseDeleted => 'Expense deleted successfully';

  @override
  String get locationFetched => 'Location coordinates fetched';

  @override
  String get locationFallback =>
      'Permission denied, using campus fallback coordinates';

  @override
  String get noExpenses => 'No expenses recorded yet';

  @override
  String get confirmDelete => 'Delete this expense?';

  @override
  String get cancel => 'Cancel';
}
