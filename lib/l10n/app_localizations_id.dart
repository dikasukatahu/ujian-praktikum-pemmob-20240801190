// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Catatan Pengeluaran';

  @override
  String get addExpense => 'Tambah Pengeluaran';

  @override
  String get delete => 'Hapus';

  @override
  String get totalExpense => 'Total Pengeluaran';

  @override
  String get expenseName => 'Nama Pengeluaran';

  @override
  String get amount => 'Nominal';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterExpenseName => 'Masukkan nama pengeluaran';

  @override
  String get enterAmount => 'Masukkan nominal';

  @override
  String get startRecording => 'Mulai Pencatatan';

  @override
  String get studentIdentity => 'Identitas Mahasiswa';

  @override
  String get home => 'Beranda';

  @override
  String get reportAndSettings => 'Laporan & Pengaturan';

  @override
  String get expenseDetail => 'Detail Pengeluaran';

  @override
  String get getLocation => 'Ambil Lokasi (LBS)';

  @override
  String get saveExpense => 'Simpan Pengeluaran';

  @override
  String get language => 'Bahasa';

  @override
  String get indonesian => 'Bahasa Indonesia';

  @override
  String get english => 'Bahasa Inggris';

  @override
  String get studentProfile => 'Profil Mahasiswa';

  @override
  String get expenseSummary => 'Rekapitulasi Pengeluaran';

  @override
  String get totalTransactions => 'Total Transaksi';

  @override
  String get simulatedData => 'Simulasi';

  @override
  String get fieldRequired => 'Input tidak boleh kosong';

  @override
  String get invalidAmount => 'Masukkan angka nominal yang valid';

  @override
  String get expenseAdded => 'Pengeluaran berhasil ditambahkan';

  @override
  String get expenseDeleted => 'Pengeluaran berhasil dihapus';

  @override
  String get locationFetched => 'Titik koordinat lokasi berhasil diambil';

  @override
  String get locationFallback =>
      'Izin ditolak, menggunakan koordinat fallback kampus';

  @override
  String get noExpenses => 'Belum ada catatan pengeluaran';

  @override
  String get confirmDelete => 'Hapus pengeluaran ini?';

  @override
  String get cancel => 'Batal';
}
