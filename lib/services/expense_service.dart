import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../constants.dart';
import '../models/expense.dart';

class ExpenseService {
  final http.Client _client;

  ExpenseService({http.Client? client}) : _client = client ?? http.Client();

  bool get _isFirebaseReady => Firebase.apps.isNotEmpty;

  CollectionReference<Map<String, dynamic>> get _firestoreCollection =>
      FirebaseFirestore.instance.collection('expenses');

  Future<File> _getLocalFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/expenses.json');
  }

  // Memuat data dari Firestore/lokal, jika kosong ambil 5 data awal dari API GET
  Future<List<Expense>> loadExpenses() async {
    if (_isFirebaseReady) {
      try {
        final snapshot = await _firestoreCollection.get();
        if (snapshot.docs.isNotEmpty) {
          final expenses = snapshot.docs
              .map((doc) => Expense.fromJson(doc.data()))
              .toList();
          await saveExpenses(expenses);
          return expenses;
        }
      } catch (_) {}
    }

    try {
      final file = await _getLocalFile();
      if (await file.exists()) {
        final content = await file.readAsString();
        if (content.trim().isNotEmpty) {
          final List<dynamic> jsonList = jsonDecode(content) as List<dynamic>;
          final expenses = jsonList
              .map((e) => Expense.fromJson(e as Map<String, dynamic>))
              .toList();
          if (expenses.isNotEmpty) {
            return expenses;
          }
        }
      }
    } catch (_) {}

    final initialExpenses = await fetchInitialExpenses();
    await saveExpenses(initialExpenses);
    if (_isFirebaseReady) {
      for (final item in initialExpenses) {
        try {
          await _firestoreCollection.doc(item.id.toString()).set(item.toJson());
        } catch (_) {}
      }
    }
    return initialExpenses;
  }

  Future<void> saveExpenses(List<Expense> expenses) async {
    try {
      final file = await _getLocalFile();
      final jsonList = expenses.map((e) => e.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (_) {}
  }

  Future<List<Expense>> fetchInitialExpenses() async {
    final response = await _client.get(Uri.parse(AppConstants.apiGetInitialUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((json) => Expense.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception('Failed to load initial expenses: ${response.statusCode}');
  }

  // Mengirim data pengeluaran baru via HTTP POST dan menyimpannya ke Firestore
  Future<Expense> createExpense(Expense expense) async {
    final response = await _client.post(
      Uri.parse(AppConstants.apiBaseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({
        'title': expense.title,
        'amount': expense.amount,
        'latitude': expense.latitude,
        'longitude': expense.longitude,
        'userId': 1,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final created = Expense(
        id: expense.id,
        title: expense.title,
        amount: expense.amount,
        latitude: expense.latitude,
        longitude: expense.longitude,
        isSimulated: false,
      );

      if (_isFirebaseReady) {
        try {
          await _firestoreCollection
              .doc(created.id.toString())
              .set(created.toJson());
        } catch (_) {}
      }

      return created;
    }
    throw Exception('Failed to create expense: ${response.statusCode}');
  }

  // Menghapus pengeluaran via HTTP DELETE dan menghapus dokumen di Firestore
  Future<void> deleteExpense(int id) async {
    final response = await _client.delete(
      Uri.parse('${AppConstants.apiBaseUrl}/$id'),
    );
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete expense: ${response.statusCode}');
    }
    if (_isFirebaseReady) {
      try {
        await _firestoreCollection.doc(id.toString()).delete();
      } catch (_) {}
    }
  }
}
