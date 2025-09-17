# Flutter: Meal Builder & Macro Totals

- **Goal of project:** Build a tiny Flutter app that lets a user compose a meal from a small ingredient list and shows total macros (kcal, protein, carbs, fat)

## Data models
- **Macros** (`macros.dart`): attributes: `kcal`, `protein`, `carbs`, `fat`.
 <br/>Supports addition (`+`) so totals are a simple fold.
- **Ingredient** (`ingredient.dart`): attributes: `id`, `name`, and `per100g: Macros`.
 <br/>Provides `forGrams(double g)` to scale nutrients from per-100g to the given gram amount.

## State management (Riverpod)
Defined in `providers.dart`.

- `ingredientsProvider`: load the ingredient list from the JSON asset asynchronously.
- `gramsProvider` uses `GramsController` (`StateNotifier<Map<String,double>>`): stores the user’s input grams keyed by ingredient id.
    - `setGrams(id, grams)` also sanitizes input (NaN, negative → 0).
- `totalsProvider` watches `ingredientsProvider` and `gramsProvider` and returns the sum of Macros of all Ingredients.

## UI flow
- **MealScreen**:
    - Watches `ingredientsProvider` to render a list of `IngredientCard`s.
    - Each card displays an editable grams field; on change → calls `GramsController.setGrams`.
    - A `TotalsBar` at the bottom watches state and displays live totals.
- **IngredientCard**:
    - TextField to change the current grams for that ingredient.
- **TotalsBar**:
    - Reads computed `Macros` and shows kcal / Protein / Carbs / Fat.

## Trade-offs

1. **Riverpod vs setState**  
   - Riverpod gives predictable state and derived values, but is more complex than simple `setState`.

2. **StateNotifier with Map for grams**  
   - Easy and lightweight for this use case, but replacing the whole map is less efficient for very large lists.
3. **TextEditingControllers per build**  
   - Simple for small lists, but not ideal for bigger UIs or when preserving focus is critical.

4. **Floating-point math for macros**  
   - Easy for nutrition math, though rounding errors may appear with high precision needs.

## Future Improvements

- **Persistence**  
  - Save grams and totals across sessions (e.g., Hive or shared_preferences).  
  - Add profiles with stored calculations and history.

- **Ingredients & Recipes**  
  - Allow users to add new ingredients manually.  
  - Support choosing different JSON datasets.  
  - Save groups of ingredients as named recipes and reload them later.

- **UI & UX**  
  - More polished layout and design.  
  - Add custom theming (colors, typography).  
  - Dark mode / night mode support.  
  - Input improvements: steppers for grams, better validation, localized labels.

- **Performance & Scale**  
  - Consider finer-grained providers for updates.  
  - Optimize totals calculation with memoization or selectors.
