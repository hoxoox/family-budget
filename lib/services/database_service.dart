import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/transaction_model.dart';
import '../models/household_model.dart';

class DatabaseService {
  static Database? _database;
  static const String _dbName = 'family_budget.db';
  static const int _dbVersion = 1;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE transactions(
        id TEXT PRIMARY KEY,
        householdId TEXT NOT NULL,
        userId TEXT NOT NULL,
        type TEXT NOT NULL,
        category TEXT NOT NULL,
        categoryAr TEXT NOT NULL,
        plannedAmount REAL NOT NULL,
        actualAmount REAL NOT NULL,
        description TEXT DEFAULT '',
        date TEXT NOT NULL,
        paymentMethod TEXT DEFAULT ''
      )
    ''');

    await db.execute('''
      CREATE TABLE household(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        ownerId TEXT NOT NULL,
        previousMonthBalance REAL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE members(
        id TEXT PRIMARY KEY,
        householdId TEXT NOT NULL,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        role TEXT DEFAULT 'editor',
        isActive INTEGER DEFAULT 1,
        avatarUrl TEXT DEFAULT '',
        FOREIGN KEY (householdId) REFERENCES household(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE savings_goals(
        id TEXT PRIMARY KEY,
        householdId TEXT NOT NULL,
        name TEXT NOT NULL,
        nameAr TEXT NOT NULL,
        targetAmount REAL NOT NULL,
        currentAmount REAL DEFAULT 0,
        FOREIGN KEY (householdId) REFERENCES household(id)
      )
    ''');

    // Insert default household
    await db.insert('household', {
      'id': 'household_1',
      'name': 'عائلتي',
      'ownerId': 'user_1',
      'previousMonthBalance': 0,
    });

    // Insert default member
    await db.insert('members', {
      'id': 'user_1',
      'householdId': 'household_1',
      'name': 'أنا',
      'email': 'me@example.com',
      'role': 'owner',
      'isActive': 1,
      'avatarUrl': '',
    });

    // Insert default savings goals
    await db.insert('savings_goals', {
      'id': 'goal_1',
      'householdId': 'household_1',
      'name': 'Emergency',
      'nameAr': 'الطوارئ',
      'targetAmount': 10000,
      'currentAmount': 0,
    });

    await db.insert('savings_goals', {
      'id': 'goal_2',
      'householdId': 'household_1',
      'name': 'Laptop',
      'nameAr': 'اللاب توب',
      'targetAmount': 5000,
      'currentAmount': 0,
    });
  }

  // --- Transactions CRUD ---

  static Future<List<TransactionModel>> getTransactions() async {
    final db = await database;
    final maps = await db.query('transactions', orderBy: 'date DESC');
    return maps.map((map) => TransactionModel.fromMap(map)).toList();
  }

  static Future<void> insertTransaction(TransactionModel transaction) async {
    final db = await database;
    await db.insert(
      'transactions',
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<void> updateTransaction(TransactionModel transaction) async {
    final db = await database;
    await db.update(
      'transactions',
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  static Future<void> deleteTransaction(String id) async {
    final db = await database;
    await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }

  // --- Household ---

  static Future<HouseholdModel> getHousehold() async {
    final db = await database;
    final householdMaps = await db.query('household', limit: 1);

    if (householdMaps.isEmpty) {
      return const HouseholdModel(
        id: 'household_1',
        name: 'عائلتي',
        ownerId: 'user_1',
        members: [],
      );
    }

    final h = householdMaps.first;
    final members = await _getMembers(h['id'] as String);
    final goals = await _getSavingsGoals(h['id'] as String);

    return HouseholdModel(
      id: h['id'] as String,
      name: h['name'] as String,
      ownerId: h['ownerId'] as String,
      members: members,
      savingsGoals: goals,
      previousMonthBalance: (h['previousMonthBalance'] as num?)?.toDouble() ?? 0,
    );
  }

  static Future<List<HouseholdMember>> _getMembers(String householdId) async {
    final db = await database;
    final maps = await db.query(
      'members',
      where: 'householdId = ?',
      whereArgs: [householdId],
    );

    return maps
        .map((m) => HouseholdMember(
              id: m['id'] as String,
              name: m['name'] as String,
              email: m['email'] as String,
              role: m['role'] as String? ?? 'editor',
              isActive: (m['isActive'] as int?) == 1,
              avatarUrl: m['avatarUrl'] as String? ?? '',
            ))
        .toList();
  }

  static Future<List<SavingsGoal>> _getSavingsGoals(String householdId) async {
    final db = await database;
    final maps = await db.query(
      'savings_goals',
      where: 'householdId = ?',
      whereArgs: [householdId],
    );

    return maps
        .map((m) => SavingsGoal(
              id: m['id'] as String,
              name: m['name'] as String,
              nameAr: m['nameAr'] as String,
              targetAmount: (m['targetAmount'] as num).toDouble(),
              currentAmount: (m['currentAmount'] as num).toDouble(),
            ))
        .toList();
  }

  // --- Members ---

  static Future<void> addMember(String householdId, HouseholdMember member) async {
    final db = await database;
    await db.insert('members', {
      'id': member.id,
      'householdId': householdId,
      'name': member.name,
      'email': member.email,
      'role': member.role,
      'isActive': member.isActive ? 1 : 0,
      'avatarUrl': member.avatarUrl,
    });
  }

  // --- Savings Goals ---

  static Future<void> updateSavingsGoal(SavingsGoal goal) async {
    final db = await database;
    await db.update(
      'savings_goals',
      {
        'name': goal.name,
        'nameAr': goal.nameAr,
        'targetAmount': goal.targetAmount,
        'currentAmount': goal.currentAmount,
      },
      where: 'id = ?',
      whereArgs: [goal.id],
    );
  }

  static Future<void> updatePreviousMonthBalance(
      String householdId, double balance) async {
    final db = await database;
    await db.update(
      'household',
      {'previousMonthBalance': balance},
      where: 'id = ?',
      whereArgs: [householdId],
    );
  }
}
