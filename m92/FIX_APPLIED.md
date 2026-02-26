# Fix Applied - Category Import Conflict

## Issue
The build was failing with the following error:

```
lib/providers/product_provider.dart:3:1: Error: 'Category' is imported from both 
'package:flutter/src/foundation/annotations.dart' and 'package:m92/models/category.dart'.
```

## Root Cause
Flutter's `foundation.dart` package contains a `Category` annotation class that conflicts with our custom `Category` model class.

## Solution Applied
Used Dart's import aliasing feature to resolve the naming conflict.

### Changed File
`lib/providers/product_provider.dart`

### Changes Made

**Before:**
```dart
import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/category.dart';
import '../models/review.dart';
import '../database/database_helper.dart';

...

List<Category> _categories = [];
List<Category> get categories => _categories;
```

**After:**
```dart
import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/category.dart' as models;
import '../models/review.dart';
import '../database/database_helper.dart';

...

List<models.Category> _categories = [];
List<models.Category> get categories => _categories;
```

## How It Works
- Added `as models` to the category import: `import '../models/category.dart' as models;`
- Now our custom Category class is accessed as `models.Category`
- Flutter's Category annotation remains as `Category`
- No naming conflict!

## Files Checked
Other files that import `category.dart` were checked and don't need changes because they don't also import `flutter/foundation.dart`:
- ✅ `lib/database/sample_data.dart` - Safe (no foundation import)
- ✅ `lib/widgets/category_tree.dart` - Safe (no foundation import)
- ✅ `lib/database/database_helper.dart` - Safe (no foundation import)

## Status
✅ **Fixed and Ready to Run**

The project should now compile successfully. Try running:
```bash
flutter run
```

## Alternative Solutions (Not Used)
1. **Rename our Category class** - Would require changing many files
2. **Hide Flutter's Category** - `import 'package:flutter/foundation.dart' hide Category;`
3. **Use show instead of import all** - More verbose

The chosen solution (import aliasing) is the cleanest and most common approach.

## Date Fixed
February 11, 2026

---

**Note:** This is a common issue when creating model classes with names that exist in Flutter's framework. Using import aliases is the standard Dart solution.
