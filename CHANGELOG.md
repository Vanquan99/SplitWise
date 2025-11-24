# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Unit tests for use cases
- Input validation for forms
- Error logging with Logger
- Comprehensive documentation
- README with architecture diagram
- Code quality improvements

### Changed
- Improved error handling in repositories
- Enhanced transaction add flow with validation
- Better error messages for users

### Fixed
- Form validation issues
- Missing validation on amount field
- Category selection validation

## [1.0.0] - 2025-10-29

### Added
- Initial release
- Personal transaction management (income/expense)
- Group expense splitting
- Dashboard with statistics
- Profile screen
- Bottom navigation with floating action button
- Local data persistence with SharedPreferences
- Clean Architecture implementation
- Dependency injection with GetIt
- State management with Provider
- Error handling with Either pattern (dartz)
- Modern UI with gradient designs
- Transaction categorization
- Search and filter capabilities
- Date-based transaction grouping

### Features

#### Personal Transactions
- Add/delete transactions
- Categorize by type (income/expense)
- Multiple categories (food, shopping, transport, etc.)
- Search transactions
- Filter by category
- Group by date
- View statistics

#### Group Management
- Create expense groups
- Equal split calculation
- Track unpaid amounts
- Mark as settled
- View group details
- Member management

#### Dashboard
- Total balance overview
- Monthly income/expense summary
- Recent transactions preview
- Active groups preview

#### Profile
- User statistics
- Settings menu
- Account management
- App version info

### Technical

#### Architecture
- Clean Architecture (Domain, Data, Presentation)
- SOLID principles
- Separation of concerns
- Dependency inversion

#### State Management
- Provider pattern
- ChangeNotifier
- Consumer widgets

#### Storage
- SharedPreferences for local data
- JSON serialization
- Data persistence

#### Error Handling
- Custom exceptions
- Failure classes
- Either monad for error propagation

#### Code Quality
- Equatable for value comparison
- Logger for debugging
- Constants management
- Extension methods

---

## Release Notes Format

### Added
New features that were added in this release.

### Changed
Changes to existing functionality.

### Deprecated
Features that are being phased out.

### Removed
Features that were removed.

### Fixed
Bug fixes.

### Security
Security-related changes.
