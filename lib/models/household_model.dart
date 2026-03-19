class HouseholdMember {
  final String id;
  final String name;
  final String email;
  final String role;
  final bool isActive;
  final String avatarUrl;

  const HouseholdMember({
    required this.id,
    required this.name,
    required this.email,
    this.role = 'editor',
    this.isActive = true,
    this.avatarUrl = '',
  });
}

class SavingsGoal {
  final String id;
  final String name;
  final String nameAr;
  final double targetAmount;
  final double currentAmount;

  const SavingsGoal({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.targetAmount,
    required this.currentAmount,
  });

  double get progress =>
      targetAmount > 0 ? (currentAmount / targetAmount).clamp(0.0, 1.0) : 0.0;

  int get progressPercent => (progress * 100).round();
}

class HouseholdModel {
  final String id;
  final String name;
  final String ownerId;
  final List<HouseholdMember> members;
  final List<SavingsGoal> savingsGoals;
  final double previousMonthBalance;

  const HouseholdModel({
    required this.id,
    required this.name,
    required this.ownerId,
    required this.members,
    this.savingsGoals = const [],
    this.previousMonthBalance = 0,
  });
}
