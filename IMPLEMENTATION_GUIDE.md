# 🏗️ Split Wise - Clean Architecture Implementation Guide

## 📋 Overview

Ứng dụng quản lý chi tiêu cá nhân và nhóm với Clean Architecture, không yêu cầu đăng nhập.

### Tính Năng Chính:
- ✅ **Tab Cá nhân**: Quản lý thu chi cá nhân với danh mục
- ✅ **Tab Nhóm**: Chia tiền nhóm tự động
- ✅ **Gradient Design**: UI gradient tím/hồng hiện đại
- ✅ **Offline-first**: Lưu trữ local, không cần backend
- ✅ **No Authentication**: Sử dụng ngay không cần đăng ký

## 🏛️ Architecture Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   ├── category_constants.dart
│   │   └── color_constants.dart
│   ├── error/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── themes/
│   │   └── app_theme.dart (Gradient theme)
│   ├── usecases/
│   │   └── usecase.dart
│   └── utils/
│       ├── currency_formatter.dart
│       ├── date_formatter.dart
│       └── logger.dart
│
├── config/
│   ├── di/
│   │   └── injection.dart
│   └── routes/
│       ├── app_routes.dart
│       └── app_router.dart
│
└── features/
    ├── personal/                    # Personal expense tracking
    │   ├── data/
    │   │   ├── datasources/
    │   │   │   └── transaction_local_datasource.dart
    │   │   ├── models/
    │   │   │   └── transaction_model.dart
    │   │   └── repositories/
    │   │       └── transaction_repository_impl.dart
    │   ├── domain/
    │   │   ├── entities/
    │   │   │   └── transaction.dart
    │   │   ├── repositories/
    │   │   │   └── transaction_repository.dart
    │   │   └── usecases/
    │   │       ├── add_transaction.dart
    │   │       ├── get_transactions.dart
    │   │       ├── delete_transaction.dart
    │   │       └── get_statistics.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── transaction_provider.dart
    │       ├── pages/
    │       │   └── personal_tab.dart
    │       └── widgets/
    │           ├── balance_card.dart
    │           ├── transaction_list_item.dart
    │           └── add_transaction_modal.dart
    │
    ├── group/                       # Group expense splitting
    │   ├── data/
    │   │   ├── datasources/
    │   │   │   └── group_local_datasource.dart
    │   │   ├── models/
    │   │   │   ├── group_model.dart
    │   │   │   └── member_model.dart
    │   │   └── repositories/
    │   │       └── group_repository_impl.dart
    │   ├── domain/
    │   │   ├── entities/
    │   │   │   ├── group.dart
    │   │   │   └── member.dart
    │   │   ├── repositories/
    │   │   │   └── group_repository.dart
    │   │   └── usecases/
    │   │       ├── add_group.dart
    │   │       ├── get_groups.dart
    │   │       ├── update_group_status.dart
    │   │       └── calculate_split.dart
    │   └── presentation/
    │       ├── providers/
    │       │   └── group_provider.dart
    │       ├── pages/
    │       │   └── group_tab.dart
    │       └── widgets/
    │           ├── group_card.dart
    │           └── add_group_modal.dart
    │
    └── home/
        └── presentation/
            ├── pages/
            │   └── home_page.dart (Main navigation)
            └── widgets/
                ├── gradient_header.dart
                └── tab_navigation.dart
```

## 🎨 Design System

### Colors (Gradient Theme)
```dart
// Primary Gradient
const primaryGradient = LinearGradient(
  colors: [Color(0xFF6366F1), Color(0xFF9333EA)], // Indigo to Purple
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const secondaryGradient = LinearGradient(
  colors: [Color(0xFF9333EA), Color(0xFFEC4899)], // Purple to Pink
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

// Background
const backgroundColor = Color(0xFFF8FAFC); // Light gray-blue

// Card colors
const cardWhite = Colors.white;
const incomeColor = Color(0xFF10B981); // Green
const expenseColor = Color(0xFFEF4444); // Red
```

### Typography
```dart
// Headings
displayLarge: 24px, bold, white (for gradient header)
titleLarge: 18px, semi-bold
bodyLarge: 16px, regular
bodySmall: 14px, regular

// Numbers (amounts)
headline: 20px, bold, colored (income/expense)
```

## 📦 Data Models

### Transaction Model
```dart
class TransactionModel {
  final String id;
  final String type; // 'income' or 'expense'
  final double amount;
  final String category;
  final String note;
  final String date; // ISO String
  final String createdAt;

  // toJson(), fromJson(), toEntity()
}
```

### Group Model
```dart
class GroupModel {
  final String id;
  final String name;
  final double totalAmount;
  final List<MemberModel> members;
  final bool isSettled;
  final String createdAt;

  // toJson(), fromJson(), toEntity()
}
```

## 💾 Local Storage Strategy

### Using SharedPreferences
```dart
// Keys
const String KEY_TRANSACTIONS = 'transactions';
const String KEY_GROUPS = 'groups';

// Store as JSON list
await prefs.setString(KEY_TRANSACTIONS, jsonEncode(transactions));

// Retrieve and parse
final String? data = prefs.getString(KEY_TRANSACTIONS);
final List transactions = jsonDecode(data);
```

## 🔄 State Management with Provider

### TransactionProvider
```dart
class TransactionProvider extends ChangeNotifier {
  List<Transaction> _transactions = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Transaction> get transactions => _transactions;
  double get totalIncome => ...;
  double get totalExpense => ...;
  double get balance => totalIncome - totalExpense;

  // Methods
  Future<void> loadTransactions();
  Future<void> addTransaction(Transaction transaction);
  Future<void> deleteTransaction(String id);
  
  // Statistics
  Map<String, double> getCategoryStatistics();
}
```

### GroupProvider
```dart
class GroupProvider extends ChangeNotifier {
  List<Group> _groups = [];
  
  // Getters
  List<Group> get groups => _groups;
  List<Group> get activeGroups => groups.where((g) => !g.isSettled);
  List<Group> get settledGroups => groups.where((g) => g.isSettled);

  // Methods
  Future<void> loadGroups();
  Future<void> addGroup(Group group);
  Future<void> markAsSettled(String groupId);
  
  // Calculate
  double calculateYourShare(Group group);
}
```

## 🎯 Key UI Components

### 1. Gradient Header (HomePage)
```dart
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [Color(0xFF6366F1), Color(0xFF9333EA)],
    ),
    borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
  ),
  child: SafeArea(
    child: Column(
      children: [
        // Title
        // Balance Cards (3 columns: Income, Expense, Balance)
      ],
    ),
  ),
)
```

### 2. Balance Cards
```dart
Row(
  children: [
    BalanceCard(
      icon: TrendingUp,
      label: 'Thu',
      amount: totalIncome,
      color: Colors.green,
    ),
    BalanceCard(
      icon: TrendingDown,
      label: 'Chi',
      amount: totalExpense,
      color: Colors.red,
    ),
    BalanceCard(
      icon: Wallet,
      label: 'Còn lại',
      amount: balance,
      gradient: true, // White card with gradient text
    ),
  ],
)
```

### 3. Transaction List Item
```dart
Container(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [...],
  ),
  child: Row(
    children: [
      // Icon (↗ income, ↘ expense)
      Column(
        children: [
          Text(category),
          Text(note, style: smallGray),
          Text(date, style: tiny Gray),
        ],
      ),
      Text(
        amount,
        style: bold(income ? green : red),
      ),
    ],
  ),
)
```

### 4. Add Transaction Modal
```dart
showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  backgroundColor: Colors.transparent,
  builder: (context) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    ),
    child: Column(
      children: [
        // Income/Expense Toggle
        // Amount Input
        // Category Input
        // Note Input
        // Date Picker
        // Add Button (Gradient)
      ],
    ),
  ),
);
```

### 5. Group Card
```dart
Container(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
  ),
  child: Column(
    children: [
      // Group name + settled badge
      Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(...), // Light gradient background
        ),
        child: Column(
          children: [
            Text('Tổng chi phí: ${total}'),
            Text('Bạn phải trả: ${yourShare}', style: large+bold),
          ],
        ),
      ),
      // Members chips
      Wrap(
        children: members.map((m) => Chip(label: m.name)),
      ),
    ],
  ),
)
```

## 🚀 Implementation Steps

### Phase 1: Core Setup ✅ (Already done)
- [x] Project structure
- [x] Dependencies
- [x] Core utilities
- [x] Themes (need gradient update)
- [x] DI setup

### Phase 2: Domain Layer (Next)
- [ ] Transaction entity
- [ ] Group & Member entities
- [ ] Repository interfaces
- [ ] Use cases

### Phase 3: Data Layer
- [ ] Local data sources (SharedPreferences)
- [ ] Models with JSON serialization
- [ ] Repository implementations

### Phase 4: Presentation - Personal Tab
- [ ] TransactionProvider
- [ ] Personal tab UI
- [ ] Balance cards
- [ ] Transaction list
- [ ] Add transaction modal

### Phase 5: Presentation - Group Tab
- [ ] GroupProvider
- [ ] Group tab UI
- [ ] Group cards
- [ ] Add group modal

### Phase 6: Home & Navigation
- [ ] HomePage with tabs
- [ ] Gradient header
- [ ] Tab navigation
- [ ] Animations

### Phase 7: Polish
- [ ] Statistics
- [ ] Empty states
- [ ] Loading states
- [ ] Error handling
- [ ] Animations
- [ ] Testing

## 📱 Screen Wireframes

### Home Page
```
┌─────────────────────────┐
│ [Gradient Header]       │
│   Sổ Thu Chi            │
│   ┌───┬───┬───┐         │
│   │Thu│Chi│Còn│         │
│   └───┴───┴───┘         │
└─────────────────────────┘
│ [Cá nhân] [Nhóm]       │
├─────────────────────────┤
│ Content Area            │
│ (Personal/Group Tab)    │
│                         │
│ [+ Button]              │
└─────────────────────────┘
```

### Personal Tab
```
┌─────────────────────────┐
│ Giao dịch gần đây [+]   │
├─────────────────────────┤
│ ┌─ Transaction Card ──┐ │
│ │ ↘ Ăn uống      -150K│ │
│ │   Trà sữa           │ │
│ │   21/10/2025        │ │
│ └─────────────────────┘ │
│ ┌─ Transaction Card ──┐ │
│ │ ↗ Lương      +5000K │ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

### Group Tab
```
┌─────────────────────────┐
│ Chia tiền nhóm    [+]   │
├─────────────────────────┤
│ ┌─ Group Card ────────┐ │
│ │ Đi Đà Lạt  [Settled]│ │
│ │ ┌─────────────────┐ │ │
│ │ │ Tổng: 3,500,000 │ │ │
│ │ │ Bạn trả: 875,000│ │ │
│ │ └─────────────────┘ │ │
│ │ [Bạn][An][Bình][Chi]│ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

## 🎨 Animation Guidelines

- Card hover: subtle shadow increase
- Modal: slide up from bottom with fade
- List items: staggered fade-in
- Refresh: pull-to-refresh with custom indicator
- Number changes: animated counter

## 🔐 Data Privacy

- All data stored locally on device
- No backend/server communication
- No user tracking
- No personal information collected
- Can export data to JSON

## 📊 Future Enhancements

### Phase 8: Statistics
- Monthly/yearly charts
- Category breakdown pie chart
- Trends and insights

### Phase 9: Export/Import
- Export to CSV/Excel
- Backup/restore data
- Share reports

### Phase 10: Reminders
- Payment reminders for groups
- Budget alerts
- Monthly reports

### Phase 11: Receipts
- Attach photos to transactions
- OCR for receipt scanning

## 🧪 Testing Strategy

### Unit Tests
- Use cases
- Providers
- Data sources

### Widget Tests
- UI components
- Modals
- Cards

### Integration Tests
- Full user flows
- Data persistence

## 📝 Coding Standards

- Follow Clean Architecture strictly
- Use const constructors
- Null-safety compliant
- Comprehensive logging
- Error handling with Either<Failure, Success>
- Comments for complex logic
- Meaningful variable names

---

**Next Action**: Implement Domain Layer starting with entities and use cases.
