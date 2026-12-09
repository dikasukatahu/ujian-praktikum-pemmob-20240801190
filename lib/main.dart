import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ujianpraktikum/l10n/app_localizations.dart';

import 'constants.dart';
import 'firebase_options.dart';
import 'models/expense.dart';
import 'screens/add_expense_screen.dart';
import 'screens/home_screen.dart';
import 'screens/report_settings_screen.dart';
import 'screens/splash_screen.dart';
import 'services/expense_service.dart';

// Inisialisasi Firebase dan menjalankan aplikasi utama
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ExpenseTrackerApp(expenseService: ExpenseService()));
}

class ExpenseTrackerApp extends StatefulWidget {
  final ExpenseService expenseService;
  final bool skipSplash;
  final List<Expense>? initialExpenses;

  const ExpenseTrackerApp({
    super.key,
    required this.expenseService,
    this.skipSplash = false,
    this.initialExpenses,
  });

  @override
  State<ExpenseTrackerApp> createState() => _ExpenseTrackerAppState();
}

class _ExpenseTrackerAppState extends State<ExpenseTrackerApp> {
  late bool _showSplash;

  @override
  void initState() {
    super.initState();
    _showSplash = !widget.skipSplash;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '${AppConstants.packageInfo} - ${AppConstants.studentNim}',
      // Konfigurasi lokalisasi (i18n) dengan bahasa default Indonesia ('id') sesuai aturan NIM Genap
      locale: const Locale('id'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Pengaturan tema dengan warna utama Indigo/Biru sesuai aturan NIM Genap
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          primary: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),
      home: _showSplash
          ? SplashScreen(
              onStart: () => setState(() => _showSplash = false),
            )
          : MainShell(
              expenseService: widget.expenseService,
              initialExpenses: widget.initialExpenses,
            ),
    );
  }
}

class MainShell extends StatefulWidget {
  final ExpenseService expenseService;
  final List<Expense>? initialExpenses;

  const MainShell({
    super.key,
    required this.expenseService,
    this.initialExpenses,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  List<Expense> _expenses = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    if (widget.initialExpenses != null) {
      _expenses = List.from(widget.initialExpenses!);
      _isLoading = false;
    } else {
      _loadInitialData();
    }
  }

  Future<void> _loadInitialData() async {
    setState(() => _isLoading = true);
    try {
      final loaded = await widget.expenseService.loadExpenses();
      if (!mounted) return;
      setState(() {
        _expenses = loaded;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  // Menambahkan pengeluaran baru ke state, API, Firestore, dan penyimpanan lokal
  Future<void> _addExpense(
    String title,
    int amount,
    double lat,
    double lng,
  ) async {
    final tempExpense = Expense(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: title,
      amount: amount,
      latitude: lat,
      longitude: lng,
      isSimulated: false,
    );
    final created = await widget.expenseService.createExpense(tempExpense);
    setState(() {
      _expenses.insert(0, created);
    });
    await widget.expenseService.saveExpenses(_expenses);
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.expenseAdded)),
    );
  }

  // Menghapus pengeluaran dari state, API, Firestore, dan penyimpanan lokal
  Future<void> _deleteExpense(Expense expense) async {
    try {
      await widget.expenseService.deleteExpense(expense.id);
      setState(() {
        _expenses.removeWhere((e) => e.id == expense.id);
      });
      await widget.expenseService.saveExpenses(_expenses);
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expenseDeleted)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pageTitle = _currentIndex == 0
        ? '${l10n.appTitle} - ${AppConstants.studentNim}'
        : '${l10n.reportAndSettings} - ${AppConstants.studentNim}';

    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: _currentIndex == 0
          ? HomeScreen(
              expenses: _expenses,
              isLoading: _isLoading,
              onDelete: _deleteExpense,
            )
          : ReportSettingsScreen(
              expenses: _expenses,
            ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AddExpenseScreen(onSave: _addExpense),
                  ),
                );
              },
              tooltip: l10n.addExpense,
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: const SizedBox.shrink(),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: const SizedBox.shrink(),
            label: l10n.reportAndSettings,
          ),
        ],
      ),
    );
  }
}
