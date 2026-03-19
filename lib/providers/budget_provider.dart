import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/transaction_model.dart';
import '../models/household_model.dart';
import '../services/database_service.dart';

class BudgetProvider extends ChangeNotifier {
  final _uuid = const Uuid();
  HouseholdModel _household = const HouseholdModel(
    id: 'household_1',
    name: 'عائلتي',
    ownerId: 'user_1',
    members: [],
  );
  List<TransactionModel> _transactions = [];
  String _currentUserId = 'user_1';
  bool _isLoading = true;

  BudgetProvider() {
    _loadData();
  }

  HouseholdModel get household => _household;
  List<TransactionModel> get transactions => _transactions;
  String get currentUserId => _currentUserId;
  bool get isLoading => _isLoading;

  Future<void> _loadData() async {
    _isLoading = true;
    notifyListeners();

    _household = await DatabaseService.getHousehold();
    _transactions = await DatabaseService.getTransactions();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshData() async {
    await _loadData();
  }

  void setCurrentUser(String userId) {
    _currentUserId = userId;
    notifyListeners();
  }

  // Summary calculations
  double get totalIncome => _sumActualByType(TransactionType.income);
  double get totalBills => _sumActualByType(TransactionType.bill);
  double get totalExpenses => _sumActualByType(TransactionType.expense);
  double get totalSavings => _sumActualByType(TransactionType.savings);
  double get totalDebt => _sumActualByType(TransactionType.debt);

  double get plannedIncome => _sumPlannedByType(TransactionType.income);
  double get plannedBills => _sumPlannedByType(TransactionType.bill);
  double get plannedExpenses => _sumPlannedByType(TransactionType.expense);
  double get plannedSavings => _sumPlannedByType(TransactionType.savings);
  double get plannedDebt => _sumPlannedByType(TransactionType.debt);

  double get availableBalance =>
      totalIncome -
      totalBills -
      totalExpenses -
      totalSavings -
      totalDebt +
      _household.previousMonthBalance;

  double _sumActualByType(TransactionType type) {
    return _transactions
        .where((t) => t.type == type)
        .fold(0.0, (sum, t) => sum + t.actualAmount);
  }

  double _sumPlannedByType(TransactionType type) {
    return _transactions
        .where((t) => t.type == type)
        .fold(0.0, (sum, t) => sum + t.plannedAmount);
  }

  List<TransactionModel> getByType(TransactionType type) {
    return _transactions.where((t) => t.type == type).toList();
  }

  // Category breakdown for pie charts
  Map<String, double> getExpenseBreakdown() {
    final map = <String, double>{};
    for (final t in _transactions.where((t) => t.type == TransactionType.expense)) {
      map[t.category] = (map[t.category] ?? 0) + t.actualAmount;
    }
    return map;
  }

  Map<String, double> getSavingsBreakdown() {
    final map = <String, double>{};
    for (final t in _transactions.where((t) => t.type == TransactionType.savings)) {
      map[t.category] = (map[t.category] ?? 0) + t.actualAmount;
    }
    return map;
  }

  // CRUD operations
  Future<void> addTransaction(TransactionModel transaction) async {
    final newTransaction = transaction.copyWith(id: _uuid.v4());
    await DatabaseService.insertTransaction(newTransaction);
    _transactions.add(newTransaction);
    notifyListeners();
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    await DatabaseService.updateTransaction(transaction);
    final index = _transactions.indexWhere((t) => t.id == transaction.id);
    if (index != -1) {
      _transactions[index] = transaction;
      notifyListeners();
    }
  }

  Future<void> deleteTransaction(String id) async {
    await DatabaseService.deleteTransaction(id);
    _transactions.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  // Sorted transactions for list view
  List<TransactionModel> get sortedTransactions {
    final sorted = List<TransactionModel>.from(_transactions);
    sorted.sort((a, b) => b.date.compareTo(a.date));
    return sorted;
  }

  List<TransactionModel> searchTransactions(String query) {
    if (query.isEmpty) return sortedTransactions;
    final lower = query.toLowerCase();
    return sortedTransactions.where((t) {
      return t.category.toLowerCase().contains(lower) ||
          t.categoryAr.contains(query) ||
          t.description.toLowerCase().contains(lower);
    }).toList();
  }

  Future<void> updatePreviousMonthBalance(double balance) async {
    await DatabaseService.updatePreviousMonthBalance(_household.id, balance);
    _household = HouseholdModel(
      id: _household.id,
      name: _household.name,
      ownerId: _household.ownerId,
      members: _household.members,
      savingsGoals: _household.savingsGoals,
      previousMonthBalance: balance,
    );
    notifyListeners();
  }
}
