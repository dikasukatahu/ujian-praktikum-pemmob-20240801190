import 'package:flutter_test/flutter_test.dart';
import 'package:ujianpraktikum/constants.dart';
import 'package:ujianpraktikum/main.dart';
import 'package:ujianpraktikum/models/expense.dart';
import 'package:ujianpraktikum/services/expense_service.dart';

void main() {
  group('Unit Test Model (Expense.fromJson)', () {
    test('converts API JSON without amount using simulated amount = id * 10000',
        () {
      final json = {
        'id': 3,
        'title': 'sunt aut facere repellat',
        'userId': 1,
      };

      final expense = Expense.fromJson(json);

      expect(expense.id, 3);
      expect(expense.title, 'sunt aut facere repellat');
      expect(expense.amount, 30000);
      expect(expense.latitude, 0.0);
      expect(expense.longitude, 0.0);
      expect(expense.isSimulated, true);
    });

    test('converts full JSON with explicit amount and coordinates', () {
      final json = {
        'id': 10,
        'title': 'Makan siang - 20230801102',
        'amount': 25000,
        'latitude': -6.1754,
        'longitude': 106.8272,
        'isSimulated': false,
      };

      final expense = Expense.fromJson(json);

      expect(expense.id, 10);
      expect(expense.title, 'Makan siang - 20230801102');
      expect(expense.amount, 25000);
      expect(expense.latitude, -6.1754);
      expect(expense.longitude, 106.8272);
      expect(expense.isSimulated, false);
    });
  });

  group('Unit Test Perhitungan Total', () {
    test('calculates total expense when items are added and removed', () {
      final expenses = <Expense>[
        const Expense(
          id: 1,
          title: 'Item 1',
          amount: 10000,
          latitude: 0.0,
          longitude: 0.0,
        ),
        const Expense(
          id: 2,
          title: 'Item 2',
          amount: 25000,
          latitude: 0.0,
          longitude: 0.0,
        ),
      ];

      expect(Expense.calculateTotal(expenses), 35000);

      expenses.add(
        const Expense(
          id: 3,
          title: 'Item 3',
          amount: 15000,
          latitude: -6.1754,
          longitude: 106.8272,
        ),
      );
      expect(Expense.calculateTotal(expenses), 50000);

      expenses.removeAt(0);
      expect(Expense.calculateTotal(expenses), 40000);
    });
  });

  group('Widget Test Antarmuka', () {
    testWidgets('displays Total Pengeluaran label and AppBar title with NIM',
        (WidgetTester tester) async {
      final sampleExpenses = [
        const Expense(
          id: 1,
          title: 'Makan Siang',
          amount: 25000,
          latitude: -6.1754,
          longitude: 106.8272,
        ),
      ];

      await tester.pumpWidget(
        ExpenseTrackerApp(
          expenseService: ExpenseService(),
          skipSplash: true,
          initialExpenses: sampleExpenses,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Total Pengeluaran'), findsOneWidget);
      expect(
        find.text('Catatan Pengeluaran - ${AppConstants.studentNim}'),
        findsOneWidget,
      );
      expect(find.text('Rp 25000'), findsWidgets);
    });
  });
}
