# 💰 Split Wise - Ứng dụng quản lý chi tiêu thông minh

[![Flutter](https://img.shields.io/badge/Flutter-3.5.2-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Ứng dụng quản lý chi tiêu cá nhân và nhóm được xây dựng với Flutter, áp dụng Clean Architecture và các best practices trong phát triển mobile.

## ✨ Tính năng

### 🏠 Dashboard
- Tổng quan tài chính với số dư hiện tại
- Thống kê thu nhập/chi tiêu theo tháng
- Danh sách giao dịch gần đây
- Nhóm chi tiêu đang hoạt động

### 💸 Giao dịch cá nhân
- Thêm/xóa giao dịch thu nhập và chi tiêu
- Phân loại theo danh mục (Ăn uống, Mua sắm, Di chuyển, v.v.)
- Tìm kiếm và lọc giao dịch
- Nhóm giao dịch theo ngày
- Thống kê chi tiết theo danh mục

### 👥 Quản lý nhóm
- Tạo nhóm chi tiêu cho hoạt động chung
- Chia đều chi phí cho các thành viên
- Theo dõi các khoản chưa thanh toán
- Đánh dấu đã thanh toán
- Lịch sử giao dịch nhóm

### 👤 Hồ sơ
- Thống kê tổng quan (số giao dịch, nhóm, ví)
- Cài đặt ứng dụng
- Quản lý tài khoản

## 🏗️ Kiến trúc

Dự án sử dụng **Clean Architecture** với 3 layer chính:

```
lib/
├── core/                          # Core utilities & shared components
│   ├── common/                   # Common widgets
│   │   └── bottom/              # Bottom navigation components
│   ├── constants/               # App constants
│   ├── error/                   # Error handling
│   ├── network/                 # Network layer
│   ├── themes/                  # App themes
│   ├── usecases/                # Base use case
│   ├── utils/                   # Utilities
│   │   ├── logger.dart         # Logging utility
│   │   ├── validators.dart     # Input validators
│   │   └── extension/          # Extensions
│   └── widgets/                 # Shared widgets
│
├── features/                     # Feature modules
│   ├── personal/                # Personal transactions feature
│   │   ├── data/
│   │   │   ├── datasources/    # Local data source
│   │   │   ├── models/         # Data models
│   │   │   └── repositories/   # Repository implementation
│   │   ├── domain/
│   │   │   ├── entities/       # Business entities
│   │   │   ├── repositories/   # Repository interfaces
│   │   │   └── usecases/       # Business logic
│   │   └── presentation/
│   │       ├── pages/          # UI screens
│   │       ├── providers/      # State management
│   │       └── widgets/        # Feature widgets
│   │
│   ├── group/                   # Group expenses feature
│   │   └── [same structure]
│   │
│   ├── home/                    # Home/Dashboard feature
│   └── profile/                 # Profile feature
│
└── config/                      # App configuration
    ├── di/                      # Dependency injection
    └── routes/                  # Routing configuration
```

### Architecture Diagram

```
┌─────────────────────────────────────────────────────────┐
│                   PRESENTATION LAYER                      │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │
│  │   Screens   │  │   Widgets   │  │  Providers  │     │
│  └─────────────┘  └─────────────┘  └─────────────┘     │
└────────────────────────┬────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────┐
│                    DOMAIN LAYER                          │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │
│  │  Entities   │  │  Use Cases  │  │ Repositories│     │
│  │             │  │             │  │ (Interface) │     │
│  └─────────────┘  └─────────────┘  └─────────────┘     │
└────────────────────────┬────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────┐
│                     DATA LAYER                           │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │
│  │   Models    │  │ Repositories│  │ Data Sources│     │
│  │             │  │    (Impl)   │  │             │     │
│  └─────────────┘  └─────────────┘  └─────────────┘     │
└─────────────────────────────────────────────────────────┘
```

## 📦 Dependencies

### Core Dependencies
```yaml
# State Management
provider: ^6.1.2

# Network
dio: ^5.4.3+1

# Local Storage
shared_preferences: ^2.2.3

# Dependency Injection
get_it: ^7.7.0

# Functional Programming
dartz: ^0.10.1

# Value Equality
equatable: ^2.0.5

# Logging
logger: ^2.3.0

# Internationalization
intl: ^0.19.0
```

## 🚀 Cài đặt và Chạy

### Yêu cầu
- Flutter SDK: >=3.5.2
- Dart SDK: >=3.0.0
- Android Studio / Xcode (cho native development)

### Các bước

1. **Clone repository**
```bash
git clone https://github.com/Vanquan99/SplitWise.git
cd SplitWise
```

2. **Cài đặt dependencies**
```bash
flutter pub get
```

3. **Chạy ứng dụng**
```bash
# Development mode
flutter run

# Release mode
flutter run --release

# Chọn device cụ thể
flutter devices
flutter run -d <device_id>
```

4. **Build APK (Android)**
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

5. **Build iOS**
```bash
flutter build ios --release
```

## 🧪 Testing

### Chạy tất cả tests
```bash
flutter test
```

### Chạy tests với coverage
```bash
flutter test --coverage
```

### Test riêng lẻ
```bash
# Unit tests
flutter test test/core/utils/validators_test.dart

# Usecase tests
flutter test test/features/personal/domain/usecases/
```

### Code Coverage
```bash
# Generate coverage report
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## 🔍 Code Quality

### Run analyzer
```bash
flutter analyze
```

### Format code
```bash
flutter format lib/ test/
```

### Check for outdated packages
```bash
flutter pub outdated
```

## 📱 Screens

| Dashboard | Transactions | Groups | Profile |
|-----------|-------------|--------|---------|
| ![Dashboard](assets/screenshots/dashboard.png) | ![Transactions](assets/screenshots/transactions.png) | ![Groups](assets/screenshots/groups.png) | ![Profile](assets/screenshots/profile.png) |

## 🎨 Design System

### Colors
```dart
// Primary colors
Primary: #6366F1 (Indigo) - Personal transactions
Secondary: #F97316 (Orange) - Group expenses

// Status colors
Income: #10B981 (Green)
Expense: #EF4444 (Red)
Warning: #F59E0B (Amber)
```

### Typography
- **Headlines**: Bold, 24-32px
- **Body**: Regular, 14-16px
- **Captions**: Regular, 12-14px

## 🔐 Security

- Local data được lưu trữ với SharedPreferences
- Không có authentication/authorization (local-only app)
- **TODO**: Thêm encryption cho sensitive data
- **TODO**: Implement biometric authentication

## 🌍 Internationalization

**Current**: Vietnamese only (hardcoded strings)  
**TODO**: Implement i18n with `intl` package

```dart
// Future implementation
Text(AppLocalizations.of(context)!.addTransaction)
```

## 🐛 Known Issues

1. ~~Không có input validation~~ ✅ Fixed
2. ~~Không có error logging~~ ✅ Fixed
3. ~~Thiếu unit tests~~ ✅ Fixed
4. Chưa có pagination cho danh sách dài
5. Chưa support dark mode
6. Chưa có i18n

## 📈 Roadmap

### v1.1.0 (Next)
- [ ] Dark mode support
- [ ] Internationalization (EN/VI)
- [ ] Widget tests
- [ ] Performance optimization

### v1.2.0
- [ ] SQLite database migration
- [ ] Data export/import
- [ ] Charts and analytics
- [ ] Push notifications

### v2.0.0
- [ ] Backend integration
- [ ] Cloud sync
- [ ] Multi-user support
- [ ] Biometric authentication

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Coding Standards
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Write tests for new features
- Update documentation
- Use meaningful commit messages

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Vanquan99**
- GitHub: [@Vanquan99](https://github.com/Vanquan99)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- All open-source contributors
- Icons from [Material Icons](https://fonts.google.com/icons)

---

Made with ❤️ in Vietnam
