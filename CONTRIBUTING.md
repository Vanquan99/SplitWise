# Contributing to Split Wise

First off, thank you for considering contributing to Split Wise! It's people like you that make Split Wise such a great tool.

## Code of Conduct

This project and everyone participating in it is governed by our Code of Conduct. By participating, you are expected to uphold this code.

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the issue list as you might find out that you don't need to create one. When you are creating a bug report, please include as many details as possible:

* **Use a clear and descriptive title** for the issue
* **Describe the exact steps to reproduce the problem**
* **Provide specific examples** to demonstrate the steps
* **Describe the behavior you observed** and what behavior you expected
* **Include screenshots** if possible
* **Include your environment details** (OS, Flutter version, device)

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, please include:

* **Use a clear and descriptive title**
* **Provide a detailed description** of the suggested enhancement
* **Explain why this enhancement would be useful**
* **List some examples** of how it would be used

### Pull Requests

* Fill in the required template
* Follow the Dart/Flutter style guides
* Include appropriate test coverage
* Update documentation as needed
* End all files with a newline

## Development Setup

### Prerequisites

```bash
# Install Flutter
flutter --version  # Should be >=3.5.2

# Install dependencies
flutter pub get
```

### Running the App

```bash
# Run in debug mode
flutter run

# Run tests
flutter test

# Run analyzer
flutter analyze

# Format code
flutter format lib/ test/
```

## Styleguides

### Git Commit Messages

* Use the present tense ("Add feature" not "Added feature")
* Use the imperative mood ("Move cursor to..." not "Moves cursor to...")
* Limit the first line to 72 characters or less
* Reference issues and pull requests liberally after the first line

Examples:
```
feat: Add search functionality to transactions screen
fix: Fix crash when deleting transaction
docs: Update README with installation instructions
test: Add unit tests for GetTransactions use case
refactor: Extract validation logic to separate class
style: Format code according to dartfmt
```

### Dart/Flutter Style Guide

* Follow the [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
* Use `dart format` to format your code
* Use meaningful variable and function names
* Add dartdoc comments for public APIs
* Keep functions small and focused
* Prefer composition over inheritance
* Use const constructors where possible

### Code Examples

#### Good ✅

```dart
/// Validates that the amount is a positive number.
///
/// Returns null if valid, error message otherwise.
String? validateAmount(String? value) {
  if (value == null || value.isEmpty) {
    return 'Amount is required';
  }
  
  final amount = double.tryParse(value);
  if (amount == null || amount <= 0) {
    return 'Amount must be greater than 0';
  }
  
  return null;
}
```

#### Bad ❌

```dart
String? v(String? val) {  // Unclear function name
  if (val == null || val.isEmpty) return 'err';  // Unclear error message
  var a = double.tryParse(val);  // Unclear variable name
  if (a == null || a <= 0) return 'bad';  // No clear validation logic
  return null;
}
```

## Architecture Guidelines

### Clean Architecture Layers

```
Presentation Layer (UI)
    ↓
Domain Layer (Business Logic)
    ↓
Data Layer (Data Sources)
```

#### Presentation Layer
* Pages/Screens
* Widgets
* Providers (State Management)

#### Domain Layer
* Entities (Business Objects)
* Use Cases (Business Logic)
* Repository Interfaces

#### Data Layer
* Data Sources (Local/Remote)
* Models (Data Objects)
* Repository Implementations

### Adding a New Feature

1. **Create the domain layer**
   ```
   features/
     my_feature/
       domain/
         entities/
           my_entity.dart
         repositories/
           my_repository.dart
         usecases/
           get_my_data.dart
   ```

2. **Create the data layer**
   ```
   features/
     my_feature/
       data/
         datasources/
           my_local_datasource.dart
         models/
           my_model.dart
         repositories/
           my_repository_impl.dart
   ```

3. **Create the presentation layer**
   ```
   features/
     my_feature/
       presentation/
         pages/
           my_page.dart
         providers/
           my_provider.dart
         widgets/
           my_widget.dart
   ```

4. **Register dependencies in DI**
   ```dart
   // lib/config/di/injection.dart
   sl.registerLazySingleton<MyDataSource>(() => MyDataSourceImpl());
   sl.registerLazySingleton<MyRepository>(() => MyRepositoryImpl(sl()));
   sl.registerLazySingleton(() => GetMyData(sl()));
   sl.registerFactory(() => MyProvider(getMyDataUseCase: sl()));
   ```

## Testing Guidelines

### Unit Tests

* Test each use case
* Test repository implementations
* Test utility functions
* Aim for 80%+ coverage

```dart
void main() {
  group('GetTransactions', () {
    test('should return list of transactions', () async {
      // Arrange
      final mockRepo = MockTransactionRepository();
      final useCase = GetTransactions(mockRepo);
      
      // Act
      final result = await useCase(NoParams());
      
      // Assert
      expect(result, isA<Right>());
    });
  });
}
```

### Widget Tests

* Test widget rendering
* Test user interactions
* Test state changes

```dart
void main() {
  testWidgets('AddTransaction button opens add page', (tester) async {
    await tester.pumpWidget(MyApp());
    
    final addButton = find.byType(FloatingActionButton);
    await tester.tap(addButton);
    await tester.pumpAndSettle();
    
    expect(find.text('Add Transaction'), findsOneWidget);
  });
}
```

## Documentation

* Add dartdoc comments to all public APIs
* Update README for new features
* Update CHANGELOG with changes
* Include examples in documentation

## Questions?

Feel free to open an issue with your question or reach out to the maintainers.

Thank you for contributing! 🎉
