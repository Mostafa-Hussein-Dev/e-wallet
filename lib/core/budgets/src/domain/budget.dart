import 'package:uuid/uuid.dart';

import '../../../../common/value_objects.dart';
import '../../../../presentation/resources/colors.dart';

enum BudgetAbbreviation { bank, cash, wallet }

class Budget extends Entity<BudgetId> {
  String name;
  String? abbreviation;
  int color;
  double balance;
  BudgetUserId? budgetUserId;

  Budget({
    required BudgetId id,
    this.name = '',
    this.abbreviation,
    required this.color,
    this.balance = 0,
    this.budgetUserId,
  }) : super(id);

  Budget copyWith({
    String? name,
    String? abbreviation,
    int? color,
    double? balance,
    BudgetUserId? budgetUserId,
  }) {
    return Budget(
      id: id,
      name: name ?? this.name,
      abbreviation: abbreviation ?? this.abbreviation,
      color: color ?? this.color,
      balance: balance ?? this.balance,
      budgetUserId: budgetUserId ?? this.budgetUserId,
    );
  }

  void setUserId(String userId) => budgetUserId = BudgetUserId(userId);

  factory Budget.empty() => Budget(
        id: BudgetId.auto(),
        color: AppColors.primaryColor.value,
      );

  factory Budget.inv() => Budget(
        id: BudgetId('inv'),
        name: 'Investments',
        abbreviation: 'INV',
        color: AppColors.primaryColor.value,
      );
  factory Budget.seg() => Budget(
        id: BudgetId('sec'),
        name: 'Security',
        abbreviation: 'SEC',
        color: AppColors.primaryColor.value,
      );
  factory Budget.dar() => Budget(
        id: BudgetId('con'),
        name: 'Contribution',
        abbreviation: 'CON',
        color: AppColors.primaryColor.value,
      );
  factory Budget.gap() => Budget(
        id: BudgetId('anu'),
        name: 'Planned Annual Expenses',
        abbreviation: 'ANU',
        color: AppColors.primaryColor.value,
      );
  factory Budget.sos() => Budget(
        id: BudgetId('sos'),
        name: 'Unexpected Events',
        abbreviation: 'SOS',
        color: AppColors.primaryColor.value,
      );

  static List<Budget> get defaultBudgets {
    return [
      Budget.inv(),
      Budget.seg(),
      Budget.dar(),
      Budget.gap(),
      Budget.sos(),
    ];
  }
}

class BudgetId extends AlphanumericId {
  const BudgetId(String value) : super(value);

  BudgetId.auto() : this(const Uuid().v1());
}

class BudgetUserId extends AlphanumericId {
  const BudgetUserId(String value) : super(value);

  BudgetUserId.auto() : this(const Uuid().v1());
}
