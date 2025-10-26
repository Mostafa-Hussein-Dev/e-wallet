import 'package:uuid/uuid.dart';

import '../../../../common/value_objects.dart';
import '../../../../presentation/resources/colors.dart';
import '../../domain.dart';

enum CategoryType { expense, income }

class Category extends CategoryModel {
  CategoryType type;
  CategoryUserId? categoryUserId;

  Category({
    required CategoryId id,
    String name = '',
    required int icon,
    required int color,
    double? balance,
    required this.type,
    this.categoryUserId,
  }) : super(
          id: id,
          name: name,
          icon: icon,
          color: color,
          balance: balance ?? 0,
        );

  Category copyWith({
    String? name,
    int? icon,
    int? color,
    double? balance,
    CategoryType? type,
    CategoryUserId? categoryUserId,
  }) {
    return Category(
      id: id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      balance: balance ?? this.balance,
      type: type ?? this.type,
      categoryUserId: categoryUserId ?? this.categoryUserId,
    );
  }

  void setUserId(String userId) => categoryUserId = CategoryUserId(userId);

  factory Category.empty() => Category(
        id: CategoryId.auto(),
        icon: 0xe5f9,
        color: AppColors.primaryColor.value,
        type: CategoryType.expense,
      );

  // Expense Categories

  factory Category.housing() => Category(
        id: CategoryId('housing'),
        name: 'Housing',
        icon: 0xe318,
        color: CategoryColors.amber,
        type: CategoryType.expense,
      );

  factory Category.food() => Category(
        id: CategoryId('food'),
        name: 'Food',
        icon: 0xe532,
        color: CategoryColors.red,
        type: CategoryType.expense,
      );

  factory Category.transportation() => Category(
        id: CategoryId('transportation'),
        name: 'Transportation',
        icon: 0xf6b2,
        color: CategoryColors.blue_grey,
        type: CategoryType.expense,
      );

  factory Category.healthCare() => Category(
        id: CategoryId('healthCare'),
        name: 'Health Care',
        icon: 0xf86f,
        color: CategoryColors.cyan,
        type: CategoryType.expense,
      );

  factory Category.services() => Category(
        id: CategoryId('services'),
        name: 'Services',
        icon: 0xe6e7,
        color: CategoryColors.indigo,
        type: CategoryType.expense,
      );

  factory Category.recreation() => Category(
        id: CategoryId('recreation'),
        name: 'Recreation',
        icon: 0xf736,
        color: CategoryColors.purple,
        type: CategoryType.expense,
      );

  factory Category.shopping() => Category(
        id: CategoryId('shopping'),
        name: 'Shopping',
        icon: 0xf016f,
        color: CategoryColors.blue,
        type: CategoryType.expense,
      );

  factory Category.financial() => Category(
        id: CategoryId('financial'),
        name: 'Financials',
        icon: 0xf58f,
        color: CategoryColors.green,
        type: CategoryType.expense,
      );

  factory Category.education() => Category(
        id: CategoryId('education'),
        name: 'Education',
        icon: 63568,
        color: CategoryColors.deep_purple,
        type: CategoryType.expense,
      );

  factory Category.contribution() => Category(
        id: CategoryId('contribution'),
        name: 'Contribution',
        icon: 983707,
        color: CategoryColors.pink,
        type: CategoryType.expense,
      );

  factory Category.dependents() => Category(
        id: CategoryId('dependents'),
        name: 'Dependents',
        icon: 63036,
        color: CategoryColors.orange,
        type: CategoryType.expense,
      );

  factory Category.investments() => Category(
        id: CategoryId('investments'),
        name: 'Investments',
        icon: 63513,
        color: CategoryColors.teal,
        type: CategoryType.expense,
      );

  // Income Categories

  factory Category.salary() => Category(
        id: CategoryId('salary'),
        name: 'Salary',
        icon: 0xf58f,
        color: CategoryColors.amber,
        type: CategoryType.income,
      );

  factory Category.rental() => Category(
        id: CategoryId('rental'),
        name: 'Rental',
        icon: 0xf58f,
        color: CategoryColors.blue_grey,
        type: CategoryType.income,
      );

  factory Category.business() => Category(
        id: CategoryId('business'),
        name: 'Bussiness',
        icon: 0xf58f,
        color: CategoryColors.cyan,
        type: CategoryType.income,
      );

  factory Category.occasional() => Category(
        id: CategoryId('occasional'),
        name: 'Ocassional',
        icon: 0xf58f,
        color: CategoryColors.blue,
        type: CategoryType.income,
      );

  factory Category.gift() => Category(
        id: CategoryId('gift'),
        name: 'Gifts',
        icon: 0xf58f,
        color: CategoryColors.teal,
        type: CategoryType.income,
      );

  static List<Category> get defaultCategories {
    return [
      Category.housing(),
      Category.food(),
      Category.transportation(),
      Category.healthCare(),
      Category.services(),
      Category.recreation(),
      Category.shopping(),
      Category.financial(),
      Category.education(),
      Category.contribution(),
      Category.dependents(),
      Category.investments(),
      Category.salary(),
      Category.rental(),
      Category.business(),
      Category.occasional(),
      Category.gift(),
    ];
  }
}

class CategoryUserId extends AlphanumericId {
  const CategoryUserId(String value) : super(value);

  CategoryUserId.auto() : this(const Uuid().v1());
}
