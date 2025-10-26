import '../../../../presentation/resources/colors.dart';
import 'category_model.dart';

class SubCategory extends CategoryModel {
  CategoryId categoryId;
  SubCategory({
    required CategoryId id,
    required String name,
    required int icon,
    required int color,
    double? balance,
    required this.categoryId,
  }) : super(
          id: id,
          name: name,
          icon: icon,
          color: color,
          balance: balance ?? 0,
        );

  SubCategory copyWith({
    String? name,
    int? icon,
    int? color,
    double? balance,
    CategoryId? categoryId,
  }) {
    return SubCategory(
      id: id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      balance: balance ?? this.balance,
      categoryId: categoryId ?? this.categoryId,
    );
  }

  // HOUSING

  // HOUSING

  factory SubCategory.housing() => SubCategory(
    id: CategoryId('housing'),
    name: 'Housing (general)',
    icon: 0xe318,
    color: CategoryColors.amber,
    categoryId: CategoryId('housing'),
  );

  factory SubCategory.rent() => SubCategory(
    id: CategoryId('rent'),
    name: 'Rent',
    icon: 0xe318,
    color: CategoryColors.amber,
    categoryId: CategoryId('housing'),
  );

  factory SubCategory.mortgage() => SubCategory(
    id: CategoryId('mortgage'),
    name: 'Mortgage',
    icon: 0xe318,
    color: CategoryColors.amber,
    categoryId: CategoryId('housing'),
  );

  factory SubCategory.housingServices() => SubCategory(
    id: CategoryId('housingServices'),
    name: 'Utilities',
    icon: 0xe318,
    color: CategoryColors.amber,
    categoryId: CategoryId('housing'),
  );

  factory SubCategory.admin() => SubCategory(
    id: CategoryId('admin'),
    name: 'Administration',
    icon: 0xe318,
    color: CategoryColors.amber,
    categoryId: CategoryId('housing'),
  );

  factory SubCategory.houseMaintenance() => SubCategory(
    id: CategoryId('houseMaintenance'),
    name: 'Maintenance',
    icon: 0xe318,
    color: CategoryColors.amber,
    categoryId: CategoryId('housing'),
  );

  factory SubCategory.propertyTaxes() => SubCategory(
    id: CategoryId('propertyTaxes'),
    name: 'Property tax',
    icon: 0xe318,
    color: CategoryColors.amber,
    categoryId: CategoryId('housing'),
  );

// FOOD

  factory SubCategory.food() => SubCategory(
    id: CategoryId('food'),
    name: 'Food (general)',
    icon: 0xe532,
    color: CategoryColors.red,
    categoryId: CategoryId('food'),
  );

  factory SubCategory.generalFood() => SubCategory(
    id: CategoryId('generalFood'),
    name: 'General groceries',
    icon: 0xe532,
    color: CategoryColors.red,
    categoryId: CategoryId('food'),
  );

  factory SubCategory.meats() => SubCategory(
    id: CategoryId('meats'),
    name: 'Meats',
    icon: 0xe532,
    color: CategoryColors.red,
    categoryId: CategoryId('food'),
  );

  factory SubCategory.fruitsAndVegetables() => SubCategory(
    id: CategoryId('fruitsAndVegetables'),
    name: 'Fruits and vegetables',
    icon: 0xe532,
    color: CategoryColors.red,
    categoryId: CategoryId('food'),
  );

  factory SubCategory.miscellaneous() => SubCategory(
    id: CategoryId('miscellaneous'),
    name: 'Others',
    icon: 0xe532,
    color: CategoryColors.red,
    categoryId: CategoryId('food'),
  );

// TRANSPORTATION

  factory SubCategory.transportation() => SubCategory(
    id: CategoryId('transportation'),
    name: 'Transportation (general)',
    icon: 0xf6b0,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.publicTransport() => SubCategory(
    id: CategoryId('publicTransport'),
    name: 'Public transportation',
    icon: 0xf6b0,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.uber() => SubCategory(
    id: CategoryId('uber'),
    name: 'Uber / Taxi',
    icon: 0xf880,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.tolls() => SubCategory(
    id: CategoryId('tolls'),
    name: 'Tolls',
    icon: 0xf0242,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.gas() => SubCategory(
    id: CategoryId('gas'),
    name: 'Gasoline',
    icon: 0xf86d,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.parking() => SubCategory(
    id: CategoryId('parking'),
    name: 'Parking',
    icon: 0xf876,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.carCredit() => SubCategory(
    id: CategoryId('carCredit'),
    name: 'Car installment',
    icon: 0xf618,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.carAssurance() => SubCategory(
    id: CategoryId('carAssurance'),
    name: 'Car insurance',
    icon: 0xf013e,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.carTaxes() => SubCategory(
    id: CategoryId('carTaxes'),
    name: 'Car tax',
    icon: 0xf021b,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.maintenance() => SubCategory(
    id: CategoryId('maintenance'),
    name: 'Maintenance',
    icon: 0xf619,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

  factory SubCategory.carWash() => SubCategory(
    id: CategoryId('carWash'),
    name: 'Car wash',
    icon: 0xf867,
    color: CategoryColors.blue_grey,
    categoryId: CategoryId('transportation'),
  );

// HEALTH CARE

  factory SubCategory.healthCare() => SubCategory(
    id: CategoryId('healthCare'),
    name: 'Healthcare (general)',
    icon: 0xf013e,
    color: CategoryColors.cyan,
    categoryId: CategoryId('healthCare'),
  );

  factory SubCategory.publicHealth() => SubCategory(
    id: CategoryId('publicHealth'),
    name: 'Health Insurance / Social security',
    icon: 0xf013e,
    color: CategoryColors.cyan,
    categoryId: CategoryId('healthCare'),
  );

  factory SubCategory.healthCarePlan() => SubCategory(
    id: CategoryId('healthCarePlan'),
    name: 'Prepaid Medicine',
    icon: 0xf7df,
    color: CategoryColors.cyan,
    categoryId: CategoryId('healthCare'),
  );

  factory SubCategory.medicalAppointments() => SubCategory(
    id: CategoryId('medicalAppointments'),
    name: 'Medical Appointments',
    icon: 0xf7de,
    color: CategoryColors.cyan,
    categoryId: CategoryId('healthCare'),
  );

  factory SubCategory.medicines() => SubCategory(
    id: CategoryId('medicines'),
    name: 'Medicines',
    icon: 0xe3d9,
    color: CategoryColors.cyan,
    categoryId: CategoryId('healthCare'),
  );

// SERVICES

  factory SubCategory.services() => SubCategory(
    id: CategoryId('services'),
    name: 'Services (general)',
    icon: 0xf0078,
    color: CategoryColors.indigo,
    categoryId: CategoryId('services'),
  );

  factory SubCategory.cellPhonePlan() => SubCategory(
    id: CategoryId('cellPhonePlan'),
    name: 'Cell phone plan',
    icon: 0xf0078,
    color: CategoryColors.indigo,
    categoryId: CategoryId('services'),
  );

  factory SubCategory.homePlan() => SubCategory(
    id: CategoryId('homePlan'),
    name: 'Home plan (Wifi, TV)',
    icon: 0xe6e7,
    color: CategoryColors.indigo,
    categoryId: CategoryId('services'),
  );

  factory SubCategory.subscriptions() => SubCategory(
    id: CategoryId('subscriptions'),
    name: 'Subscriptions',
    icon: 0xf860,
    color: CategoryColors.indigo,
    categoryId: CategoryId('services'),
  );

  factory SubCategory.otherServices() => SubCategory(
    id: CategoryId('otherServices'),
    name: 'Other services',
    icon: 0xf7f4,
    color: CategoryColors.indigo,
    categoryId: CategoryId('services'),
  );

// RECREATION

  factory SubCategory.recreation() => SubCategory(
    id: CategoryId('recreation'),
    name: 'Recreation (general)',
    icon: 0xf0112,
    color: CategoryColors.purple,
    categoryId: CategoryId('recreation'),
  );

  factory SubCategory.restaurants() => SubCategory(
    id: CategoryId('restaurants'),
    name: 'Restaurants',
    icon: 0xf0112,
    color: CategoryColors.purple,
    categoryId: CategoryId('recreation'),
  );

  factory SubCategory.cinema() => SubCategory(
    id: CategoryId('cinema'),
    name: 'Cinema',
    icon: 0xed7e,
    color: CategoryColors.purple,
    categoryId: CategoryId('recreation'),
  );

  factory SubCategory.events() => SubCategory(
    id: CategoryId('events'),
    name: 'Other events',
    icon: 0xe23e,
    color: CategoryColors.purple,
    categoryId: CategoryId('recreation'),
  );

  factory SubCategory.travels() => SubCategory(
    id: CategoryId('travels'),
    name: 'Travels',
    icon: 0xf54c,
    color: CategoryColors.purple,
    categoryId: CategoryId('recreation'),
  );


  // ??????  SHOPPING

  factory SubCategory.shopping() => SubCategory(
        id: CategoryId('shopping'),
        name: 'Shopping (general)',
        icon: 0xf016f,
        color: CategoryColors.blue,
        categoryId: CategoryId('shopping'),
      );

  factory SubCategory.clothes() => SubCategory(
        id: CategoryId('clothes'),
        name: 'Clothes',
        icon: 0xf016f,
        color: CategoryColors.blue,
        categoryId: CategoryId('shopping'),
      );

  factory SubCategory.home() => SubCategory(
        id: CategoryId('home'),
        name: 'Home',
        icon: 0xf0036,
        color: CategoryColors.blue,
        categoryId: CategoryId('shopping'),
      );

  factory SubCategory.electronics() => SubCategory(
        id: CategoryId('electronics'),
        name: 'Electronicos',
        icon: 0xf664,
        color: CategoryColors.blue,
        categoryId: CategoryId('shopping'),
      );

  factory SubCategory.healthAndBeauty() => SubCategory(
        id: CategoryId('healthAndBeauty'),
        name: 'Care and Beauty',
        icon: 0xf016f,
        color: CategoryColors.blue,
        categoryId: CategoryId('shopping'),
      );

  factory SubCategory.accessories() => SubCategory(
        id: CategoryId('accessories'),
        name: 'Accesories',
        icon: 0xf016f,
        color: CategoryColors.blue,
        categoryId: CategoryId('shopping'),
      );

  factory SubCategory.gifts() => SubCategory(
        id: CategoryId('gifts'),
        name: 'Gifts',
        icon: 0xf61a,
        color: CategoryColors.blue,
        categoryId: CategoryId('shopping'),
      );

  // ??????  FINANCIAL

  factory SubCategory.financial() => SubCategory(
        id: CategoryId('financial'),
        name: 'Financial Expenses (general)',
        icon: 0xf58f,
        color: CategoryColors.green,
        categoryId: CategoryId('financial'),
      );

  factory SubCategory.loans() => SubCategory(
        id: CategoryId('loans'),
        name: 'Loans',
        icon: 0xf58f,
        color: CategoryColors.green,
        categoryId: CategoryId('financial'),
      );

  factory SubCategory.creditCards() => SubCategory(
        id: CategoryId('creditCards'),
        name: 'Credit Cards',
        icon: 0xe19f,
        color: CategoryColors.green,
        categoryId: CategoryId('financial'),
      );

  factory SubCategory.assurances() => SubCategory(
        id: CategoryId('assurances'),
        name: 'Assurance',
        icon: 0xf013e,
        color: CategoryColors.green,
        categoryId: CategoryId('financial'),
      );

  factory SubCategory.taxes() => SubCategory(
        id: CategoryId('taxes'),
        name: 'Taxes',
        icon: 0xf6ce,
        color: CategoryColors.green,
        categoryId: CategoryId('financial'),
      );

  // ??????  EDUCATION

  factory SubCategory.education() => SubCategory(
        id: CategoryId('education'),
        name: 'Education (general)',
        icon: 63568,
        color: CategoryColors.deep_purple,
        categoryId: CategoryId('education'),
      );

  factory SubCategory.books() => SubCategory(
        id: CategoryId('books'),
        name: 'Library',
        icon: 63568,
        color: CategoryColors.deep_purple,
        categoryId: CategoryId('education'),
      );

  factory SubCategory.courses() => SubCategory(
        id: CategoryId('courses'),
        name: 'Courses',
        icon: 63568,
        color: CategoryColors.deep_purple,
        categoryId: CategoryId('education'),
      );

  factory SubCategory.educationalEvents() => SubCategory(
        id: CategoryId('educationalEvents'),
        name: 'Education Events',
        icon: 63568,
        color: CategoryColors.deep_purple,
        categoryId: CategoryId('education'),
      );

  factory SubCategory.university() => SubCategory(
        id: CategoryId('university'),
        name: 'University',
        icon: 63568,
        color: CategoryColors.deep_purple,
        categoryId: CategoryId('education'),
      );

  factory SubCategory.educationLoan() => SubCategory(
        id: CategoryId('educationLoan'),
        name: 'Education Loan',
        icon: 63568,
        color: CategoryColors.deep_purple,
        categoryId: CategoryId('education'),
      );

  // ??????  CONTRIBUTION

  factory SubCategory.contribution() => SubCategory(
        id: CategoryId('contribution'),
        name: 'Contribution (general)',
        icon: 983707,
        color: CategoryColors.pink,
        categoryId: CategoryId('contribution'),
      );

  factory SubCategory.donations() => SubCategory(
        id: CategoryId('donations'),
        name: 'Donations',
        icon: 983707,
        color: CategoryColors.pink,
        categoryId: CategoryId('contribution'),
      );

  factory SubCategory.offering() => SubCategory(
        id: CategoryId('offering'),
        name: 'Offering',
        icon: 983707,
        color: CategoryColors.pink,
        categoryId: CategoryId('contribution'),
      );

  factory SubCategory.tips() => SubCategory(
        id: CategoryId('tips'),
        name: 'Tips',
        icon: 983707,
        color: CategoryColors.pink,
        categoryId: CategoryId('contribution'),
      );

  // ??????  INVESTMENTS

  factory SubCategory.investments() => SubCategory(
        id: CategoryId('investments'),
        name: 'Investments (general)',
        icon: 63513,
        color: CategoryColors.teal,
        categoryId: CategoryId('investments'),
      );

  factory SubCategory.realEstate() => SubCategory(
        id: CategoryId('realEstate'),
        name: 'Real Estate',
        icon: 983697,
        color: CategoryColors.teal,
        categoryId: CategoryId('investments'),
      );

  factory SubCategory.stocks() => SubCategory(
        id: CategoryId('stocks'),
        name: 'Stocks',
        icon: 63513,
        color: CategoryColors.teal,
        categoryId: CategoryId('investments'),
      );

  factory SubCategory.shares() => SubCategory(
        id: CategoryId('shares'),
        name: 'Shares',
        icon: 63513,
        color: CategoryColors.teal,
        categoryId: CategoryId('investments'),
      );

  factory SubCategory.financialInvestments() => SubCategory(
        id: CategoryId('financialInvestments'),
        name: 'Financial Investments',
        icon: 63513,
        color: CategoryColors.teal,
        categoryId: CategoryId('investments'),
      );

  factory SubCategory.nfts() => SubCategory(
        id: CategoryId('nfts'),
        name: 'NFTs',
        icon: 62849,
        color: CategoryColors.teal,
        categoryId: CategoryId('investments'),
      );

  factory SubCategory.crypto() => SubCategory(
        id: CategoryId('crypto'),
        name: 'Crypto',
        icon: 59060,
        color: CategoryColors.teal,
        categoryId: CategoryId('investments'),
      );

  // !!!!!!!  SALARY

  factory SubCategory.salary() => SubCategory(
        id: CategoryId('salary'),
        name: 'Salary (general)',
        icon: 0xf58f,
        color: CategoryColors.amber,
        categoryId: CategoryId('salary'),
      );

  // !!!!!!!  RENT

  factory SubCategory.rental() => SubCategory(
        id: CategoryId('rental'),
        name: 'Rent (general)',
        icon: 0xf58f,
        color: CategoryColors.blue_grey,
        categoryId: CategoryId('rental'),
      );

  // !!!!!!!  BUSINESS

  factory SubCategory.business() => SubCategory(
        id: CategoryId('business'),
        name: 'Bussiness (general)',
        icon: 0xf58f,
        color: CategoryColors.cyan,
        categoryId: CategoryId('business'),
      );

  // !!!!!!!  OCASSIONAL

  factory SubCategory.occasional() => SubCategory(
        id: CategoryId('occasional'),
        name: 'Occasional (general)',
        icon: 0xf58f,
        color: CategoryColors.blue,
        categoryId: CategoryId('occasional'),
      );

  // !!!!!!!  GIFT

  factory SubCategory.gift() => SubCategory(
        id: CategoryId('gift'),
        name: 'Gift (general)',
        icon: 0xf58f,
        color: CategoryColors.teal,
        categoryId: CategoryId('gift'),
      );

  static List<SubCategory> allSubCategories = [
    ...housingSubCategories,
    ...foodSubCategories,
    ...transportationSubCategories,
    ...healthCareSubCategories,
    ...servicesSubCategories,
    ...recreationSubCategories,
    ...shoppingSubCategories,
    ...financialSubCategories,
    ...educationSubCategories,
    ...contributionSubCategories,
    ...investmentsSubCategories,
    ...incomeSubCategories
  ];

  static List<SubCategory> housingSubCategories = [
    SubCategory.housing(),
    SubCategory.rent(),
    SubCategory.housingServices(),
    SubCategory.admin(),
    SubCategory.houseMaintenance(),
    SubCategory.propertyTaxes(),
  ];

  static List<SubCategory> foodSubCategories = [
    SubCategory.food(),
    SubCategory.generalFood(),
    SubCategory.meats(),
    SubCategory.fruitsAndVegetables(),
    SubCategory.miscellaneous(),
  ];

  static List<SubCategory> transportationSubCategories = [
    SubCategory.transportation(),
    SubCategory.publicTransport(),
    SubCategory.uber(),
    SubCategory.tolls(),
    SubCategory.gas(),
    SubCategory.parking(),
    SubCategory.carCredit(),
    SubCategory.carAssurance(),
    SubCategory.carTaxes(),
    SubCategory.maintenance(),
    SubCategory.carWash(),
  ];

  static List<SubCategory> healthCareSubCategories = [
    SubCategory.healthCare(),
    SubCategory.publicHealth(),
    SubCategory.healthCarePlan(),
    SubCategory.medicalAppointments(),
    SubCategory.medicines(),
  ];

  static List<SubCategory> servicesSubCategories = [
    SubCategory.services(),
    SubCategory.cellPhonePlan(),
    SubCategory.homePlan(),
    SubCategory.subscriptions(),
    SubCategory.otherServices(),
  ];

  static List<SubCategory> recreationSubCategories = [
    SubCategory.recreation(),
    SubCategory.restaurants(),
    SubCategory.cinema(),
    SubCategory.events(),
    SubCategory.travels(),
  ];

  static List<SubCategory> shoppingSubCategories = [
    SubCategory.shopping(),
    SubCategory.clothes(),
    SubCategory.home(),
    SubCategory.electronics(),
    SubCategory.healthAndBeauty(),
    SubCategory.accessories(),
    SubCategory.gifts(),
  ];

  static List<SubCategory> financialSubCategories = [
    SubCategory.financial(),
    SubCategory.loans(),
    SubCategory.creditCards(),
    SubCategory.assurances(),
    SubCategory.taxes(),
  ];

  static List<SubCategory> educationSubCategories = [
    SubCategory.education(),
    SubCategory.books(),
    SubCategory.courses(),
    SubCategory.educationalEvents(),
    SubCategory.university(),
    SubCategory.educationLoan(),
  ];

  static List<SubCategory> contributionSubCategories = [
    SubCategory.contribution(),
    SubCategory.donations(),
    SubCategory.offering(),
    SubCategory.tips(),
  ];

  static List<SubCategory> investmentsSubCategories = [
    SubCategory.investments(),
    SubCategory.realEstate(),
    SubCategory.stocks(),
    SubCategory.shares(),
    SubCategory.financialInvestments(),
    SubCategory.nfts(),
    SubCategory.crypto(),
  ];

  static List<SubCategory> incomeSubCategories = [
    SubCategory.salary(),
    SubCategory.rental(),
    SubCategory.business(),
    SubCategory.occasional(),
    SubCategory.gift(),
  ];
}
